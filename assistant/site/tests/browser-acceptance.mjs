#!/usr/bin/env node
/** Real Chromium acceptance tests for the published static research UI. */
import assert from "node:assert/strict";
import { createServer } from "node:http";
import { readFile, stat } from "node:fs/promises";
import path from "node:path";
import { pathToFileURL } from "node:url";
import { createRequire } from "node:module";
import { chromium } from "playwright";

const require = createRequire(import.meta.url);
const axePath = require.resolve("axe-core");
const root = path.resolve(process.env.PAGES_SITE_DIR || "/tmp/pages-site");
const reportDir = path.resolve(process.env.UI_TEST_REPORT_DIR || "/tmp/ui-acceptance");
const mime = {
  ".html": "text/html; charset=utf-8", ".mjs": "text/javascript; charset=utf-8",
  ".js": "text/javascript; charset=utf-8", ".css": "text/css; charset=utf-8",
  ".json": "application/json; charset=utf-8", ".wasm": "application/wasm",
};

await (await import("node:fs/promises")).mkdir(reportDir, { recursive: true });
const server = createServer(async (request, response) => {
  try {
    const pathname = decodeURIComponent(new URL(request.url, "http://localhost").pathname);
    const candidate = path.resolve(root, "." + pathname);
    if (candidate !== root && !candidate.startsWith(root + path.sep)) throw new Error("invalid path");
    const target = pathname.endsWith("/") ? path.join(candidate, "index.html") : candidate;
    const info = await stat(target);
    if (!info.isFile()) throw new Error("not a file");
    response.writeHead(200, { "content-type": mime[path.extname(target)] || "application/octet-stream", "cache-control": "no-store" });
    response.end(await readFile(target));
  } catch {
    response.writeHead(404);
    response.end("Not found");
  }
});
await new Promise((resolve) => server.listen(0, "127.0.0.1", resolve));
const address = server.address();
const origin = `http://127.0.0.1:${address.port}`;
const browser = await chromium.launch({ headless: true });
const report = {
  base_url: origin,
  checks: [],
  timings_ms: {},
  accessibility: [],
  external_requests: [],
  model_runtime_requests: [],
  console_errors: [],
  page_errors: [],
};

async function check(name, fn) {
  const started = performance.now();
  await fn();
  report.checks.push({ name, duration_ms: Number((performance.now() - started).toFixed(2)), passed: true });
  console.log("PASS", name);
}
async function scanAccessibility(page, label) {
  await page.addScriptTag({ path: axePath });
  const result = await page.evaluate(async () => window.axe.run(document, {
    runOnly: { type: "tag", values: ["wcag2a", "wcag2aa", "wcag21a", "wcag21aa"] },
  }));
  report.accessibility.push({ state: label, violations: result.violations.map((item) => ({
    id: item.id, impact: item.impact, description: item.description,
    nodes: item.nodes.map((node) => ({ target: node.target, summary: node.failureSummary })),
  })) });
  assert.equal(result.violations.length, 0,
    `Accessibility violations in ${label}: ${result.violations.map((v) => v.id + " (" + v.nodes.length + ")").join(", ")}`);
}

try {
  const page = await browser.newPage({ viewport: { width: 1440, height: 1000 }, deviceScaleFactor: 1 });
  let modelInvocationStarted = false;
  page.on("console", (message) => { if (message.type() === "error") report.console_errors.push(message.text()); });
  page.on("pageerror", (error) => report.page_errors.push(error.message));
  page.on("request", (request) => {
    const url = new URL(request.url());
    if (url.origin !== origin) {
      if (modelInvocationStarted && ["cdn.jsdelivr.net", "huggingface.co", "hf.co"].includes(url.hostname)) {
        report.model_runtime_requests.push(request.url());
      } else {
        report.external_requests.push(request.url());
      }
    }
  });

  await check("desktop boot and corpus integrity", async () => {
    const started = performance.now();
    await page.goto(origin, { waitUntil: "networkidle" });
    await page.locator("#status").filter({ hasText: "Ready." }).waitFor();
    report.timings_ms.desktop_ready = Number((performance.now() - started).toFixed(2));
    assert.equal(await page.locator("#contents-count").innerText(), "54");
    assert.equal(await page.locator("#contents-list .contents-item").count(), 54);
    assert.match(await page.locator("#corpus-version").innerText(), /Corpus 0\.2\.0/);
  });

  await check("accessible desktop landing and navigation", async () => {
    await scanAccessibility(page, "desktop landing");
    await page.screenshot({ path: path.join(reportDir, "desktop-landing.png"), fullPage: true });
  });

  await check("exact section search and source-backed provision reader", async () => {
    const started = performance.now();
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 2A");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    report.timings_ms.exact_search = Number((performance.now() - started).toFixed(2));
    assert.match(await page.locator("#results .result h3").first().innerText(), /2A/i);
    assert.match(await page.locator("#results .result").first().locator(".source-basis").innerText(), /primary official/i);
    assert.doesNotMatch(await page.locator("#results .result").first().locator(".source-basis").innerText(), /secondary comparison/i);
    const openProvision = page.getByRole("button", { name: /Open full provision/ }).first();
    await openProvision.click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content h2").innerText(), /2A/i);
    assert.equal(await page.getByRole("region", { name: /2A/i }).count(), 1,
      "the provision reader must expose a named landmark using its current provision heading");
    assert.notEqual(await page.locator("#detail-content .provision-text").innerText(), "");
    const sourceDetail = page.locator("#detail-content .source-list").first();
    assert.match(await sourceDetail.locator(".source-authority").first().innerText(), /Authority classification: Primary official source/i);
    assert.match(await sourceDetail.locator(".source-review").first().innerText(), /Source review status: source image checked/i,
      "authority and review status must be displayed as separate facts");
    assert.match(await page.locator("#detail-content .provision-source-locator").innerText(), /GG 45824, printed page 18/i,
      "the provision-specific Gazette locator must be visible separately from instrument metadata");
    assert.equal(await page.locator("#detail-content > .source-evidence-links a").first().getAttribute("href"),
      "https://github.com/zharia/legal-za-domestic-violence-act/blob/main/source/sections-2a-2b-exact-gazette-collation.md",
      "the provision-level evidence path must open the corresponding repository record");
    assert.match(await sourceDetail.locator(".source-locator").first().innerText(), /printed pages 18 and 20/i,
      "the instrument-level source locator must remain visible with its complete page range");
    assert.equal(await sourceDetail.getByRole("link", { name: "Open recorded source" }).first().getAttribute("href"),
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf");
    assert.match(await sourceDetail.innerText(), /Open repository evidence:/i);
    assert.equal(await page.locator("#ask-slm").isEnabled(), true);
    assert.equal(await page.locator("#detail-content h2").evaluate(node => node === document.activeElement), true,
      "opening a provision must move keyboard focus to its heading");
    await scanAccessibility(page, "search results and provision detail");
    await page.screenshot({ path: path.join(reportDir, "desktop-provision-detail.png"), fullPage: true });

    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
    assert.equal(await openProvision.evaluate(node => node === document.activeElement), true,
      "Escape must return focus to the control that opened the provision");
    await openProvision.click();
    await page.locator("#detail").waitFor({ state: "visible" });
    await page.getByRole("button", { name: /Close/ }).click();
    await page.locator("#detail").waitFor({ state: "hidden" });
    assert.equal(await openProvision.evaluate(node => node === document.activeElement), true,
      "Close must return focus to the control that opened the provision");

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 1");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /1\./i);
    assert.match(await page.locator("#results .result").first().locator(".source-basis").innerText(), /primary official \+ secondary comparison/i,
      "mixed provenance must be identified without presenting the secondary comparison as an official source");
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content .temporal-effective-from").innerText(), /not established \(status: unknown\)/i,
      "the comparison-only section 1 unit must expose its unknown commencement boundary");
    assert.match(await page.locator("#detail-content .temporal-effective-to").innerText(), /does not establish continuing force/i,
      "an unestablished end date must not imply continuing force");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 19A");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /19A/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content .metadata").first().innerText(), /DVA-116-1998-s19A-v2022-01-28/);
    assert.match(await page.locator("#detail-content .temporal-effective-from").innerText(), /2022-01-28.*known/i);
    assert.match(await page.locator("#detail-content .provision-source-locator").innerText(), /printed folio 62.*section 26/i);
    assert.match(await page.locator("#detail-content").innerText(), /publication commencement.*2022-01-28/i);
    assert.match(await page.locator("#detail-content .source-review").first().innerText(), /source text checked/i);
    assert.match(await page.locator("#detail-content").innerText(), /page image.*not freshly inspected/i);
    await scanAccessibility(page, "section 19A primary-source provision detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 6A");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /6A/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content .metadata").first().innerText(), /enacted-not-commenced/);
    assert.match(await page.locator("#detail-content .temporal-effective-from").innerText(), /not established \(status: unknown\)/i);
    assert.match(await page.locator("#detail-content .source-list").first().innerText(), /Act 14 of 2021 — section 12/i);
    assert.match(await page.locator("#detail-content").innerText(), /expressly excluded/i);
    assert.match(await page.locator("#detail-content").innerText(), /not proof that none exists/i);
    assert.equal(await page.locator("#detail-content h3").filter({ hasText: "Recorded legal events" }).count(), 0,
      "section 6A must not display a commencement event without an identified proclamation");
    await scanAccessibility(page, "section 6A enacted-uncommenced provision detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 4A");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /4A/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content .metadata").first().innerText(), /DVA-116-1998-s4A-v2023-04-14/);
    assert.match(await page.locator("#detail-content .temporal-effective-from").innerText(), /2023-04-14.*known/i);
    assert.match(await page.locator("#detail-content .provision-source-locator").innerText(), /printed pages 24 and 26/i);
    assert.match(await page.locator("#detail-content .source-review").first().innerText(), /source image checked/i);
    assert.match(await page.locator("#detail-content").innerText(), /commencement · 2023-04-14/i);
    await scanAccessibility(page, "section 4A primary-source provision detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("sections 5A to 5C expose their primary insertion and commencement records", async () => {
    const expected = [
      { section: "5A", locator: /printed page 32/i },
      { section: "5B", locator: /printed pages 32, 34, 36 and 38/i },
      { section: "5C", locator: /printed page 38/i },
    ];
    for (const item of expected) {
      await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section " + item.section);
      await page.getByRole("button", { name: /^Search/ }).click();
      await page.locator("#results .result").first().waitFor();
      assert.match(await page.locator("#results .result h3").first().innerText(), new RegExp(item.section));
      await page.getByRole("button", { name: /Open full provision/ }).first().click();
      await page.locator("#detail").waitFor({ state: "visible" });
      assert.match(await page.locator("#detail-content .metadata").first().innerText(),
        new RegExp("DVA-116-1998-s" + item.section + "-v2023-04-14"));
      assert.match(await page.locator("#detail-content .temporal-effective-from").innerText(), /2023-04-14.*known/i);
      assert.match(await page.locator("#detail-content .provision-source-locator").innerText(), item.locator);
      assert.match(await page.locator("#detail-content .source-review").first().innerText(), /source image checked/i);
      assert.match(await page.locator("#detail-content").innerText(), /commencement · 2023-04-14/i);
      await scanAccessibility(page, "section " + item.section + " primary-source provision detail");
      await page.keyboard.press("Escape");
      await page.locator("#detail").waitFor({ state: "hidden" });
    }
  });

  await check("section 5 exposes its complete 2023 interim-order substitution", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 5");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /^5\. Consideration of application and issuing of interim protection order/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    const detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s5-v2023-04-14/);
    assert.match(detail, /Act 14 of 2021 s 9.*printed pages 28 and 30/i);
    assert.match(detail, /commencement · 2023-04-14/i);
    const enactedText = await page.locator("#detail-content .provision-text").innerText();
    assert.match(enactedText, /designated social worker/i);
    assert.match(enactedText, /prima facie evidence/i);
    assert.match(enactedText, /immediately necessary/i);
    assert.match(enactedText, /may not be less than 10 days/i);
    assert.match(enactedText, /24 hours' written notice/i);
    assert.match(enactedText, /integrated\s+electronic repository/i);
    assert.match(enactedText, /remains in force until it is set aside/i);
    assert.doesNotMatch(enactedText, /\[S 5 amended/);
    await scanAccessibility(page, "section 5 full substitution detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("section 4 exposes its complete 2023 application substitution", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 4");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /^4\. Application for protection order/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    const detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s4-v2023-04-14/);
    assert.match(detail, /Act 14 of 2021 s 7.*printed pages 22–24/i);
    assert.match(detail, /commencement · 2023-04-14/i);
    const enactedText = await page.locator("#detail-content .provision-text").innerText();
    assert.match(enactedText, /on an ex parte basis/i);
    assert.match(enactedText, /electronically, by submitting the application/i);
    assert.match(enactedText, /best interests of that child/i);
    assert.match(enactedText, /reasonable belief exists/i);
    assert.match(enactedText, /integrated\s+electronic\s+repository/i);
    await scanAccessibility(page, "section 4 full substitution detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("section 3 exposes its complete 2023 substitution and distinct arrest standards", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 3");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /^3\. Arrest by peace officer without warrant and assistance to complainant/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    const detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s3-v2023-04-14/);
    assert.match(detail, /Act 14 of 2021 s 5.*printed pages 20–22/i);
    assert.match(detail, /commencement · 2023-04-14/i);
    const enactedText = await page.locator("#detail-content .provision-text").innerText();
    assert.match(enactedText, /may without a warrant/i);
    assert.match(enactedText, /must, without a warrant/i);
    assert.match(enactedText, /whom they on reasonable grounds believe/i);
    assert.match(enactedText, /who is not a member of the South African\s+Police Service/i);
    await scanAccessibility(page, "section 3 full substitution detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("section 2 separates retained assistance and notice paragraphs from amended paragraph c", async () => {
    const cases = [
      ["section 2", /2\(a\).*assistance to complainant/i, /DVA-116-1998-s2-a-v1999-12-15/, /suitable shelter/i, /Effective from: 1999-12-15/i],
      ["section 2(a)", /2\(a\).*assistance to complainant/i, /DVA-116-1998-s2-a-v1999-12-15/, /suitable shelter/i, /Effective from: 1999-12-15/i],
      ["section 2(b)", /2\(b\).*notice in the complainant/i, /DVA-116-1998-s2-b-v1999-12-15/, /official language of the complainant’s choice/i, /Effective from: 1999-12-15/i],
      ["section 2(c)", /2\(c\).*explanation of remedies/i, /DVA-116-1998-s2-c-v2023-04-14/, /remedies at their disposal/i, /Effective from: 2023-04-14/i],
    ];
    for (const [query, titlePattern, idPattern, textPattern, temporalPattern] of cases) {
      await page.getByLabel("Ask a question, or search by section, topic or phrase").fill(query);
      await page.getByRole("button", { name: /^Search/ }).click();
      await page.locator("#results .result").first().waitFor();
      assert.match(await page.locator("#results .result h3").first().innerText(), titlePattern, query);
      await page.getByRole("button", { name: /Open full provision/ }).first().click();
      await page.locator("#detail").waitFor({ state: "visible" });
      const detail = await page.locator("#detail-content").innerText();
      assert.match(detail, idPattern, query);
      assert.match(detail, temporalPattern, query);
      assert.match(await page.locator("#detail-content .provision-text").innerText(), textPattern, query);
      await page.keyboard.press("Escape");
      await page.locator("#detail").waitFor({ state: "hidden" });
    }
    await scanAccessibility(page, "section 2 paragraph detail histories");
  });

  await check("section 6 exposes its complete 2023 whole-section substitution", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 6");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /^6\. Issuing of final protection order/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    const detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s6-v2023-04-14/);
    assert.match(detail, /Act 14 of 2021 s 11.*printed pages 40 and 42/i);
    assert.match(detail, /commencement · 2023-04-14/i);
    const enactedText = await page.locator("#detail-content .provision-text").innerText();
    assert.match(enactedText, /must extend the interim protection order/i);
    assert.match(enactedText, /may, after due consideration/i);
    assert.match(enactedText, /is not entitled to cross-examine directly/i);
    assert.match(enactedText, /must put any question/i);
    assert.doesNotMatch(enactedText, /Duplication of numbering/);
    await scanAccessibility(page, "section 6 full substitution detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("section 7 exposes its amended and retained subsection histories", async () => {
    const cases = [
      ["section 7", /7\(1\).*prohibitions and additional conditions/i, /DVA-116-1998-s7-1-2-v2023-04-14/, /disclosing any electronic communication/i],
      ["section 7(1)", /7\(1\).*prohibitions and additional conditions/i, /DVA-116-1998-s7-1-2-v2023-04-14/, /entering the complainant’s workplace/i],
      ["section 7(2)", /7\(1\).*prohibitions and additional conditions/i, /DVA-116-1998-s7-1-2-v2023-04-14/, /criminal prosecution against the\s+respondent/i],
      ["section 7(3)", /7\(3\).*rent or mortgage payments/i, /DVA-116-1998-s7-3-v1999-12-15/, /rent or mortgage payments/i],
      ["section 7(4)", /7\(4\).*emergency monetary relief/i, /DVA-116-1998-s7-4-v1999-12-15/, /civil judgment of a magistrate/i],
      ["section 7(4A)", /7\(4A\).*substance-abuse enquiry referral/i, /DVA-116-1998-s7-4a-v2023-04-14/, /probably a person contemplated/i],
      ["section 7(5)", /7\(5\).*protection of addresses/i, /DVA-116-1998-s7-5-v2023-04-14/, /related person/i],
      ["section 7(6)", /7\(6\).*contact with a child/i, /DVA-116-1998-s7-6-v1999-12-15/, /best interests of any child/i],
      ["section 7(7)", /7\(7\).*other legal remedies/i, /DVA-116-1998-s7-7-v2023-04-14/, /the court must order/i],
    ];
    for (const [query, titlePattern, idPattern, textPattern] of cases) {
      await page.getByLabel("Ask a question, or search by section, topic or phrase").fill(query);
      await page.getByRole("button", { name: /^Search/ }).click();
      await page.locator("#results .result").first().waitFor();
      assert.match(await page.locator("#results .result h3").first().innerText(), titlePattern, query);
      await page.getByRole("button", { name: /Open full provision/ }).first().click();
      await page.locator("#detail").waitFor({ state: "visible" });
      const detail = await page.locator("#detail-content").innerText();
      assert.match(detail, idPattern, query);
      assert.match(await page.locator("#detail-content .provision-text").innerText(), textPattern, query);
      await page.keyboard.press("Escape");
      await page.locator("#detail").waitFor({ state: "hidden" });
    }
    await scanAccessibility(page, "section 7 subsection detail history");
  });

  await check("section 8 exposes separate amended and retained subsection histories", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 8");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /8\(1\).*mandatory warrant/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    let detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s8-1-v2023-04-14/);
    assert.match(detail, /Act 14 of 2021 section 14\(a\)/i);
    assert.match(detail, /commencement · 2023-04-14/i);
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 8(2)");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /8\(2\).*duration of warrant/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s8-2-v1999-12-15/);
    assert.match(detail, /Effective from: 1999-12-15.*known/i);
    assert.match(detail, /remains in force unless the protection order is set\s+aside/i);
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 8(3)");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /8\(3\).*second or further warrant/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s8-3-v1999-12-15/);
    assert.match(detail, /her or his protection/i);
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 8(4)");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /8\(4\).*breach response/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s8-4-5-v2023-04-14/);
    assert.match(detail, /must immediately\s+arrest the respondent/i);
    assert.doesNotMatch(detail, /imminent harm/i);
    assert.match(detail, /commencement · 2023-04-14/i);
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 8(6)");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /8\(6\).*right to lay a charge/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s8-6-v2023-04-14/);
    const enactedText = await page.locator("#detail-content .provision-text").innerText();
    assert.match(enactedText, /lay\s+a charge/i);
    assert.equal(enactedText.replace(/\\s+/g, " ").trim(), "(6) Whenever a warrant of arrest is handed to a member of the South African Police Service in terms of subsection (4)(a), the member must inform the complainant of their right to simultaneously lay a charge against the respondent, if applicable, and explain to the complainant how to lay such a charge.");
    await scanAccessibility(page, "section 8 subsection detail history");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("section 9 exposes its complete 2023 whole-section substitution", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 9");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /9.*seizure of weapons/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    const detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s9-v2023-04-14/);
    assert.match(detail, /Act 14 of 2021 section 15.*printed pages 50–52/i);
    assert.match(detail, /source image checked/i);
    assert.match(detail, /any\s+person in the domestic relationship or a related person, or any other person/i);
    assert.match(detail, /commencement · 2023-04-14/i);
    await scanAccessibility(page, "section 9 whole-section substitution detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("section 14 exposes its original wording and commencement provenance", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 14");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /14.*legal representation/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    const detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s14-v1999-12-15/);
    assert.match(detail, /GG 19537.*printed folio 18/i);
    assert.match(detail, /Any party to proceedings in terms of this Act may be represented by a legal representative/i);
    assert.match(detail, /Effective from: 1999-12-15.*known/i);
    assert.match(detail, /commencement · 1999-12-15/i);
    await scanAccessibility(page, "section 14 original provision detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("section 11 separates retained attendance rule from 2023 publication prohibition", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 11(2)");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /11\(2\).*prohibition of publication/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    let detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s11-2-v2023-04-14/);
    assert.match(detail, /Act 14 of 2021 section 17.*printed folio 52/i);
    assert.match(detail, /identity of any party to the proceedings/i);
    assert.match(detail, /commencement · 2023-04-14/i);
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 11(1)");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /11\(1\).*attendance of proceedings/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s11-1-v1999-12-15/);
    assert.match(detail, /Effective from: 1999-12-15.*known/i);
    assert.match(detail, /No person may be present/i);
    assert.match(detail, /commencement · 1999-12-15/i);
    await scanAccessibility(page, "section 11 retained attendance rule detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("sections 12 and 13 distinguish substituted and retained subsections", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 12");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /12.*jurisdiction/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    let detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s12-1-2-v2023-04-14/);
    assert.match(detail, /Act 14 of 2021 section 18.*printed folio 54/i);
    assert.match(detail, /commencement · 2023-04-14/i);
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 12(3)");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /12\(3\)/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s12-3-v1999-12-15/);
    assert.match(detail, /Effective from: 1999-12-15.*known/i);
    assert.match(detail, /enforceable throughout the Republic/i);
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 13");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /13.*service of documents/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s13-1-v2023-04-14/);
    assert.match(detail, /must be effected immediately/i);
    assert.doesNotMatch(detail, /\[forthwith\]/i);
    assert.match(detail, /commencement · 2023-04-14/i);
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 13(2)");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /13\(2\)/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s13-2-v1999-12-15/);
    assert.match(detail, /Effective from: 1999-12-15.*known/i);
    assert.match(detail, /financial assistance by the\s+State/i);
    await scanAccessibility(page, "sections 12 and 13 retained/substituted subsection details");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("section 10 distinguishes substituted subsections from retained subsection 3", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 10");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /10.*variation or setting aside/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    let detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s10-1-2-v2023-04-14/);
    assert.match(detail, /Act 14 of 2021 section 16.*printed folio 52/i);
    assert.match(detail, /commencement · 2023-04-14/i);
    assert.doesNotMatch(detail, /The clerk of the court must forward a notice/i);
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 10(3)");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /10\(3\)/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s10-3-v1999-12-15/);
    assert.match(detail, /Effective from: 1999-12-15.*known/i);
    assert.match(detail, /Proclamation 97/i);
    assert.match(detail, /The clerk of the court must forward a notice/i);
    assert.match(detail, /commencement · 1999-12-15/i);
    await scanAccessibility(page, "section 10(3) retained-text detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("section 17 paragraph overlay preserves separate 2023 and 2024 versions", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 17");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /17.*offences/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    let detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s17-v2023-04-14/);
    assert.match(detail, /Effective to: 2024-04-03.*known/i);
    assert.match(detail, /in an affidavit referred to in section 8\(4\)\(a\)/i);
    assert.doesNotMatch(detail, /declaration relating to any application/i);
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 17(1)(d) declaration");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /17\(1\)\(d\)/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s17-1d-v2024-04-03/);
    assert.match(detail, /Act 15 of 2023 section 19.*printed page 22/i);
    assert.match(detail, /source image checked/i);
    assert.match(detail, /declaration relating to any application contemplated in this Act/i);
    assert.match(detail, /publication commencement · 2024-04-03/i);
    await scanAccessibility(page, "section 17 paragraph overlay detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("section 16 exposes enacted statutory citations and consolidated-source variance", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 16");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /16.*appeal and review/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    const detail = await page.locator("#detail-content").innerText();
    assert.match(detail, /DVA-116-1998-s16-v2023-04-14/);
    assert.match(detail, /Act 14 of 2021 section 21.*printed folio 54/i);
    assert.match(detail, /Act 32 of 1944/);
    assert.match(detail, /Act No\. 10 of 2013/);
    assert.match(detail, /Department of Justice consolidated PDF/i);
    assert.match(detail, /does not claim fresh page-image inspection/i);
    assert.match(detail, /commencement · 2023-04-14/i);
    await scanAccessibility(page, "section 16 provision detail with enacted citation variance");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("section 15 exposes its whole-section substitution and commencement authorities", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 15");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.match(await page.locator("#results .result h3").first().innerText(), /15.*costs/i);
    await page.getByRole("button", { name: /Open full provision/ }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content .metadata").first().innerText(),
      /DVA-116-1998-s15-v2023-04-14/);
    assert.match(await page.locator("#detail-content .temporal-effective-from").innerText(), /2023-04-14.*known/i);
    assert.match(await page.locator("#detail-content .provision-source-locator").innerText(), /Act 14 of 2021 section 20.*printed folio 54/i);
    assert.match(await page.locator("#detail-content .source-review").first().innerText(), /source text checked/i);
    assert.match(await page.locator("#detail-content").innerText(), /bounded Gazette text collation/i);
    assert.match(await page.locator("#detail-content").innerText(), /source\/section-15-exact-gazette-collation\.md/i);
    assert.match(await page.locator("#detail-content").innerText(), /commencement · 2023-04-14/i);
    assert.match(await page.locator("#detail-content").innerText(), /does not claim fresh page-image inspection/i);
    assert.doesNotMatch(await page.locator("#detail-content").innerText(), /\[S 15 substituted by/);
    await scanAccessibility(page, "section 15 provision detail");
    await page.keyboard.press("Escape");
    await page.locator("#detail").waitFor({ state: "hidden" });
  });

  await check("sections 18A and 18B expose insertion authority and commencement with text-review limits", async () => {
    for (const section of ["18A", "18B"]) {
      await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section " + section);
      await page.getByRole("button", { name: /^Search/ }).click();
      await page.locator("#results .result").first().waitFor();
      assert.match(await page.locator("#results .result h3").first().innerText(), new RegExp(section));
      await page.getByRole("button", { name: /Open full provision/ }).first().click();
      await page.locator("#detail").waitFor({ state: "visible" });
      assert.match(await page.locator("#detail-content .metadata").first().innerText(),
        new RegExp("DVA-116-1998-s" + section + "-v2023-04-14"));
      assert.match(await page.locator("#detail-content .temporal-effective-from").innerText(), /2023-04-14.*known/i);
      assert.match(await page.locator("#detail-content .provision-source-locator").innerText(), /Act 14 of 2021 section 24/i);
      assert.match(await page.locator("#detail-content .source-review").first().innerText(), /source text checked/i);
      assert.match(await page.locator("#detail-content").innerText(), /bounded text-layer collation/i);
      assert.match(await page.locator("#detail-content").innerText(), /does not claim fresh page-image inspection/i);
      assert.match(await page.locator("#detail-content").innerText(), /sections-18a-18b-exact-gazette-collation\.md/i);
      if (section === "18B") {
        assert.match(await page.locator("#detail-content").innerText(), /South African Police Service(?!s)/i);
      }
      assert.match(await page.locator("#detail-content").innerText(), /commencement · 2023-04-14/i);
      await scanAccessibility(page, "section " + section + " provision detail with text-review limitation");
      await page.keyboard.press("Escape");
      await page.locator("#detail").waitFor({ state: "hidden" });
    }
  });

  await check("concept search returns exact definitions, related terms, clause extracts and highlights", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("Harassment");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    const first = page.locator("#results .result").first();
    assert.doesNotMatch(await first.locator("h3").innerText(), /1\. Definitions — 1\. Definitions/);
    const definitions = first.locator(".match-passage.definition");
    assert.ok(await definitions.count() >= 1, "the exact statutory definition must be surfaced");
    assert.match(await first.locator(".match-passage.definition .passage-label").first().innerText(), /statutory definition — harassment/i);
    const definitionText = await definitions.first().innerText();
    assert.match(definitionText, /“harassment” means/i);
    assert.match(definitionText, /repeatedly contact the complainant/i);
    assert.match(definitionText, /unauthorised access/i);
    const relatedDefinitions = first.locator(".match-passage.related-definition");
    assert.ok(await relatedDefinitions.count() >= 2, "related defined terms must be surfaced");
    const relatedText = await relatedDefinitions.allInnerTexts();
    assert.ok(relatedText.some(value => /“domestic violence” means/i.test(value)), "the parent domestic-violence definition must be surfaced");
    assert.ok(relatedText.some(value => /“communication”/i.test(value)), "the communication cross-definition must be surfaced");
    assert.ok(await first.locator("mark.search-highlight").count() > 0, "matching term must be highlighted");
    const resultMetadata = await first.locator(".metadata").allInnerTexts();
    assert.ok(resultMetadata.some(value => /matched in provision text/i.test(value)),
      "the result should explain where the match was found in plain language");
    assert.ok(resultMetadata.some(value => /ranked by text similarity, not legal relevance/i.test(value)),
      "ranking must be explained without presenting a raw score as legal relevance");
    assert.ok(!resultMetadata.some(value => /retrieval score/i.test(value)),
      "raw retrieval scores must not be exposed as if they were user-facing relevance");
    const clauseLabels = await first.locator(".match-passage.clause .passage-label").allInnerTexts();
    assert.ok(clauseLabels.some(label => /clause \(f\)/i.test(label)), "domestic violence definition clause (f) must be surfaced");
    assert.ok(clauseLabels.some(label => /clause \(a\)/i.test(label)), "third-party harassment relief clause must be surfaced");
    assert.ok(!clauseLabels.some(label => /clause \(e\)/i.test(label)), "a match inside a quoted definition must not be attached to an unrelated preceding clause");
    const framework = page.locator("#results details.framework-results");
    assert.ok(await framework.count() === 1, "broader framework must be grouped separately");
    assert.equal(await framework.evaluate(node => node.open), false, "broader framework should be collapsed by default");
    assert.ok(await framework.locator(".framework-card").count() > 0);
    await framework.locator("summary").focus();
    await page.keyboard.press("Enter");
    assert.equal(await framework.evaluate(node => node.open), true, "framework disclosure must be keyboard-operable");
    await page.keyboard.press("Enter");
    assert.equal(await framework.evaluate(node => node.open), false);
    await page.screenshot({ path: path.join(reportDir, "harassment-concept-results.png"), fullPage: true });
  });

  await check("natural-language harassment question produces a structured legal route", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("What do I do if someone is harassing me?");
    await page.getByRole("button", { name: /^Search/ }).click();
    const answer = page.locator("#results .legal-answer");
    await answer.waitFor();
    assert.match(await page.locator("#results-title").innerText(), /Research answer/);
    assert.match(await answer.locator(".answer-introduction").innerText(), /qualifying domestic relationship/i);
    assert.match(await answer.locator(".answer-introduction").innerText(), /neighbour, colleague, landlord or stranger/i);
    assert.match(await answer.locator(".answer-introduction").innerText(), /Protection from Harassment Act/i);
    const steps = await answer.locator(".answer-step h3").allInnerTexts();
    assert.equal(steps.length, 4);
    assert.ok(steps.some(value => /applicable legal route/i.test(value)));
    assert.ok(steps.some(value => /protection order/i.test(value)));
    assert.ok(steps.some(value => /interim and final-order/i.test(value)));
    const citationLabels = await answer.locator(".answer-citations button").allInnerTexts();
    assert.ok(citationLabels.every(value => !/^(.*) — \1$/.test(value)), "citation labels must not repeat identical provision path and heading");
    for (const required of ["1. Definitions", "2. Duty to assist", "4. Application", "5. Consideration", "6. Issuing", "7. Court’s powers", "8. Warrant"]) {
      assert.ok(citationLabels.some(value => value.includes(required)), "missing route citation: " + required);
    }
    assert.match(await answer.locator(".answer-next").innerText(), /Practical next steps/);
    assert.match(await answer.locator(".answer-qualification").innerText(), /independent legal review/i);
    assert.equal(await answer.locator("details.answer-evidence").evaluate(node => node.open), false);
    await answer.locator("details.answer-evidence summary").click();
    assert.equal(await answer.locator("details.answer-evidence").evaluate(node => node.open), true);
    await answer.locator(".answer-citations button").filter({ hasText: "4. Application" }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content h2").innerText(), /Application for protection order/i);
    assert.doesNotMatch(await page.locator("#detail-content h2").innerText(), /—\s*4\. Application for protection order/i);
    await scanAccessibility(page, "synthesized harassment answer");
    await page.screenshot({ path: path.join(reportDir, "harassment-question-answer.png"), fullPage: true });
  });

  await check("respondent notice question explains what to do before the return date", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("What do I do if I receive a notice to respond to a protection order?");
    await page.getByRole("button", { name: /^Search/ }).click();
    const answer = page.locator("#results .legal-answer");
    await answer.waitFor();
    assert.match(await answer.locator(".answer-title").innerText(), /received notice/i);
    const steps = await answer.locator(".answer-step h3").allInnerTexts();
    assert.equal(steps.length, 4);
    assert.ok(steps.some(value => /identify exactly what the court has served/i.test(value)));
    assert.ok(steps.some(value => /attend court on the return date/i.test(value)));
    assert.ok(steps.some(value => /prepare the facts and evidence/i.test(value)));
    assert.ok(steps.some(value => /do not disregard an interim order/i.test(value)));
    const answerText = await answer.innerText();
    assert.match(answerText, /no interim order/i);
    assert.match(answerText, /universal 10-day filing deadline/i);
    assert.match(answerText, /balance of probabilities/i);
    assert.match(answerText, /takes effect when its existence and content have been served/i);
    const citations = await answer.locator(".answer-citations button").allInnerTexts();
    for (const heading of ["5. Consideration of application", "6. Issuing of final protection order", "13. Service of documents", "14. Legal representation"]) {
      assert.ok(citations.some(value => value.includes(heading)), `missing citation: ${heading}`);
    }
    await answer.locator(".answer-citations button").filter({ hasText: "5. Consideration of application" }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content h2").innerText(), /Consideration of application/i);
    await scanAccessibility(page, "respondent notice and return-date answer");
    await page.screenshot({ path: path.join(reportDir, "respondent-notice-return-date-answer.png"), fullPage: true });
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("I received a notice to show cause in an employment matter.");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.waitForTimeout(100);
    assert.equal(await page.locator("#results .legal-answer").count(), 0, "an unrelated employment notice must not receive DVA respondent guidance");
  });

  await check("missed court-date question gives immediate triage and distinguishes both DVA parties", async () => {
    const ask = page.getByLabel("Ask a question, or search by section, topic or phrase");
    const answer = page.locator("#results .legal-answer");
    await ask.fill("I missed my court date to appear in court, what can I do?");
    await page.getByRole("button", { name: /^Search/ }).click();
    await answer.waitFor();
    assert.equal(await answer.locator(".answer-title").innerText(), "I missed a court date — what should I do?");
    const text = await answer.innerText();
    assert.match(text, /contact the clerk or court office/i);
    assert.match(text, /whether an order, warrant or judgment was made/i);
    assert.match(text, /If you are an accused person/i);
    assert.match(text, /only if this was a protection-order proceeding/i);
    assert.match(text, /complainant\/applicant/i);
    assert.match(text, /respondent/i);
    assert.match(text, /section 6\(2A\)/i);
    assert.match(text, /section 6\(2B\)/i);
    assert.match(text, /section 6\(1A\)/i);
    assert.match(text, /or discharge the matter/i);
    assert.match(text, /not certified as current/i);
    const citations = await answer.locator(".answer-citations button").allInnerTexts();
    assert.ok(citations.some(value => value.includes("5. Consideration of application")));
    assert.ok(citations.some(value => value.includes("6. Issuing of final protection order")));
    assert.ok(await answer.locator(".answer-citations button").count() >= 2, "expected section-level citations for sections 5 and 6");
    await answer.locator(".answer-citations button").filter({ hasText: "6. Issuing of final protection order" }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content h2").innerText(), /Issuing of final protection order/i);
    await scanAccessibility(page, "missed court-date and return-date answer");

    await ask.fill("I am the complainant and missed my protection order return date.");
    await page.getByRole("button", { name: /^Search/ }).click();
    await answer.waitFor();
    assert.match(await answer.innerText(), /must extend the interim protection order and the return date/i);

    await ask.fill("I am the respondent and missed the return date for my protection order.");
    await page.getByRole("button", { name: /^Search/ }).click();
    await answer.waitFor();
    assert.match(await answer.innerText(), /must issue a final protection order if it is satisfied/i);
    assert.match(await answer.innerText(), /properly served/i);
    await page.screenshot({ path: path.join(reportDir, "missed-court-date-answer.png"), fullPage: true });

    await ask.fill("I don't want to miss my court date. What should I bring?");
    await page.getByRole("button", { name: /^Search/ }).click();
    assert.equal(await answer.count(), 0, "a future attendance concern must not receive post-absence missed-date guidance");

    await ask.fill("What happens if I don't attend court?");
    await page.getByRole("button", { name: /^Search/ }).click();
    await answer.waitFor();
    assert.equal(await answer.locator(".answer-title").innerText(), "I missed a court date — what should I do?");

    await ask.fill("What happens if I did not attend court?");
    await page.getByRole("button", { name: /^Search/ }).click();
    await answer.waitFor();
    assert.equal(await answer.locator(".answer-title").innerText(), "I missed a court date — what should I do?");
  });

  await check("protection-order application question produces a practical answer with statutory citations", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("How do I apply for a protection order?");
    await page.getByRole("button", { name: /^Search/ }).click();
    const answer = page.locator("#results .legal-answer");
    await answer.waitFor();
    assert.match(await answer.locator(".answer-title").innerText(), /apply for a protection order/i);
    assert.match(await answer.locator(".answer-introduction").innerText(), /does not establish that the Act applies/i);
    assert.match(await answer.locator(".answer-introduction").innerText(), /qualifying domestic relationship/i);
    const steps = await answer.locator(".answer-step h3").allInnerTexts();
    assert.equal(steps.length, 4);
    assert.ok(steps.some(value => /relationship/i.test(value)));
    assert.ok(steps.some(value => /make an application/i.test(value)));
    assert.ok(steps.some(value => /interim order/i.test(value)));
    assert.ok(steps.some(value => /final order/i.test(value)));
    const citations = await answer.locator(".answer-citations button").allInnerTexts();
    for (const required of ["1. Definitions", "2. Duty to assist", "4. Application", "5. Consideration", "6. Issuing", "7. Court"]) {
      assert.ok(citations.some(value => value.includes(required)), "missing application-route citation: " + required);
    }
    assert.match(await answer.locator(".answer-next").innerText(), /clerk of a court/i);
    await answer.locator(".answer-citations button").filter({ hasText: "4. Application" }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content h2").innerText(), /Application/i);
    await scanAccessibility(page, "protection-order application answer");
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("How do I get a restraining order?");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .legal-answer").waitFor();
    assert.equal(await page.locator(".answer-title").innerText(), "How do I apply for a protection order?");
    assert.match(await page.locator(".answer-introduction").innerText(), /South African DVA terminology/i);
    assert.match(await page.locator(".answer-introduction").innerText(), /does not establish that the Act applies/i);
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("Can I apply for a protection order for my child?");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .legal-answer").waitFor();
    assert.equal(await page.locator(".answer-title").innerText(), "Can someone apply for a protection order on another person's behalf?");
    assert.match(await page.locator(".answer-introduction").innerText(), /Children have an express route of their own/i);
    assert.match(await page.locator(".answer-introduction").innerText(), /does not establish that the DVA applies/i);
  });

  await check("jurisdiction, order-terms and breach questions select their specific answers", async () => {
    const ask = page.getByLabel("Ask a question, or search by section, topic or phrase");
    const search = page.getByRole("button", { name: /^Search/ });
    const answer = page.locator("#results .legal-answer");
    await ask.fill("Can I apply for a protection order where I work?");
    await search.click();
    await answer.waitFor();
    assert.equal(await answer.locator(".answer-title").innerText(), "Which court can I apply to?");
    assert.match(await answer.innerText(), /permanently or temporarily resides/i);
    assert.match(await answer.innerText(), /cause of action arose/i);
    await ask.fill("What conditions can a protection order include?");
    await search.click();
    await answer.waitFor();
    assert.equal(await answer.locator(".answer-title").innerText(), "What can a protection order include?");
    assert.match(await answer.innerText(), /not automatic terms/i);
    const termCitations = await answer.locator(".answer-citations button").allInnerTexts();
    assert.ok(termCitations.some(value => value.includes("7. Court")));
    assert.ok(termCitations.some(value => value.includes("9. Seizure of weapons")));
    await ask.fill("What happens when a respondent breaches a protection order?");
    await search.click();
    await answer.waitFor();
    assert.equal(await answer.locator(".answer-title").innerText(), "What happens if a protection order is breached?");
    assert.match(await answer.innerText(), /must immediately arrest/i);
    assert.match(await answer.innerText(), /notice to appear/i);
    const breachCitations = await answer.locator(".answer-citations button").allInnerTexts();
    assert.ok(breachCitations.some(value => value.includes("8. Warrant of arrest")));
    assert.ok(breachCitations.some(value => value.includes("17. Offences")));
  });

  await check("domestic-violence definition question explains the statutory scope", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("What counts as domestic violence?");
    await page.getByRole("button", { name: /^Search/ }).click();
    const answer = page.locator("#results .legal-answer");
    await answer.waitFor();
    assert.match(await answer.locator(".answer-title").innerText(), /what counts as domestic violence/i);
    const steps = await answer.locator(".answer-step h3").allInnerTexts();
    assert.equal(steps.length, 3);
    assert.ok(steps.some(value => /forms of abuse/i.test(value)));
    assert.ok(steps.some(value => /harm requirement/i.test(value)));
    assert.ok(steps.some(value => /domestic relationship/i.test(value)));
    const citations = await answer.locator(".answer-citations button").allInnerTexts();
    assert.ok(citations.some(value => value.includes("1. Definitions")));
    assert.ok(citations.some(value => value.includes("4. Application")));
    assert.match(await answer.locator(".answer-qualification").innerText(), /not independently legally reviewed or certified as current/i);
    await answer.locator(".answer-citations button").filter({ hasText: "1. Definitions" }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content h2").innerText(), /Definitions/i);
    await scanAccessibility(page, "domestic-violence definition answer");
  });

  await check("protection-order terms question explains court powers without implying automatic relief", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("What can a protection order include?");
    await page.getByRole("button", { name: /^Search/ }).click();
    const answer = page.locator("#results .legal-answer");
    await answer.waitFor();
    assert.match(await answer.locator(".answer-title").innerText(), /what can a protection order include/i);
    const steps = await answer.locator(".answer-step h3").allInnerTexts();
    assert.equal(steps.length, 3);
    assert.ok(steps.some(value => /prohibit domestic violence/i.test(value)));
    assert.ok(steps.some(value => /safety and wellbeing/i.test(value)));
    assert.match(await answer.locator(".answer-step").last().innerText(), /not automatic terms/i);
    const citations = await answer.locator(".answer-citations button").allInnerTexts();
    assert.ok(citations.some(value => value.includes("7. Court")));
    assert.ok(citations.some(value => value.includes("9. Seizure")), "the full production corpus contains section 9 and the answer must expose its supporting provision");
    await answer.locator(".answer-citations button").filter({ hasText: "9. Seizure" }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content h2").innerText(), /Seizure of weapons/i);
    await answer.locator(".answer-citations button").filter({ hasText: "7. Court" }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content h2").innerText(), /Court’s powers/i);
    await scanAccessibility(page, "protection-order terms answer");
  });

  await check("third-party and child protection-order applications explain consent rules", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("Can someone apply for a protection order on my behalf?");
    await page.getByRole("button", { name: /^Search/ }).click();
    const answer = page.locator("#results .legal-answer");
    await answer.waitFor();
    assert.match(await answer.locator(".answer-title").innerText(), /someone apply for a protection order/i);
    const steps = await answer.locator(".answer-step h3").allInnerTexts();
    assert.equal(steps.length, 3);
    assert.ok(steps.some(value => /material interest/i.test(value)));
    assert.ok(steps.some(value => /child may apply/i.test(value)));
    assert.ok(steps.some(value => /clerk has information duties/i.test(value)));
    const answerText = await answer.innerText();
    assert.match(answerText, /written consent/i);
    assert.match(answerText, /best interests/i);
    assert.match(answerText, /without the consent or assistance of a parent/i);
    const citations = await answer.locator(".answer-citations button").allInnerTexts();
    assert.ok(citations.some(value => value.includes("4. Application for protection order")));
    await answer.locator(".answer-citations button").filter({ hasText: "4. Application for protection order" }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content h2").innerText(), /Application for protection order/i);
    await scanAccessibility(page, "third-party protection application answer");
  });

  await check("protection-order variation question explains the court process", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("Can a protection order be changed or set aside?");
    await page.getByRole("button", { name: /^Search/ }).click();
    const answer = page.locator("#results .legal-answer");
    await answer.waitFor();
    assert.match(await answer.locator(".answer-title").innerText(), /changed or set aside/i);
    const steps = await answer.locator(".answer-step h3").allInnerTexts();
    assert.equal(steps.length, 3);
    assert.ok(steps.some(value => /either party may apply/i.test(value)));
    assert.ok(steps.some(value => /statutory grounds/i.test(value)));
    assert.ok(steps.some(value => /notified of the result/i.test(value)));
    const answerText = await answer.innerText();
    assert.match(answerText, /within 10 days/i);
    assert.match(answerText, /changed materially/i);
    assert.match(answerText, /freely and voluntarily/i);
    const citations = await answer.locator(".answer-citations button").allInnerTexts();
    assert.ok(citations.some(value => value.includes("10. Variation or setting aside")));
    await answer.locator(".answer-citations button").filter({ hasText: "10. Variation or setting aside" }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content h2").innerText(), /Variation or setting aside/i);
    await scanAccessibility(page, "protection-order variation answer");

    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("I need to postpone my protection order hearing.");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.waitForTimeout(100);
    assert.equal(await page.locator("#results .legal-answer").count(), 0, "hearing rescheduling must not receive final-order variation guidance");
  });

  await check("court-jurisdiction question explains where an application may be made", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("Which court can I apply to?");
    await page.getByRole("button", { name: /^Search/ }).click();
    const answer = page.locator("#results .legal-answer");
    await answer.waitFor();
    assert.match(await answer.locator(".answer-title").innerText(), /which court can i apply to/i);
    const steps = await answer.locator(".answer-step h3").allInnerTexts();
    assert.equal(steps.length, 2);
    assert.ok(steps.some(value => /jurisdiction through either party/i.test(value)));
    assert.ok(steps.some(value => /no minimum residence period/i.test(value)));
    const answerText = await answer.innerText();
    assert.match(answerText, /permanently or temporarily resides/i);
    assert.match(answerText, /cause of action arose/i);
    assert.match(answerText, /enforceable throughout South Africa/i);
    const citations = await answer.locator(".answer-citations button").allInnerTexts();
    assert.ok(citations.some(value => value.includes("12. Jurisdiction")));
    await answer.locator(".answer-citations button").filter({ hasText: "12. Jurisdiction" }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content h2").innerText(), /Jurisdiction/i);
    await scanAccessibility(page, "court jurisdiction answer");
  });

  await check("protection-order breach question explains police response and criminal consequences", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("What happens if the respondent breaches a protection order?");
    await page.getByRole("button", { name: /^Search/ }).click();
    const answer = page.locator("#results .legal-answer");
    await answer.waitFor();
    assert.match(await answer.locator(".answer-title").innerText(), /protection order is breached/i);
    const steps = await answer.locator(".answer-step h3").allInnerTexts();
    assert.equal(steps.length, 3);
    assert.ok(steps.some(value => /keep the protection order/i.test(value)));
    assert.ok(steps.some(value => /police must assess the risk/i.test(value)));
    assert.ok(steps.some(value => /criminal offence/i.test(value)));
    const answerText = await answer.innerText();
    assert.match(answerText, /reasonable grounds to suspect/i);
    assert.match(answerText, /notice to appear/i);
    assert.match(answerText, /up to five years/i);
    assert.match(answerText, /up to 10 years/i);
    assert.match(answerText, /right to lay a charge/i);
    const citations = await answer.locator(".answer-citations button").allInnerTexts();
    assert.ok(citations.some(value => value.includes("8. Warrant")));
    assert.ok(citations.some(value => value.includes("17. Offences")));
    await answer.locator(".answer-citations button").filter({ hasText: "17. Offences" }).first().click();
    await page.locator("#detail").waitFor({ state: "visible" });
    assert.match(await page.locator("#detail-content h2").innerText(), /Offences/i);
    await scanAccessibility(page, "protection-order breach answer");
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("What happens when a respondent breaches a protection order?");
    await page.getByRole("button", { name: /^Search/ }).click();
    await answer.waitFor();
    assert.match(await answer.locator(".answer-title").innerText(), /protection order is breached/i);
    assert.match(await answer.innerText(), /must immediately arrest/i);
    assert.match(await answer.innerText(), /criminal offence/i);
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("My ex keeps contacting me even though the order says no contact.");
    await page.getByRole("button", { name: /^Search/ }).click();
    await answer.waitFor();
    assert.match(await answer.locator(".answer-title").innerText(), /protection order is breached/i);
    assert.match(await answer.innerText(), /must immediately arrest/i);
    const firstPersonBreachCitations = await answer.locator(".answer-citations button").allInnerTexts();
    assert.ok(firstPersonBreachCitations.some(value => value.includes("8. Warrant")));
    assert.ok(firstPersonBreachCitations.some(value => value.includes("17. Offences")));
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("My ex keeps contacting me even though my bail conditions say no contact.");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.waitForTimeout(100);
    assert.equal(await page.locator("#results .legal-answer").count(), 0, "criminal bail conditions must not receive DVA protection-order breach guidance");
  });

  await check("common stop words are neither retrieval terms nor highlighted", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("what is a protection order");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    const marks = await page.locator("#results .search-highlight").allInnerTexts();
    assert.ok(marks.length > 0);
    assert.ok(marks.every(value => !/^(?:a|an|the|is|what)$/i.test(value)));
    const firstIds = await page.locator("#results .result h3").allInnerTexts();
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("protection order");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.deepEqual(await page.locator("#results .result h3").allInnerTexts(), firstIds);
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("a the an and of");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .no-results").waitFor();
    assert.match(await page.locator("#warnings").innerText(), /only common words/i);
  });

  await check("deterministic search continues offline after initial load", async () => {
    await page.context().setOffline(true);
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("protection order");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
    assert.ok(await page.locator("#results .result").count() > 0);
    await page.context().setOffline(false);
  });

  await check("optional SLM failure leaves deterministic search usable", async () => {
    modelInvocationStarted = true;
    await page.locator(".slm-advanced > summary").click();
    await page.route("https://cdn.jsdelivr.net/**", (route) => route.fulfill({
      status: 200, contentType: "application/javascript",
      body: "throw new Error('simulated local runtime boot failure');",
    }));
    await page.locator("#ask-slm").click();
    await page.locator("#slm-status").filter({ hasText: "Local SLM unavailable" }).waitFor();
    assert.match(await page.locator("#slm-status").innerText(), /Deterministic search remains available/);
    assert.ok(report.model_runtime_requests.some((url) => url.includes("cdn.jsdelivr.net")));
    await page.unroute("https://cdn.jsdelivr.net/**");
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 2A");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .result").first().waitFor();
  });

  await check("no-results recovery", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("zzzxqv-unmatchable-phrase");
    await page.getByRole("button", { name: /^Search/ }).click();
    await page.locator("#results .no-results").waitFor();
    assert.match(await page.locator("#status").innerText(), /No matching unit/);
  });

  await check("historical-date filtering and uncertainty notice", async () => {
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("section 2A");
    await page.locator(".date-filter summary").click();
    await page.locator("#as-of").fill("2020-01-01");
    await page.getByRole("button", { name: /^Search/ }).click();
    const historicalTitles = await page.locator("#results .result h3").allInnerTexts();
    assert.ok(!historicalTitles.some((title) => /section 2A/i.test(title)), "section 2A must be excluded before its known commencement");
    assert.match(await page.locator("#warnings").innerText(), /Historical date is a retrieval constraint/);

    // A historical date must also suppress current-tense curated routes.
    await page.getByLabel("Ask a question, or search by section, topic or phrase").fill("How do I apply for a protection order?");
    await page.getByRole("button", { name: /^Search/ }).click();
    assert.equal(await page.locator("#results .legal-answer").count(), 0,
      "a current structured application answer must not be shown for a historical-date query");
    assert.ok(await page.locator("#results .result").count() > 0,
      "historical query should retain the date-filtered deterministic provision results");
    assert.match(await page.locator("#status").innerText(), /Present-day structured guidance is withheld/);
  });

  await check("mobile responsive layout and keyboard navigation", async () => {
    const mobile = await browser.newPage({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 1, isMobile: true, hasTouch: true });
    mobile.on("console", (message) => { if (message.type() === "error") report.console_errors.push(message.text()); });
    mobile.on("pageerror", (error) => report.page_errors.push(error.message));
    await mobile.goto(origin, { waitUntil: "networkidle" });
    await mobile.locator("#status").filter({ hasText: "Ready." }).waitFor();
    const dimensions = await mobile.evaluate(() => ({
      viewport: document.documentElement.clientWidth,
      document: document.documentElement.scrollWidth,
    }));
    assert.ok(dimensions.document <= dimensions.viewport + 1,
      `mobile horizontal overflow: ${JSON.stringify(dimensions)}`);
    const firstProvision = mobile.locator("#contents-list .contents-item").first();
    await firstProvision.focus();
    await mobile.keyboard.press("Enter");
    await mobile.locator("#detail").waitFor({ state: "visible" });
    await scanAccessibility(mobile, "mobile provision detail");
    await mobile.screenshot({ path: path.join(reportDir, "mobile-provision-detail.png"), fullPage: true });
    await mobile.close();
  });

  assert.deepEqual(report.external_requests, [], "the search and provision UI must not make third-party requests");
  assert.deepEqual(report.console_errors, [], "browser console must be free of errors");
  assert.deepEqual(report.page_errors, [], "browser runtime must be free of uncaught exceptions");
  await (await import("node:fs/promises")).writeFile(path.join(reportDir, "report.json"), JSON.stringify(report, null, 2) + "\n");
  console.log(JSON.stringify({ checks: report.checks.length, timings_ms: report.timings_ms, accessibility_states: report.accessibility.length }));
} catch (error) {
  await (await import("node:fs/promises")).writeFile(path.join(reportDir, "report.json"), JSON.stringify({ ...report, failure: error.message }, null, 2) + "\n");
  throw error;
} finally {
  await browser.close();
  await new Promise((resolve) => server.close(resolve));
}
