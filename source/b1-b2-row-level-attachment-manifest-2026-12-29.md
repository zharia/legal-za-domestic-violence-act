# B1-to-B2 row-level attachment manifest — reconciled to complete canonical crosswalk

**Date:** 29 December 2026  
**Purpose:** reproduce the output attachment relation between all current B1 nested-register nodes and the 93-row ActRule candidate join. This is the output relation; the historical 676-row input membership is reconstructed separately in [the 676-row generator/input manifest](b1-b2-676-row-generator-input-manifest-2026-12-29.md).

## Exact inputs

- Current B1 nested register: `source/b1-nested-source-unit-register-2026-12-23.md` — 693 unique source-unit IDs.
- B1–B2 candidate join: `source/b1-b2-candidate-source-unit-id-join-2026-12-23.md` — 93 ActRule rows.
- Three-register crosswalk: `source/b1-locator-to-nested-register-candidate-crosswalk-2026-12-29.md` — 720 one-to-one locator mappings, all with unique canonical statutory IDs.
- The canonical ID is joined by exact destination snapshot ID, not by approximate text or source-line similarity.

## Reproduction method

1. Read each of the 93 AR rows in the candidate join table.
2. Extract every backtick-delimited B1 source-unit ID from its candidate-ID cell.
3. Invert the AR-to-B1 relation to obtain B1 ID → AR IDs. Preserve repeated attachments; do not deduplicate across AR rows.
4. Join every one of the 693 current nested-register IDs to the crosswalk's destination snapshot ID and canonical-ID columns by exact ID equality.
5. Emit every nested-register row, including nodes with no AR attachment.

## Reconciliation result

| Measure | Result |
|---|---:|
| Current nested-register rows | 693 |
| Nested-register IDs with one or more AR attachments | 483 |
| Distinct B1 IDs attached | 483 |
| Nested-register IDs with no AR attachment | 210 |
| AR rows processed | 93 |
| AR rows with at least one candidate B1 ID | 93 |
| Distinct AR IDs represented | 93 |
| B1 IDs attached to more than one AR row | 22 |
| Attached IDs absent from the current nested register | 0 |
| Attached IDs absent from the 720-row canonical crosswalk | 0 |
| Current nested-register IDs without a canonical crosswalk mapping | 0 |

## Important component-versus-operative-unit distinction

The current join attaches both the component and operative sentence for each provision: AR-071 attaches `DVA:component:s-14` and `DVA:s-14:L1849:entitlement`; AR-074 attaches `DVA:component:s-16` and `DVA:s-16:L1872:incorporation`. The two operative nodes are supplemental to the historical 676-row input but are included in the current 693-row output relation. This closes the B1–B2 attachment gap for the sole operative sentences of ss 14 and 16; full element-level semantic and proof/test acceptance remains a separate Stage 1 requirement.

## Complete row-level attachment relation

| B1 nested-register snapshot ID | Canonical statutory ID | Attached ActRule IDs |
|---|---|---|
| `DVA:component:preamble` | `DVA:preamble` | — |
| `DVA:component:s-1` | `DVA:s1` | — |
| `DVA:s-1:L101:1` | `DVA:s1(1)` | — |
| `DVA:s1-def:L103:capture` | `DVA:s1(1):definition-capture` | — |
| `DVA:s-1:L105:a` | `DVA:s1(1):definition-capture(a)` | — |
| `DVA:s-1:L107:b` | `DVA:s1(1):definition-capture(b)` | — |
| `DVA:s1-def:L111:care-giver` | `DVA:s1(1):definition-care-giver` | — |
| `DVA:s1-def:L115:child` | `DVA:s1(1):definition-child` | — |
| `DVA:s1-def:L117:clerk-of-the-court` | `DVA:s1(1):definition-clerk-of-the-court` | — |
| `DVA:s1-def:L120:close-relationship` | `DVA:s1(1):definition-close-relationship` | — |
| `DVA:s-1:L123:a` | `DVA:s1(1):definition-close-relationship(a)` | — |
| `DVA:s-1:L125:b` | `DVA:s1(1):definition-close-relationship(b)` | — |
| `DVA:s-1:L127:c` | `DVA:s1(1):definition-close-relationship(c)` | — |
| `DVA:s-1:L129:d` | `DVA:s1(1):definition-close-relationship(d)` | — |
| `DVA:s-1:L131:e` | `DVA:s1(1):definition-close-relationship(e)` | — |
| `DVA:s1-def:L135:coercive-behaviour` | `DVA:s1(1):definition-coercive-behaviour` | — |
| `DVA:s1-def:L138:communication` | `DVA:s1(1):definition-communication` | — |
| `DVA:s1-def:L142:complainant` | `DVA:s1(1):definition-complainant` | — |
| `DVA:s1-def:L146:controlling-behaviour` | `DVA:s1(1):definition-controlling-behaviour` | — |
| `DVA:s-1:L149:a` | `DVA:s1(1):definition-controlling-behaviour(a)` | — |
| `DVA:s-1:L151:b` | `DVA:s1(1):definition-controlling-behaviour(b)` | — |
| `DVA:s-1:L153:c` | `DVA:s1(1):definition-controlling-behaviour(c)` | — |
| `DVA:s-1:L155:d` | `DVA:s1(1):definition-controlling-behaviour(d)` | — |
| `DVA:s1-def:L157:court` | `DVA:s1(1):definition-court` | — |
| `DVA:s1-def:L159:damage-to-property` | `DVA:s1(1):definition-damage-to-property` | — |
| `DVA:s-1:L161:a` | `DVA:s1(1):definition-damage-to-property(a)` | — |
| `DVA:s-1:L163:b` | `DVA:s1(1):definition-damage-to-property(b)` | — |
| `DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service` | `DVA:s1(1):definition-disclose-by-means-of-an-electronic-communications-service` | — |
| `DVA:s-1:L170:a` | `DVA:s1(1):definition-disclose-by-means-of-an-electronic-communications-service(a)` | — |
| `DVA:s-1:L173:b` | `DVA:s1(1):definition-disclose-by-means-of-an-electronic-communications-service(b)` | — |
| `DVA:s-1:L176:c` | `DVA:s1(1):definition-disclose-by-means-of-an-electronic-communications-service(c)` | — |
| `DVA:s1-def:L180:director-general` | `DVA:s1(1):definition-director-general` | — |
| `DVA:s1-def:L182:disability` | `DVA:s1(1):definition-disability` | — |
| `DVA:s1-def:L186:domestic-relationship` | `DVA:s1(1):definition-domestic-relationship` | — |
| `DVA:s-1:L189:a` | `DVA:s1(1):definition-domestic-relationship(a)` | — |
| `DVA:s-1:L192:b` | `DVA:s1(1):definition-domestic-relationship(b)` | — |
| `DVA:s-1:L196:c` | `DVA:s1(1):definition-domestic-relationship(c)` | — |
| `DVA:s-1:L199:d` | `DVA:s1(1):definition-domestic-relationship(d)` | — |
| `DVA:s-1:L201:e` | `DVA:s1(1):definition-domestic-relationship(e)` | — |
| `DVA:s-1:L204:f` | `DVA:s1(1):definition-domestic-relationship(f)` | — |
| `DVA:s1-def:L206:domestic-violence` | `DVA:s1(1):definition-domestic-violence` | — |
| `DVA:s-1:L208:a` | `DVA:s1(1):definition-domestic-violence(a)` | — |
| `DVA:s-1:L210:b` | `DVA:s1(1):definition-domestic-violence(b)` | — |
| `DVA:s-1:L212:c` | `DVA:s1(1):definition-domestic-violence(c)` | — |
| `DVA:s-1:L214:d` | `DVA:s1(1):definition-domestic-violence(d)` | — |
| `DVA:s-1:L216:e` | `DVA:s1(1):definition-domestic-violence(e)` | — |
| `DVA:s-1:L218:f` | `DVA:s1(1):definition-domestic-violence(f)` | — |
| `DVA:s-1:L220:fA` | `DVA:s1(1):definition-domestic-violence(fa)` | — |
| `DVA:s-1:L222:fB` | `DVA:s1(1):definition-domestic-violence(fb)` | — |
| `DVA:s-1:L224:g` | `DVA:s1(1):definition-domestic-violence(g)` | — |
| `DVA:s-1:L226:h` | `DVA:s1(1):definition-domestic-violence(h)` | — |
| `DVA:s-1:L228:hA` | `DVA:s1(1):definition-domestic-violence(ha)` | — |
| `DVA:s-1:L230:hB` | `DVA:s1(1):definition-domestic-violence(hb)` | — |
| `DVA:s-1:L232:hC` | `DVA:s1(1):definition-domestic-violence(hc)` | — |
| `DVA:s-1:L234:hD` | `DVA:s1(1):definition-domestic-violence(hd)` | — |
| `DVA:s-1:L236:i` | `DVA:s1(1):definition-domestic-violence(i)` | — |
| `DVA:s-1:L238:i` | `DVA:s1(1):definition-domestic-violence(i)(i)` | — |
| `DVA:s-1:L241:ii` | `DVA:s1(1):definition-domestic-violence(i)(ii)` | — |
| `DVA:s-1:L244:j` | `DVA:s1(1):definition-domestic-violence(j)` | — |
| `DVA:s1-def:L250:economic-abuse` | `DVA:s1(1):definition-economic-abuse` | — |
| `DVA:s-1:L252:a` | `DVA:s1(1):definition-economic-abuse(a)` | — |
| `DVA:s-1:L257:b` | `DVA:s1(1):definition-economic-abuse(b)` | — |
| `DVA:s-1:L260:c` | `DVA:s1(1):definition-economic-abuse(c)` | — |
| `DVA:s-1:L262:d` | `DVA:s1(1):definition-economic-abuse(d)` | — |
| `DVA:s-1:L264:i` | `DVA:s1(1):definition-economic-abuse(d)(i)` | — |
| `DVA:s-1:L266:ii` | `DVA:s1(1):definition-economic-abuse(d)(ii)` | — |
| `DVA:s1-def:L269:educator` | `DVA:s1(1):definition-educator` | — |
| `DVA:s1-def:L278:elder-abuse` | `DVA:s1(1):definition-elder-abuse` | — |
| `DVA:s1-def:L281:electronic-communication` | `DVA:s1(1):definition-electronic-communication` | — |
| `DVA:s1-def:L286:electronic-communications-identity-number` | `DVA:s1(1):definition-electronic-communications-identity-number` | — |
| `DVA:s1-def:L289:electronic-communications-network` | `DVA:s1(1):definition-electronic-communications-network` | — |
| `DVA:s1-def:L293:electronic-communications-service` | `DVA:s1(1):definition-electronic-communications-service` | — |
| `DVA:s1-def:L297:electronic-communications-service-provider` | `DVA:s1(1):definition-electronic-communications-service-provider` | — |
| `DVA:s1-def:L301:emergency-monetary-relief` | `DVA:s1(1):definition-emergency-monetary-relief` | — |
| `DVA:s-1:L303:a` | `DVA:s1(1):definition-emergency-monetary-relief(a)` | — |
| `DVA:s-1:L306:i` | `DVA:s1(1):definition-emergency-monetary-relief(a)(i)` | — |
| `DVA:s-1:L308:ii` | `DVA:s1(1):definition-emergency-monetary-relief(a)(ii)` | — |
| `DVA:s-1:L310:iii` | `DVA:s1(1):definition-emergency-monetary-relief(a)(iii)` | — |
| `DVA:s-1:L312:iv` | `DVA:s1(1):definition-emergency-monetary-relief(a)(iv)` | — |
| `DVA:s-1:L314:v` | `DVA:s1(1):definition-emergency-monetary-relief(a)(v)` | — |
| `DVA:s-1:L316:vi` | `DVA:s1(1):definition-emergency-monetary-relief(a)(vi)` | — |
| `DVA:s-1:L318:vii` | `DVA:s1(1):definition-emergency-monetary-relief(a)(vii)` | — |
| `DVA:s-1:L320:b` | `DVA:s1(1):definition-emergency-monetary-relief(b)` | — |
| `DVA:s1-def:L324:emotional-verbal-or-psychological-abuse` | `DVA:s1(1):definition-emotional-verbal-or-psychological-abuse` | — |
| `DVA:s-1:L328:a` | `DVA:s1(1):definition-emotional-verbal-or-psychological-abuse(a)` | — |
| `DVA:s-1:L330:b` | `DVA:s1(1):definition-emotional-verbal-or-psychological-abuse(b)` | — |
| `DVA:s-1:L332:c` | `DVA:s1(1):definition-emotional-verbal-or-psychological-abuse(c)` | — |
| `DVA:s-1:L335:d` | `DVA:s1(1):definition-emotional-verbal-or-psychological-abuse(d)` | — |
| `DVA:s-1:L337:e` | `DVA:s1(1):definition-emotional-verbal-or-psychological-abuse(e)` | — |
| `DVA:s-1:L340:f` | `DVA:s1(1):definition-emotional-verbal-or-psychological-abuse(f)` | — |
| `DVA:s-1:L343:g` | `DVA:s1(1):definition-emotional-verbal-or-psychological-abuse(g)` | — |
| `DVA:s-1:L346:h` | `DVA:s1(1):definition-emotional-verbal-or-psychological-abuse(h)` | — |
| `DVA:s1-def:L348:expose-a-child-to-domestic-violence` | `DVA:s1(1):definition-expose-a-child-to-domestic-violence` | — |
| `DVA:s-1:L350:a` | `DVA:s1(1):definition-expose-a-child-to-domestic-violence(a)` | — |
| `DVA:s-1:L352:b` | `DVA:s1(1):definition-expose-a-child-to-domestic-violence(b)` | — |
| `DVA:s1-def:L354:functionary` | `DVA:s1(1):definition-functionary` | — |
| `DVA:s-1:L356:a` | `DVA:s1(1):definition-functionary(a)` | — |
| `DVA:s-1:L359:b` | `DVA:s1(1):definition-functionary(b)` | — |
| `DVA:s1-def:L361:harassment` | `DVA:s1(1):definition-harassment` | — |
| `DVA:s-1:L363:a` | `DVA:s1(1):definition-harassment(a)` | — |
| `DVA:s-1:L365:i` | `DVA:s1(1):definition-harassment(a)(i)` | — |
| `DVA:s-1:L368:ii` | `DVA:s1(1):definition-harassment(a)(ii)` | — |
| `DVA:s-1:L374:b` | `DVA:s1(1):definition-harassment(b)` | — |
| `DVA:s-1:L377:i` | `DVA:s1(1):definition-harassment(b)(i)` | — |
| `DVA:s-1:L379:ii` | `DVA:s1(1):definition-harassment(b)(ii)` | — |
| `DVA:s-1:L381:c` | `DVA:s1(1):definition-harassment(c)` | — |
| `DVA:s-1:L385:d` | `DVA:s1(1):definition-harassment(d)` | — |
| `DVA:s-1:L387:e` | `DVA:s1(1):definition-harassment(e)` | — |
| `DVA:s-1:L391:f` | `DVA:s1(1):definition-harassment(f)` | — |
| `DVA:s-1:L394:g` | `DVA:s1(1):definition-harassment(g)` | — |
| `DVA:s-1:L397:h` | `DVA:s1(1):definition-harassment(h)` | — |
| `DVA:s-1:L400:i` | `DVA:s1(1):definition-harassment(h)(i)` | — |
| `DVA:s-1:L402:ii` | `DVA:s1(1):definition-harassment(h)(ii)` | — |
| `DVA:s-1:L404:iii` | `DVA:s1(1):definition-harassment(h)(iii)` | — |
| `DVA:s-1:L407:i` | `DVA:s1(1):definition-harassment(i)` | — |
| `DVA:s-1:L410:i` | `DVA:s1(1):definition-harassment(i)(i)` | — |
| `DVA:s-1:L412:ii` | `DVA:s1(1):definition-harassment(i)(ii)` | — |
| `DVA:s-1:L414:iii` | `DVA:s1(1):definition-harassment(i)(iii)` | — |
| `DVA:s-1:L416:iv` | `DVA:s1(1):definition-harassment(i)(iv)` | — |
| `DVA:s1-def:L419:health-care-personnel` | `DVA:s1(1):definition-health-care-personnel` | — |
| `DVA:s1-def:L423:integrated-electronic-repository` | `DVA:s1(1):definition-integrated-electronic-repository` | — |
| `DVA:s1-def:L426:intimidation` | `DVA:s1(1):definition-intimidation` | — |
| `DVA:s-1:L428:a` | `DVA:s1(1):definition-intimidation(a)` | — |
| `DVA:s-1:L430:b` | `DVA:s1(1):definition-intimidation(b)` | — |
| `DVA:s-1:L433:c` | `DVA:s1(1):definition-intimidation(c)` | — |
| `DVA:s-1:L435:d` | `DVA:s1(1):definition-intimidation(d)` | — |
| `DVA:s1-def:L442:medical-practitioner` | `DVA:s1(1):definition-medical-practitioner` | — |
| `DVA:s1-def:L445:member-of-the-south-african-police-service` | `DVA:s1(1):definition-member-of-the-south-african-police-service` | — |
| `DVA:s1-def:L448:minister` | `DVA:s1(1):definition-minister` | — |
| `DVA:s1-def:L450:official-in-the-employ-of-a-public-health-establishment` | `DVA:s1(1):definition-official-in-the-employ-of-a-public-health-establishment` | — |
| `DVA:s-1:L452:a` | `DVA:s1(1):definition-official-in-the-employ-of-a-public-health-establishment(a)` | — |
| `DVA:s-1:L455:b` | `DVA:s1(1):definition-official-in-the-employ-of-a-public-health-establishment(b)` | — |
| `DVA:s1-def:L458:peace-officer` | `DVA:s1(1):definition-peace-officer` | — |
| `DVA:s1-def:L460:physical-abuse` | `DVA:s1(1):definition-physical-abuse` | — |
| `DVA:s-1:L462:a` | `DVA:s1(1):definition-physical-abuse(a)` | — |
| `DVA:s-1:L464:b` | `DVA:s1(1):definition-physical-abuse(b)` | — |
| `DVA:s-1:L466:c` | `DVA:s1(1):definition-physical-abuse(c)` | — |
| `DVA:s-1:L468:i` | `DVA:s1(1):definition-physical-abuse(c)(i)` | — |
| `DVA:s-1:L470:ii` | `DVA:s1(1):definition-physical-abuse(c)(ii)` | — |
| `DVA:s-1:L475:iii` | `DVA:s1(1):definition-physical-abuse(c)(iii)` | — |
| `DVA:s-1:L480:d` | `DVA:s1(1):definition-physical-abuse(d)` | — |
| `DVA:s1-def:L482:prescribed` | `DVA:s1(1):definition-prescribed` | — |
| `DVA:s1-def:L484:protection-order` | `DVA:s1(1):definition-protection-order` | — |
| `DVA:s1-def:L484:section6-interim-exclusion` | `DVA:s1(1):definition-protection-order-section-6-exclusion` | — |
| `DVA:s1-def:L487:related-person` | `DVA:s1(1):definition-related-person` | — |
| `DVA:s1-def:L490:related-person-abuse` | `DVA:s1(1):definition-related-person-abuse` | — |
| `DVA:s-1:L492:a` | `DVA:s1(1):definition-related-person-abuse(a)` | — |
| `DVA:s-1:L495:b` | `DVA:s1(1):definition-related-person-abuse(b)` | — |
| `DVA:s-1:L498:c` | `DVA:s1(1):definition-related-person-abuse(c)` | — |
| `DVA:s-1:L501:d` | `DVA:s1(1):definition-related-person-abuse(d)` | — |
| `DVA:s1-def:L506:residence` | `DVA:s1(1):definition-residence` | — |
| `DVA:s1-def:L506:residence-examples` | `DVA:s1(1):definition-residence-examples` | — |
| `DVA:s1-def:L507:residence-use-condition` | `DVA:s1(1):definition-residence-natural-person-use` | — |
| `DVA:s1-def:L509:respondent` | `DVA:s1(1):definition-respondent` | — |
| `DVA:s-1:L512:a` | `DVA:s1(1):definition-respondent(a)` | — |
| `DVA:s-1:L514:b` | `DVA:s1(1):definition-respondent(b)` | — |
| `DVA:s1-def:L516:common-object` | `DVA:s1(1):definition-respondent-shared-object` | — |
| `DVA:s1-def:L518:sexual-abuse` | `DVA:s1(1):definition-sexual-abuse` | — |
| `DVA:s1-def:L518:sexual-abuse-nonlimitation` | `DVA:s1(1):definition-sexual-abuse-sexual-offence-non-limitation` | — |
| `DVA:s1-def:L522:sexual-harassment` | `DVA:s1(1):definition-sexual-harassment` | — |
| `DVA:s-1:L524:a` | `DVA:s1(1):definition-sexual-harassment(a)` | — |
| `DVA:s-1:L527:b` | `DVA:s1(1):definition-sexual-harassment(b)` | — |
| `DVA:s-1:L531:i` | `DVA:s1(1):definition-sexual-harassment(b)(i)` | — |
| `DVA:s-1:L533:ii` | `DVA:s1(1):definition-sexual-harassment(b)(ii)` | — |
| `DVA:s-1:L539:c` | `DVA:s1(1):definition-sexual-harassment(c)` | — |
| `DVA:s-1:L542:d` | `DVA:s1(1):definition-sexual-harassment(d)` | — |
| `DVA:s1-def:L545:sheriff` | `DVA:s1(1):definition-sheriff` | — |
| `DVA:s1-def:L548:social-worker` | `DVA:s1(1):definition-social-worker` | — |
| `DVA:s1-def:L551:spiritual-abuse` | `DVA:s1(1):definition-spiritual-abuse` | — |
| `DVA:s-1:L553:a` | `DVA:s1(1):definition-spiritual-abuse(a)` | — |
| `DVA:s-1:L556:b` | `DVA:s1(1):definition-spiritual-abuse(b)` | — |
| `DVA:s-1:L560:c` | `DVA:s1(1):definition-spiritual-abuse(c)` | — |
| `DVA:s1-def:L563:third-party-actor` | `DVA:s1(1):definition-third-party-actor` | — |
| `DVA:s-1:L565:a` | `DVA:s1(1):definition-third-party-actor(a)` | — |
| `DVA:s-1:L567:b` | `DVA:s1(1):definition-third-party-actor(b)` | — |
| `DVA:s-1:L570:c` | `DVA:s1(1):definition-third-party-actor(c)` | — |
| `DVA:s-1:L572:i` | `DVA:s1(1):definition-third-party-actor(c)(i)` | — |
| `DVA:s-1:L575:ii` | `DVA:s1(1):definition-third-party-actor(c)(ii)` | — |
| `DVA:s1-def:L578:this-act` | `DVA:s1(1):definition-this-act` | — |
| `DVA:s1-def:L580:weapon` | `DVA:s1(1):definition-weapon` | — |
| `DVA:s-1:L582:a` | `DVA:s1(1):definition-weapon(a)` | — |
| `DVA:s-1:L585:b` | `DVA:s1(1):definition-weapon(b)` | — |
| `DVA:s-1:L588:2` | `DVA:s1(2)` | — |
| `DVA:s-1:L589:a` | `DVA:s1(2)(a)` | — |
| `DVA:s-1:L594:b` | `DVA:s1(2)(b)` | — |
| `DVA:s-1:L597:c` | `DVA:s1(2)(c)` | — |
| `DVA:component:s-2` | `DVA:s2` | — |
| `DVA:s-2:L607:a` | `DVA:s2(a)` | AR-001 |
| `DVA:s-2:L611:b` | `DVA:s2(b)` | AR-001 |
| `DVA:s-2:L614:c` | `DVA:s2(c)` | AR-001 |
| `DVA:component:s-2a` | `DVA:s2a` | — |
| `DVA:s-2a:L621:1` | `DVA:s2a(1)` | AR-002 |
| `DVA:s-2a:L623:a` | `DVA:s2a(1)(a)` | AR-002 |
| `DVA:s-2a:L625:b` | `DVA:s2a(1)(b)` | AR-002 |
| `DVA:s-2a:L627:2` | `DVA:s2a(2)` | AR-003 |
| `DVA:s-2a:L632:a` | `DVA:s2a(2)(a)` | AR-003 |
| `DVA:s-2a:L634:i` | `DVA:s2a(2)(a)(i)` | AR-003 |
| `DVA:s-2a:L637:ii` | `DVA:s2a(2)(a)(ii)` | AR-003 |
| `DVA:s-2a:L639:aa` | `DVA:s2a(2)(a)(ii)(aa)` | AR-003 |
| `DVA:s-2a:L641:bb` | `DVA:s2a(2)(a)(ii)(bb)` | AR-003 |
| `DVA:s-2a:L643:b` | `DVA:s2a(2)(b)` | AR-003 |
| `DVA:s-2a:L645:c` | `DVA:s2a(2)(c)` | AR-003 |
| `DVA:s-2a:L648:3` | `DVA:s2a(3)` | AR-004 |
| `DVA:s-2a:L650:a` | `DVA:s2a(3)(a)` | AR-004 |
| `DVA:s-2a:L654:b` | `DVA:s2a(3)(b)` | AR-004 |
| `DVA:component:s-2b` | `DVA:s2b` | — |
| `DVA:s-2b:L660:1` | `DVA:s2b(1)` | AR-005 |
| `DVA:s-2b:L667:2` | `DVA:s2b(2)` | AR-005 |
| `DVA:s-2b:L669:a` | `DVA:s2b(2)(a)` | AR-005 |
| `DVA:s-2b:L671:b` | `DVA:s2b(2)(b)` | AR-005 |
| `DVA:s-2b:L673:c` | `DVA:s2b(2)(c)` | AR-005 |
| `DVA:s-2b:L676:3` | `DVA:s2b(3)` | AR-006 |
| `DVA:s-2b:L678:a` | `DVA:s2b(3)(a)` | AR-006 |
| `DVA:s-2b:L682:b` | `DVA:s2b(3)(b)` | AR-006 |
| `DVA:s-2b:L685:4` | `DVA:s2b(4)` | AR-007 |
| `DVA:component:s-3` | `DVA:s3` | — |
| `DVA:s-3:L690:1` | `DVA:s3(1)` | AR-008 |
| `DVA:s-3:L694:2` | `DVA:s3(2)` | AR-009 |
| `DVA:s-3:L699:3` | `DVA:s3(3)` | AR-010 |
| `DVA:s-3:L702:a` | `DVA:s3(3)(a)` | AR-010 |
| `DVA:s-3:L704:b` | `DVA:s3(3)(b)` | AR-010 |
| `DVA:s-3:L707:i` | `DVA:s3(3)(b)(i)` | AR-010 |
| `DVA:s-3:L710:ii` | `DVA:s3(3)(b)(ii)` | AR-010 |
| `DVA:s-3:L713:iii` | `DVA:s3(3)(b)(iii)` | AR-010 |
| `DVA:s-3:L717:c` | `DVA:s3(3)(c)` | AR-010 |
| `DVA:component:s-3a` | `DVA:s3a` | — |
| `DVA:s-3a:L723:1` | `DVA:s3a(1)` | AR-011 |
| `DVA:s-3a:L725:a` | `DVA:s3a(1)(a)` | AR-011 |
| `DVA:s-3a:L728:b` | `DVA:s3a(1)(b)` | AR-011 |
| `DVA:s-3a:L733:2` | `DVA:s3a(2)` | AR-012 |
| `DVA:s-3a:L735:a` | `DVA:s3a(2)(a)` | AR-012 |
| `DVA:s-3a:L738:b` | `DVA:s3a(2)(b)` | AR-012 |
| `DVA:component:s-4` | `DVA:s4` | — |
| `DVA:s-4:L745:1` | `DVA:s4(1)` | AR-013 |
| `DVA:s-4:L746:a` | `DVA:s4(1)(a)` | AR-013 |
| `DVA:s-4:L749:b` | `DVA:s4(1)(b)` | AR-013 |
| `DVA:s-4:L750:i` | `DVA:s4(1)(b)(i)` | AR-013 |
| `DVA:s-4:L753:aa` | `DVA:s4(1)(b)(i)(aa)` | AR-013 |
| `DVA:s-4:L755:bb` | `DVA:s4(1)(b)(i)(bb)` | AR-013 |
| `DVA:s-4:L759:ii` | `DVA:s4(1)(b)(ii)` | AR-013 |
| `DVA:s-4:L763:2` | `DVA:s4(2)` | AR-014 |
| `DVA:s-4:L767:a` | `DVA:s4(2)(a)` | AR-014 |
| `DVA:s-4:L769:b` | `DVA:s4(2)(b)` | AR-014 |
| `DVA:s-4:L772:3` | `DVA:s4(3)` | AR-015 |
| `DVA:s-4:L773:a` | `DVA:s4(3)(a)` | AR-015 |
| `DVA:s-4:L777:b` | `DVA:s4(3)(b)` | AR-015 |
| `DVA:s-4:L780:i` | `DVA:s4(3)(b)(i)` | AR-015 |
| `DVA:s-4:L783:ii` | `DVA:s4(3)(b)(ii)` | AR-015 |
| `DVA:s-4:L785:4` | `DVA:s4(4)` | AR-016 |
| `DVA:s-4:L789:5` | `DVA:s4(5)` | AR-017 |
| `DVA:s-4:L794:6` | `DVA:s4(6)` | AR-017 |
| `DVA:s-4:L797:7` | `DVA:s4(7)` | AR-018 |
| `DVA:s-4:L798:a` | `DVA:s4(7)(a)` | AR-018 |
| `DVA:s-4:L802:b` | `DVA:s4(7)(b)` | AR-018 |
| `DVA:component:s-4a` | `DVA:s4a` | — |
| `DVA:s-4a:L808:1` | `DVA:s4a(1)` | AR-019 |
| `DVA:s-4a:L810:a` | `DVA:s4a(1)(a)` | AR-019 |
| `DVA:s-4a:L814:b` | `DVA:s4a(1)(b)` | AR-019 |
| `DVA:s-4a:L818:2` | `DVA:s4a(2)` | AR-019 |
| `DVA:s-4a:L820:a` | `DVA:s4a(2)(a)` | AR-019 |
| `DVA:s-4a:L822:b` | `DVA:s4a(2)(b)` | AR-019 |
| `DVA:s-4a:L825:3` | `DVA:s4a(3)` | AR-019 |
| `DVA:s-4a:L828:4` | `DVA:s4a(4)` | AR-019 |
| `DVA:s-4a:L831:5` | `DVA:s4a(5)` | AR-020 |
| `DVA:s-4a:L836:6` | `DVA:s4a(6)` | AR-020 |
| `DVA:s-4a:L839:a` | `DVA:s4a(6)(a)` | AR-020 |
| `DVA:s-4a:L842:b` | `DVA:s4a(6)(b)` | AR-020 |
| `DVA:s-4a:L846:7` | `DVA:s4a(7)` | AR-020, AR-021 |
| `DVA:s-4a:L851:a` | `DVA:s4a(7)(a)` | AR-020, AR-021 |
| `DVA:s-4a:L855:b` | `DVA:s4a(7)(b)` | AR-020, AR-021 |
| `DVA:s-4a:L858:c` | `DVA:s4a(7)(c)` | AR-020, AR-021 |
| `DVA:s-4a:L860:i` | `DVA:s4a(7)(c)(i)` | AR-020, AR-021 |
| `DVA:s-4a:L863:ii` | `DVA:s4a(7)(c)(ii)` | AR-020, AR-021 |
| `DVA:s-4a:L867:8` | `DVA:s4a(8)` | AR-020 |
| `DVA:s-4a:L871:9` | `DVA:s4a(9)` | AR-022 |
| `DVA:s-4a:L873:a` | `DVA:s4a(9)(a)` | AR-022 |
| `DVA:s-4a:L875:i` | `DVA:s4a(9)(a)(i)` | AR-022 |
| `DVA:s-4a:L877:ii` | `DVA:s4a(9)(a)(ii)` | AR-022 |
| `DVA:s-4a:L881:iii` | `DVA:s4a(9)(a)(iii)` | AR-022 |
| `DVA:s-4a:L883:b` | `DVA:s4a(9)(b)` | AR-022 |
| `DVA:s-4a:L889:10` | `DVA:s4a(10)` | AR-021, AR-022 |
| `DVA:s-4a:L892:11` | `DVA:s4a(11)` | AR-022 |
| `DVA:s-4a:L896:12` | `DVA:s4a(12)` | AR-023 |
| `DVA:component:s-5` | `DVA:s5` | — |
| `DVA:s-5:L903:1` | `DVA:s5(1)` | AR-024 |
| `DVA:s-5:L908:1A` | `DVA:s5:(1a)` | AR-024 |
| `DVA:s-5:L911:a` | `DVA:s5:(1a)(a)` | AR-024 |
| `DVA:s-5:L916:b` | `DVA:s5:(1a)(b)` | AR-024 |
| `DVA:s-5:L921:2` | `DVA:s5(2)` | AR-025 |
| `DVA:s-5:L923:a` | `DVA:s5(2)(a)` | AR-025 |
| `DVA:s-5:L925:i` | `DVA:s5(2)(a)(i)` | AR-025 |
| `DVA:s-5:L927:ii` | `DVA:s5(2)(a)(ii)` | AR-025 |
| `DVA:s-5:L930:b` | `DVA:s5(2)(b)` | AR-025 |
| `DVA:s-5:L937:3` | `DVA:s5(3)` | AR-026 |
| `DVA:s-5:L938:a` | `DVA:s5(3)(a)` | AR-026 |
| `DVA:s-5:L940:i` | `DVA:s5(3)(a)(i)` | AR-026 |
| `DVA:s-5:L943:ii` | `DVA:s5(3)(a)(ii)` | AR-026 |
| `DVA:s-5:L945:iii` | `DVA:s5(3)(a)(iii)` | AR-026 |
| `DVA:s-5:L950:b` | `DVA:s5(3)(b)` | AR-026 |
| `DVA:s-5:L953:c` | `DVA:s5(3)(c)` | AR-026 |
| `DVA:s-5:L955:i` | `DVA:s5(3)(c)(i)` | AR-026 |
| `DVA:s-5:L957:ii` | `DVA:s5(3)(c)(ii)` | AR-026 |
| `DVA:s-5:L959:4` | `DVA:s5(4)` | AR-026 |
| `DVA:s-5:L960:a` | `DVA:s5(4)(a)` | AR-026 |
| `DVA:s-5:L966:b` | `DVA:s5(4)(b)` | AR-026 |
| `DVA:s-5:L969:c` | `DVA:s5(4)(c)` | AR-026 |
| `DVA:s-5:L973:5` | `DVA:s5(5)` | AR-027 |
| `DVA:s-5:L974:a` | `DVA:s5(5)(a)` | AR-027 |
| `DVA:s-5:L980:b` | `DVA:s5(5)(b)` | AR-027 |
| `DVA:s-5:L982:6` | `DVA:s5(6)` | AR-028 |
| `DVA:s-5:L985:7` | `DVA:s5(7)` | AR-026 |
| `DVA:s-5:L988:a` | `DVA:s5(7)(a)` | AR-026 |
| `DVA:s-5:L990:b` | `DVA:s5(7)(b)` | AR-026 |
| `DVA:s-5:L992:c` | `DVA:s5(7)(c)` | AR-026 |
| `DVA:s-5:L994:i` | `DVA:s5(7)(c)(i)` | AR-026 |
| `DVA:s-5:L996:ii` | `DVA:s5(7)(c)(ii)` | AR-026 |
| `DVA:s-5:L1000:8` | `DVA:s5(8)` | AR-026 |
| `DVA:s-5:L1003:a` | `DVA:s5(8)(a)` | AR-026 |
| `DVA:s-5:L1005:b` | `DVA:s5(8)(b)` | AR-026 |
| `DVA:s-5:L1009:9` | `DVA:s5(9)` | AR-028 |
| `DVA:component:s-5a` | `DVA:s5a` | — |
| `DVA:s-5a:L1016:1` | `DVA:s5a(1)` | AR-029 |
| `DVA:s-5a:L1021:2` | `DVA:s5a(2)` | AR-030 |
| `DVA:s-5a:L1022:a` | `DVA:s5a(2)(a)` | AR-030 |
| `DVA:s-5a:L1025:b` | `DVA:s5a(2)(b)` | AR-030 |
| `DVA:s-5a:L1027:i` | `DVA:s5a(2)(b)(i)` | AR-030 |
| `DVA:s-5a:L1030:ii` | `DVA:s5a(2)(b)(ii)` | AR-030 |
| `DVA:s-5a:L1033:3` | `DVA:s5a(3)` | AR-030 |
| `DVA:s-5a:L1036:a` | `DVA:s5a(3)(a)` | AR-030 |
| `DVA:s-5a:L1038:b` | `DVA:s5a(3)(b)` | AR-030 |
| `DVA:s-5a:L1041:c` | `DVA:s5a(3)(c)` | AR-030 |
| `DVA:s-5a:L1043:d` | `DVA:s5a(3)(d)` | AR-030 |
| `DVA:component:s-5b` | `DVA:s5b` | — |
| `DVA:s-5b:L1049:1` | `DVA:s5b(1)` | AR-031 |
| `DVA:s-5b:L1053:a` | `DVA:s5b(1)(a)` | AR-031 |
| `DVA:s-5b:L1056:b` | `DVA:s5b(1)(b)` | AR-031 |
| `DVA:s-5b:L1060:i` | `DVA:s5b(1)(b)(i)` | AR-031 |
| `DVA:s-5b:L1063:ii` | `DVA:s5b(1)(b)(ii)` | AR-031 |
| `DVA:s-5b:L1066:iii` | `DVA:s5b(1)(b)(iii)` | AR-031 |
| `DVA:s-5b:L1070:iv` | `DVA:s5b(1)(b)(iv)` | AR-031 |
| `DVA:s-5b:L1075:v` | `DVA:s5b(1)(b)(v)` | AR-031 |
| `DVA:s-5b:L1080:vi` | `DVA:s5b(1)(b)(vi)` | AR-031 |
| `DVA:s-5b:L1083:aa` | `DVA:s5b(1)(b)(vi)(aa)` | AR-031 |
| `DVA:s-5b:L1086:bb` | `DVA:s5b(1)(b)(vi)(bb)` | AR-031 |
| `DVA:s-5b:L1089:2` | `DVA:s5b(2)` | AR-032 |
| `DVA:s-5b:L1094:3` | `DVA:s5b(3)` | AR-032 |
| `DVA:s-5b:L1095:a` | `DVA:s5b(3)(a)` | AR-032 |
| `DVA:s-5b:L1099:b` | `DVA:s5b(3)(b)` | AR-032 |
| `DVA:s-5b:L1102:i` | `DVA:s5b(3)(b)(i)` | AR-032 |
| `DVA:s-5b:L1106:ii` | `DVA:s5b(3)(b)(ii)` | AR-032 |
| `DVA:s-5b:L1108:aa` | `DVA:s5b(3)(b)(ii)(aa)` | AR-032 |
| `DVA:s-5b:L1111:bb` | `DVA:s5b(3)(b)(ii)(bb)` | AR-032 |
| `DVA:s-5b:L1114:cc` | `DVA:s5b(3)(b)(ii)(cc)` | AR-032 |
| `DVA:s-5b:L1117:4` | `DVA:s5b(4)` | AR-032 |
| `DVA:s-5b:L1119:a` | `DVA:s5b(4)(a)` | AR-032 |
| `DVA:s-5b:L1121:b` | `DVA:s5b(4)(b)` | AR-032 |
| `DVA:s-5b:L1124:c` | `DVA:s5b(4)(c)` | AR-032 |
| `DVA:s-5b:L1126:d` | `DVA:s5b(4)(d)` | AR-032 |
| `DVA:s-5b:L1129:5` | `DVA:s5b(5)` | AR-032 |
| `DVA:s-5b:L1130:a` | `DVA:s5b(5)(a)` | AR-032 |
| `DVA:s-5b:L1136:b` | `DVA:s5b(5)(b)` | AR-032 |
| `DVA:s-5b:L1139:6` | `DVA:s5b(6)` | AR-033 |
| `DVA:s-5b:L1140:a` | `DVA:s5b(6)(a)` | AR-033 |
| `DVA:s-5b:L1146:b` | `DVA:s5b(6)(b)` | AR-033 |
| `DVA:s-5b:L1152:c` | `DVA:s5b(6)(c)` | AR-033 |
| `DVA:s-5b:L1158:d` | `DVA:s5b(6)(d)` | AR-033 |
| `DVA:s-5b:L1162:7` | `DVA:s5b(7)` | AR-034 |
| `DVA:s-5b:L1166:a` | `DVA:s5b(7)(a)` | AR-034 |
| `DVA:s-5b:L1168:b` | `DVA:s5b(7)(b)` | AR-034 |
| `DVA:s-5b:L1170:c` | `DVA:s5b(7)(c)` | AR-034 |
| `DVA:s-5b:L1172:8` | `DVA:s5b(8)` | AR-035 |
| `DVA:s-5b:L1174:a` | `DVA:s5b(8)(a)` | AR-035 |
| `DVA:s-5b:L1178:b` | `DVA:s5b(8)(b)` | AR-035 |
| `DVA:s-5b:L1181:i` | `DVA:s5b(8)(b)(i)` | AR-035 |
| `DVA:s-5b:L1183:ii` | `DVA:s5b(8)(b)(ii)` | AR-035 |
| `DVA:s-5b:L1185:iii` | `DVA:s5b(8)(b)(iii)` | AR-035 |
| `DVA:s-5b:L1187:iv` | `DVA:s5b(8)(b)(iv)` | AR-035 |
| `DVA:s-5b:L1190:c` | `DVA:s5b(8)(c)` | AR-035 |
| `DVA:s-5b:L1194:d` | `DVA:s5b(8)(d)` | AR-035 |
| `DVA:s-5b:L1198:9` | `DVA:s5b(9)` | AR-036 |
| `DVA:s-5b:L1201:a` | `DVA:s5b(9)(a)` | AR-036 |
| `DVA:s-5b:L1203:b` | `DVA:s5b(9)(b)` | AR-036 |
| `DVA:s-5b:L1205:c` | `DVA:s5b(9)(c)` | AR-036 |
| `DVA:s-5b:L1208:10` | `DVA:s5b(10)` | AR-037 |
| `DVA:s-5b:L1209:a` | `DVA:s5b(10)(a)` | AR-037 |
| `DVA:s-5b:L1215:b` | `DVA:s5b(10)(b)` | AR-037 |
| `DVA:s-5b:L1217:i` | `DVA:s5b(10)(b)(i)` | AR-037 |
| `DVA:s-5b:L1219:ii` | `DVA:s5b(10)(b)(ii)` | AR-037 |
| `DVA:s-5b:L1223:c` | `DVA:s5b(10)(c)` | AR-037 |
| `DVA:s-5b:L1228:d` | `DVA:s5b(10)(d)` | AR-037 |
| `DVA:s-5b:L1231:11` | `DVA:s5b(11)` | AR-038 |
| `DVA:s-5b:L1234:a` | `DVA:s5b(11)(a)` | AR-038 |
| `DVA:s-5b:L1239:b` | `DVA:s5b(11)(b)` | AR-038 |
| `DVA:s-5b:L1242:c` | `DVA:s5b(11)(c)` | AR-038 |
| `DVA:s-5b:L1245:d` | `DVA:s5b(11)(d)` | AR-038 |
| `DVA:s-5b:L1247:12` | `DVA:s5b(12)` | AR-033 |
| `DVA:component:s-5c` | `DVA:s5c` | — |
| `DVA:s-5c:L1254:1` | `DVA:s5c(1)` | AR-039 |
| `DVA:s-5c:L1259:2` | `DVA:s5c(2)` | AR-040 |
| `DVA:s-5c:L1263:a` | `DVA:s5c(2)(a)` | AR-040 |
| `DVA:s-5c:L1265:b` | `DVA:s5c(2)(b)` | AR-040 |
| `DVA:s-5c:L1267:c` | `DVA:s5c(2)(c)` | AR-040 |
| `DVA:s-5c:L1269:3` | `DVA:s5c(3)` | AR-041 |
| `DVA:s-5c:L1271:a` | `DVA:s5c(3)(a)` | AR-041 |
| `DVA:s-5c:L1273:b` | `DVA:s5c(3)(b)` | AR-041 |
| `DVA:s-5c:L1277:c` | `DVA:s5c(3)(c)` | AR-041 |
| `DVA:component:s-6` | `DVA:s6` | — |
| `DVA:s-6:L1286:1` | `DVA:s6(1)` | AR-042 |
| `DVA:s-6:L1289:a` | `DVA:s6(1)(a)` | AR-042 |
| `DVA:s-6:L1291:b` | `DVA:s6(1)(b)` | AR-042 |
| `DVA:s-6:L1296:1A` | `DVA:s6:(1a)` | AR-043 |
| `DVA:s-6:L1300:a` | `DVA:s6:(1a)(a)` | AR-043 |
| `DVA:s-6:L1302:b` | `DVA:s6:(1a)(b)` | AR-043 |
| `DVA:s-6:L1308:2` | `DVA:s6(2)` | AR-044 |
| `DVA:s-6:L1311:a` | `DVA:s6(2)(a)` | AR-044 |
| `DVA:s-6:L1313:b` | `DVA:s6(2)(b)` | AR-044 |
| `DVA:s-6:L1316:c` | `DVA:s6(2)(c)` | AR-044 |
| `DVA:s-6:L1318:i` | `DVA:s6(2)(c)(i)` | AR-044 |
| `DVA:s-6:L1323:ii` | `DVA:s6(2)(c)(ii)` | AR-044 |
| `DVA:s-6:L1325:2A` | `DVA:s6:(2a)` | AR-045 |
| `DVA:s-6:L1326:a` | `DVA:s6:(2a)(a)` | AR-045 |
| `DVA:s-6:L1331:i` | `DVA:s6:(2a)(a)(i)` | AR-045 |
| `DVA:s-6:L1333:ii` | `DVA:s6:(2a)(a)(ii)` | AR-045 |
| `DVA:s-6:L1337:b` | `DVA:s6:(2a)(b)` | AR-045 |
| `DVA:s-6:L1340:2B` | `DVA:s6:(2b)` | AR-045 |
| `DVA:s-6:L1341:a` | `DVA:s6:(2b)(a)` | AR-045 |
| `DVA:s-6:L1346:i` | `DVA:s6:(2b)(a)(i)` | AR-045 |
| `DVA:s-6:L1348:ii` | `DVA:s6:(2b)(a)(ii)` | AR-045 |
| `DVA:s-6:L1350:b` | `DVA:s6:(2b)(b)` | AR-045 |
| `DVA:s-6:L1353:3` | `DVA:s6(3)` | AR-044 |
| `DVA:s-6:L1354:a` | `DVA:s6(3)(a)` | AR-044 |
| `DVA:s-6:L1357:b` | `DVA:s6(3)(b)` | AR-044 |
| `DVA:s-6:L1363:a` | `DVA:s6(3)(b)(a)` | AR-044 |
| `DVA:s-6:L1365:b` | `DVA:s6(3)(b)(b)` | AR-044 |
| `DVA:s-6:L1370:4` | `DVA:s6(4)` | AR-044 |
| `DVA:s-6:L1374:5` | `DVA:s6(5)` | AR-046 |
| `DVA:s-6:L1376:a` | `DVA:s6(5)(a)` | AR-046 |
| `DVA:s-6:L1379:b` | `DVA:s6(5)(b)` | AR-046 |
| `DVA:s-6:L1384:6` | `DVA:s6(6)` | AR-046 |
| `DVA:s-6:L1385:a` | `DVA:s6(6)(a)` | AR-046 |
| `DVA:s-6:L1389:b` | `DVA:s6(6)(b)` | AR-046 |
| `DVA:s-6:L1391:i` | `DVA:s6(6)(b)(i)` | AR-046 |
| `DVA:s-6:L1393:ii` | `DVA:s6(6)(b)(ii)` | AR-046 |
| `DVA:s-6:L1395:iii` | `DVA:s6(6)(b)(iii)` | AR-046 |
| `DVA:s-6:L1397:aa` | `DVA:s6(6)(b)(iii)(aa)` | AR-046 |
| `DVA:s-6:L1399:bb` | `DVA:s6(6)(b)(iii)(bb)` | AR-046 |
| `DVA:s-6:L1403:7` | `DVA:s6(7)` | AR-047 |
| `DVA:s-6:L1406:a` | `DVA:s6(7)(a)` | AR-047 |
| `DVA:s-6:L1409:b` | `DVA:s6(7)(b)` | AR-047 |
| `DVA:component:s-6a` | `DVA:s6a` | — |
| `DVA:s-6a:L1415:1` | `DVA:s6a(1)` | AR-048 |
| `DVA:s-6a:L1418:2` | `DVA:s6a(2)` | AR-049 |
| `DVA:s-6a:L1419:a` | `DVA:s6a(2)(a)` | AR-049 |
| `DVA:s-6a:L1423:b` | `DVA:s6a(2)(b)` | AR-049 |
| `DVA:s-6a:L1425:i` | `DVA:s6a(2)(b)(i)` | AR-049 |
| `DVA:s-6a:L1428:ii` | `DVA:s6a(2)(b)(ii)` | AR-049 |
| `DVA:s-6a:L1431:iii` | `DVA:s6a(2)(b)(iii)` | AR-049 |
| `DVA:s-6a:L1433:iv` | `DVA:s6a(2)(b)(iv)` | AR-049 |
| `DVA:s-6a:L1437:3` | `DVA:s6a(3)` | AR-049 |
| `DVA:s-6a:L1442:a` | `DVA:s6a(3)(a)` | AR-049 |
| `DVA:s-6a:L1444:b` | `DVA:s6a(3)(b)` | AR-049 |
| `DVA:s-6a:L1446:c` | `DVA:s6a(3)(c)` | AR-049 |
| `DVA:s-6a:L1449:d` | `DVA:s6a(3)(d)` | AR-049 |
| `DVA:s-6a:L1452:e` | `DVA:s6a(3)(e)` | AR-049 |
| `DVA:s-6a:L1454:f` | `DVA:s6a(3)(f)` | AR-049 |
| `DVA:s-6a:L1456:g` | `DVA:s6a(3)(g)` | AR-049 |
| `DVA:s-6a:L1458:h` | `DVA:s6a(3)(h)` | AR-049 |
| `DVA:s-6a:L1462:i` | `DVA:s6a(3)(i)` | AR-049 |
| `DVA:s-6a:L1464:j` | `DVA:s6a(3)(j)` | AR-049 |
| `DVA:component:s-7` | `DVA:s7` | — |
| `DVA:s-7:L1471:1` | `DVA:s7(1)` | AR-050 |
| `DVA:s-7:L1474:a` | `DVA:s7(1)(a)` | AR-050 |
| `DVA:s-7:L1476:b` | `DVA:s7(1)(b)` | AR-050 |
| `DVA:s-7:L1478:c` | `DVA:s7(1)(c)` | AR-050, AR-051 |
| `DVA:s-7:L1482:d` | `DVA:s7(1)(d)` | AR-050 |
| `DVA:s-7:L1484:e` | `DVA:s7(1)(e)` | AR-050 |
| `DVA:s-7:L1486:f` | `DVA:s7(1)(f)` | AR-050 |
| `DVA:s-7:L1488:g` | `DVA:s7(1)(g)` | AR-050 |
| `DVA:s-7:L1492:gA` | `DVA:s7(1)(ga)` | AR-050 |
| `DVA:s-7:L1495:h` | `DVA:s7(1)(h)` | AR-050 |
| `DVA:s-7:L1498:2` | `DVA:s7(2)` | AR-050 |
| `DVA:s-7:L1501:a` | `DVA:s7(2)(a)` | AR-050 |
| `DVA:s-7:L1503:i` | `DVA:s7(2)(a)(i)` | AR-050 |
| `DVA:s-7:L1506:ii` | `DVA:s7(2)(a)(ii)` | AR-050 |
| `DVA:s-7:L1509:b` | `DVA:s7(2)(b)` | AR-050 |
| `DVA:s-7:L1514:3` | `DVA:s7(3)` | AR-051 |
| `DVA:s-7:L1518:4` | `DVA:s7(4)` | AR-051 |
| `DVA:s-7:L1522:4A` | `DVA:s7:(4a)` | AR-052 |
| `DVA:s-7:L1523:a` | `DVA:s7:(4a)(a)` | AR-052 |
| `DVA:s-7:L1531:b` | `DVA:s7:(4a)(b)` | AR-052 |
| `DVA:s-7:L1537:c` | `DVA:s7:(4a)(c)` | AR-052 |
| `DVA:s-7:L1540:d` | `DVA:s7:(4a)(d)` | AR-052 |
| `DVA:s-7:L1547:e` | `DVA:s7:(4a)(e)` | AR-052 |
| `DVA:s-7:L1553:5` | `DVA:s7(5)` | AR-053 |
| `DVA:s-7:L1554:a` | `DVA:s7(5)(a)` | AR-053 |
| `DVA:s-7:L1559:b` | `DVA:s7(5)(b)` | AR-053 |
| `DVA:s-7:L1564:c` | `DVA:s7(5)(c)` | AR-053 |
| `DVA:s-7:L1569:6` | `DVA:s7(6)` | AR-053 |
| `DVA:s-7:L1571:a` | `DVA:s7(6)(a)` | AR-053 |
| `DVA:s-7:L1573:b` | `DVA:s7(6)(b)` | AR-053 |
| `DVA:s-7:L1575:7` | `DVA:s7(7)` | AR-054 |
| `DVA:s-7:L1576:a` | `DVA:s7(7)(a)` | AR-054 |
| `DVA:s-7:L1578:i` | `DVA:s7(7)(a)(i)` | AR-054 |
| `DVA:s-7:L1580:ii` | `DVA:s7(7)(a)(ii)` | AR-054 |
| `DVA:s-7:L1585:b` | `DVA:s7(7)(b)` | AR-054 |
| `DVA:component:s-8` | `DVA:s8` | — |
| `DVA:s-8:L1594:1` | `DVA:s8(1)` | AR-055 |
| `DVA:s-8:L1597:a` | `DVA:s8(1)(a)` | AR-055 |
| `DVA:s-8:L1600:b` | `DVA:s8(1)(b)` | AR-055 |
| `DVA:s-8:L1604:2` | `DVA:s8(2)` | AR-055 |
| `DVA:s-8:L1607:3` | `DVA:s8(3)` | AR-056 |
| `DVA:s-8:L1611:a` | `DVA:s8(3)(a)` | AR-056 |
| `DVA:s-8:L1613:b` | `DVA:s8(3)(b)` | AR-056 |
| `DVA:s-8:L1615:4` | `DVA:s8(4)` | AR-057 |
| `DVA:s-8:L1616:a` | `DVA:s8(4)(a)` | AR-057 |
| `DVA:s-8:L1621:b` | `DVA:s8(4)(b)` | AR-057 |
| `DVA:s-8:L1626:c` | `DVA:s8(4)(c)` | AR-057 |
| `DVA:s-8:L1629:i` | `DVA:s8(4)(c)(i)` | AR-057 |
| `DVA:s-8:L1632:ii` | `DVA:s8(4)(c)(ii)` | AR-057 |
| `DVA:s-8:L1636:iii` | `DVA:s8(4)(c)(iii)` | AR-057 |
| `DVA:s-8:L1640:d` | `DVA:s8(4)(d)` | AR-057 |
| `DVA:s-8:L1646:5` | `DVA:s8(5)` | AR-058 |
| `DVA:s-8:L1649:a` | `DVA:s8(5)(a)` | AR-058 |
| `DVA:s-8:L1652:b` | `DVA:s8(5)(b)` | AR-058 |
| `DVA:s-8:L1654:c` | `DVA:s8(5)(c)` | AR-058 |
| `DVA:s-8:L1656:d` | `DVA:s8(5)(d)` | AR-058 |
| `DVA:s-8:L1660:6` | `DVA:s8(6)` | AR-058 |
| `DVA:component:s-9` | `DVA:s9` | — |
| `DVA:s-9:L1668:1` | `DVA:s9(1)` | AR-059 |
| `DVA:s-9:L1674:a` | `DVA:s9(1)(a)` | AR-059 |
| `DVA:s-9:L1678:b` | `DVA:s9(1)(b)` | AR-059 |
| `DVA:s-9:L1681:i` | `DVA:s9(1)(b)(i)` | AR-059 |
| `DVA:s-9:L1683:ii` | `DVA:s9(1)(b)(ii)` | AR-059 |
| `DVA:s-9:L1685:iii` | `DVA:s9(1)(b)(iii)` | AR-059 |
| `DVA:s-9:L1687:2` | `DVA:s9(2)` | AR-060 |
| `DVA:s-9:L1694:3` | `DVA:s9(3)` | AR-060 |
| `DVA:s-9:L1697:a` | `DVA:s9(3)(a)` | AR-060 |
| `DVA:s-9:L1700:b` | `DVA:s9(3)(b)` | AR-060 |
| `DVA:s-9:L1706:i` | `DVA:s9(3)(b)(i)` | AR-060 |
| `DVA:s-9:L1709:ii` | `DVA:s9(3)(b)(ii)` | AR-060 |
| `DVA:s-9:L1712:iii` | `DVA:s9(3)(b)(iii)` | AR-060 |
| `DVA:s-9:L1716:4` | `DVA:s9(4)` | AR-061 |
| `DVA:s-9:L1717:a` | `DVA:s9(4)(a)` | AR-061 |
| `DVA:s-9:L1722:b` | `DVA:s9(4)(b)` | AR-061 |
| `DVA:s-9:L1725:i` | `DVA:s9(4)(b)(i)` | AR-061 |
| `DVA:s-9:L1728:ii` | `DVA:s9(4)(b)(ii)` | AR-061 |
| `DVA:s-9:L1731:iii` | `DVA:s9(4)(b)(iii)` | AR-061 |
| `DVA:component:s-10` | `DVA:s10` | — |
| `DVA:component:s-11` | `DVA:s11` | — |
| `DVA:component:s-12` | `DVA:s12` | AR-068 |
| `DVA:component:s-13` | `DVA:s13` | — |
| `DVA:component:s-14` | `DVA:s14` | AR-071 |
| `DVA:s-14:L1849:entitlement` | `DVA:s14:sole-operative-sentence` | AR-071 |
| `DVA:component:s-15` | `DVA:s15` | — |
| `DVA:component:s-16` | `DVA:s16` | AR-074 |
| `DVA:component:s-17` | `DVA:s17` | — |
| `DVA:component:s-18` | `DVA:s18` | — |
| `DVA:s-18:L1928:1` | `DVA:s18(1)` | AR-082 |
| `DVA:s-18:L1930:a` | `DVA:s18(1)(a)` | AR-082 |
| `DVA:s-18:L1932:b` | `DVA:s18(1)(b)` | AR-082 |
| `DVA:s-18:L1934:scope` | `DVA:s18(1):shared-scope-clause` | AR-082 |
| `DVA:s-18:L1937:i` | `DVA:s18(1)(i)` | AR-082 |
| `DVA:s-18:L1940:ii` | `DVA:s18(1)(ii)` | AR-082 |
| `DVA:s-18:L1940:authorisation-exception` | `DVA:s18(1)(ii):trailing-authorisation-qualifier` | AR-082 |
| `DVA:s-18:L1947:2` | `DVA:s18(2)` | AR-083 |
| `DVA:s-18:L1953:3` | `DVA:s18(3)` | AR-084 |
| `DVA:s-18:L1958:4` | `DVA:s18(4)` | AR-085 |
| `DVA:s-18:L1959:a` | `DVA:s18(4)(a)` | AR-085 |
| `DVA:s-18:L1967:b` | `DVA:s18(4)(b)` | AR-085 |
| `DVA:s-18:L1972:5` | `DVA:s18(5)` | AR-085 |
| `DVA:s-18:L1973:a` | `DVA:s18(5)(a)` | AR-085 |
| `DVA:s-18:L1978:b` | `DVA:s18(5)(b)` | AR-085 |
| `DVA:s-18:L1983:c` | `DVA:s18(5)(c)` | AR-085 |
| `DVA:s-18:L1988:d` | `DVA:s18(5)(d)` | AR-085 |
| `DVA:s-18:L1991:iii` | `DVA:s18(5)(d)(iii)` | AR-085 |
| `DVA:component:s-18a` | `DVA:s18a` | — |
| `DVA:s-18a:L1996:1` | `DVA:s18a(1)` | AR-086 |
| `DVA:s-18a:L2000:2` | `DVA:s18a(2)` | AR-087 |
| `DVA:s-18a:L2003:3` | `DVA:s18a(3)` | AR-086 |
| `DVA:s-18a:L2005:4` | `DVA:s18a(4)` | AR-087 |
| `DVA:component:s-18b` | `DVA:s18b` | AR-088 |
| `DVA:s-18b:L2012:1` | `DVA:s18b(1)` | AR-088 |
| `DVA:s-18b:L2015:a` | `DVA:s18b(1)(a)` | AR-088 |
| `DVA:s-18b:L2019:b` | `DVA:s18b(1)(b)` | AR-088 |
| `DVA:s-18b:L2025:2` | `DVA:s18b(2)` | AR-088 |
| `DVA:s-18b:L2028:a` | `DVA:s18b(2)(a)` | AR-088 |
| `DVA:s-18b:L2031:b` | `DVA:s18b(2)(b)` | AR-088 |
| `DVA:s-18b:L2035:c` | `DVA:s18b(2)(c)` | AR-088 |
| `DVA:s-18b:L2037:d` | `DVA:s18b(2)(d)` | AR-088 |
| `DVA:s-18b:L2041:e` | `DVA:s18b(2)(e)` | AR-088 |
| `DVA:s-18b:L2046:f` | `DVA:s18b(2)(f)` | AR-088 |
| `DVA:s-18b:L2048:g` | `DVA:s18b(2)(g)` | AR-088 |
| `DVA:s-18b:L2050:h` | `DVA:s18b(2)(h)` | AR-088 |
| `DVA:s-18b:L2053:3` | `DVA:s18b(3)` | AR-088 |
| `DVA:s-18b:L2056:4` | `DVA:s18b(4)` | AR-088 |
| `DVA:component:s-19` | `DVA:s19` | AR-089 |
| `DVA:s-19:L2062:1` | `DVA:s19(1)` | AR-089 |
| `DVA:s-19:L2064:a` | `DVA:s19(1)(a)` | AR-089 |
| `DVA:s-19:L2066:b` | `DVA:s19(1)(b)` | AR-089 |
| `DVA:s-19:L2068:i` | `DVA:s19(1)(b)(i)` | AR-089 |
| `DVA:s-19:L2071:ii` | `DVA:s19(1)(b)(ii)` | AR-089 |
| `DVA:s-19:L2073:c` | `DVA:s19(1)(c)` | AR-089 |
| `DVA:s-19:L2077:d` | `DVA:s19(1)(d)` | AR-089 |
| `DVA:s-19:L2079:e` | `DVA:s19(1)(e)` | AR-089 |
| `DVA:s-19:L2082:2` | `DVA:s19(2)` | AR-089 |
| `DVA:s-19:L2084:a` | `DVA:s19(2)(a)` | AR-089 |
| `DVA:s-19:L2086:b` | `DVA:s19(2)(b)` | AR-089 |
| `DVA:s-19:L2089:c` | `DVA:s19(2)(c)` | AR-089 |
| `DVA:component:s-19a` | `DVA:s19a` | AR-090 |
| `DVA:s-19a:L2096:1` | `DVA:s19a(1)` | AR-090 |
| `DVA:s-19a:L2097:a` | `DVA:s19a(1)(a)` | AR-090 |
| `DVA:s-19a:L2100:b` | `DVA:s19a(1)(b)` | AR-090 |
| `DVA:s-19a:L2108:c` | `DVA:s19a(1)(c)` | AR-090 |
| `DVA:s-19a:L2113:2` | `DVA:s19a(2)` | AR-090 |
| `DVA:s-19a:L2114:a` | `DVA:s19a(2)(a)` | AR-090 |
| `DVA:s-19a:L2119:b` | `DVA:s19a(2)(b)` | AR-090 |
| `DVA:s-19a:L2125:c` | `DVA:s19a(2)(c)` | AR-090 |
| `DVA:component:s-20` | `DVA:s20` | AR-091 |
| `DVA:component:s-21` | `DVA:s21` | AR-092 |
| `DVA:s-21:L2139:1` | `DVA:s21(1)` | AR-092 |
| `DVA:s-21:L2142:2` | `DVA:s21(2)` | AR-092 |
| `DVA:component:s-22` | `DVA:s22` | AR-093 |
| `DVA:s-22:short-title:L2147` | `DVA:s22:short-title` | AR-093 |
| `DVA:s-22:commencement-clause:L2147` | `DVA:s22:commencement-mechanism` | AR-093 |
| `DVA:component:schedule` | `DVA:schedule` | — |
| `DVA:schedule:L2181:a` | `DVA:schedule(a)` | AR-091 |
| `DVA:schedule:L2191:b` | `DVA:schedule(b)` | AR-091 |
| `DVA:schedule:L2202:i` | `DVA:schedule(b)(i)` | AR-091 |
| `DVA:schedule:L2203:ii` | `DVA:schedule(b)(ii)` | AR-091 |
| `DVA:s-15:L1853:1` | `DVA:s15(1)` | AR-072 |
| `DVA:s-15:L1857:2` | `DVA:s15(2)` | AR-073 |
| `DVA:s-15:L1860:a` | `DVA:s15(2)(a)` | AR-073 |
| `DVA:s-15:L1862:b` | `DVA:s15(2)(b)` | AR-073 |
| `DVA:s-15:L1864:c` | `DVA:s15(2)(c)` | AR-073 |
| `DVA:s-15:L1866:d` | `DVA:s15(2)(d)` | AR-073 |
| `DVA:s-10:L1737:1` | `DVA:s10(1)` | AR-062, AR-063 |
| `DVA:s-10:L1738:a` | `DVA:s10(1)(a)` | AR-062, AR-063 |
| `DVA:s-10:L1742:b` | `DVA:s10(1)(b)` | AR-062, AR-063 |
| `DVA:s-10:L1747:2` | `DVA:s10(2)` | AR-064 |
| `DVA:s-10:L1749:a` | `DVA:s10(2)(a)` | AR-064 |
| `DVA:s-10:L1751:b` | `DVA:s10(2)(b)` | AR-064 |
| `DVA:s-10:L1753:c` | `DVA:s10(2)(c)` | AR-064 |
| `DVA:s-10:L1759:3` | `DVA:s10(3)` | AR-065 |
| `DVA:s-11:L1791:2` | `DVA:s11(2)` | AR-067 |
| `DVA:s-11:L1792:a` | `DVA:s11(2)(a)` | AR-067 |
| `DVA:s-11:L1795:b` | `DVA:s11(2)(b)` | AR-067 |
| `DVA:s-13:L1824:1` | `DVA:s13(1)` | AR-069 |
| `DVA:s-13:L1825:a` | `DVA:s13(1)(a)` | AR-069 |
| `DVA:s-13:L1829:b` | `DVA:s13(1)(b)` | AR-069 |
| `DVA:s-13:L1832:i` | `DVA:s13(1)(b)(i)` | AR-069 |
| `DVA:s-13:L1835:ii` | `DVA:s13(1)(b)(ii)` | AR-069 |
| `DVA:s-13:L1838:c` | `DVA:s13(1)(c)` | AR-069 |
| `DVA:s-13:L1843:2` | `DVA:s13(2)` | AR-070 |
| `DVA:s-11:L1764:1` | `DVA:s11(1)` | AR-066 |
| `DVA:s-11:L1765:a` | `DVA:s11(1)(a)` | AR-066 |
| `DVA:s-11:L1767:a` | `DVA:s11(1)(a):nested-list-item-(a)` | AR-066 |
| `DVA:s-11:L1769:b` | `DVA:s11(1)(a):nested-list-item-(b)` | AR-066 |
| `DVA:s-11:L1771:c` | `DVA:s11(1)(a):nested-list-item-(c)` | AR-066 |
| `DVA:s-11:L1774:d` | `DVA:s11(1)(a):nested-list-item-(d)` | AR-066 |
| `DVA:s-11:L1776:e` | `DVA:s11(1)(a):nested-list-item-(e)` | AR-066 |
| `DVA:s-11:L1778:f` | `DVA:s11(1)(a):nested-list-item-(f)` | AR-066 |
| `DVA:s-11:L1780:g` | `DVA:s11(1)(a):nested-list-item-(g)` | AR-066 |
| `DVA:s-11:L1783:h` | `DVA:s11(1)(a):nested-list-item-(h)` | AR-066 |
| `DVA:s-11:L1788:b` | `DVA:s11(1)(b)` | AR-066 |
| `DVA:s-12:L1804:1` | `DVA:s12(1)` | AR-068 |
| `DVA:s-12:L1806:a` | `DVA:s12(1)(a)` | AR-068 |
| `DVA:s-12:L1809:b` | `DVA:s12(1)(b)` | AR-068 |
| `DVA:s-12:L1812:c` | `DVA:s12(1)(c)` | AR-068 |
| `DVA:s-12:L1817:2` | `DVA:s12(2)` | AR-068 |
| `DVA:s-12:L1820:3` | `DVA:s12(3)` | AR-068 |
| `DVA:s-17:L1878:1` | `DVA:s17(1)` | AR-075, AR-076, AR-077, AR-078 |
| `DVA:s-17:L1880:a` | `DVA:s17(1)(a)` | AR-075 |
| `DVA:s-17:L1882:b` | `DVA:s17(1)(b)` | AR-076 |
| `DVA:s-17:L1884:c` | `DVA:s17(1)(c)` | AR-077 |
| `DVA:s-17:L1886:d` | `DVA:s17(1)(d)` | AR-078 |
| `DVA:s-17:L1892:i` | `DVA:s17(1)(i)` | AR-075 |
| `DVA:s-17:L1894:aa` | `DVA:s17(1)(i)(aa)` | AR-075 |
| `DVA:s-17:L1897:bb` | `DVA:s17(1)(i)(bb)` | AR-075 |
| `DVA:s-17:L1900:ii` | `DVA:s17(1)(ii)` | AR-076, AR-077 |
| `DVA:s-17:L1902:aa` | `DVA:s17(1)(ii)(aa)` | AR-076, AR-077 |
| `DVA:s-17:L1905:bb` | `DVA:s17(1)(ii)(bb)` | AR-076, AR-077 |
| `DVA:s-17:L1908:2` | `DVA:s17(2)` | AR-030, AR-079 |
| `DVA:s-17:L1912:3` | `DVA:s17(3)` | AR-038, AR-080 |
| `DVA:s-17:L1916:a` | `DVA:s17(3)(a)` | AR-038, AR-080 |
| `DVA:s-17:L1918:b` | `DVA:s17(3)(b)` | AR-038, AR-080 |
| `DVA:s-17:L1921:4` | `DVA:s17(4)` | AR-007, AR-081 |
| `DVA:s-2:trigger` | `DVA:s2:unnumbered-opening-clause` | AR-001 |
| `DVA:s-11:L1785:proviso` | `DVA:s11(1)(a):unnumbered-interests-of-justice-exclusion-proviso` | AR-066 |
| `DVA:s-12:L1814:conclusion` | `DVA:s12(1):unnumbered-jurisdictional-conclusion` | AR-068 |
| `DVA:s-16:L1872:incorporation` | `DVA:s16:sole-unnumbered-operative-sentence` | AR-074 |
| `DVA:s-17:L1890:offence-consequence` | `DVA:s17(1):unnumbered-offence-consequence-connector` | AR-075, AR-076, AR-077, AR-078 |
| `DVA:s-17:L1914:actor-penalty-consequence` | `DVA:s17(3):unnumbered-actor-penalty-connector` | AR-038, AR-080 |
| `DVA:s-20:operative-sentence:L2133` | `DVA:s20:sole-unnumbered-operative-sentence` | AR-091 |

## Acceptance boundary

This manifest closes the reproducibility of the current 693-row output attachment relation and canonical-ID join. It does not establish that each attached source unit is semantically covered by the relevant Lean predicate, that every un-attached node is legally irrelevant, or that the 93 ActRule catalogue is a complete inventory of all operative rules. Those matters remain in the B2, A5, traceability and regression stages.


## Disposition of the 26 unattached component roots — 29 December 2026

The 26 unattached component-root IDs are classified as structural headings/container roots with no independent operative source proposition. Their child source units remain separately represented. See `source/b1-b2-unattached-component-root-disposition-2026-12-29.md`. This leaves 184 unattached section 1 definition nodes for the A5 consumer audit; the raw output relation remains 483 attached / 210 unattached / 22 multiply attached / zero unknown.


## Independent historical-input verification — 1 January 2027

The 676-row input membership was independently parsed and compared with the historical register fetched at commit `9702a29a13676f5b11770272186eaea76f0106c2`. The historical register blob SHA matches the recorded `d3a7f82f9b4924e01e1d2082818430b380c84739`. Verification results:

- Historical snapshot: 686 rows, 686 unique canonical IDs.
- Input manifest: 676 rows, 676 unique IDs, zero duplicates.
- Every input ID exists in the historical snapshot and the current register.
- Exact historical set difference: the ten supplemental nodes listed in this manifest; no other exclusions.
- Category arithmetic: 35 component headings + 589 labelled source-unit candidates + 52 section 1 definition parents = 676.
- Current nested register: 693 rows/unique IDs; exactly seven later-added units beyond the historical 686-row snapshot, all listed separately in this manifest.
- No missing historical input IDs; no overlap error between the historical input and the seven later-added nodes.

**Disposition:** historical input membership/provenance is closed. The original generator executable is not stored in this repository; this verification proves the exact input set against its historical source snapshot and deterministic category rule, not byte-for-byte execution of an unavailable generator binary.
