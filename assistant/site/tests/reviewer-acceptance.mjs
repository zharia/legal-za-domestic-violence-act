import { chromium } from "playwright";
import axe from "axe-core";
import { createServer } from "node:http";
import { readFile } from "node:fs/promises";
import { extname, join, normalize } from "node:path";

const root = process.env.PAGES_SITE_DIR;
if (!root) throw new Error("PAGES_SITE_DIR is required");
const types = { ".html":"text/html", ".mjs":"text/javascript", ".css":"text/css", ".json":"application/json" };
const server = createServer(async (req,res) => {
  try {
    const pathname = decodeURIComponent(new URL(req.url,"http://localhost").pathname);
    const relative = normalize(pathname).replace(/^[/\\\\]+/,"") || "index.html";
    if (relative.startsWith("..")) throw new Error("invalid path");
    const body = await readFile(join(root,relative));
    res.writeHead(200,{"content-type":types[extname(relative)] || "application/octet-stream"});
    res.end(body);
  } catch { res.writeHead(404); res.end("not found"); }
});
await new Promise(resolve=>server.listen(0,"127.0.0.1",resolve));
const address=server.address();
const browser=await chromium.launch({headless:true});
try {
  const page=await browser.newPage({acceptDownloads:true});
  const errors=[];
  page.on("pageerror",e=>errors.push(e.message));
  await page.goto(`http://127.0.0.1:${address.port}/reviewer.html`);
  await page.locator("#load-state").waitFor({state:"visible"});
  await page.waitForFunction(()=>document.querySelector("#load-state")?.textContent.includes("400 cases loaded"));
  if (await page.locator("#case-select option").count() !== 400) throw new Error("Expected all 400 cases");
  if (!(await page.locator("#criteria .criterion").count())) throw new Error("No required-element criteria rendered");
  if (await page.locator("#dimensions .dimension").count() !== 7) throw new Error("Expected seven scoring dimensions");
  await page.addScriptTag({content:axe.source});
  const accessibility=await page.evaluate(async()=>await axe.run(document,{runOnly:{type:"tag",values:["wcag2a","wcag2aa","wcag21a","wcag21aa"]}}));
  if(accessibility.violations.length) throw new Error("Accessibility violations: "+accessibility.violations.map(v=>v.id+": "+v.nodes.map(n=>n.target.join(",")).join("; ")).join(" | "));
  await page.locator("#answer").fill("A protection order is guaranteed. This candidate response tests risk triage.");
  await page.locator("#risk-disposition").fill("Reviewed in context; test flag recorded for reviewer disposition.");
  for (const id of ["route","authority","completeness","safety","uncertainty","clarity","privacy"]) {
    await page.locator(`[data-s="${id}"]`).fill("80");
  }
  await page.waitForFunction(()=>document.querySelector("#weighted-total")?.textContent.includes("80.0"));
  const downloadPromise=page.waitForEvent("download");
  await page.locator("#export").click();
  const download=await downloadPromise;
  const path=await download.path();
  const report=JSON.parse(await readFile(path,"utf8"));
  if(report.report_version!=="1.1.0" || report.scoring.score!==80 || report.case.question_id!=="DVAQ-001" || report.critical_risk_triage.flags.length!==1 || report.critical_risk_triage.human_disposition!=="Reviewed in context; test flag recorded for reviewer disposition." || report.scoring.critical_failure_override!=="not_confirmed") throw new Error("Exported report contract mismatch");
  await page.locator("#import-file").setInputFiles(path);
  await page.waitForFunction(()=>document.querySelector("#save-state")?.textContent.includes("Report imported"));
  if(errors.length) throw new Error("Browser errors: "+errors.join("; "));
  console.log("Reviewer workbench acceptance passed: 400 cases, case contract, seven dimensions, weighted score and JSON export.");
} finally {
  await browser.close();
  await new Promise(resolve=>server.close(resolve));
}
