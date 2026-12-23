# B1 nested source-unit register — corrected provisional hierarchy extraction

**Generated:** 23 December 2026  
**Source:** `source/domestic-violence-act-116-of-1998.md`, SAFLII comparison transcription updated 3 April 2024.  
**Authority boundary:** structural worklist derived from the comparison transcription; Gazette source authority remains in the A1 registers.  
**Status:** provisional parent/child candidates only. No legal-effect classification or formalisation is inferred from a locator.

## 1. Extraction result

- Current Act components: **35**.
- Section 1 defined-term parent candidates: **52**.
- Labelled source-unit candidates: **589**.
- Compound parenthesised continuations excluded as cross-reference fragments: **4**.
- Unclassified label shapes: **0**.
- Repeated candidate statutory paths after contextual hierarchy rules: **0**.

The extraction reconciles to the earlier snapshot's 589 labelled candidates. Four lines that begin with parenthesised cross-references are excluded because they continue citations rather than create statutory paragraphs: `(1)(b)(i)`, `(3)(a)`, `(7)(c)` and `(a),`. The last was previously counted as a candidate; it is a continuation of “paragraph (a), be produced…”, not a new paragraph.

## 2. Hierarchy rules and contextual exceptions

The parser treats numeric labels (including 1A/2A/2B/4A) as subsection-level; single-letter and letter-plus-capital labels as paragraph-level; Roman numerals as subparagraph-level; and double-letter labels as sub-subparagraph-level. Section 1 is special: each defined term is represented as a parent beneath s 1(1), and its internal lists are children of that term. The outer (i)/(j) paragraphs in the “domestic violence” definition and repeated Roman labels in “harassment” are treated contextually.

Three published numbering structures require explicit nesting:
- In s 6(3)(b), the two further (a)/(b) clauses are nested beneath paragraph (b), not siblings of s 6(3)(a)/(b). The source itself records the duplicated numbering of the second (b).
- In s 11(1)(a), the list of persons permitted to attend is nested beneath the opening paragraph (a); its own list (a)–(h) is not the same level as the later s 11(1)(b).
- In s 17(1), the penalty branches (i) and (ii) follow the offence list (a)–(d) and are children of subsection (1), not children of paragraph (d). Their (aa)/(bb) conviction bands are nested beneath each penalty branch. The source text's indentation and syntax make this a distinct hierarchy; the initial generic stack incorrectly attached (i)/(ii) to (d).

These context-specific rules prevent repeated labels from being collapsed into one candidate locator. The parent path remains provisional pending review against the Gazette and the complete provision.

## 3. Candidate unit ledger

| Snapshot source ID | Component | Line | Label / unit | Candidate statutory locator | Parent candidate | Source excerpt | Status |
|---|---|---:|---|---|---|---|---|
| `DVA:component:preamble` | Preamble | 37 | Preamble | Preamble | Act | — | Component heading |
| `DVA:component:s-1` | s 1 | 99 | s 1 | s 1 | Act | — | Component heading |
| `DVA:s-1:L101:1` | s 1 | 101 | 1 | s 1(1) | s 1 | (1)    In this Act, unless the context indicates otherwise— | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L103:capture` | s 1 | 103 | definition “capture” | s 1(1), definition “capture” | s 1(1) | “capture” means to store documents in the— | Definition parent; candidate locator |
| `DVA:s-1:L105:a` | s 1 | 105 | a | s 1(1), definition “capture”(a) | s 1(1), definition “capture” | (a)    manner; and | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L107:b` | s 1 | 107 | b | s 1(1), definition “capture”(b) | s 1(1), definition “capture” | (b)    format, | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L111:care-giver` | s 1 | 111 | definition “care giver” | s 1(1), definition “care giver” | s 1(1) | “care giver” means any person older than 18 years who, in relation to a child, a person with a disability | Definition parent; candidate locator |
| `DVA:s1-def:L115:child` | s 1 | 115 | definition “child” | s 1(1), definition “child” | s 1(1) | “child” means a person under the age of 18 years; | Definition parent; candidate locator |
| `DVA:s1-def:L117:clerk-of-the-court` | s 1 | 117 | definition “clerk of the court” | s 1(1), definition “clerk of the court” | s 1(1) | “clerk of the court” means a clerk of the court appointed in terms of section 13 of the Magistrates’ | Definition parent; candidate locator |
| `DVA:s1-def:L120:close-relationship` | s 1 | 120 | definition “close relationship” | s 1(1), definition “close relationship” | s 1(1) | “close relationship” means a relationship between the complainant and any other person, which the | Definition parent; candidate locator |
| `DVA:s-1:L123:a` | s 1 | 123 | a | s 1(1), definition “close relationship”(a) | s 1(1), definition “close relationship” | (a)    The degree of trust between the persons; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L125:b` | s 1 | 125 | b | s 1(1), definition “close relationship”(b) | s 1(1), definition “close relationship” | (b)    the level of each person’s dependence on, and commitment to, the other person; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L127:c` | s 1 | 127 | c | s 1(1), definition “close relationship”(c) | s 1(1), definition “close relationship” | (c)    length of time the relationship has existed; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L129:d` | s 1 | 129 | d | s 1(1), definition “close relationship”(d) | s 1(1), definition “close relationship” | (d)    frequency of contact between the persons; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L131:e` | s 1 | 131 | e | s 1(1), definition “close relationship”(e) | s 1(1), definition “close relationship” | (e)    the degree of intimacy between the persons, | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L135:coercive-behaviour` | s 1 | 135 | definition “coercive behaviour” | s 1(1), definition “coercive behaviour” | s 1(1) | “coercive behaviour” means to compel or force a complainant to abstain from doing anything that | Definition parent; candidate locator |
| `DVA:s1-def:L138:communication` | s 1 | 138 | definition “communication” | s 1(1), definition “communication” | s 1(1) | “communication”, referred to in the definition of “harassment”, means anything that is used to impart | Definition parent; candidate locator |
| `DVA:s1-def:L142:complainant` | s 1 | 142 | definition “complainant” | s 1(1), definition “complainant” | s 1(1) | “complainant” means any person who is or has been in a domestic relationship with a respondent and | Definition parent; candidate locator |
| `DVA:s1-def:L146:controlling-behaviour` | s 1 | 146 | definition “controlling behaviour” | s 1(1), definition “controlling behaviour” | s 1(1) | “controlling behaviour” means behaviour towards a complainant that has the effect of making the | Definition parent; candidate locator |
| `DVA:s-1:L149:a` | s 1 | 149 | a | s 1(1), definition “controlling behaviour”(a) | s 1(1), definition “controlling behaviour” | (a)     isolating them from sources of support; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L151:b` | s 1 | 151 | b | s 1(1), definition “controlling behaviour”(b) | s 1(1), definition “controlling behaviour” | (b)    exploiting their resources or capacities for personal gain; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L153:c` | s 1 | 153 | c | s 1(1), definition “controlling behaviour”(c) | s 1(1), definition “controlling behaviour” | (c)    depriving them of the means needed for independence, resistance or escape; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L155:d` | s 1 | 155 | d | s 1(1), definition “controlling behaviour”(d) | s 1(1), definition “controlling behaviour” | (d)    regulating their everyday behaviour; | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L157:court` | s 1 | 157 | definition “court” | s 1(1), definition “court” | s 1(1) | “court” means any magistrate’s court for a district contemplated in the Magistrates’ Courts Act, 1944; | Definition parent; candidate locator |
| `DVA:s1-def:L159:damage-to-property` | s 1 | 159 | definition “damage to property” | s 1(1), definition “damage to property” | s 1(1) | “damage to property” means— | Definition parent; candidate locator |
| `DVA:s-1:L161:a` | s 1 | 161 | a | s 1(1), definition “damage to property”(a) | s 1(1), definition “damage to property” | (a)    the wilful damaging or destruction of property; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L163:b` | s 1 | 163 | b | s 1(1), definition “damage to property”(b) | s 1(1), definition “damage to property” | (b)    threats to damage or destroy property, | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service` | s 1 | 168 | definition “disclose by means of an electronic communications service” | s 1(1), definition “disclose by means of an electronic communications service” | s 1(1) | “disclose by means of an electronic communications service” means to— | Definition parent; candidate locator |
| `DVA:s-1:L170:a` | s 1 | 170 | a | s 1(1), definition “disclose by means of an electronic communications service”(a) | s 1(1), definition “disclose by means of an electronic communications service” | (a)     send an electronic communication to a person who is the intended recipient of the | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L173:b` | s 1 | 173 | b | s 1(1), definition “disclose by means of an electronic communications service”(b) | s 1(1), definition “disclose by means of an electronic communications service” | (b)     store an electronic communication on an electronic communications network, where the | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L176:c` | s 1 | 176 | c | s 1(1), definition “disclose by means of an electronic communications service”(c) | s 1(1), definition “disclose by means of an electronic communications service” | (c)     send or otherwise make available to a person, a link to an electronic communication that | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L180:director-general` | s 1 | 180 | definition “Director-General” | s 1(1), definition “Director-General” | s 1(1) | “Director-General” means the Director-General: Justice and Constitutional Development; | Definition parent; candidate locator |
| `DVA:s1-def:L182:disability` | s 1 | 182 | definition “disability” | s 1(1), definition “disability” | s 1(1) | “disability” means a moderate to severe limitation of a person’s ability to function or perform daily | Definition parent; candidate locator |
| `DVA:s1-def:L186:domestic-relationship` | s 1 | 186 | definition “domestic relationship” | s 1(1), definition “domestic relationship” | s 1(1) | “domestic relationship” means a relationship between a complainant and a respondent in any of the | Definition parent; candidate locator |
| `DVA:s-1:L189:a` | s 1 | 189 | a | s 1(1), definition “domestic relationship”(a) | s 1(1), definition “domestic relationship” | (a)     They are or were married to each other, including marriage according to any law, custom | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L192:b` | s 1 | 192 | b | s 1(1), definition “domestic relationship”(b) | s 1(1), definition “domestic relationship” | (b)     they (whether they are of the same or of the opposite sex) live or lived together in a | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L196:c` | s 1 | 196 | c | s 1(1), definition “domestic relationship”(c) | s 1(1), definition “domestic relationship” | (c)     they are the parents of a child or are persons who have or had parental responsibility for | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L199:d` | s 1 | 199 | d | s 1(1), definition “domestic relationship”(d) | s 1(1), definition “domestic relationship” | (d)     they are family members related by consanguinity, affinity or adoption; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L201:e` | s 1 | 201 | e | s 1(1), definition “domestic relationship”(e) | s 1(1), definition “domestic relationship” | (e)     they are or were in an engagement, dating or customary relationship, including an actual | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L204:f` | s 1 | 204 | f | s 1(1), definition “domestic relationship”(f) | s 1(1), definition “domestic relationship” | (f)     they are persons in a close relationship that share or shared the same residence; | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L206:domestic-violence` | s 1 | 206 | definition “domestic violence” | s 1(1), definition “domestic violence” | s 1(1) | “domestic violence” means— | Definition parent; candidate locator |
| `DVA:s-1:L208:a` | s 1 | 208 | a | s 1(1), definition “domestic violence”(a) | s 1(1), definition “domestic violence” | (a)    physical abuse; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L210:b` | s 1 | 210 | b | s 1(1), definition “domestic violence”(b) | s 1(1), definition “domestic violence” | (b)    sexual abuse; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L212:c` | s 1 | 212 | c | s 1(1), definition “domestic violence”(c) | s 1(1), definition “domestic violence” | (c)    emotional, verbal or psychological abuse; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L214:d` | s 1 | 214 | d | s 1(1), definition “domestic violence”(d) | s 1(1), definition “domestic violence” | (d)    economic abuse; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L216:e` | s 1 | 216 | e | s 1(1), definition “domestic violence”(e) | s 1(1), definition “domestic violence” | (e)    intimidation; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L218:f` | s 1 | 218 | f | s 1(1), definition “domestic violence”(f) | s 1(1), definition “domestic violence” | (f)    harassment; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L220:fA` | s 1 | 220 | fA | s 1(1), definition “domestic violence”(fA) | s 1(1), definition “domestic violence” | (fA)   sexual harassment; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L222:fB` | s 1 | 222 | fB | s 1(1), definition “domestic violence”(fB) | s 1(1), definition “domestic violence” | (fB)   related person abuse; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L224:g` | s 1 | 224 | g | s 1(1), definition “domestic violence”(g) | s 1(1), definition “domestic violence” | (g)    spiritual abuse; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L226:h` | s 1 | 226 | h | s 1(1), definition “domestic violence”(h) | s 1(1), definition “domestic violence” | (h)    damage to property; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L228:hA` | s 1 | 228 | hA | s 1(1), definition “domestic violence”(hA) | s 1(1), definition “domestic violence” | (hA) elder abuse; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L230:hB` | s 1 | 230 | hB | s 1(1), definition “domestic violence”(hB) | s 1(1), definition “domestic violence” | (hB) coercive behaviour; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L232:hC` | s 1 | 232 | hC | s 1(1), definition “domestic violence”(hC) | s 1(1), definition “domestic violence” | (hC) controlling behaviour; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L234:hD` | s 1 | 234 | hD | s 1(1), definition “domestic violence”(hD) | s 1(1), definition “domestic violence” | (hD) to expose a child to domestic violence; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L236:i` | s 1 | 236 | i | s 1(1), definition “domestic violence”(i) | s 1(1), definition “domestic violence” | (i)    entry into the complainant’s— | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L238:i` | s 1 | 238 | i | s 1(1), definition “domestic violence”(i)(i) | s 1(1), definition “domestic violence”(i) | (i)    permanent or temporary residence without their consent, where the parties do not | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L241:ii` | s 1 | 241 | ii | s 1(1), definition “domestic violence”(i)(ii) | s 1(1), definition “domestic violence”(i) | (ii)   workplace or place of study, without their consent, where the parties do not share | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L244:j` | s 1 | 244 | j | s 1(1), definition “domestic violence”(j) | s 1(1), definition “domestic violence” | (j)      any other behaviour of an intimidating, threatening, abusive, degrading, offensive or | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L250:economic-abuse` | s 1 | 250 | definition “economic abuse” | s 1(1), definition “economic abuse” | s 1(1) | “economic abuse” includes— | Definition parent; candidate locator |
| `DVA:s-1:L252:a` | s 1 | 252 | a | s 1(1), definition “economic abuse”(a) | s 1(1), definition “economic abuse” | (a)      the deprivation of economic or financial resources to which a complainant is entitled under | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L257:b` | s 1 | 257 | b | s 1(1), definition “economic abuse”(b) | s 1(1), definition “economic abuse” | (b)      the disposal of household effects or other property in which the complainant has an interest | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L260:c` | s 1 | 260 | c | s 1(1), definition “economic abuse”(c) | s 1(1), definition “economic abuse” | (c)      the use of financial resources of a complainant, without the complainant’s permission; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L262:d` | s 1 | 262 | d | s 1(1), definition “economic abuse”(d) | s 1(1), definition “economic abuse” | (d)      the coercing of the complainant to— | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L264:i` | s 1 | 264 | i | s 1(1), definition “economic abuse”(d)(i) | s 1(1), definition “economic abuse”(d) | (i)    relinquish control over assets or income; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L266:ii` | s 1 | 266 | ii | s 1(1), definition “economic abuse”(d)(ii) | s 1(1), definition “economic abuse”(d) | (ii)   sign a legal document that would enable the complainant’s finances to be managed | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L269:educator` | s 1 | 269 | definition “educator” | s 1(1), definition “educator” | s 1(1) | “educator” means any person, including a person who is appointed to exclusively perform | Definition parent; candidate locator |
| `DVA:s1-def:L278:elder-abuse` | s 1 | 278 | definition “elder abuse” | s 1(1), definition “elder abuse” | s 1(1) | “elder abuse” means abuse of an older person as contemplated in section 30(2) of the Older Persons | Definition parent; candidate locator |
| `DVA:s1-def:L281:electronic-communication` | s 1 | 281 | definition “electronic communication” | s 1(1), definition “electronic communication” | s 1(1) | “electronic communication” means electronic representations of information in any form, and | Definition parent; candidate locator |
| `DVA:s1-def:L286:electronic-communications-identity-number` | s 1 | 286 | definition “electronic communications identity number” | s 1(1), definition “electronic communications identity number” | s 1(1) | “electronic communications identity number” means a technical identification label which | Definition parent; candidate locator |
| `DVA:s1-def:L289:electronic-communications-network` | s 1 | 289 | definition “electronic communications network” | s 1(1), definition “electronic communications network” | s 1(1) | “electronic communications network” means an “electronic communications network” as | Definition parent; candidate locator |
| `DVA:s1-def:L293:electronic-communications-service` | s 1 | 293 | definition “electronic communications service” | s 1(1), definition “electronic communications service” | s 1(1) | “electronic communications service” means any service which consists wholly or mainly of the | Definition parent; candidate locator |
| `DVA:s1-def:L297:electronic-communications-service-provider` | s 1 | 297 | definition “electronic communications service provider” | s 1(1), definition “electronic communications service provider” | s 1(1) | “electronic communications service provider” means an entity or a person who is licensed or | Definition parent; candidate locator |
| `DVA:s1-def:L301:emergency-monetary-relief` | s 1 | 301 | definition “emergency monetary relief” | s 1(1), definition “emergency monetary relief” | s 1(1) | “emergency monetary relief” means— | Definition parent; candidate locator |
| `DVA:s-1:L303:a` | s 1 | 303 | a | s 1(1), definition “emergency monetary relief”(a) | s 1(1), definition “emergency monetary relief” | (a)    compensation for monetary losses suffered by a complainant before or at the time of the | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L306:i` | s 1 | 306 | i | s 1(1), definition “emergency monetary relief”(a)(i) | s 1(1), definition “emergency monetary relief”(a) | (i)     loss of earnings; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L308:ii` | s 1 | 308 | ii | s 1(1), definition “emergency monetary relief”(a)(ii) | s 1(1), definition “emergency monetary relief”(a) | (ii)    medical, optical, dental and related expenses; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L310:iii` | s 1 | 310 | iii | s 1(1), definition “emergency monetary relief”(a)(iii) | s 1(1), definition “emergency monetary relief”(a) | (iii)   relocation and accommodation expenses; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L312:iv` | s 1 | 312 | iv | s 1(1), definition “emergency monetary relief”(a)(iv) | s 1(1), definition “emergency monetary relief”(a) | (iv)    expenses for acquiring household necessities; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L314:v` | s 1 | 314 | v | s 1(1), definition “emergency monetary relief”(a)(v) | s 1(1), definition “emergency monetary relief”(a) | (v)     education expenses; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L316:vi` | s 1 | 316 | vi | s 1(1), definition “emergency monetary relief”(a)(vi) | s 1(1), definition “emergency monetary relief”(a) | (vi)    transportation costs; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L318:vii` | s 1 | 318 | vii | s 1(1), definition “emergency monetary relief”(a)(vii) | s 1(1), definition “emergency monetary relief”(a) | (vii)   expenses in respect of psychosocial services and counselling; and | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L320:b` | s 1 | 320 | b | s 1(1), definition “emergency monetary relief”(b) | s 1(1), definition “emergency monetary relief” | (b)   maintenance of any child, person with a disability or older person in the care of the | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L324:emotional-verbal-or-psychological-abuse` | s 1 | 324 | definition “emotional, verbal or psychological abuse” | s 1(1), definition “emotional, verbal or psychological abuse” | s 1(1) | “emotional, verbal or psychological abuse” means degrading, manipulating, threatening, offensive, | Definition parent; candidate locator |
| `DVA:s-1:L328:a` | s 1 | 328 | a | s 1(1), definition “emotional, verbal or psychological abuse”(a) | s 1(1), definition “emotional, verbal or psychological abuse” | (a)   insults, ridicule or name calling; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L330:b` | s 1 | 330 | b | s 1(1), definition “emotional, verbal or psychological abuse”(b) | s 1(1), definition “emotional, verbal or psychological abuse” | (b)   threats to cause emotional pain; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L332:c` | s 1 | 332 | c | s 1(1), definition “emotional, verbal or psychological abuse”(c) | s 1(1), definition “emotional, verbal or psychological abuse” | (c)   the exhibition of obsessive possessiveness or jealousy, which constitutes a serious | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L335:d` | s 1 | 335 | d | s 1(1), definition “emotional, verbal or psychological abuse”(d) | s 1(1), definition “emotional, verbal or psychological abuse” | (d)   the wilful damaging or destruction of any property in close vicinity of a complainant; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L337:e` | s 1 | 337 | e | s 1(1), definition “emotional, verbal or psychological abuse”(e) | s 1(1), definition “emotional, verbal or psychological abuse” | (e)   to harm or threaten to harm a household pet or other animal, whose welfare affects a | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L340:f` | s 1 | 340 | f | s 1(1), definition “emotional, verbal or psychological abuse”(f) | s 1(1), definition “emotional, verbal or psychological abuse” | (f)   to disclose or threaten to disclose a complainant’s sexual orientation or other private | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L343:g` | s 1 | 343 | g | s 1(1), definition “emotional, verbal or psychological abuse”(g) | s 1(1), definition “emotional, verbal or psychological abuse” | (g)   to threaten the complainant with the death or injury of another person or damage of another | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L346:h` | s 1 | 346 | h | s 1(1), definition “emotional, verbal or psychological abuse”(h) | s 1(1), definition “emotional, verbal or psychological abuse” | (h)   threats to commit suicide or self-harm; | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L348:expose-a-child-to-domestic-violence` | s 1 | 348 | definition “expose a child to domestic violence” | s 1(1), definition “expose a child to domestic violence” | s 1(1) | “expose a child to domestic violence” means to intentionally cause a child to— | Definition parent; candidate locator |
| `DVA:s-1:L350:a` | s 1 | 350 | a | s 1(1), definition “expose a child to domestic violence”(a) | s 1(1), definition “expose a child to domestic violence” | (a)   see or hear domestic violence; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L352:b` | s 1 | 352 | b | s 1(1), definition “expose a child to domestic violence”(b) | s 1(1), definition “expose a child to domestic violence” | (b)   experience the effects of domestic violence; | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L354:functionary` | s 1 | 354 | definition “functionary” | s 1(1), definition “functionary” | s 1(1) | “functionary” means— | Definition parent; candidate locator |
| `DVA:s-1:L356:a` | s 1 | 356 | a | s 1(1), definition “functionary”(a) | s 1(1), definition “functionary” | (a)   a medical practitioner, health care personnel, a social worker, an official in the employ of | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L359:b` | s 1 | 359 | b | s 1(1), definition “functionary”(b) | s 1(1), definition “functionary” | (b)   any other person designated in terms of section 2A(1); | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L361:harassment` | s 1 | 361 | definition “harassment” | s 1(1), definition “harassment” | s 1(1) | “harassment” means— | Definition parent; candidate locator |
| `DVA:s-1:L363:a` | s 1 | 363 | a | s 1(1), definition “harassment”(a) | s 1(1), definition “harassment” | (a)   the unreasonable— | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L365:i` | s 1 | 365 | i | s 1(1), definition “harassment”(a)(i) | s 1(1), definition “harassment”(a) | (i)    following, watching, stalking, pursuing or accosting of the complainant or a related | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L368:ii` | s 1 | 368 | ii | s 1(1), definition “harassment”(a)(ii) | s 1(1), definition “harassment”(a) | (ii)   loitering outside of or near the building or place where the complainant or a related | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L374:b` | s 1 | 374 | b | s 1(1), definition “harassment”(b) | s 1(1), definition “harassment” | (b)   to repeatedly contact the complainant by means of an electronic communications service, | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L377:i` | s 1 | 377 | i | s 1(1), definition “harassment”(b)(i) | s 1(1), definition “harassment”(b) | (i)    a conversation ensues; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L379:ii` | s 1 | 379 | ii | s 1(1), definition “harassment”(b)(ii) | s 1(1), definition “harassment”(b) | (ii)   any information is conveyed to the complainant; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L381:c` | s 1 | 381 | c | s 1(1), definition “harassment”(c) | s 1(1), definition “harassment” | (c)   the repeated sending or delivering of packages, communications or other objects to the | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L385:d` | s 1 | 385 | d | s 1(1), definition “harassment”(d) | s 1(1), definition “harassment” | (d)   the unauthorised access to a complainant’s communication or electronic communication; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L387:e` | s 1 | 387 | e | s 1(1), definition “harassment”(e) | s 1(1), definition “harassment” | (e)   the monitoring or tracking of the complainant’s movements, activities or interpersonal | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L391:f` | s 1 | 391 | f | s 1(1), definition “harassment”(f) | s 1(1), definition “harassment” | (f)   to enter any part of the joint residence that is exclusively used by the complainant or other | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L394:g` | s 1 | 394 | g | s 1(1), definition “harassment”(g) | s 1(1), definition “harassment” | (g)   to unreasonably interfere with any property that is exclusively used by or is in the | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L397:h` | s 1 | 397 | h | s 1(1), definition “harassment”(h) | s 1(1), definition “harassment” | (h)    to disclose an electronic communication to the complainant, or cause the complainant to | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L400:i` | s 1 | 400 | i | s 1(1), definition “harassment”(h)(i) | s 1(1), definition “harassment”(h) | (i)     is abusive, degrading, offensive or humiliating; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L402:ii` | s 1 | 402 | ii | s 1(1), definition “harassment”(h)(ii) | s 1(1), definition “harassment”(h) | (ii)    violates or offends the sexual integrity or dignity of a complainant; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L404:iii` | s 1 | 404 | iii | s 1(1), definition “harassment”(h)(iii) | s 1(1), definition “harassment”(h) | (iii)   inspires the belief in the complainant that they or a related person may be harmed | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L407:i` | s 1 | 407 | i | s 1(1), definition “harassment”(i) | s 1(1), definition “harassment” | (i)    to disclose an electronic communication, or to make a communication available, to another | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L410:i` | s 1 | 410 | i | s 1(1), definition “harassment”(i)(i) | s 1(1), definition “harassment”(i) | (i)     contains information of a private nature; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L412:ii` | s 1 | 412 | ii | s 1(1), definition “harassment”(i)(ii) | s 1(1), definition “harassment”(i) | (ii)    violates or offends the sexual integrity or dignity of a complainant; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L414:iii` | s 1 | 414 | iii | s 1(1), definition “harassment”(i)(iii) | s 1(1), definition “harassment”(i) | (iii)   is abusive, degrading, offensive or humiliating; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L416:iv` | s 1 | 416 | iv | s 1(1), definition “harassment”(i)(iv) | s 1(1), definition “harassment”(i) | (iv)    inspires the belief in the complainant that they or a related person may be harmed | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L419:health-care-personnel` | s 1 | 419 | definition “health care personnel” | s 1(1), definition “health care personnel” | s 1(1) | “health care personnel” means health care personnel as defined in section 1 of the National Health | Definition parent; candidate locator |
| `DVA:s1-def:L423:integrated-electronic-repository` | s 1 | 423 | definition “integrated electronic repository” | s 1(1), definition “integrated electronic repository” | s 1(1) | “integrated electronic repository” means the integrated electronic repository for domestic violence | Definition parent; candidate locator |
| `DVA:s1-def:L426:intimidation` | s 1 | 426 | definition “intimidation” | s 1(1), definition “intimidation” | s 1(1) | “intimidation” means— | Definition parent; candidate locator |
| `DVA:s-1:L428:a` | s 1 | 428 | a | s 1(1), definition “intimidation”(a) | s 1(1), definition “intimidation” | (a)    physical violence, or damage to property belonging, to a complainant or any other person; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L430:b` | s 1 | 430 | b | s 1(1), definition “intimidation”(b) | s 1(1), definition “intimidation” | (b)    threats of physical violence, or damage to property belonging, to a complainant or any | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L433:c` | s 1 | 433 | c | s 1(1), definition “intimidation”(c) | s 1(1), definition “intimidation” | (c)    to deprive the complainant or any other person of their liberty or threatening to do so; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L435:d` | s 1 | 435 | d | s 1(1), definition “intimidation”(d) | s 1(1), definition “intimidation” | (d)      conveying a threat, or causing a complainant to receive a threat, which induces fear of | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L442:medical-practitioner` | s 1 | 442 | definition “medical practitioner” | s 1(1), definition “medical practitioner” | s 1(1) | “medical practitioner” means a person registered as a medical practitioner in terms of the Health | Definition parent; candidate locator |
| `DVA:s1-def:L445:member-of-the-south-african-police-service` | s 1 | 445 | definition “member of the South African Police Service” | s 1(1), definition “member of the South African Police Service” | s 1(1) | “member of the South African Police Service” means any member as defined in section 1 of the | Definition parent; candidate locator |
| `DVA:s1-def:L448:minister` | s 1 | 448 | definition “Minister” | s 1(1), definition “Minister” | s 1(1) | “Minister” means the Cabinet member responsible for the administration of justice; | Definition parent; candidate locator |
| `DVA:s1-def:L450:official-in-the-employ-of-a-public-health-establishment` | s 1 | 450 | definition “official in the employ of a public health establishment” | s 1(1), definition “official in the employ of a public health establishment” | s 1(1) | “official in the employ of a public health establishment” means a person who— | Definition parent; candidate locator |
| `DVA:s-1:L452:a` | s 1 | 452 | a | s 1(1), definition “official in the employ of a public health establishment”(a) | s 1(1), definition “official in the employ of a public health establishment” | (a)      is in the employ of a public health establishment as defined in section 1 of the National | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L455:b` | s 1 | 455 | b | s 1(1), definition “official in the employ of a public health establishment”(b) | s 1(1), definition “official in the employ of a public health establishment” | (b)      belongs to any category or class of persons designated by the Director-General: Health | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L458:peace-officer` | s 1 | 458 | definition “peace officer” | s 1(1), definition “peace officer” | s 1(1) | “peace officer” means a peace officer as defined in section 1 of the Criminal Procedure Act, 1977 (Act No. 51 of 1977); | Definition parent; candidate locator |
| `DVA:s1-def:L460:physical-abuse` | s 1 | 460 | definition “physical abuse” | s 1(1), definition “physical abuse” | s 1(1) | “physical abuse” includes— | Definition parent; candidate locator |
| `DVA:s-1:L462:a` | s 1 | 462 | a | s 1(1), definition “physical abuse”(a) | s 1(1), definition “physical abuse” | (a)            physical violence or threats of physical violence towards a complainant; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L464:b` | s 1 | 464 | b | s 1(1), definition “physical abuse”(b) | s 1(1), definition “physical abuse” | (b)      to deprive the complainant of their liberty or threatening to do so; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L466:c` | s 1 | 466 | c | s 1(1), definition “physical abuse”(c) | s 1(1), definition “physical abuse” | (c)      to administer, attempt to administer or threaten to administer— | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L468:i` | s 1 | 468 | i | s 1(1), definition “physical abuse”(c)(i) | s 1(1), definition “physical abuse”(c) | (i)     any drug as defined in section 1(1) of the Drugs and Drug Trafficking Act, 1992 (Act No. 140 of 1992); | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L470:ii` | s 1 | 470 | ii | s 1(1), definition “physical abuse”(c)(ii) | s 1(1), definition “physical abuse”(c) | (ii)    any Scheduled substance as defined in section 1(1) of the Medicines and Related | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L475:iii` | s 1 | 475 | iii | s 1(1), definition “physical abuse”(c)(iii) | s 1(1), definition “physical abuse”(c) | (iii)   any chemical or other substance that is harmful to the health or wellbeing of the | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L480:d` | s 1 | 480 | d | s 1(1), definition “physical abuse”(d) | s 1(1), definition “physical abuse” | (d)    withholding or threatening to withhold a complainant’s medication; | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L482:prescribed` | s 1 | 482 | definition “prescribed” | s 1(1), definition “prescribed” | s 1(1) | “prescribed” means prescribed in terms of a regulation made under section 19; | Definition parent; candidate locator |
| `DVA:s1-def:L484:protection-order` | s 1 | 484 | definition “protection order” | s 1(1), definition “protection order” | s 1(1) | “protection order” means an order issued in terms of section 5 or 6 but, in section 6, excludes an | Definition parent; candidate locator |
| `DVA:s1-def:L487:related-person` | s 1 | 487 | definition “related person” | s 1(1), definition “related person” | s 1(1) | “related person” means any member of the family or household of a complainant, or a person in a | Definition parent; candidate locator |
| `DVA:s1-def:L490:related-person-abuse` | s 1 | 490 | definition “related person abuse” | s 1(1), definition “related person abuse” | s 1(1) | “related person abuse” means to— | Definition parent; candidate locator |
| `DVA:s-1:L492:a` | s 1 | 492 | a | s 1(1), definition “related person abuse”(a) | s 1(1), definition “related person abuse” | (a)    threaten the complainant with causing of physical violence to, or the damage of property | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L495:b` | s 1 | 495 | b | s 1(1), definition “related person abuse”(b) | s 1(1), definition “related person abuse” | (b)    threaten a related person with physical violence or causing damage to the property of, | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L498:c` | s 1 | 498 | c | s 1(1), definition “related person abuse”(c) | s 1(1), definition “related person abuse” | (c)    threaten a related person with causing of physical violence to, or the damage of property | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L501:d` | s 1 | 501 | d | s 1(1), definition “related person abuse”(d) | s 1(1), definition “related person abuse” | (d)    commit an act of physical violence against or cause damage to property of a related | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L506:residence` | s 1 | 506 | definition “residence” | s 1(1), definition “residence” | s 1(1) | “residence” means any part of any structure, including a building, house, room, shed, hut, tent, mobile | Definition parent; candidate locator |
| `DVA:s1-def:L509:respondent` | s 1 | 509 | definition “respondent” | s 1(1), definition “respondent” | s 1(1) | “respondent” means any person who is or has been in a domestic relationship with a complainant and | Definition parent; candidate locator |
| `DVA:s-1:L512:a` | s 1 | 512 | a | s 1(1), definition “respondent”(a) | s 1(1), definition “respondent” | (a)      has committed or allegedly committed; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L514:b` | s 1 | 514 | b | s 1(1), definition “respondent”(b) | s 1(1), definition “respondent” | (b)      has used or allegedly used a third party actor to commit or allegedly to commit, | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L518:sexual-abuse` | s 1 | 518 | definition “sexual abuse” | s 1(1), definition “sexual abuse” | s 1(1) | “sexual abuse” means any conduct that abuses, humiliates, degrades or otherwise violates the sexual | Definition parent; candidate locator |
| `DVA:s1-def:L522:sexual-harassment` | s 1 | 522 | definition “sexual harassment” | s 1(1), definition “sexual harassment” | s 1(1) | “sexual harassment” means any— | Definition parent; candidate locator |
| `DVA:s-1:L524:a` | s 1 | 524 | a | s 1(1), definition “sexual harassment”(a) | s 1(1), definition “sexual harassment” | (a)      unwelcome sexual attention from a respondent who knows or ought reasonably to know | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L527:b` | s 1 | 527 | b | s 1(1), definition “sexual harassment”(b) | s 1(1), definition “sexual harassment” | (b)      unwelcome explicit or implicit behaviour, suggestions, gestures, remarks made, | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L531:i` | s 1 | 531 | i | s 1(1), definition “sexual harassment”(b)(i) | s 1(1), definition “sexual harassment”(b) | (i)    of a sexual nature; or | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L533:ii` | s 1 | 533 | ii | s 1(1), definition “sexual harassment”(b)(ii) | s 1(1), definition “sexual harassment”(b) | (ii)   regarding the complainant’s or related person’s sexual orientation, gender or gender | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L539:c` | s 1 | 539 | c | s 1(1), definition “sexual harassment”(c) | s 1(1), definition “sexual harassment” | (c)      implied or expressed promise of reward made to the complainant if they comply with a | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L542:d` | s 1 | 542 | d | s 1(1), definition “sexual harassment”(d) | s 1(1), definition “sexual harassment” | (d)      implied or expressed threat of reprisal made to, or actual reprisal against, the complainant | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L545:sheriff` | s 1 | 545 | definition “sheriff” | s 1(1), definition “sheriff” | s 1(1) | “sheriff” means a sheriff appointed in terms of section 2(1) of the Sheriffs Act, 1986 (Act No. 90 of 1986), | Definition parent; candidate locator |
| `DVA:s1-def:L548:social-worker` | s 1 | 548 | definition “social worker” | s 1(1), definition “social worker” | s 1(1) | “social worker” means a person registered as a social worker in terms of section 17 of the Social | Definition parent; candidate locator |
| `DVA:s1-def:L551:spiritual-abuse` | s 1 | 551 | definition “spiritual abuse” | s 1(1), definition “spiritual abuse” | s 1(1) | “spiritual abuse” means— | Definition parent; candidate locator |
| `DVA:s-1:L553:a` | s 1 | 553 | a | s 1(1), definition “spiritual abuse”(a) | s 1(1), definition “spiritual abuse” | (a)    advocating hatred against the complainant because of their religious or spiritual beliefs, | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L556:b` | s 1 | 556 | b | s 1(1), definition “spiritual abuse”(b) | s 1(1), definition “spiritual abuse” | (b)     preventing the complainant from exercising their constitutional right to freedom of | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L560:c` | s 1 | 560 | c | s 1(1), definition “spiritual abuse”(c) | s 1(1), definition “spiritual abuse” | (c)    manipulating the complainant’s religious or spiritual convictions and beliefs to justify or | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L563:third-party-actor` | s 1 | 563 | definition “third party actor” | s 1(1), definition “third party actor” | s 1(1) | “third party actor” means any person— | Definition parent; candidate locator |
| `DVA:s-1:L565:a` | s 1 | 565 | a | s 1(1), definition “third party actor”(a) | s 1(1), definition “third party actor” | (a)    who is not or has not been in a domestic relationship with a complainant; | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L567:b` | s 1 | 567 | b | s 1(1), definition “third party actor”(b) | s 1(1), definition “third party actor” | (b)    who conspired with, was procured by, or used by, the respondent to commit an act of | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L570:c` | s 1 | 570 | c | s 1(1), definition “third party actor”(c) | s 1(1), definition “third party actor” | (c)    who— | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L572:i` | s 1 | 572 | i | s 1(1), definition “third party actor”(c)(i) | s 1(1), definition “third party actor”(c) | (i)    committed or allegedly committed an act of domestic violence against the | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L575:ii` | s 1 | 575 | ii | s 1(1), definition “third party actor”(c)(ii) | s 1(1), definition “third party actor”(c) | (ii)   aided or allegedly aided the respondent in the commission of an act of domestic | Provisional parent candidate; verify against primary source |
| `DVA:s1-def:L578:this-act` | s 1 | 578 | definition “this Act” | s 1(1), definition “this Act” | s 1(1) | “this Act” includes the regulations; and | Definition parent; candidate locator |
| `DVA:s1-def:L580:weapon` | s 1 | 580 | definition “weapon” | s 1(1), definition “weapon” | s 1(1) | “weapon” means— | Definition parent; candidate locator |
| `DVA:s-1:L582:a` | s 1 | 582 | a | s 1(1), definition “weapon”(a) | s 1(1), definition “weapon” | (a)    any airgun, ammunition, imitation firearm, muzzle loading firearm, firearm or handgun as | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L585:b` | s 1 | 585 | b | s 1(1), definition “weapon”(b) | s 1(1), definition “weapon” | (b)   any object, other than that which is referred to in paragraph (a), which is likely to inflict | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L588:2` | s 1 | 588 | 2 | s 1(2) | s 1 | (2) | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L589:a` | s 1 | 589 | a | s 1(2)(a) | s 1(2) | (a)   This Act does not prevent a complainant from applying for relief in terms of the Protection | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L594:b` | s 1 | 594 | b | s 1(2)(b) | s 1(2) | (b)   A complainant may simultaneously with an application for a protection order in terms of | Provisional parent candidate; verify against primary source |
| `DVA:s-1:L597:c` | s 1 | 597 | c | s 1(2)(c) | s 1(2) | (c)   A respondent who uses a third party actor to commit an act of domestic violence against | Provisional parent candidate; verify against primary source |
| `DVA:component:s-2` | s 2 | 602 | s 2 | s 2 | Act | — | Component heading |
| `DVA:s-2:L607:a` | s 2 | 607 | a | s 2(a) | s 2 | (a)   render such assistance to the complainant as may be required in the circumstances, | Provisional parent candidate; verify against primary source |
| `DVA:s-2:L611:b` | s 2 | 611 | b | s 2(b) | s 2 | (b)   if it is reasonably possible to do so, hand a notice containing information as prescribed to | Provisional parent candidate; verify against primary source |
| `DVA:s-2:L614:c` | s 2 | 614 | c | s 2(c) | s 2 | (c)   if it is reasonably possible to do so, explain to the complainant the content of such notice | Provisional parent candidate; verify against primary source |
| `DVA:component:s-2a` | s 2A | 619 | s 2A | s 2A | Act | — | Component heading |
| `DVA:s-2a:L621:1` | s 2A | 621 | 1 | s 2A(1) | s 2A | (1)   The Minister may, by notice in the Gazette, designate any other person— | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L623:a` | s 2A | 623 | a | s 2A(1)(a) | s 2A(1) | (a)   belonging to a class or category of persons; or | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L625:b` | s 2A | 625 | b | s 2A(1)(b) | s 2A(1) | (b)   who is in the employ of any class or category of entities, as a functionary. | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L627:2` | s 2A | 627 | 2 | s 2A(2) | s 2A | (2)     A functionary, who in the course of the performance of their duties or the exercise of their | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L632:a` | s 2A | 632 | a | s 2A(2)(a) | s 2A(2) | (a)   must without delay— | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L634:i` | s 2A | 634 | i | s 2A(2)(a)(i) | s 2A(2)(a) | (i)       complete a report in the prescribed form setting out the reasons for such belief or | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L637:ii` | s 2A | 637 | ii | s 2A(2)(a)(ii) | s 2A(2)(a) | (ii)      in the prescribed manner submit the report to— | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L639:aa` | s 2A | 639 | aa | s 2A(2)(a)(ii)(aa) | s 2A(2)(a)(ii) | (aa)   a social worker; or | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L641:bb` | s 2A | 641 | bb | s 2A(2)(a)(ii)(bb) | s 2A(2)(a)(ii) | (bb)   a member of the South African Police Service; | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L643:b` | s 2A | 643 | b | s 2A(2)(b) | s 2A(2) | (b)   must conduct a risk assessment as contemplated in section 18B; and | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L645:c` | s 2A | 645 | c | s 2A(2)(c) | s 2A(2) | (c)   may, after the evaluation of the risk assessment referred to in paragraph (b), provide or | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L648:3` | s 2A | 648 | 3 | s 2A(3) | s 2A | (3)   A functionary referred to in subsection (2)— | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L650:a` | s 2A | 650 | a | s 2A(3)(a) | s 2A(3) | (a)   who makes the report, referred to in subsection (2)(a), in good faith, is not liable to civil, | Provisional parent candidate; verify against primary source |
| `DVA:s-2a:L654:b` | s 2A | 654 | b | s 2A(3)(b) | s 2A(3) | (b)   is entitled to have their identity kept confidential, unless the interests of justice require | Provisional parent candidate; verify against primary source |
| `DVA:component:s-2b` | s 2B | 658 | s 2B | s 2B | Act | — | Component heading |
| `DVA:s-2b:L660:1` | s 2B | 660 | 1 | s 2B(1) | s 2B | (1)   In circumstances, other than those contemplated in section 2A(2), an adult person who knows, | Provisional parent candidate; verify against primary source |
| `DVA:s-2b:L667:2` | s 2B | 667 | 2 | s 2B(2) | s 2B | (2)   The report referred to in subsection (1) must— | Provisional parent candidate; verify against primary source |
| `DVA:s-2b:L669:a` | s 2B | 669 | a | s 2B(2)(a) | s 2B(2) | (a)   be made in the prescribed form; | Provisional parent candidate; verify against primary source |
| `DVA:s-2b:L671:b` | s 2B | 671 | b | s 2B(2)(b) | s 2B(2) | (b)   set out the reasons for such knowledge, belief or suspicion; and | Provisional parent candidate; verify against primary source |
| `DVA:s-2b:L673:c` | s 2B | 673 | c | s 2B(2)(c) | s 2B(2) | (c)   in the prescribed manner be submitted to a social worker or a member of the South African | Provisional parent candidate; verify against primary source |
| `DVA:s-2b:L676:3` | s 2B | 676 | 3 | s 2B(3) | s 2B | (3)   A person referred to in subsection (1)— | Provisional parent candidate; verify against primary source |
| `DVA:s-2b:L678:a` | s 2B | 678 | a | s 2B(3)(a) | s 2B(3) | (a)   who makes the report in good faith, is not liable to civil, criminal or disciplinary action on | Provisional parent candidate; verify against primary source |
| `DVA:s-2b:L682:b` | s 2B | 682 | b | s 2B(3)(b) | s 2B(3) | (b)   is entitled to have their identity kept confidential, unless the interests of justice require | Provisional parent candidate; verify against primary source |
| `DVA:s-2b:L685:4` | s 2B | 685 | 4 | s 2B(4) | s 2B | (4)   A person who fails to comply with subsection (1), is guilty of an offence. | Provisional parent candidate; verify against primary source |
| `DVA:component:s-3` | s 3 | 688 | s 3 | s 3 | Act | — | Component heading |
| `DVA:s-3:L690:1` | s 3 | 690 | 1 | s 3(1) | s 3 | (1)   A peace officer who attends the scene of an incident of domestic violence, may without a warrant, | Provisional parent candidate; verify against primary source |
| `DVA:s-3:L694:2` | s 3 | 694 | 2 | s 3(2) | s 3 | (2)   A peace officer must, without a warrant, arrest any respondent at the scene of an incident of | Provisional parent candidate; verify against primary source |
| `DVA:s-3:L699:3` | s 3 | 699 | 3 | s 3(3) | s 3 | (3)   A peace officer contemplated in subsection (1) or (2), who is not a member of the South African | Provisional parent candidate; verify against primary source |
| `DVA:s-3:L702:a` | s 3 | 702 | a | s 3(3)(a) | s 3(3) | (a)   where necessary, make arrangements for the complainant to obtain medical attention; | Provisional parent candidate; verify against primary source |
| `DVA:s-3:L704:b` | s 3 | 704 | b | s 3(3)(b) | s 3(3) | (b)   where a protection order has not been issued against the respondent, or where there is no | Provisional parent candidate; verify against primary source |
| `DVA:s-3:L707:i` | s 3 | 707 | i | s 3(3)(b)(i) | s 3(3)(b) | (i)        provide the complainant with a prescribed list containing the names and contact | Provisional parent candidate; verify against primary source |
| `DVA:s-3:L710:ii` | s 3 | 710 | ii | s 3(3)(b)(ii) | s 3(3)(b) | (ii)       if it is reasonably possible to do so, hand a notice containing information as | Provisional parent candidate; verify against primary source |
| `DVA:s-3:L713:iii` | s 3 | 713 | iii | s 3(3)(b)(iii) | s 3(3)(b) | (iii)      if it is reasonably possible to do so, explain to the complainant the content of such | Provisional parent candidate; verify against primary source |
| `DVA:s-3:L717:c` | s 3 | 717 | c | s 3(3)(c) | s 3(3) | (c)   provide such further | Provisional parent candidate; verify against primary source |
| `DVA:component:s-3a` | s 3A | 721 | s 3A | s 3A | Act | — | Component heading |
| `DVA:s-3a:L723:1` | s 3A | 723 | 1 | s 3A(1) | s 3A | (1)   If a member of the South African Police Service— | Provisional parent candidate; verify against primary source |
| `DVA:s-3a:L725:a` | s 3A | 725 | a | s 3A(1)(a) | s 3A(1) | (a)   receives a report that an offence containing an element of physical violence has allegedly | Provisional parent candidate; verify against primary source |
| `DVA:s-3a:L728:b` | s 3A | 728 | b | s 3A(1)(b) | s 3A(1) | (b)   reasonably suspects that a person who may furnish information regarding that alleged | Provisional parent candidate; verify against primary source |
| `DVA:s-3a:L733:2` | s 3A | 733 | 2 | s 3A(2) | s 3A | (2)   Any member referred to in subsection (1)— | Provisional parent candidate; verify against primary source |
| `DVA:s-3a:L735:a` | s 3A | 735 | a | s 3A(2)(a) | s 3A(2) | (a)   must audibly demand admission to the residence and notify of the purpose for which the | Provisional parent candidate; verify against primary source |
| `DVA:s-3a:L738:b` | s 3A | 738 | b | s 3A(2)(b) | s 3A(2) | (b)   may, if an occupier of the residence does not provide admission to the residence, use such | Provisional parent candidate; verify against primary source |
| `DVA:component:s-4` | s 4 | 743 | s 4 | s 4 | Act | — | Component heading |
| `DVA:s-4:L745:1` | s 4 | 745 | 1 | s 4(1) | s 4 | (1) | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L746:a` | s 4 | 746 | a | s 4(1)(a) | s 4(1) | (a)   Any complainant may, on an ex parte basis, in the prescribed form and manner, apply to | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L749:b` | s 4 | 749 | b | s 4(1)(b) | s 4(1) | (b) | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L750:i` | s 4 | 750 | i | s 4(1)(b)(i) | s 4(1)(b) | (i)    Subject to subparagraph (ii), the application referred to in paragraph (a) must be | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L753:aa` | s 4 | 753 | aa | s 4(1)(b)(i)(aa) | s 4(1)(b)(i) | (aa)   with the clerk of the court; or | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L755:bb` | s 4 | 755 | bb | s 4(1)(b)(i)(bb) | s 4(1)(b)(i) | (bb)   electronically, by submitting the application to an electronic address, | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L759:ii` | s 4 | 759 | ii | s 4(1)(b)(ii) | s 4(1)(b) | (ii)   In the case of an urgent application outside ordinary court hours or on a day which | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L763:2` | s 4 | 763 | 2 | s 4(2) | s 4 | (2)   If the complainant or a person referred to in subsection (3) is not represented by a legal | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L767:a` | s 4 | 767 | a | s 4(2)(a) | s 4(2) | (a)   the relief available in terms of this Act; and | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L769:b` | s 4 | 769 | b | s 4(2)(b) | s 4(2) | (b)    the right to also lodge a criminal complaint against the respondent, if a criminal offence | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L772:3` | s 4 | 772 | 3 | s 4(3) | s 4 | (3) | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L773:a` | s 4 | 773 | a | s 4(3)(a) | s 4(3) | (a)   Notwithstanding the provisions of any other law, the application for a protection order may, | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L777:b` | s 4 | 777 | b | s 4(3)(b) | s 4(3) | (b)   An application referred to in paragraph (a) must be brought with the written consent of the | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L780:i` | s 4 | 780 | i | s 4(3)(b)(i) | s 4(3)(b) | (i)    a child and the court considers the application to be in the best interests of that child; | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L783:ii` | s 4 | 783 | ii | s 4(3)(b)(ii) | s 4(3)(b) | (ii)      a person who, in the opinion of the court, is unable to provide the required consent. | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L785:4` | s 4 | 785 | 4 | s 4(4) | s 4 | (4)   Notwithstanding the provisions of any other law, any child, or any person on behalf of a child, | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L789:5` | s 4 | 789 | 5 | s 4(5) | s 4 | (5)   The application referred to in subsection (1) may be considered by the court, outside ordinary | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L794:6` | s 4 | 794 | 6 | s 4(6) | s 4 | (6)   Supporting affidavits by persons who have knowledge of the matter concerned may accompany | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L797:7` | s 4 | 797 | 7 | s 4(7) | s 4 | (7) | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L798:a` | s 4 | 798 | a | s 4(7)(a) | s 4(7) | (a)   The clerk of the court must capture all applications referred to in subsection (1)(b), any | Provisional parent candidate; verify against primary source |
| `DVA:s-4:L802:b` | s 4 | 802 | b | s 4(7)(b) | s 4(7) | (b)   The clerk of the court must immediately submit an application referred to in subsection | Provisional parent candidate; verify against primary source |
| `DVA:component:s-4a` | s 4A | 806 | s 4A | s 4A | Act | — | Component heading |
| `DVA:s-4a:L808:1` | s 4A | 808 | 1 | s 4A(1) | s 4A | (1)   A complainant, who shares a joint residence with the respondent, may— | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L810:a` | s 4A | 810 | a | s 4A(1)(a) | s 4A(1) | (a)   simultaneously with the application for a protection order in terms of section 4(1), or where | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L814:b` | s 4A | 814 | b | s 4A(1)(b) | s 4A(1) | (b)   where an interim protection order contemplated in section 5(2), or a final protection order | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L818:2` | s 4A | 818 | 2 | s 4A(2) | s 4A | (2)   The application referred to in subsection (1) must be lodged— | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L820:a` | s 4A | 820 | a | s 4A(2)(a) | s 4A(2) | (a)   with the clerk of the court; or | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L822:b` | s 4A | 822 | b | s 4A(2)(b) | s 4A(2) | (b)   electronically, by submitting the application to an electronic address, of the court having | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L825:3` | s 4A | 825 | 3 | s 4A(3) | s 4A | (3)   Supporting affidavits by persons who have knowledge of the matter concerned may accompany | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L828:4` | s 4A | 828 | 4 | s 4A(4) | s 4A | (4)   The clerk of the court must as soon as is reasonably possible submit an application referred to | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L831:5` | s 4A | 831 | 5 | s 4A(5) | s 4A | (5)   The court must as soon as is reasonably possible consider an application submitted to it in terms | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L836:6` | s 4A | 836 | 6 | s 4A(6) | s 4A | (6)   If the court is satisfied from information on oath or affirmation as set out in the application and | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L839:a` | s 4A | 839 | a | s 4A(6)(a) | s 4A(6) | (a)   there are reasonable grounds for believing that the complainant and the respondent share | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L842:b` | s 4A | 842 | b | s 4A(6)(b) | s 4A(6) | (b)   there are reasonable grounds to suspect that the respondent poses a threat to the | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L846:7` | s 4A | 846 | 7 | s 4A(7) | s 4A | (7)   A court may in terms of a domestic violence safety monitoring notice, order the station | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L851:a` | s 4A | 851 | a | s 4A(7)(a) | s 4A(7) | (a)   To contact the complainant at regular intervals by means of an electronic service at an | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L855:b` | s 4A | 855 | b | s 4A(7)(b) | s 4A(7) | (b)   at regular intervals, to visit the joint residence and to see and to communicate in private | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L858:c` | s 4A | 858 | c | s 4A(7)(c) | s 4A(7) | (c)   where a member is prevented from seeing the complainant, to— | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L860:i` | s 4A | 860 | i | s 4A(7)(c)(i) | s 4A(7)(c) | (i)    enter the joint residence to see and to communicate in private with the complainant; | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L863:ii` | s 4A | 863 | ii | s 4A(7)(c)(ii) | s 4A(7)(c) | (ii)       overcome resistance against such entry by using as much force as is reasonably | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L867:8` | s 4A | 867 | 8 | s 4A(8) | s 4A | (8)    The notice must be served on the station commander and the respondent, in the prescribed | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L871:9` | s 4A | 871 | 9 | s 4A(9) | s 4A | (9)    The clerk of the court must— | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L873:a` | s 4A | 873 | a | s 4A(9)(a) | s 4A(9) | (a)   in the prescribed form and manner— | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L875:i` | s 4A | 875 | i | s 4A(9)(a)(i) | s 4A(9)(a) | (i)        notify the complainant of the outcome of an application; | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L877:ii` | s 4A | 877 | ii | s 4A(9)(a)(ii) | s 4A(9)(a) | (ii)       where the court has issued a domestic violence safety monitoring notice, upon | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L881:iii` | s 4A | 881 | iii | s 4A(9)(a)(iii) | s 4A(9)(a) | (iii)      forward a certified copy of the notice to the complainant; and | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L883:b` | s 4A | 883 | b | s 4A(9)(b) | s 4A(9) | (b)   capture the application referred to in subsection (2), the domestic violence safety | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L889:10` | s 4A | 889 | 10 | s 4A(10) | s 4A | (10)   For purposes of subsection (7)(b) and (c), a member must execute the notice in the prescribed | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L892:11` | s 4A | 892 | 11 | s 4A(11) | s 4A | (11)   At the expiry of the period for which the notice was issued, a report containing the prescribed | Provisional parent candidate; verify against primary source |
| `DVA:s-4a:L896:12` | s 4A | 896 | 12 | s 4A(12) | s 4A | (12)   The National Commissioner of the South African Police Service in consultation with the Director- | Provisional parent candidate; verify against primary source |
| `DVA:component:s-5` | s 5 | 901 | s 5 | s 5 | Act | — | Component heading |
| `DVA:s-5:L903:1` | s 5 | 903 | 1 | s 5(1) | s 5 | (1)   The court must as soon as is reasonably possible consider an application submitted to it in terms | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L908:1A` | s 5 | 908 | 1A | s 5(1A) | s 5 | (1A) Where circumstances permit, a court that considers an application referred to in subsection (1), | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L911:a` | s 5 | 911 | a | s 5(1A)(a) | s 5(1A) | (a)    by a Family Advocate contemplated in the Mediation in Certain Divorce Matters Act, 1987 | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L916:b` | s 5 | 916 | b | s 5(1A)(b) | s 5(1A) | (b)    by a designated social worker as contemplated in section 47 of the Children's Act, 2005 | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L921:2` | s 5 | 921 | 2 | s 5(2) | s 5 | (2)   If the court is satisfied that— | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L923:a` | s 5 | 923 | a | s 5(2)(a) | s 5(2) | (a)    there is prima facie evidence that the— | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L925:i` | s 5 | 925 | i | s 5(2)(a)(i) | s 5(2)(a) | (i)    respondent is committing, or has committed an act of domestic violence; | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L927:ii` | s 5 | 927 | ii | s 5(2)(a)(ii) | s 5(2)(a) | (ii)   complainant is suffering or may suffer harm as a result of such domestic violence; | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L930:b` | s 5 | 930 | b | s 5(2)(b) | s 5(2) | (b)    the issuing of a protection order is immediately necessary to protect the complainant | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L937:3` | s 5 | 937 | 3 | s 5(3) | s 5 | (3) | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L938:a` | s 5 | 938 | a | s 5(3)(a) | s 5(3) | (a)   Upon the issuing of an interim protection order, the court must direct that— | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L940:i` | s 5 | 940 | i | s 5(3)(a)(i) | s 5(3)(a) | (i)     certified copies of the application referred to in section 4(1)(b), and any supporting | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L943:ii` | s 5 | 943 | ii | s 5(3)(a)(ii) | s 5(3)(a) | (ii)    the record of any evidence noted in terms of subsection (1); and | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L945:iii` | s 5 | 945 | iii | s 5(3)(a)(iii) | s 5(3)(a) | (iii)   the original interim protection order issued in terms of subsection (2), | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L950:b` | s 5 | 950 | b | s 5(3)(b) | s 5(3) | (b)   An interim protection order must call on the respondent to show cause on the return date | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L953:c` | s 5 | 953 | c | s 5(3)(c) | s 5(3) | (c)   The clerk of the court must immediately, upon the issuing of an interim protection order— | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L955:i` | s 5 | 955 | i | s 5(3)(c)(i) | s 5(3)(c) | (i)     in the prescribed form and manner notify the complainant thereof; and | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L957:ii` | s 5 | 957 | ii | s 5(3)(c)(ii) | s 5(3)(c) | (ii)    capture a copy of the interim protection order on the integrated electronic repository. | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L959:4` | s 5 | 959 | 4 | s 5(4) | s 5 | (4) | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L960:a` | s 5 | 960 | a | s 5(4)(a) | s 5(4) | (a)   If the court does not issue an interim protection order in terms of subsection (2), the court | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L966:b` | s 5 | 966 | b | s 5(4)(b) | s 5(4) | (b)   The clerk of the court must in the prescribed form and manner, notify the complainant that | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L969:c` | s 5 | 969 | c | s 5(4)(c) | s 5(4) | (c)   Upon service or upon receipt of a return of service of the documents referred to in | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L973:5` | s 5 | 973 | 5 | s 5(5) | s 5 | (5) | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L974:a` | s 5 | 974 | a | s 5(5)(a) | s 5(5) | (a)   The return dates referred to in subsections (3)(b) and (4)(a) may not be less than 10 days | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L980:b` | s 5 | 980 | b | s 5(5)(b) | s 5(5) | (b)   The clerk of the court must capture the written notice in the integrated electronic repository. | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L982:6` | s 5 | 982 | 6 | s 5(6) | s 5 | (6)   An interim protection order is of force and effect from the time that the existence and content of | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L985:7` | s 5 | 985 | 7 | s 5(7) | s 5 | (7)   Upon service or upon receipt of a return of service of the documents referred to in subsection | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L988:a` | s 5 | 988 | a | s 5(7)(a) | s 5(7) | (a)    capture the return of service in the integrated electronic repository; | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L990:b` | s 5 | 990 | b | s 5(7)(b) | s 5(7) | (b)   in the prescribed form and manner notify the complainant thereof; and | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L992:c` | s 5 | 992 | c | s 5(7)(c) | s 5(7) | (c)   cause— | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L994:i` | s 5 | 994 | i | s 5(7)(c)(i) | s 5(7)(c) | (i)    a certified copy of the interim protection order; and | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L996:ii` | s 5 | 996 | ii | s 5(7)(c)(ii) | s 5(7)(c) | (ii)   the original warrant of arrest contemplated in section 8(1)(a), | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L1000:8` | s 5 | 1000 | 8 | s 5(8) | s 5 | (8)   Upon service or upon receipt of a return of service of the documents referred to in subsection | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L1003:a` | s 5 | 1003 | a | s 5(8)(a) | s 5(8) | (a)   capture the return of service in the integrated electronic repository; and | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L1005:b` | s 5 | 1005 | b | s 5(8)(b) | s 5(8) | (b)   in the prescribed manner, forward certified copies of the interim protection order and of the | Provisional parent candidate; verify against primary source |
| `DVA:s-5:L1009:9` | s 5 | 1009 | 9 | s 5(9) | s 5 | (9)   An interim protection order issued in terms of this section remains in force until it is set aside by | Provisional parent candidate; verify against primary source |
| `DVA:component:s-5a` | s 5A | 1014 | s 5A | s 5A | Act | — | Component heading |
| `DVA:s-5a:L1016:1` | s 5A | 1016 | 1 | s 5A(1) | s 5A | (1)   The court may, in the prescribed manner and at any stage of proceedings under this Act, cause | Provisional parent candidate; verify against primary source |
| `DVA:s-5a:L1021:2` | s 5A | 1021 | 2 | s 5A(2) | s 5A | (2) | Provisional parent candidate; verify against primary source |
| `DVA:s-5a:L1022:a` | s 5A | 1022 | a | s 5A(2)(a) | s 5A(2) | (a)   A person who is subpoenaed as provided for in subsection (1) must attend the proceedings | Provisional parent candidate; verify against primary source |
| `DVA:s-5a:L1025:b` | s 5A | 1025 | b | s 5A(2)(b) | s 5A(2) | (b)   A person who— | Provisional parent candidate; verify against primary source |
| `DVA:s-5a:L1027:i` | s 5A | 1027 | i | s 5A(2)(b)(i) | s 5A(2)(b) | (i)       is in attendance at any proceedings under this Act, though not subpoenaed as a | Provisional parent candidate; verify against primary source |
| `DVA:s-5a:L1030:ii` | s 5A | 1030 | ii | s 5A(2)(b)(ii) | s 5A(2)(b) | (ii)      is warned by the court to remain in attendance at the proceedings, must remain in | Provisional parent candidate; verify against primary source |
| `DVA:s-5a:L1033:3` | s 5A | 1033 | 3 | s 5A(3) | s 5A | (3)   Any person who is subpoenaed in terms of subsection (1) or warned in terms of subsection (2) | Provisional parent candidate; verify against primary source |
| `DVA:s-5a:L1036:a` | s 5A | 1036 | a | s 5A(3)(a) | s 5A(3) | (a)   attend or to remain in attendance; | Provisional parent candidate; verify against primary source |
| `DVA:s-5a:L1038:b` | s 5A | 1038 | b | s 5A(3)(b) | s 5A(3) | (b)   appear at the place and on the date and at the time to which the proceedings in question | Provisional parent candidate; verify against primary source |
| `DVA:s-5a:L1041:c` | s 5A | 1041 | c | s 5A(3)(c) | s 5A(3) | (c)   remain in attendance at those proceedings as so adjourned; or | Provisional parent candidate; verify against primary source |
| `DVA:s-5a:L1043:d` | s 5A | 1043 | d | s 5A(3)(d) | s 5A(3) | (d)   produce any book, document, object or thing specified in the subpoena, is guilty of an | Provisional parent candidate; verify against primary source |
| `DVA:component:s-5b` | s 5B | 1047 | s 5B | s 5B | Act | — | Component heading |
| `DVA:s-5b:L1049:1` | s 5B | 1049 | 1 | s 5B(1) | s 5B | (1)   If an application for a protection order is made in terms of section 4 and it is necessary to | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1053:a` | s 5B | 1053 | a | s 5B(1)(a) | s 5B(1) | (a)   adjourn the proceedings to any time and date on the terms and conditions which the court | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1056:b` | s 5B | 1056 | b | s 5B(1)(b) | s 5B(1) | (b)   issue a direction in the prescribed form, directing an electronic communications service | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1060:i` | s 5B | 1060 | i | s 5B(1)(b)(i) | s 5B(1)(b) | (i)     the electronic communications identity number from where the electronic | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1063:ii` | s 5B | 1063 | ii | s 5B(1)(b)(ii) | s 5B(1)(b) | (ii)    the name, surname, identity number and address of the person to whom the | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1066:iii` | s 5B | 1066 | iii | s 5B(1)(b)(iii) | s 5B(1)(b) | (iii)   any information which indicates that the electronic communication was or was not | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1070:iv` | s 5B | 1070 | iv | s 5B(1)(b)(iv) | s 5B(1)(b) | (iv)    any information that is available to an electronic communications service provider | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1075:v` | s 5B | 1075 | v | s 5B(1)(b)(v) | s 5B(1)(b) | (v)     any information that is available to an electronic communications service provider | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1080:vi` | s 5B | 1080 | vi | s 5B(1)(b)(vi) | s 5B(1)(b) | (vi)    an assessment whether or not the electronic communications service provider is in | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1083:aa` | s 5B | 1083 | aa | s 5B(1)(b)(vi)(aa) | s 5B(1)(b)(vi) | (aa)   to remove the electronic communication or a link to the electronic | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1086:bb` | s 5B | 1086 | bb | s 5B(1)(b)(vi)(bb) | s 5B(1)(b)(vi) | (bb)   to disable access to such electronic communication or a link to such electronic | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1089:2` | s 5B | 1089 | 2 | s 5B(2) | s 5B | (2)   If the court issues a direction in terms of subsection (1)(b) the court must direct that the direction | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1094:3` | s 5B | 1094 | 3 | s 5B(3) | s 5B | (3) | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1095:a` | s 5B | 1095 | a | s 5B(3)(a) | s 5B(3) | (a)   The information referred to in subsection (1)(b) must be provided to the court within five | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1099:b` | s 5B | 1099 | b | s 5B(3)(b) | s 5B(3) | (b)   An electronic communications service provider on which a direction is served, may in the | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1102:i` | s 5B | 1102 | i | s 5B(3)(b)(i) | s 5B(3)(b) | (i)    an extension of the period of five ordinary court days referred to in paragraph (a) for | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1106:ii` | s 5B | 1106 | ii | s 5B(3)(b)(ii) | s 5B(3)(b) | (ii)   the cancellation of the direction on the grounds that— | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1108:aa` | s 5B | 1108 | aa | s 5B(3)(b)(ii)(aa) | s 5B(3)(b)(ii) | (aa)   it does not provide an electronic communications service to the complainant | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1111:bb` | s 5B | 1111 | bb | s 5B(3)(b)(ii)(bb) | s 5B(3)(b)(ii) | (bb)   the requested information is not available in the records of the electronic | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1114:cc` | s 5B | 1114 | cc | s 5B(3)(b)(ii)(cc) | s 5B(3)(b)(ii) | (cc)   its service is not used to host or was or is not used to disclose the electronic | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1117:4` | s 5B | 1117 | 4 | s 5B(4) | s 5B | (4)   After receipt of an application in terms of subsection (3)(b), the court— | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1119:a` | s 5B | 1119 | a | s 5B(4)(a) | s 5B(4) | (a)   must consider the application; | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1121:b` | s 5B | 1121 | b | s 5B(4)(b) | s 5B(4) | (b)   may, in the prescribed manner, request such additional evidence by way of an affidavit | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1124:c` | s 5B | 1124 | c | s 5B(4)(c) | s 5B(4) | (c)   must give a decision in respect thereof; and | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1126:d` | s 5B | 1126 | d | s 5B(4)(d) | s 5B(4) | (d)   must inform the electronic communications service provider in the prescribed form and in | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1129:5` | s 5B | 1129 | 5 | s 5B(5) | s 5B | (5) | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1130:a` | s 5B | 1130 | a | s 5B(5)(a) | s 5B(5) | (a)   The court may, on receipt of an affidavit from an electronic communications service | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1136:b` | s 5B | 1136 | b | s 5B(5)(b) | s 5B(5) | (b)   Any information furnished to the court in terms of subsection (1)(b) forms part of the | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1139:6` | s 5B | 1139 | 6 | s 5B(6) | s 5B | (6) | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1140:a` | s 5B | 1140 | a | s 5B(6)(a) | s 5B(6) | (a)   If the court issues a protection order, the court must at the same time, in the prescribed | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1146:b` | s 5B | 1146 | b | s 5B(6)(b) | s 5B(6) | (b)   An electronic communications service provider who is ordered to remove or disable access | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1152:c` | s 5B | 1152 | c | s 5B(6)(c) | s 5B(6) | (c)   The court must as soon as is reasonably possible consider an application submitted to it | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1158:d` | s 5B | 1158 | d | s 5B(6)(d) | s 5B(6) | (d)   The court may if good cause has been shown for the variation or setting aside of the order, | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1162:7` | s 5B | 1162 | 7 | s 5B(7) | s 5B | (7)   An electronic communications service provider must, within 48 hours after providing the | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1166:a` | s 5B | 1166 | a | s 5B(7)(a) | s 5B(7) | (a)   information that was provided to the court; | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1168:b` | s 5B | 1168 | b | s 5B(7)(b) | s 5B(7) | (b)   reference number of the direction; and | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1170:c` | s 5B | 1170 | c | s 5B(7)(c) | s 5B(7) | (c)   address of the court who issued the direction. | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1172:8` | s 5B | 1172 | 8 | s 5B(8) | s 5B | (8) | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1174:a` | s 5B | 1174 | a | s 5B(8)(a) | s 5B(8) | (a)   The Director-General: Communications and Digital Technologies, must compile and | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1178:b` | s 5B | 1178 | b | s 5B(8)(b) | s 5B(8) | (b)   The list referred to in paragraph (a) must contain the following particulars of each such | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1181:i` | s 5B | 1181 | i | s 5B(8)(b)(i) | s 5B(8)(b) | (i)     The name and physical and postal addresses; | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1183:ii` | s 5B | 1183 | ii | s 5B(8)(b)(ii) | s 5B(8)(b) | (ii)    an electronic mail address; | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1185:iii` | s 5B | 1185 | iii | s 5B(8)(b)(iii) | s 5B(8)(b) | (iii)   a telephone and facsimile number; and | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1187:iv` | s 5B | 1187 | iv | s 5B(8)(b)(iv) | s 5B(8)(b) | (iv)    the names of persons who are responsible for providing the information referred to | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1190:c` | s 5B | 1190 | c | s 5B(8)(c) | s 5B(8) | (c)   An electronic communications service provider must, in the prescribed manner and without | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1194:d` | s 5B | 1194 | d | s 5B(8)(d) | s 5B(8) | (d)   The Director-General: Communications and Digital Technologies must, in the prescribed | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1198:9` | s 5B | 1198 | 9 | s 5B(9) | s 5B | (9)    The Minister must, by notice in the Gazette, prescribe reasonable tariffs of compensation payable | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1201:a` | s 5B | 1201 | a | s 5B(9)(a) | s 5B(9) | (a)   providing the information referred to in subsection (1)(b); | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1203:b` | s 5B | 1203 | b | s 5B(9)(b) | s 5B(9) | (b)   providing the information contemplated in subsection (7) to the respondent; and | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1205:c` | s 5B | 1205 | c | s 5B(9)(c) | s 5B(9) | (c)   removing or disabling access to the electronic communications which was used to commit | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1208:10` | s 5B | 1208 | 10 | s 5B(10) | s 5B | (10) | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1209:a` | s 5B | 1209 | a | s 5B(10)(a) | s 5B(10) | (a)   The complainant is liable for the costs, referred to in subsection (9), in respect of the | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1215:b` | s 5B | 1215 | b | s 5B(10)(b) | s 5B(10) | (b)   The court may, at any time hold an inquiry into— | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1217:i` | s 5B | 1217 | i | s 5B(10)(b)(i) | s 5B(10)(b) | (i)       the means of the complainant; and | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1219:ii` | s 5B | 1219 | ii | s 5B(10)(b)(ii) | s 5B(10)(b) | (ii)      any other circumstances which, in the opinion of the court, should be taken into | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1223:c` | s 5B | 1223 | c | s 5B(10)(c) | s 5B(10) | (c)   At the conclusion of the inquiry referred to in paragraph (b), the court may make such order | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1228:d` | s 5B | 1228 | d | s 5B(10)(d) | s 5B(10) | (d)   The court may, if it has ordered the State to pay the costs referred to in paragraph (c), | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1231:11` | s 5B | 1231 | 11 | s 5B(11) | s 5B | (11)   Any electronic communications service provider or employee of an electronic communications | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1234:a` | s 5B | 1234 | a | s 5B(11)(a) | s 5B(11) | (a)   fails to furnish the required information within five ordinary court days from the time that | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1239:b` | s 5B | 1239 | b | s 5B(11)(b) | s 5B(11) | (b)   makes a false statement in an affidavit referred to in subsection (1)(b), (3)(b), (6)(b) or (c), | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1242:c` | s 5B | 1242 | c | s 5B(11)(c) | s 5B(11) | (c)   fails to comply with an order to remove or disable access to the electronic communications | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1245:d` | s 5B | 1245 | d | s 5B(11)(d) | s 5B(11) | (d)   fails to comply with subsection (7), is guilty of an offence. | Provisional parent candidate; verify against primary source |
| `DVA:s-5b:L1247:12` | s 5B | 1247 | 12 | s 5B(12) | s 5B | (12)   For purposes of this section “host” means to store an electronic communication on an electronic | Provisional parent candidate; verify against primary source |
| `DVA:component:s-5c` | s 5C | 1252 | s 5C | s 5C | Act | — | Component heading |
| `DVA:s-5c:L1254:1` | s 5C | 1254 | 1 | s 5C(1) | s 5C | (1)   The court must, before it issues an interim protection order referred to in section 5(2) or a final | Provisional parent candidate; verify against primary source |
| `DVA:s-5c:L1259:2` | s 5C | 1259 | 2 | s 5C(2) | s 5C | (2)   Where it is established by the court, that considers an application in terms of section 5(1), that | Provisional parent candidate; verify against primary source |
| `DVA:s-5c:L1263:a` | s 5C | 1263 | a | s 5C(2)(a) | s 5C(2) | (a)   order that both applications be dealt with together; | Provisional parent candidate; verify against primary source |
| `DVA:s-5c:L1265:b` | s 5C | 1265 | b | s 5C(2)(b) | s 5C(2) | (b)   adjourn the matter for a hearing as contemplated in section 6; and | Provisional parent candidate; verify against primary source |
| `DVA:s-5c:L1267:c` | s 5C | 1267 | c | s 5C(2)(c) | s 5C(2) | (c)   give directions regarding the notification of parties and service of documents. | Provisional parent candidate; verify against primary source |
| `DVA:s-5c:L1269:3` | s 5C | 1269 | 3 | s 5C(3) | s 5C | (3)   Where existing orders are in place, the court— | Provisional parent candidate; verify against primary source |
| `DVA:s-5c:L1271:a` | s 5C | 1271 | a | s 5C(3)(a) | s 5C(3) | (a)   must record those orders on the court file; | Provisional parent candidate; verify against primary source |
| `DVA:s-5c:L1273:b` | s 5C | 1273 | b | s 5C(3)(b) | s 5C(3) | (b)   must, where it issues a protection order, or imposes any condition or makes any order | Provisional parent candidate; verify against primary source |
| `DVA:s-5c:L1277:c` | s 5C | 1277 | c | s 5C(3)(c) | s 5C(3) | (c)   may, where it is satisfied that urgent relief against an act of domestic violence is necessary, | Provisional parent candidate; verify against primary source |
| `DVA:component:s-6` | s 6 | 1284 | s 6 | s 6 | Act | — | Component heading |
| `DVA:s-6:L1286:1` | s 6 | 1286 | 1 | s 6(1) | s 6 | (1)   If the respondent does not appear on a return date contemplated in section 5(3), and if the court | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1289:a` | s 6 | 1289 | a | s 6(1)(a) | s 6(1) | (a)   proper service has been effected on the respondent; and | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1291:b` | s 6 | 1291 | b | s 6(1)(b) | s 6(1) | (b)   the application contains prima facie evidence that the respondent has committed or is | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1296:1A` | s 6 | 1296 | 1A | s 6(1A) | s 6 | (1A) If the respondent does not appear on a return date contemplated in section 5(4), and if the court | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1300:a` | s 6 | 1300 | a | s 6(1A)(a) | s 6(1A) | (a)   any evidence previously received in terms of section 5(1); and | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1302:b` | s 6 | 1302 | b | s 6(1A)(b) | s 6(1A) | (b)   such further affidavits or oral evidence as it may direct, that was adduced during the | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1308:2` | s 6 | 1308 | 2 | s 6(2) | s 6 | (2)    If the respondent appears on the return date contemplated in section 5(3) or (4), in order to | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1311:a` | s 6 | 1311 | a | s 6(2)(a) | s 6(2) | (a)   consider any evidence previously received in terms of section 5(1); | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1313:b` | s 6 | 1313 | b | s 6(2)(b) | s 6(2) | (b)   consider such further affidavits or oral evidence as it may direct, which must form part of | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1316:c` | s 6 | 1316 | c | s 6(2)(c) | s 6(2) | (c)    if there is a dispute of fact, the court— | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1318:i` | s 6 | 1318 | i | s 6(2)(c)(i) | s 6(2)(c) | (i)    may on application of the complainant or the respondent adjourn the proceedings | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1323:ii` | s 6 | 1323 | ii | s 6(2)(c)(ii) | s 6(2)(c) | (ii)   must extend the interim protection order. | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1325:2A` | s 6 | 1325 | 2A | s 6(2A) | s 6 | (2A) | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1326:a` | s 6 | 1326 | a | s 6(2A)(a) | s 6(2A) | (a)   If the respondent appears but the complainant does not appear, or where both the | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1331:i` | s 6 | 1331 | i | s 6(2A)(a)(i) | s 6(2A)(a) | (i)    the complainant; or | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1333:ii` | s 6 | 1333 | ii | s 6(2A)(a)(ii) | s 6(2A)(a) | (ii)   the complainant and the respondent, where both did not appear, | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1337:b` | s 6 | 1337 | b | s 6(2A)(b) | s 6(2A) | (b)   The court may discharge the interim protection order if the complainant does not appear | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1340:2B` | s 6 | 1340 | 2B | s 6(2B) | s 6 | (2B) | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1341:a` | s 6 | 1341 | a | s 6(2B)(a) | s 6(2B) | (a)   If the respondent appears but the complainant does not appear, or where both the | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1346:i` | s 6 | 1346 | i | s 6(2B)(a)(i) | s 6(2B)(a) | (i)    set a new return date for the hearing of oral evidence; or | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1348:ii` | s 6 | 1348 | ii | s 6(2B)(a)(ii) | s 6(2B)(a) | (ii)   discharge the matter. | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1350:b` | s 6 | 1350 | b | s 6(2B)(b) | s 6(2B) | (b)   The clerk of the court must, in the prescribed form and manner, notify the parties of the | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1353:3` | s 6 | 1353 | 3 | s 6(3) | s 6 | (3) | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1354:a` | s 6 | 1354 | a | s 6(3)(a) | s 6(3) | (a)   Sections 51A and 51C of the Magistrates' Courts Act, 1944, apply to a hearing | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1357:b` | s 6 | 1357 | b | s 6(3)(b) | s 6(3) | (b)   In instances where paragraph (a) does not apply, the court may, of its own accord or at | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1363:a` | s 6 | 1363 | a | s 6(3)(b)(a) | s 6(3)(b) | (a)    is not entitled to cross-examine directly the complainant or such a witness; and | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1365:b` | s 6 | 1365 | b | s 6(3)(b)(b) | s 6(3)(b) | (b)    must put any question to the complainant or such a witness by stating the question | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1370:4` | s 6 | 1370 | 4 | s 6(4) | s 6 | (4)   The court must, after a hearing as contemplated in subsection (2), issue a final protection order | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1374:5` | s 6 | 1374 | 5 | s 6(5) | s 6 | (5)   On the issuing of a final protection order the court must direct that— | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1376:a` | s 6 | 1376 | a | s 6(5)(a) | s 6(5) | (a)   the original of such order must be served on the respondent within 48 hours or as soon as | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1379:b` | s 6 | 1379 | b | s 6(5)(b) | s 6(5) | (b)   a certified copy of such order, and the original warrant of arrest contemplated in section | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1384:6` | s 6 | 1384 | 6 | s 6(6) | s 6 | (6) | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1385:a` | s 6 | 1385 | a | s 6(6)(a) | s 6(6) | (a)   The clerk of the court must immediately, in the prescribed manner, forward certified copies | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1389:b` | s 6 | 1389 | b | s 6(6)(b) | s 6(6) | (b)   The clerk of the court must capture— | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1391:i` | s 6 | 1391 | i | s 6(6)(b)(i) | s 6(6)(b) | (i)     the final protection order; | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1393:ii` | s 6 | 1393 | ii | s 6(6)(b)(ii) | s 6(6)(b) | (ii)    the warrant of arrest contemplated in section 8(1)(a); and | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1395:iii` | s 6 | 1395 | iii | s 6(6)(b)(iii) | s 6(6)(b) | (iii)   the return of service of— | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1397:aa` | s 6 | 1397 | aa | s 6(6)(b)(iii)(aa) | s 6(6)(b)(iii) | (aa)   the original final protection order on the respondent; and | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1399:bb` | s 6 | 1399 | bb | s 6(6)(b)(iii)(bb) | s 6(6)(b)(iii) | (bb)   a copy of the final protection order and warrant of arrest on the complainant, | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1403:7` | s 6 | 1403 | 7 | s 6(7) | s 6 | (7)   Subject to the provisions of sections 5C(3)(c) and 7(7)(b), a final protection order issued in terms | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1406:a` | s 6 | 1406 | a | s 6(7)(a) | s 6(7) | (a)   is of force and effect from the time that the existence and content of the order have been | Provisional parent candidate; verify against primary source |
| `DVA:s-6:L1409:b` | s 6 | 1409 | b | s 6(7)(b) | s 6(7) | (b)   remains in force until it is set aside, and the execution of such order is not automatically | Provisional parent candidate; verify against primary source |
| `DVA:component:s-6a` | s 6A | 1413 | s 6A | s 6A | Act | — | Component heading |
| `DVA:s-6a:L1415:1` | s 6A | 1415 | 1 | s 6A(1) | s 6A | (1)   The Director-General must develop, establish and maintain the integrated electronic repository | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1418:2` | s 6A | 1418 | 2 | s 6A(2) | s 6A | (2) | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1419:a` | s 6A | 1419 | a | s 6A(2)(a) | s 6A(2) | (a)   The Director-General must appoint or designate a fit and proper person, with due regard | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1423:b` | s 6A | 1423 | b | s 6A(2)(b) | s 6A(2) | (b)   The administrator of the integrated electronic repository— | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1425:i` | s 6A | 1425 | i | s 6A(2)(b)(i) | s 6A(2)(b) | (i)     must carry out the administrative duties relating to the functioning of the integrated | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1428:ii` | s 6A | 1428 | ii | s 6A(2)(b)(ii) | s 6A(2)(b) | (ii)    must manage, and exercise administrative control over the integrated electronic | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1431:iii` | s 6A | 1431 | iii | s 6A(2)(b)(iii) | s 6A(2)(b) | (iii)   must ensure compliance with any directive issued in terms of subsection (3); and | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1433:iv` | s 6A | 1433 | iv | s 6A(2)(b)(iv) | s 6A(2)(b) | (iv)    is, for purposes of the exercise of the powers, performance of the functions and | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1437:3` | s 6A | 1437 | 3 | s 6A(3) | s 6A | (3)   In achieving the objectives contemplated in subsection (1), the Director-General must, in | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1442:a` | s 6A | 1442 | a | s 6A(3)(a) | s 6A(3) | (a)   the functional requirements of the integrated electronic repository; | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1444:b` | s 6A | 1444 | b | s 6A(3)(b) | s 6A(3) | (b)   the technical specifications for the integrated electronic repository; | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1446:c` | s 6A | 1446 | c | s 6A(3)(c) | s 6A(3) | (c)   the specifications for the interface between the integrated electronic repository and any | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1449:d` | s 6A | 1449 | d | s 6A(3)(d) | s 6A(3) | (d)   the persons or categories or class of persons who will be authorised to access documents | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1452:e` | s 6A | 1452 | e | s 6A(3)(e) | s 6A(3) | (e)   the standards governing the information security of the integrated electronic repository; | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1454:f` | s 6A | 1454 | f | s 6A(3)(f) | s 6A(3) | (f)   the operation of the integrated electronic repository; | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1456:g` | s 6A | 1456 | g | s 6A(3)(g) | s 6A(3) | (g)   the processing of information using the integrated electronic repository; | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1458:h` | s 6A | 1458 | h | s 6A(3)(h) | s 6A(3) | (h)   the secure retention and subsequent production of documents or any other electronic | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1462:i` | s 6A | 1462 | i | s 6A(3)(h)(i) | s 6A(3)(h) | (i)   the capturing of documents in the integrated electronic repository; and | Provisional parent candidate; verify against primary source |
| `DVA:s-6a:L1464:j` | s 6A | 1464 | j | s 6A(3)(j) | s 6A(3) | (j)   any other matter which may be necessary or expedient to prescribe in order to achieve or | Provisional parent candidate; verify against primary source |
| `DVA:component:s-7` | s 7 | 1469 | s 7 | s 7 | Act | — | Component heading |
| `DVA:s-7:L1471:1` | s 7 | 1471 | 1 | s 7(1) | s 7 | (1)   The court may, by means of a protection order referred to in section 5 or 6, prohibit the respondent | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1474:a` | s 7 | 1474 | a | s 7(1)(a) | s 7(1) | (a)   committing or attempting to commit any act of domestic violence; | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1476:b` | s 7 | 1476 | b | s 7(1)(b) | s 7(1) | (b)   enlisting the help of another person to commit any such act; | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1478:c` | s 7 | 1478 | c | s 7(1)(c) | s 7(1) | (c)   entering a residence shared by the complainant and the respondent: Provided that the | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1482:d` | s 7 | 1482 | d | s 7(1)(d) | s 7(1) | (d)   entering a specified part of such a shared residence; | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1484:e` | s 7 | 1484 | e | s 7(1)(e) | s 7(1) | (e)   entering the complainant’s residence; | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1486:f` | s 7 | 1486 | f | s 7(1)(f) | s 7(1) | (f)   entering the complainant’s workplace or place of studies; | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1488:g` | s 7 | 1488 | g | s 7(1)(g) | s 7(1) | (g)   preventing the complainant who ordinarily lives or lived in a shared residence as | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1492:gA` | s 7 | 1492 | gA | s 7(1)(gA) | s 7(1) | (gA) disclosing any electronic communication or making available any communication, as may | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1495:h` | s 7 | 1495 | h | s 7(1)(h) | s 7(1) | (h)   committing any other act as specified in the protection order. | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1498:2` | s 7 | 1498 | 2 | s 7(2) | s 7 | (2)    The court may impose any additional conditions which it deems reasonably necessary to protect | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1501:a` | s 7 | 1501 | a | s 7(2)(a) | s 7(2) | (a)   an order— | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1503:i` | s 7 | 1503 | i | s 7(2)(a)(i) | s 7(2)(a) | (i)    to seize any weapon in the possession or under the control of the respondent, as | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1506:ii` | s 7 | 1506 | ii | s 7(2)(a)(ii) | s 7(2)(a) | (ii)   that a peace officer must accompany the complainant to a specified place to assist | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1509:b` | s 7 | 1509 | b | s 7(2)(b) | s 7(2) | (b)   the making of a recommendation that the complainant should approach the relevant police | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1514:3` | s 7 | 1514 | 3 | s 7(3) | s 7 | (3)    In ordering a prohibition contemplated in subsection (1)(c), the court may impose on the | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1518:4` | s 7 | 1518 | 4 | s 7(4) | s 7 | (4)    The court may order the respondent to pay emergency monetary relief having regard to the | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1522:4A` | s 7 | 1522 | 4A | s 7(4A) | s 7 | (4A) | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1523:a` | s 7 | 1523 | a | s 7(4A)(a) | s 7(4A) | (a)   If the court is satisfied, from evidence adduced at a hearing in terms of section 6, that the | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1531:b` | s 7 | 1531 | b | s 7(4A)(b) | s 7(4A) | (b)   Where the respondent concerned fails to appear at the place and on the date and at the | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1537:c` | s 7 | 1537 | c | s 7(4A)(c) | s 7(4A) | (c)   A prosecutor attached to the relevant court must obtain a report referred to in section 33(4) | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1540:d` | s 7 | 1540 | d | s 7(4A)(d) | s 7(4A) | (d)   Section 35 of the Prevention of and Treatment for Substance Abuse Act, 2008, applies, | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1547:e` | s 7 | 1547 | e | s 7(4A)(e) | s 7(4A) | (e)   A copy of the record of the hearing in terms of section 6, certified or purporting to be | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1553:5` | s 7 | 1553 | 5 | s 7(5) | s 7 | (5) | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1554:a` | s 7 | 1554 | a | s 7(5)(a) | s 7(5) | (a)   The physical, home, study and work address and contact details of the complainant or | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1559:b` | s 7 | 1559 | b | s 7(5)(b) | s 7(5) | (b)   The court may issue any directions to ensure that the complainant’s or related person’s | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1564:c` | s 7 | 1564 | c | s 7(5)(c) | s 7(5) | (c)   Where the complainant or related person is a child, the physical, home and work addresses | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1569:6` | s 7 | 1569 | 6 | s 7(6) | s 7 | (6)   If the court is satisfied that it is in the best interests of any child it may— | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1571:a` | s 7 | 1571 | a | s 7(6)(a) | s 7(6) | (a)    refuse the respondent contact with such child; or | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1573:b` | s 7 | 1573 | b | s 7(6)(b) | s 7(6) | (b)    order contact with such child on such conditions as it may consider appropriate. | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1575:7` | s 7 | 1575 | 7 | s 7(7) | s 7 | (7) | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1576:a` | s 7 | 1576 | a | s 7(7)(a) | s 7(7) | (a)    The court may not refuse— | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1578:i` | s 7 | 1578 | i | s 7(7)(a)(i) | s 7(7)(a) | (i)       to issue a protection order; or | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1580:ii` | s 7 | 1580 | ii | s 7(7)(a)(ii) | s 7(7)(a) | (ii)      to impose any condition or make any order which it is competent to impose or make | Provisional parent candidate; verify against primary source |
| `DVA:s-7:L1585:b` | s 7 | 1585 | b | s 7(7)(b) | s 7(7) | (b)    If the court is of the opinion that any provision of a protection order deals with a matter that | Provisional parent candidate; verify against primary source |
| `DVA:component:s-8` | s 8 | 1592 | s 8 | s 8 | Act | — | Component heading |
| `DVA:s-8:L1594:1` | s 8 | 1594 | 1 | s 8(1) | s 8 | (1)   Whenever a court issues a protection order in terms of section 5(2) or 6, the court must make an | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1597:a` | s 8 | 1597 | a | s 8(1)(a) | s 8(1) | (a)    authorising the issue of a warrant for the arrest of the respondent, in the prescribed form; | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1600:b` | s 8 | 1600 | b | s 8(1)(b) | s 8(1) | (b)    suspending the execution of such warrant subject to compliance with any prohibition, | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1604:2` | s 8 | 1604 | 2 | s 8(2) | s 8 | (2)   The warrant referred to in subsection (1)(a) remains in force unless the protection order is set | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1607:3` | s 8 | 1607 | 3 | s 8(3) | s 8 | (3)   The clerk of the court must issue the complainant with a second or further warrant of arrest, if the | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1611:a` | s 8 | 1611 | a | s 8(3)(a) | s 8(3) | (a)   executed and cancelled; or | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1613:b` | s 8 | 1613 | b | s 8(3)(b) | s 8(3) | (b)   lost or destroyed. | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1615:4` | s 8 | 1615 | 4 | s 8(4) | s 8 | (4) | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1616:a` | s 8 | 1616 | a | s 8(4)(a) | s 8(4) | (a)   A complainant may hand the warrant of arrest together with an affidavit in the prescribed | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1621:b` | s 8 | 1621 | b | s 8(4)(b) | s 8(4) | (b)   If it appears to the member concerned that, subject to subsection (5), there are reasonable | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1626:c` | s 8 | 1626 | c | s 8(4)(c) | s 8(4) | (c)   If the member concerned is of the opinion that there are insufficient grounds for arresting | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1629:i` | s 8 | 1629 | i | s 8(4)(c)(i) | s 8(4)(c) | (i)     specifies the name, the residential and work address and the occupation or status | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1632:ii` | s 8 | 1632 | ii | s 8(4)(c)(ii) | s 8(4)(c) | (ii)    calls upon the respondent to appear before a court, and on the date and at the time, | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1636:iii` | s 8 | 1636 | iii | s 8(4)(c)(iii) | s 8(4)(c) | (iii)   contains a certificate signed by the member concerned to the effect that the member | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1640:d` | s 8 | 1640 | d | s 8(4)(d) | s 8(4) | (d)   The member must immediately forward a duplicate original of a notice referred to in | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1646:5` | s 8 | 1646 | 5 | s 8(5) | s 8 | (5)   In considering whether or not the complainant is suffering or may suffer harm, as contemplated | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1649:a` | s 8 | 1649 | a | s 8(5)(a) | s 8(5) | (a)   the risk to the safety, health or wellbeing of the complainant or related person or damage | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1652:b` | s 8 | 1652 | b | s 8(5)(b) | s 8(5) | (b)   the seriousness of the conduct comprising an alleged breach of the protection order; | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1654:c` | s 8 | 1654 | c | s 8(5)(c) | s 8(5) | (c)   the length of time since the alleged breach occurred; and | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1656:d` | s 8 | 1656 | d | s 8(5)(d) | s 8(5) | (d)   the nature and extent of the harm previously suffered in the domestic relationship by the | Provisional parent candidate; verify against primary source |
| `DVA:s-8:L1660:6` | s 8 | 1660 | 6 | s 8(6) | s 8 | (6)   Whenever a warrant of arrest is handed to a member of the South African Police Service in terms | Provisional parent candidate; verify against primary source |
| `DVA:component:s-9` | s 9 | 1666 | s 9 | s 9 | Act | — | Component heading |
| `DVA:s-9:L1668:1` | s 9 | 1668 | 1 | s 9(1) | s 9 | (1)   The court must order a member of the South African Police Service to seize any weapon in the | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1674:a` | s 9 | 1674 | a | s 9(1)(a) | s 9(1) | (a)   the respondent has threatened or expressed the intention to kill or injure themselves, any | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1678:b` | s 9 | 1678 | b | s 9(1)(b) | s 9(1) | (b)   the possession of such weapon is not in the best interests of the respondent or any other | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1681:i` | s 9 | 1681 | i | s 9(1)(b)(i) | s 9(1)(b) | (i)     state of mind or mental condition; | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1683:ii` | s 9 | 1683 | ii | s 9(1)(b)(ii) | s 9(1)(b) | (ii)    inclination to violence; or | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1685:iii` | s 9 | 1685 | iii | s 9(1)(b)(iii) | s 9(1)(b) | (iii)   use of or dependence on intoxicating liquor or drugs. | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1687:2` | s 9 | 1687 | 2 | s 9(2) | s 9 | (2)   Any weapon contemplated in paragraph (a) of the definition of “weapon” seized in terms of | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1694:3` | s 9 | 1694 | 3 | s 9(3) | s 9 | (3)   Any weapon contemplated in paragraph (b) of the definition of “weapon” seized in terms of | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1697:a` | s 9 | 1697 | a | s 9(3)(a) | s 9(3) | (a)     must be given a distinctive identification mark and retained in police custody for such | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1700:b` | s 9 | 1700 | b | s 9(3)(b) | s 9(3) | (b)     may only be returned to the respondent or, if the respondent is not the owner of the | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1706:i` | s 9 | 1706 | i | s 9(3)(b)(i) | s 9(3)(b) | (i)     if, in the opinion of the court, the value of the weapon so seized is below the amount | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1709:ii` | s 9 | 1709 | ii | s 9(3)(b)(ii) | s 9(3)(b) | (ii)    if the return of the weapon has not been ordered within 12 months after it had been so | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1712:iii` | s 9 | 1712 | iii | s 9(3)(b)(iii) | s 9(3)(b) | (iii)   if the court is satisfied that it is in the interest of the safety of any person concerned, | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1716:4` | s 9 | 1716 | 4 | s 9(4) | s 9 | (4) | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1717:a` | s 9 | 1717 | a | s 9(4)(a) | s 9(4) | (a)     When a final protection order has been issued against the respondent in terms of section | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1722:b` | s 9 | 1722 | b | s 9(4)(b) | s 9(4) | (b)     The relevant station commander must, on receipt of the information contemplated in | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1725:i` | s 9 | 1725 | i | s 9(4)(b)(i) | s 9(4)(b) | (i)     determine whether the respondent holds a licence, permit, competency certificate | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1728:ii` | s 9 | 1728 | ii | s 9(4)(b)(ii) | s 9(4)(b) | (ii)    in terms of section 102 of the Firearms Control Act, 2000, determine whether the | Provisional parent candidate; verify against primary source |
| `DVA:s-9:L1731:iii` | s 9 | 1731 | iii | s 9(4)(b)(iii) | s 9(4)(b) | (iii)   inform the National Commissioner of the South African Police Service of their | Provisional parent candidate; verify against primary source |
| `DVA:component:s-10` | s 10 | 1735 | s 10 | s 10 | Act | — | Component heading |
| `DVA:s-10:L1737:1` | s 10 | 1737 | 1 | s 10(1) | s 10 | (1) | Provisional parent candidate; verify against primary source |
| `DVA:s-10:L1738:a` | s 10 | 1738 | a | s 10(1)(a) | s 10(1) | (a)    A complainant or a respondent may, upon written notice to the other party and the court | Provisional parent candidate; verify against primary source |
| `DVA:s-10:L1742:b` | s 10 | 1742 | b | s 10(1)(b) | s 10(1) | (b)    The other party must, if they oppose the application, within 10 days of the notice referred | Provisional parent candidate; verify against primary source |
| `DVA:s-10:L1747:2` | s 10 | 1747 | 2 | s 10(2) | s 10 | (2)   If the court is satisfied that— | Provisional parent candidate; verify against primary source |
| `DVA:s-10:L1749:a` | s 10 | 1749 | a | s 10(2)(a) | s 10(2) | (a)    circumstances have changed materially since the granting of the original protection order; | Provisional parent candidate; verify against primary source |
| `DVA:s-10:L1751:b` | s 10 | 1751 | b | s 10(2)(b) | s 10(2) | (b)    good cause has been shown for the variation or setting aside of the protection order; and | Provisional parent candidate; verify against primary source |
| `DVA:s-10:L1753:c` | s 10 | 1753 | c | s 10(2)(c) | s 10(2) | (c)    proper service has been effected on the respondent, | Provisional parent candidate; verify against primary source |
| `DVA:s-10:L1759:3` | s 10 | 1759 | 3 | s 10(3) | s 10 | (3)   The clerk of the court must forward a notice as prescribed to the complainant and the respondent | Provisional parent candidate; verify against primary source |
| `DVA:component:s-11` | s 11 | 1762 | s 11 | s 11 | Act | — | Component heading |
| `DVA:s-11:L1764:1` | s 11 | 1764 | 1 | s 11(1) | s 11 | (1) | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1765:a` | s 11 | 1765 | a | s 11(1)(a) | s 11(1) | (a)   No person may be present during any proceedings in terms of this Act except— | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1767:a` | s 11 | 1767 | a | s 11(1)(a)(a) | s 11(1)(a) | (a)    officers of the court; | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1769:b` | s 11 | 1769 | b | s 11(1)(a)(b) | s 11(1)(a) | (b)    the parties to the proceedings; | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1771:c` | s 11 | 1771 | c | s 11(1)(a)(c) | s 11(1)(a) | (c)    any person bringing an application on behalf of the complainant in terms of section | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1774:d` | s 11 | 1774 | d | s 11(1)(a)(d) | s 11(1)(a) | (d)    any legal representative representing any party to the proceedings; | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1776:e` | s 11 | 1776 | e | s 11(1)(a)(e) | s 11(1)(a) | (e)    witnesses; | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1778:f` | s 11 | 1778 | f | s 11(1)(a)(f) | s 11(1)(a) | (f)    not more than three persons for the purpose of providing support to the complainant; | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1780:g` | s 11 | 1780 | g | s 11(1)(a)(g) | s 11(1)(a) | (g)    not more than three persons for the purpose of providing support to the respondent; | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1783:h` | s 11 | 1783 | h | s 11(1)(a)(h) | s 11(1)(a) | (h)    any other person whom the court permits to be present: | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1788:b` | s 11 | 1788 | b | s 11(1)(b) | s 11(1) | (b)   Nothing in this subsection limits any other power of the court to hear proceedings in camera | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1791:2` | s 11 | 1791 | 2 | s 11(2) | s 11 | (2) | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1792:a` | s 11 | 1792 | a | s 11(2)(a) | s 11(2) | (a)   No person may publish in any manner any information which might, directly or indirectly, | Provisional parent candidate; verify against primary source |
| `DVA:s-11:L1795:b` | s 11 | 1795 | b | s 11(2)(b) | s 11(2) | (b)   The court, if it is satisfied that it is in the interests of justice, may direct that any information | Provisional parent candidate; verify against primary source |
| `DVA:component:s-12` | s 12 | 1802 | s 12 | s 12 | Act | — | Component heading |
| `DVA:s-12:L1804:1` | s 12 | 1804 | 1 | s 12(1) | s 12 | (1)   Any court within the area in which— | Provisional parent candidate; verify against primary source |
| `DVA:s-12:L1806:a` | s 12 | 1806 | a | s 12(1)(a) | s 12(1) | (a)   the complainant permanently or temporarily resides, studies, carries on business or is | Provisional parent candidate; verify against primary source |
| `DVA:s-12:L1809:b` | s 12 | 1809 | b | s 12(1)(b) | s 12(1) | (b)   the respondent permanently or temporarily resides, studies, carries on business or is | Provisional parent candidate; verify against primary source |
| `DVA:s-12:L1812:c` | s 12 | 1812 | c | s 12(1)(c) | s 12(1) | (c)   the cause of action arose, | Provisional parent candidate; verify against primary source |
| `DVA:s-12:L1817:2` | s 12 | 1817 | 2 | s 12(2) | s 12 | (2)   No specific minimum period is required in relation to subsection (1)(a) or (b). | Provisional parent candidate; verify against primary source |
| `DVA:s-12:L1820:3` | s 12 | 1820 | 3 | s 12(3) | s 12 | (3)   A protection order is enforceable throughout the Republic. | Provisional parent candidate; verify against primary source |
| `DVA:component:s-13` | s 13 | 1822 | s 13 | s 13 | Act | — | Component heading |
| `DVA:s-13:L1824:1` | s 13 | 1824 | 1 | s 13(1) | s 13 | (1) | Provisional parent candidate; verify against primary source |
| `DVA:s-13:L1825:a` | s 13 | 1825 | a | s 13(1)(a) | s 13(1) | (a)   Service of any document in terms of this Act must [forthwith] be effected immediately on | Provisional parent candidate; verify against primary source |
| `DVA:s-13:L1829:b` | s 13 | 1829 | b | s 13(1)(b) | s 13(1) | (b)   Where the complainant and respondent share the same residence, the service of | Provisional parent candidate; verify against primary source |
| `DVA:s-13:L1832:i` | s 13 | 1832 | i | s 13(1)(b)(i) | s 13(1)(b) | (i)      referred to in sections 5(3)(a) or (4) and 6(5)(a), must be effected by hand on the | Provisional parent candidate; verify against primary source |
| `DVA:s-13:L1835:ii` | s 13 | 1835 | ii | s 13(1)(b)(ii) | s 13(1)(b) | (ii)     referred to in sections 5(7)(c) and 6(5)(b), must be effected by hand on the | Provisional parent candidate; verify against primary source |
| `DVA:s-13:L1838:c` | s 13 | 1838 | c | s 13(1)(c) | s 13(1) | (c)    If the court is satisfied that service of any document cannot be effected in the prescribed | Provisional parent candidate; verify against primary source |
| `DVA:s-13:L1843:2` | s 13 | 1843 | 2 | s 13(2) | s 13 | (2)   The regulations contemplated in section 19 must make provision for financial assistance by the | Provisional parent candidate; verify against primary source |
| `DVA:component:s-14` | s 14 | 1847 | s 14 | s 14 | Act | — | Component heading |
| `DVA:component:s-15` | s 15 | 1851 | s 15 | s 15 | Act | — | Component heading |
| `DVA:s-15:L1853:1` | s 15 | 1853 | 1 | s 15(1) | s 15 | (1)   The court may, having regard to the conduct of the parties as far as it may be relevant, make an | Provisional parent candidate; verify against primary source |
| `DVA:s-15:L1857:2` | s 15 | 1857 | 2 | s 15(2) | s 15 | (2)   Notwithstanding subsection (1), the court must where a final protection order is issued in terms | Provisional parent candidate; verify against primary source |
| `DVA:s-15:L1860:a` | s 15 | 1860 | a | s 15(2)(a) | s 15(2) | (a)    service of any process or documents; | Provisional parent candidate; verify against primary source |
| `DVA:s-15:L1862:b` | s 15 | 1862 | b | s 15(2)(b) | s 15(2) | (b)    obtaining of information as contemplated in section 5B(1)(b); | Provisional parent candidate; verify against primary source |
| `DVA:s-15:L1864:c` | s 15 | 1864 | c | s 15(2)(c) | s 15(2) | (c)    providing of the information referred to in section 5B(6); or | Provisional parent candidate; verify against primary source |
| `DVA:s-15:L1866:d` | s 15 | 1866 | d | s 15(2)(d) | s 15(2) | (d)    removal of, or disabling of access to, electronic communication contemplated in section | Provisional parent candidate; verify against primary source |
| `DVA:component:s-16` | s 16 | 1870 | s 16 | s 16 | Act | — | Component heading |
| `DVA:component:s-17` | s 17 | 1876 | s 17 | s 17 | Act | — | Component heading |
| `DVA:s-17:L1878:1` | s 17 | 1878 | 1 | s 17(1) | s 17 | (1)   Notwithstanding the provisions of any other law, any person who— | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1880:a` | s 17 | 1880 | a | s 17(1)(a) | s 17(1) | (a)    contravenes any prohibition, condition, obligation or order imposed in terms of section 7; | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1882:b` | s 17 | 1882 | b | s 17(1)(b) | s 17(1) | (b)    contravenes the provisions of section 11(2)(a); | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1884:c` | s 17 | 1884 | c | s 17(1)(c) | s 17(1) | (c)    fails to comply with any direction in terms of the provisions of section 11(2)(b); or | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1886:d` | s 17 | 1886 | d | s 17(1)(d) | s 17(1) | (d)    in an affidavit referred to in section 8(4)(a), or in a declaration relating to any application | Hierarchy and Act 14/2021 p. 56 / Act 15/2023 s 19 p. 22 version overlay verified; affidavit/declaration interval recorded. |
| `DVA:s-17:L1892:i` | s 17 | 1892 | i | s 17(1)(i) | s 17(1) | (i)    in the case of an offence referred to in paragraph (a)— | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1894:aa` | s 17 | 1894 | aa | s 17(1)(i)(aa) | s 17(1)(i) | (aa)   if it is a first conviction, to a fine or imprisonment for a period not exceeding five | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1897:bb` | s 17 | 1897 | bb | s 17(1)(i)(bb) | s 17(1)(i) | (bb)   if it is a second or subsequent conviction, to a fine or imprisonment for a period not | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1900:ii` | s 17 | 1900 | ii | s 17(1)(ii) | s 17(1) | (ii)   in the case of an offence contemplated in paragraph (b), (c), or (d)— | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1902:aa` | s 17 | 1902 | aa | s 17(1)(ii)(aa) | s 17(1)(ii) | (aa)   if it is a first conviction, to a fine or imprisonment for a period not exceeding two | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1905:bb` | s 17 | 1905 | bb | s 17(1)(ii)(bb) | s 17(1)(ii) | (bb)   if it is a second or subsequent conviction, to a fine or imprisonment for a period not | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1908:2` | s 17 | 1908 | 2 | s 17(2) | s 17 | (2)   Any person who is convicted of an offence referred to in section 5A(3), is liable on conviction to | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1912:3` | s 17 | 1912 | 3 | s 17(3) | s 17 | (3)   Any electronic communications service provider or employee of an electronic communications | Hierarchy and folio verified against Act 14/2021 s 22, GG 45824 p. 56; s 17(3) textual s 5B(1)(a)-(d) cross-reference mismatch recorded as U-077. |
| `DVA:s-17:L1916:a` | s 17 | 1916 | a | s 17(3)(a) | s 17(3) | (a)     an electronic communications service provider, to a fine not exceeding R10 000; or | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1918:b` | s 17 | 1918 | b | s 17(3)(b) | s 17(3) | (b)     an employee of an electronic communications service provider, to a fine or imprisonment | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:s-17:L1921:4` | s 17 | 1921 | 4 | s 17(4) | s 17 | (4)   A person who is convicted of an offence referred to in section 2B(4), is liable on conviction to a | Hierarchy and statutory unit verified against Act 14/2021 s 22, GG 45824, printed p. 56; s 17(1)(d) has later Act 15/2023 s 19 overlay where applicable. |
| `DVA:component:s-18` | s 18 | 1926 | s 18 | s 18 | Act | — | Component heading |
| `DVA:s-18:L1928:1` | s 18 | 1928 | 1 | s 18(1) | s 18 | (1)   No prosecutor may— | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1930:a` | s 18 | 1930 | a | s 18(1)(a) | s 18(1) | (a)     refuse to institute a prosecution; or | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1932:b` | s 18 | 1932 | b | s 18(1)(b) | s 18(1) | (b)     withdraw a charge, | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1937:i` | s 18 | 1937 | i | s 18(1)(b)(i) | s 18(1)(b) | (i)     involving the infliction of grievous bodily harm or a dangerous wound against the | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1940:ii` | s 18 | 1940 | ii | s 18(1)(b)(ii) | s 18(1)(b) | (ii)    where the complainant or a related person is threatened with a weapon, unless authorised | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1947:2` | s 18 | 1947 | 2 | s 18(2) | s 18 | (2)   The National Director of Public Prosecutions referred to in section 10 of the National Prosecuting | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1953:3` | s 18 | 1953 | 3 | s 18(3) | s 18 | (3)   The National Commissioner of the South African Police Service must issue national instructions | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1958:4` | s 18 | 1958 | 4 | s 18(4) | s 18 | (4) | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1959:a` | s 18 | 1959 | a | s 18(4)(a) | s 18(4) | (a)    Failure by a member of the South African Police Service to comply with an obligation | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1967:b` | s 18 | 1967 | b | s 18(4)(b) | s 18(4) | (b)    Unless the Secretariat directs otherwise in any specific case, the South African Police | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1972:5` | s 18 | 1972 | 5 | s 18(5) | s 18 | (5) | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1973:a` | s 18 | 1973 | a | s 18(5)(a) | s 18(5) | (a)    The National Director of Public Prosecutions must submit any prosecution policy and policy | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1978:b` | s 18 | 1978 | b | s 18(5)(b) | s 18(5) | (b)    The National Commissioner of the South African Police Service must submit any national | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1983:c` | s 18 | 1983 | c | s 18(5)(c) | s 18(5) | (c)    The Secretariat must, every six months, submit a report to Parliament regarding the | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1988:d` | s 18 | 1988 | d | s 18(5)(d) | s 18(5) | (d)    The National Commissioner of the South African Police Service must, every six months, | Provisional parent candidate; verify against primary source |
| `DVA:s-18:L1991:iii` | s 18 | 1991 | iii | s 18(5)(d)(iii) | s 18(5)(d) | (iii)     steps taken as a result of recommendations made by the Secretariat. | Provisional parent candidate; verify against primary source |
| `DVA:component:s-18a` | s 18A | 1994 | s 18A | s 18A | Act | — | Component heading |
| `DVA:s-18a:L1996:1` | s 18A | 1996 | 1 | s 18A(1) | s 18A | (1)   The Director-General must issue directives with which clerks of the court must comply in the | Provisional parent candidate; verify against primary source |
| `DVA:s-18a:L2000:2` | s 18A | 2000 | 2 | s 18A(2) | s 18A | (2)   The Minister must submit any directives issued in terms of subsection (1) to Parliament before | Provisional parent candidate; verify against primary source |
| `DVA:s-18a:L2003:3` | s 18A | 2003 | 3 | s 18A(3) | s 18A | (3)   The directives referred to in this section must ensure that adequate disciplinary steps will be | Provisional parent candidate; verify against primary source |
| `DVA:s-18a:L2005:4` | s 18A | 2005 | 4 | s 18A(4) | s 18A | (4)   Any directive issued under this section may be amended or withdrawn in like manner. | Provisional parent candidate; verify against primary source |
| `DVA:component:s-18b` | s 18B | 2008 | s 18B | s 18B | Act | — | Component heading |
| `DVA:s-18b:L2012:1` | s 18B | 2012 | 1 | s 18B(1) | s 18B | (1)   The Directors-General: Health, Social Development, Basic Education, Higher Education and | Hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2015:a` | s 18B | 2015 | a | s 18B(1)(a) | s 18B(1) | (a)   in consultation with the Cabinet members responsible for health, social development, basic | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2019:b` | s 18B | 2019 | b | s 18B(1)(b) | s 18B(1) | (b)   after consultation with the Director-General, National Director of Public Prosecutions and | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2025:2` | s 18B | 2025 | 2 | s 18B(2) | s 18B | (2)   Without limiting the scope of the directives contemplated in subsection (1), the directives must | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2028:a` | s 18B | 2028 | a | s 18B(2)(a) | s 18B(2) | (a)   services to be provided to a complainant who is a child, a person with a disability or an | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2031:b` | s 18B | 2031 | b | s 18B(2)(b) | s 18B(2) | (b)   the manner in which a functionary must deal with a complainant who is a child, a person | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2035:c` | s 18B | 2035 | c | s 18B(2)(c) | s 18B(2) | (c)   services to be provided to a complainant who is an adult person; | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2037:d` | s 18B | 2037 | d | s 18B(2)(d) | s 18B(2) | (d)   the assistance that a member of the South African Police Service or a peace officer who | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2041:e` | s 18B | 2041 | e | s 18B(2)(e) | s 18B(2) | (e)   a public education and communication initiative to educate the public on the provisions of | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2046:f` | s 18B | 2046 | f | s 18B(2)(f) | s 18B(2) | (f)   the designation of accredited shelters; | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2048:g` | s 18B | 2048 | g | s 18B(2)(g) | s 18B(2) | (g)   standards and minimum conditions for the provision of services in accredited shelters; and | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2050:h` | s 18B | 2050 | h | s 18B(2)(h) | s 18B(2) | (h)   the manner in which a risk assessment must be conducted in respect of a complainant to | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2053:3` | s 18B | 2053 | 3 | s 18B(3) | s 18B | (3)   The directives referred to in this section must ensure that adequate disciplinary steps are taken | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:s-18b:L2056:4` | s 18B | 2056 | 4 | s 18B(4) | s 18B | (4)   Any directives issued in   terms of subsection (1) must be submitted to Parliament before those | Paragraph/child hierarchy verified against Act 14/2021 s 24, GG 45824 printed pp. 58–60; commencement 14 Apr 2023. |
| `DVA:component:s-19` | s 19 | 2060 | s 19 | s 19 | Act | — | Component heading |
| `DVA:s-19:L2062:1` | s 19 | 2062 | 1 | s 19(1) | s 19 | (1)   The Minister may make regulations regarding— | Hierarchy/folio checked against Act 14/2021 s 25, GG 45824, printed pp. 60–62; original s 19 checked against Act 116/1998, GG 19537, printed p. 20; s 25 commenced 14 Apr 2023 under Proclamation R.117. ID remains a comparison-transcription snapshot locator. |
| `DVA:s-19:L2064:a` | s 19 | 2064 | a | s 19(1)(a) | s 19(1) | (a)   any form required to be prescribed in terms of this Act; | Hierarchy/folio checked against Act 14/2021 s 25, GG 45824, printed pp. 60–62; original s 19 checked against Act 116/1998, GG 19537, printed p. 20; s 25 commenced 14 Apr 2023 under Proclamation R.117. ID remains a comparison-transcription snapshot locator. |
| `DVA:s-19:L2066:b` | s 19 | 2066 | b | s 19(1)(b) | s 19(1) | (b)   financial assistance to be provided by the State— | Hierarchy/folio checked against Act 14/2021 s 25, GG 45824, printed pp. 60–62; original s 19 checked against Act 116/1998, GG 19537, printed p. 20; s 25 commenced 14 Apr 2023 under Proclamation R.117. ID remains a comparison-transcription snapshot locator. |
| `DVA:s-19:L2068:i` | s 19 | 2068 | i | s 19(1)(b)(i) | s 19(1)(b) | (i)    to a complainant or respondent who does not have the means to pay for fees of any | Hierarchy/folio checked against Act 14/2021 s 25, GG 45824, printed pp. 60–62; original s 19 checked against Act 116/1998, GG 19537, printed p. 20; s 25 commenced 14 Apr 2023 under Proclamation R.117. ID remains a comparison-transcription snapshot locator. |
| `DVA:s-19:L2071:ii` | s 19 | 2071 | ii | s 19(1)(b)(ii) | s 19(1)(b) | (ii)   to a witness who attends any proceedings in terms of this Act; | Hierarchy/folio checked against Act 14/2021 s 25, GG 45824, printed pp. 60–62; original s 19 checked against Act 116/1998, GG 19537, printed p. 20; s 25 commenced 14 Apr 2023 under Proclamation R.117. ID remains a comparison-transcription snapshot locator. |
| `DVA:s-19:L2073:c` | s 19 | 2073 | c | s 19(1)(c) | s 19(1) | (c)   the granting of legal aid at State expense in appropriate cases in consultation with Legal | Hierarchy/folio checked against Act 14/2021 s 25, GG 45824, printed pp. 60–62; original s 19 checked against Act 116/1998, GG 19537, printed p. 20; s 25 commenced 14 Apr 2023 under Proclamation R.117. ID remains a comparison-transcription snapshot locator. |
| `DVA:s-19:L2077:d` | s 19 | 2077 | d | s 19(1)(d) | s 19(1) | (d)   any matter required to be prescribed in terms of this Act; and | Hierarchy/folio checked against Act 14/2021 s 25, GG 45824, printed pp. 60–62; original s 19 checked against Act 116/1998, GG 19537, printed p. 20; s 25 commenced 14 Apr 2023 under Proclamation R.117. ID remains a comparison-transcription snapshot locator. |
| `DVA:s-19:L2079:e` | s 19 | 2079 | e | s 19(1)(e) | s 19(1) | (e)   any other matter which the Minister deems necessary or expedient to prescribe in order to | Hierarchy/folio checked against Act 14/2021 s 25, GG 45824, printed pp. 60–62; original s 19 checked against Act 116/1998, GG 19537, printed p. 20; s 25 commenced 14 Apr 2023 under Proclamation R.117. ID remains a comparison-transcription snapshot locator. |
| `DVA:s-19:L2082:2` | s 19 | 2082 | 2 | s 19(2) | s 19 | (2)    Any regulation made under subsection (1)— | Hierarchy/folio checked against Act 14/2021 s 25, GG 45824, printed pp. 60–62; original s 19 checked against Act 116/1998, GG 19537, printed p. 20; s 25 commenced 14 Apr 2023 under Proclamation R.117. ID remains a comparison-transcription snapshot locator. |
| `DVA:s-19:L2084:a` | s 19 | 2084 | a | s 19(2)(a) | s 19(2) | (a)   must be submitted to Parliament prior to publication thereof in the Gazette; | Hierarchy/folio checked against Act 14/2021 s 25, GG 45824, printed pp. 60–62; original s 19 checked against Act 116/1998, GG 19537, printed p. 20; s 25 commenced 14 Apr 2023 under Proclamation R.117. ID remains a comparison-transcription snapshot locator. |
| `DVA:s-19:L2086:b` | s 19 | 2086 | b | s 19(2)(b) | s 19(2) | (b)   which may result in expenditure for the State, must be made in consultation with the | Hierarchy/folio checked against Act 14/2021 s 25, GG 45824, printed pp. 60–62; original s 19 checked against Act 116/1998, GG 19537, printed p. 20; s 25 commenced 14 Apr 2023 under Proclamation R.117. ID remains a comparison-transcription snapshot locator. |
| `DVA:s-19:L2089:c` | s 19 | 2089 | c | s 19(2)(c) | s 19(2) | (c)   may provide that any person who contravenes a provision thereof or fails to comply | Hierarchy/folio checked against Act 14/2021 s 25, GG 45824, printed pp. 60–62; original s 19 checked against Act 116/1998, GG 19537, printed p. 20; s 25 commenced 14 Apr 2023 under Proclamation R.117. ID remains a comparison-transcription snapshot locator. |
| `DVA:component:s-19a` | s 19A | 2094 | s 19A | s 19A | Act | — | Component heading |
| `DVA:s-19a:L2096:1` | s 19A | 2096 | 1 | s 19A(1) | s 19A | (1) | Provisional parent candidate; verify against primary source |
| `DVA:s-19a:L2097:a` | s 19A | 2097 | a | s 19A(1)(a) | s 19A(1) | (a)   The directives referred to in sections 18A and 18B must be submitted to Parliament within | Provisional parent candidate; verify against primary source |
| `DVA:s-19a:L2100:b` | s 19A | 2100 | b | s 19A(1)(b) | s 19A(1) | (b)   A Director-General who is in terms of section 18A or 18B, responsible for the issuing of | Provisional parent candidate; verify against primary source |
| `DVA:s-19a:L2108:c` | s 19A | 2108 | c | s 19A(1)(c) | s 19A(1) | (c)   The failure to submit the directives referred to in paragraph (a) to Parliament within 12 | Provisional parent candidate; verify against primary source |
| `DVA:s-19a:L2113:2` | s 19A | 2113 | 2 | s 19A(2) | s 19A | (2) | Provisional parent candidate; verify against primary source |
| `DVA:s-19a:L2114:a` | s 19A | 2114 | a | s 19A(2)(a) | s 19A(2) | (a)   The Minister must, in terms of section 19(2) submit regulations that are necessary or | Provisional parent candidate; verify against primary source |
| `DVA:s-19a:L2119:b` | s 19A | 2119 | b | s 19A(2)(b) | s 19A(2) | (b)   The Minister must, in the event of a failure to submit the regulations referred to in | Provisional parent candidate; verify against primary source |
| `DVA:s-19a:L2125:c` | s 19A | 2125 | c | s 19A(2)(c) | s 19A(2) | (c)   The failure to submit the regulations referred to in paragraph (a) to Parliament within 12 | Provisional parent candidate; verify against primary source |
| `DVA:component:s-20` | s 20 | 2131 | s 20 | s 20 | Act | — | Component heading |
| `DVA:component:s-21` | s 21 | 2137 | s 21 | s 21 | Act | — | Component heading |
| `DVA:s-21:L2139:1` | s 21 | 2139 | 1 | s 21(1) | s 21 | (1)   Sections 1, 2, 3, 6 and 7 of the Prevention of Family Violence Act, 1993 (Act 133 of 1993), are | Provisional parent candidate; verify against primary source |
| `DVA:s-21:L2142:2` | s 21 | 2142 | 2 | s 21(2) | s 21 | (2)   Any application made, proceedings instituted or interdict granted in terms of the Act referred to | Provisional parent candidate; verify against primary source |
| `DVA:component:s-22` | s 22 | 2145 | s 22 | s 22 | Act | — | Component heading |
| `DVA:component:schedule` | Schedule | 2150 | Schedule | Schedule | Act | — | Component heading |
| `DVA:schedule:L2181:a` | Schedule | 2181 | a | Schedule(a) | Schedule | (a) by the substitution for subsection (2) of | Provisional parent candidate; verify against primary source |
| `DVA:schedule:L2191:b` | Schedule | 2191 | b | Schedule(b) | Schedule | (b) by the substitution in subsection (5) of | Provisional parent candidate; verify against primary source |
| `DVA:schedule:L2202:i` | Schedule | 2202 | i | Schedule(b)(i) | Schedule(b) | (i) to issue a protection order; or | Provisional parent candidate; verify against primary source |
| `DVA:schedule:L2203:ii` | Schedule | 2203 | ii | Schedule(b)(ii) | Schedule(b) | (ii) to impose any condition or make | Provisional parent candidate; verify against primary source |

## 4. Excluded compound/reference continuations

| Source line | Text | Disposition |
|---:|---|---|
| 803 | `(1)(b)(i) and supporting affidavits to the court.` | Cross-reference continuation, not a new statutory label. |
| 986 | `(3)(a), on the respondent, the clerk of the court must—` | Cross-reference continuation, not a new statutory label. |
| 1001 | `(7)(c), on the complainant, the clerk of the court must—` | Cross-reference continuation, not a new statutory label. |
| 1551 | `(a), be produced at the said enquiry as evidence.` | Cross-reference continuation, not a new statutory label. |

## 5. Remaining B1 work

1. Validate every candidate parent/child path against the promulgated Act/amending instruments and the A1 version register; the hierarchy is still generated from a secondary comparison transcription.
2. Validate the Preamble and Schedule source-unit supplement against the primary Gazette and reconcile any remaining row/locator variance; those units have now been explicitly identified in `b1-preamble-and-schedule-source-units-2026-12-23.md`.
3. Reconcile each unit with legal-effect class, actors, triggers, thresholds, exceptions, discretions, deadlines and consequences.
4. Link each confirmed unit to its Lean declaration(s), positive/negative/boundary tests, unresolved assumptions, reviewer and exact-head CI.
5. Reconcile the 93 ActRule entries to one or more confirmed source units and identify any unit with no corresponding semantic model.

## 6. Acceptance boundary

This register supplies provisional nested-parent candidates, 52 definition parents, 589 labelled candidates and an explicit exclusion record for four cross-reference continuations. The repeated-path check yields **0** duplicate candidate paths after contextual nesting rules. It does **not** close B1: no row is yet marked source-reconciled, legally dispositioned, semantically implemented, tested, reviewed or complete.


## Source-line refresh after Preamble marginal line-number correction — 23 December 2026

The original Act Gazette page image shows that the standalone “S” previously present between the Preamble regard clause and purpose clause was the marginal line number 5 in the side column, not statutory text. The working transcription now omits that artefact. All source-line IDs in this register were regenerated against the corrected 2,228-line transcription; Preamble and Schedule line references are updated in `b1-preamble-and-schedule-source-units-2026-12-23.md`.


## Preamble and Schedule structural supplement — 23 December 2026

The previously unnumbered units are now separately registered: long title, six Preamble recognitions, two constitutional regards, four international regards, three purposes, enacting formula, Arrangement of Sections index, four Schedule parent enactment rows and five operative amendment limbs. See `b1-preamble-and-schedule-source-units-2026-12-23.md`. The supplement maps the Preamble inventories to `Preamble.lean` and the five Schedule amendment limbs to their typed facts/predicates and Verification examples. These are candidate source/semantic anchors; Gazette validation and legal-effect review remain open.


## Section 17(1) penalty hierarchy correction — 23 December 2026

The first B1-to-B2 join found that the two ActRule anchors for s 17(1)(b) and (c) also cite s 17(1)(ii), but the provisional source locator extraction had attached that penalty branch to s 17(1)(d). Review of the source text shows that the penalty branches (i)/(ii) follow the offence list (a)–(d) and are siblings under subsection (1); (aa)/(bb) are nested beneath each penalty branch. The six source rows at lines 1892, 1894, 1897, 1900, 1902 and 1905 have been corrected to `s 17(1)(i)`, `s 17(1)(i)(aa)/(bb)`, `s 17(1)(ii)` and `s 17(1)(ii)(aa)/(bb)`. This corrects the source-unit hierarchy without changing the 589 labelled-unit count.


## Bounded primary-authority validation — section 15 (23 December 2026)

The following candidate hierarchy has been checked against the Act 14/2021 section 20 substitution in Government Gazette 45824, printed folio 54 (official Justice PDF, PDF page 27). Section 20 substitutes DVA section 15 in full. The replacement commenced on 14 April 2023 under Proclamation R.117 of 2023, GG 48419. The parent/child nesting below matches the enacted subsection/paragraph hierarchy. This is a bounded source-unit validation for section 15 only; it does not close the complete B1 register.

| B1 candidate ID | Confirmed statutory unit | Primary Gazette locator | Effective interval | Legal-effect class / source disposition |
|---|---|---|---|---|
| `DVA:s-15:L1853:1` | s 15(1) | Act 14/2021 s 20, GG 45824, printed p. 54 | From 14 Apr 2023 | Discretionary costs power; three disjunctive conduct grounds, with the court's satisfaction threshold. |
| `DVA:s-15:L1857:2` | s 15(2) | Act 14/2021 s 20, GG 45824, printed p. 54 | From 14 Apr 2023 | Mandatory respondent-cost duty, triggered when a final s 6 protection order is issued; parent of (a)–(d). |
| `DVA:s-15:L1860:a` | s 15(2)(a) | Act 14/2021 s 20, GG 45824, printed p. 54 | From 14 Apr 2023 | Mandatory cost head: service of process or documents. |
| `DVA:s-15:L1862:b` | s 15(2)(b) | Act 14/2021 s 20, GG 45824, printed p. 54 | From 14 Apr 2023 | Mandatory cost head: obtaining information under s 5B(1)(b); this cross-reference aligns with the information-provision operation. |
| `DVA:s-15:L1864:c` | s 15(2)(c) | Act 14/2021 s 20, GG 45824, printed p. 54 | From 14 Apr 2023 | Mandatory cost head text says providing information but literally cites s 5B(6); preserve as enacted. Subject/reference mismatch formally represented; interpretation open under U-076. |
| `DVA:s-15:L1866:d` | s 15(2)(d) | Act 14/2021 s 20, GG 45824, printed p. 54 | From 14 Apr 2023 | Mandatory cost head text says removal/disabling but literally cites s 5B(7); preserve as enacted. Subject/reference mismatch formally represented; interpretation open under U-076. |

The s 5B target units are themselves enacted by Act 14/2021 s 10, GG 45824, printed pp. 34–38: s 5B(6) is the removal/disabling order and s 5B(7) the respondent notification duty. The same Act therefore contains both sides of the apparent mismatch. No transposition has been made.

Source collation: `source/section-15-exact-gazette-collation.md`. Typed Lean map: `Section15MandatoryCostHead` and related source-reference/operation declarations in `DomesticViolence/ProceedingsAndCosts.lean`. Exact-head full CI [51440747392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51440747392), code head `61acc0186521cf6ff40fbd6fa0b7c892c19b89e6`, passed.


## Bounded primary-authority validation — sections 10, 11(2) and 13 (23 December 2026)

This slice validates the candidate hierarchy against the principal Act and the exact Act 14/2021 amendment operations. The principal Act commenced on 15 December 1999 (Proc. R.97, GG 20469). Relevant Act 14/2021 substitutions commenced on 14 April 2023 under Proc. R.117, GG 48419.

| B1 candidate ID | Confirmed statutory unit | Primary source locator | Effective interval / operation | Legal-effect class |
|---|---|---|---|---|
| `DVA:s-10:L1737:1` | s 10(1) | Act 14/2021 s 16, GG 45824, printed p. 52 | Substituted subsection; from 14 Apr 2023 | Application entitlement and opposition procedure parent. |
| `DVA:s-10:L1738:a` | s 10(1)(a) | Act 14/2021 s 16, GG 45824, printed p. 52 | From 14 Apr 2023 | Complainant/respondent application entitlement by written notice to other party and court, in prescribed manner. |
| `DVA:s-10:L1742:b` | s 10(1)(b) | Act 14/2021 s 16, GG 45824, printed p. 52 | Inserted by substitution; from 14 Apr 2023 | Opposing party's ten-day written-notice duty to other party and court, with grounds and facts. |
| `DVA:s-10:L1747:2` | s 10(2) | Act 14/2021 s 16, GG 45824, printed p. 52 | Substituted subsection; from 14 Apr 2023 | Court power subject to material change, good cause and proper service; complainant-only free-and-voluntary proviso. |
| `DVA:s-10:L1749:a` | s 10(2)(a) | Act 14/2021 s 16, GG 45824, printed p. 52 | From 14 Apr 2023 | Material-change condition. |
| `DVA:s-10:L1751:b` | s 10(2)(b) | Act 14/2021 s 16, GG 45824, printed p. 52 | From 14 Apr 2023 | Good-cause condition. |
| `DVA:s-10:L1753:c` | s 10(2)(c) | Act 14/2021 s 16, GG 45824, printed p. 52 | From 14 Apr 2023 | Proper-service condition. |
| `DVA:s-10:L1759:3` | s 10(3) | Act 116/1998, GG 19537, printed p. 16 | Original subsection from 15 Dec 1999; retained by Act 14/2021 s 16 | Clerk's prescribed notice duty to complainant and respondent if order varied/set aside. |
| `DVA:s-11:L1791:2` | s 11(2) | Act 14/2021 s 17, GG 45824, printed p. 52 | Substituted subsection; from 14 Apr 2023 | Publication prohibition and discretionary court direction parent. |
| `DVA:s-11:L1792:a` | s 11(2)(a) | Act 14/2021 s 17, GG 45824, printed p. 52 | From 14 Apr 2023 | Absolute identity-publication prohibition; wording “shall” changed to “may” without relaxing the prohibition. |
| `DVA:s-11:L1795:b` | s 11(2)(b) | Act 14/2021 s 17, GG 45824, printed p. 52 | From 14 Apr 2023 | Discretionary interests-of-justice direction; deletion of “further” expands scope; bona fide non-identifying law-report exception retained. |
| `DVA:s-13:L1824:1` | s 13(1) | Act 14/2021 s 19, GG 45824, printed p. 54 | Substituted subsection; from 14 Apr 2023 | Service-of-documents duty parent; immediate service, shared-residence personal service and court-authorised alternative service. |
| `DVA:s-13:L1825:a` | s 13(1)(a) | Act 14/2021 s 19, GG 45824, printed p. 54 | From 14 Apr 2023 | Immediate prescribed service on affected person at residence/business/employment/study by clerk, sheriff or peace officer. |
| `DVA:s-13:L1829:b` | s 13(1)(b) | Act 14/2021 s 19, GG 45824, printed p. 54 | From 14 Apr 2023 | Shared-residence hand-service rule; parent of (i) and (ii). |
| `DVA:s-13:L1832:i` | s 13(1)(b)(i) | Act 14/2021 s 19, GG 45824, printed p. 54 | From 14 Apr 2023 | Personal hand service on respondent for listed application/return-date documents. |
| `DVA:s-13:L1835:ii` | s 13(1)(b)(ii) | Act 14/2021 s 19, GG 45824, printed p. 54 | From 14 Apr 2023 | Personal hand service on complainant for listed final-order documents. |
| `DVA:s-13:L1838:c` | s 13(1)(c) | Act 14/2021 s 19, GG 45824, printed p. 54 | From 14 Apr 2023 | Court-authorised alternative form/manner only where prescribed service cannot be effected. |
| `DVA:s-13:L1843:2` | s 13(2) | Act 116/1998, GG 19537, printed p. 18 | Original subsection from 15 Dec 1999; not substituted by Act 14/2021 s 19 (which replaces s 13(1) only) | Regulatory duty to provide State financial assistance to complainants/respondents without means to pay service fees. |

The original s 10(1) and (2), and original s 11(2), appear in Act 116/1998, GG 19537, printed p. 16. Their original version is preserved in the section-specific versioned Lean models. Act 14/2021 s 16 substitutes only s 10(1) and (2), leaving s 10(3) intact; s 17 substitutes s 11(2); s 19 substitutes only s 13(1), leaving s 13(2) intact. The date boundaries above reflect the general commencement under Proclamation R.117, not the 2022 publication date of the amending Act.

This is a bounded primary-authority validation for these 18 source units. It does not validate s 11(1), every other unit in sections 10–13, or the remaining B1 register. The legal-effect classifications are source-grounded but do not by themselves certify complete Lean coverage. Supporting source notes: section-10-versioned-formalisation-2026-12-23.md; section-11-versioned-publication-formalisation-2026-12-23.md; section-13-2-fee-charged-trigger-2026-12-23.md.


## Bounded primary-authority validation — section 14 (23 December 2026)

B1 candidate `DVA:component:s-14` is confirmed as an unnumbered section body. The original Act 116/1998, GG 19537, printed p. 18, provides the one-sentence permissive entitlement for any party to proceedings under the Act to be represented by a legal representative. The A1 instrument manifest records no amendment operation to s 14 in the currently mapped amending instruments; the provision remains in the current consolidated text. Effective from the principal Act commencement on 15 December 1999. Legal-effect class: permissive procedural entitlement. The term “legal representative” is not defined in s 14; its qualification boundary remains an explicit external legal interface, not a closed class inferred by the B1 locator. Source note: source/section-14-representation-identity-link.md. Current verified code head `61acc0186521cf6ff40fbd6fa0b7c892c19b89e6`; exact-head CI [51440747392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51440747392) passed the identity/qualification model and regressions.


## Bounded primary-authority validation — section 11(1) (23 December 2026)

The s 11(1) candidate hierarchy is confirmed against Act 116/1998, GG 19537, printed p. 16. Act 14/2021 s 17 substitutes s 11(2) only; s 11(1) is not substituted by that operation and remains the original subsection, effective from principal Act commencement on 15 December 1999.

| B1 candidate ID | Confirmed statutory unit | Primary source locator | Hierarchy / legal-effect class |
|---|---|---|---|
| `DVA:s-11:L1764:1` | s 11(1) | Act 116/1998, GG 19537, printed p. 16 | Subsection parent; closed-attendance prohibition with statutory exceptions and proviso. |
| `DVA:s-11:L1765:a` | s 11(1)(a) | Act 116/1998, GG 19537, printed p. 16 | Opening exception clause; parent of the nested permitted-attendee list (a)–(h). |
| `DVA:s-11:L1767:a` | s 11(1)(a), nested list item (a) | Act 116/1998, GG 19537, printed p. 16 | Court officers permitted to attend. |
| `DVA:s-11:L1769:b` | s 11(1)(a), nested list item (b) | Act 116/1998, GG 19537, printed p. 16 | Parties permitted to attend. |
| `DVA:s-11:L1771:c` | s 11(1)(a), nested list item (c) | Act 116/1998, GG 19537, printed p. 16 | Person bringing an application on behalf of complainant under s 4(3). |
| `DVA:s-11:L1774:d` | s 11(1)(a), nested list item (d) | Act 116/1998, GG 19537, printed p. 16 | Legal representative permitted to attend. |
| `DVA:s-11:L1776:e` | s 11(1)(a), nested list item (e) | Act 116/1998, GG 19537, printed p. 16 | Witnesses permitted to attend. |
| `DVA:s-11:L1778:f` | s 11(1)(a), nested list item (f) | Act 116/1998, GG 19537, printed p. 16 | Up to three complainant support persons. |
| `DVA:s-11:L1780:g` | s 11(1)(a), nested list item (g) | Act 116/1998, GG 19537, printed p. 16 | Up to three respondent support persons. |
| `DVA:s-11:L1783:h` | s 11(1)(a), nested list item (h) | Act 116/1998, GG 19537, printed p. 16 | Any other person whom the court permits; followed by interests-of-justice exclusion proviso. |
| `DVA:s-11:L1788:b` | s 11(1)(b) | Act 116/1998, GG 19537, printed p. 16 | Separate non-derogation rule preserving other court powers to hear in camera or exclude persons. |

The source hierarchy rule is contextual: the (a)–(h) attendee list is nested under the opening s 11(1)(a), not treated as siblings of the later s 11(1)(b). This matches the original Gazette layout and syntax. The current Lean models for the attendance cap, interests-of-justice exclusion and s 11(1)(b) preservation remain distinct. This validates the s 11(1) source slice only; AR-066 remains partial pending full subunit/semantic review.


## Bounded primary-authority validation — section 12 (23 December 2026)

The s 12 B1 candidate hierarchy is checked against Act 116/1998, GG 19537, printed p. 16, and Act 14/2021 s 18, GG 45824, printed p. 54. Act 14/2021 s 18 substitutes subsections (1) and (2) only, effective 14 April 2023 under Proclamation R.117, GG 48419; subsection (3) remains the original Act text.

| B1 candidate ID | Confirmed statutory unit | Primary source locator | Effective interval / legal-effect class |
|---|---|---|---|
| `DVA:s-12:L1804:1` | s 12(1) | Act 14/2021 s 18, GG 45824, printed p. 54 | Substituted from 14 Apr 2023; territorial jurisdiction parent. |
| `DVA:s-12:L1806:a` | s 12(1)(a) | Act 14/2021 s 18, GG 45824, printed p. 54 | Complainant connections: permanent/temporary residence, study, business, employment. |
| `DVA:s-12:L1809:b` | s 12(1)(b) | Act 14/2021 s 18, GG 45824, printed p. 54 | Respondent connections: permanent/temporary residence, study, business, employment. |
| `DVA:s-12:L1812:c` | s 12(1)(c) | Act 14/2021 s 18, GG 45824, printed p. 54 | Cause-of-action location gateway, retained in substituted subsection. |
| `DVA:s-12:L1817:2` | s 12(2) | Act 14/2021 s 18, GG 45824, printed p. 54 | Substituted from 14 Apr 2023; no specific minimum period for both (1)(a) and (b). Original rule applied only to (1)(a). |
| `DVA:s-12:L1820:3` | s 12(3) | Act 116/1998, GG 19537, printed p. 16 | Original subsection from 15 Dec 1999; retained by Act 14/2021 s 18; Republic-wide enforceability distinct from issuing-court territorial jurisdiction. |

The original version is checked against the principal Act: no study gateway, and the no-minimum-period rule only for complainant connections under (1)(a). The substituted version adds study for both parties and extends the no-minimum-period rule to both (1)(a) and (b). This B1 validation does not close all section 12 source units or B2 semantic acceptance. Source note: source/section-12-versioned-jurisdiction-formalisation-2026-12-23.md.


## Bounded primary-authority validation — section 16 (23 December 2026)

B1 candidate `DVA:component:s-16` is confirmed as an unnumbered section body. Original DVA s 16 appears in Act 116/1998, GG 19537, printed p. 18, and refers to the Magistrates' Courts Act 1944 and Supreme Court Act 1959. Act 14/2021 s 21, GG 45824, printed p. 54, substitutes the Superior Courts Act 2013 reference while retaining the Magistrates' Courts Act reference. The substitution commenced on 14 April 2023 under Proclamation R.117, GG 48419. Legal-effect class: external appeal/review procedure incorporation by reference. The external procedures themselves remain bounded dependencies. Source note: source/section-16-versioned-appeal-review-formalisation-2026-12-23.md.


## Bounded primary-authority validation — section 17 (23 December 2026)

The current s 17 hierarchy is established by Act 14/2021 s 22, GG 45824, printed p. 56, which substitutes s 17 in full and commenced 14 April 2023 under Proclamation R.117. The original s 17 in Act 116/1998, GG 19537, printed p. 18, was not numbered as subsection (1) and had no subsections (2)–(4). Act 15/2023 s 19, GG 50430, printed p. 22, later substituted only current s 17(1)(d), effective on publication 3 April 2024.

| B1 candidate ID | Confirmed statutory unit | Primary source locator | Effective interval / legal-effect class |
|---|---|---|---|
| `DVA:s-17:L1878:1` | s 17(1) | Act 14/2021 s 22, GG 45824, printed p. 56 | Parent for four offence paragraphs and graduated penalty bands; from 14 Apr 2023. |
| `DVA:s-17:L1880:a` | s 17(1)(a) | Act 14/2021 s 22, GG 45824, printed p. 56 | Contravention of s 7 order/prohibition; first/repeat penalty bands. |
| `DVA:s-17:L1882:b` | s 17(1)(b) | Act 14/2021 s 22, GG 45824, printed p. 56 | Contravention of s 11(2)(a); first/repeat penalty bands. |
| `DVA:s-17:L1884:c` | s 17(1)(c) | Act 14/2021 s 22, GG 45824, printed p. 56 | Failure to comply with s 11(2)(b) direction; first/repeat penalty bands. |
| `DVA:s-17:L1886:d` | s 17(1)(d) | Act 14/2021 s 22, GG 45824, p. 56; Act 15/2023 s 19, GG 50430, p. 22 | Affidavit-only route from 14 Apr 2023; declaration alternative added from 3 Apr 2024. |
| `DVA:s-17:L1892:i` | s 17(1)(i) | Act 14/2021 s 22, GG 45824, printed p. 56 | Penalty branch for paragraph (a). |
| `DVA:s-17:L1894:aa` | s 17(1)(i)(aa) | Act 14/2021 s 22, GG 45824, printed p. 56 | First-conviction fine/imprisonment maximum five years or both. |
| `DVA:s-17:L1897:bb` | s 17(1)(i)(bb) | Act 14/2021 s 22, GG 45824, printed p. 56 | Second/subsequent conviction maximum ten years; fine or imprisonment. |
| `DVA:s-17:L1900:ii` | s 17(1)(ii) | Act 14/2021 s 22, GG 45824, printed p. 56 | Penalty branch for paragraphs (b), (c) and (d). |
| `DVA:s-17:L1902:aa` | s 17(1)(ii)(aa) | Act 14/2021 s 22, GG 45824, printed p. 56 | First-conviction fine/imprisonment maximum two years or both. |
| `DVA:s-17:L1905:bb` | s 17(1)(ii)(bb) | Act 14/2021 s 22, GG 45824, printed p. 56 | Second/subsequent conviction fine/imprisonment maximum four years or both. |
| `DVA:s-17:L1908:2` | s 17(2) | Act 14/2021 s 22, GG 45824, printed p. 56 | New offence/penalty linked to s 5A(3); from 14 Apr 2023. |
| `DVA:s-17:L1912:3` | s 17(3) | Act 14/2021 s 22, GG 45824, printed p. 56 | New electronic communications service provider/employee offence and penalty; from 14 Apr 2023. |
| `DVA:s-17:L1916:a` | s 17(3)(a) | Act 14/2021 s 22, GG 45824, printed p. 56 | Provider fine maximum R10,000. |
| `DVA:s-17:L1918:b` | s 17(3)(b) | Act 14/2021 s 22, GG 45824, printed p. 56 | Employee fine or imprisonment maximum six months or both. |
| `DVA:s-17:L1921:4` | s 17(4) | Act 14/2021 s 22, GG 45824, printed p. 56 | New offence/penalty linked to s 2B(4); from 14 Apr 2023. |

The original s 17 penalty rule applies to offences committed before 14 April 2023: paragraph (a), maximum five years; paragraphs (b)–(d), maximum two years, with fine, imprisonment or both and no repeat-conviction band. The amendment's penalty version is keyed to offence date, not conviction date. The s 17(1)(d) source unit has a further interval split at 3 April 2024 due to Act 15/2023 s 19. Source note: source/section-17-versioned-offence-penalties-2026-12-23.md.
