# B1-to-B2 row-level attachment manifest (29 December 2026)

**Purpose:** provide the row-level, reproducible output attachment map from the current B1 nested-register IDs to the 93-row ActRule candidate join. This is an output manifest, not a reconstruction of the historical 676-row generator input set.

**Inputs and exact revisions**
- B1 nested register: `source/b1-nested-source-unit-register-2026-12-23.md` (blob `a0f2cc7b6f689846f887f9704c104d9c09fa078b`).
- B1–B2 candidate join: `source/b1-b2-candidate-source-unit-id-join-2026-12-23.md` (blob `0321b3e45b94faa5363ac1d21c096103cb88bb7a`).
- Three-register candidate crosswalk: `source/b1-locator-to-nested-register-candidate-crosswalk-2026-12-29.md` (blob `ebc3457392a838f3406c856acd4f9eca1f7adc87`; 27 Preamble/Schedule source paths accepted, 693 mappings remain candidates).

## Reproduction method

1. Read each of the 93 AR rows in the candidate join table.
2. Extract every backtick-delimited B1 ID from its candidate-ID cell.
3. Invert those row mappings to obtain B1 ID → AR IDs. Repeated AR attachments are retained; no deduplication across AR rows is performed.
4. Join each current nested-register row to the proposed canonical-ID field in the 29 December three-register crosswalk by exact snapshot ID.
5. Emit every nested-register row, including those with no AR attachment.

## Reconciliation result

| Measure | Result |
|---|---:|
| Current nested-register rows | 693 |
| Rows with one or more AR attachments | 458 |
| Distinct B1 IDs attached | 458 |
| Rows with no AR attachment | 235 |
| AR rows in source join | 93 |
| Distinct AR IDs represented in attachments | 93 |
| B1 IDs attached to more than one AR row | 19 |

The expected historical summary is 458 distinct attached IDs, 93 AR rows with at least one ID, and 19 IDs attached to multiple AR rows. This manifest reproduces the *output attachment relation* only. It does **not** certify the 676-row generator input count, because the historical generator/input snapshot and row-level inclusion/exclusion rules were not present in the join artifact. The 676 counter therefore remains open and must not be inferred from this output manifest.

## Row-level manifest

| B1 snapshot ID | Proposed canonical ID | Attached ActRule IDs |
|---|---|---|
| `DVA:component:preamble` | `not mapped in crosswalk` | — |
| `DVA:component:s-1` | `not mapped in crosswalk` | — |
| `DVA:s-1:L101:1` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L103:capture` | `s 1(1)` | — |
| `DVA:s-1:L105:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L107:b` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L111:care-giver` | `s 1(1)` | — |
| `DVA:s1-def:L115:child` | `s 1(1)` | — |
| `DVA:s1-def:L117:clerk-of-the-court` | `s 1(1)` | — |
| `DVA:s1-def:L120:close-relationship` | `s 1(1)` | — |
| `DVA:s-1:L123:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L125:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L127:c` | `not mapped in crosswalk` | — |
| `DVA:s-1:L129:d` | `not mapped in crosswalk` | — |
| `DVA:s-1:L131:e` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L135:coercive-behaviour` | `s 1(1)` | — |
| `DVA:s1-def:L138:communication` | `s 1(1)` | — |
| `DVA:s1-def:L142:complainant` | `s 1(1)` | — |
| `DVA:s1-def:L146:controlling-behaviour` | `s 1(1)` | — |
| `DVA:s-1:L149:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L151:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L153:c` | `not mapped in crosswalk` | — |
| `DVA:s-1:L155:d` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L157:court` | `s 1(1)` | — |
| `DVA:s1-def:L159:damage-to-property` | `s 1(1)` | — |
| `DVA:s-1:L161:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L163:b` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service` | `s 1(1)` | — |
| `DVA:s-1:L170:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L173:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L176:c` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L180:director-general` | `s 1(1)` | — |
| `DVA:s1-def:L182:disability` | `s 1(1)` | — |
| `DVA:s1-def:L186:domestic-relationship` | `s 1(1)` | — |
| `DVA:s-1:L189:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L192:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L196:c` | `not mapped in crosswalk` | — |
| `DVA:s-1:L199:d` | `not mapped in crosswalk` | — |
| `DVA:s-1:L201:e` | `not mapped in crosswalk` | — |
| `DVA:s-1:L204:f` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L206:domestic-violence` | `s 1(1)` | — |
| `DVA:s-1:L208:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L210:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L212:c` | `not mapped in crosswalk` | — |
| `DVA:s-1:L214:d` | `not mapped in crosswalk` | — |
| `DVA:s-1:L216:e` | `not mapped in crosswalk` | — |
| `DVA:s-1:L218:f` | `not mapped in crosswalk` | — |
| `DVA:s-1:L220:fA` | `not mapped in crosswalk` | — |
| `DVA:s-1:L222:fB` | `not mapped in crosswalk` | — |
| `DVA:s-1:L224:g` | `not mapped in crosswalk` | — |
| `DVA:s-1:L226:h` | `not mapped in crosswalk` | — |
| `DVA:s-1:L228:hA` | `not mapped in crosswalk` | — |
| `DVA:s-1:L230:hB` | `not mapped in crosswalk` | — |
| `DVA:s-1:L232:hC` | `not mapped in crosswalk` | — |
| `DVA:s-1:L234:hD` | `not mapped in crosswalk` | — |
| `DVA:s-1:L236:i` | `not mapped in crosswalk` | — |
| `DVA:s-1:L238:i` | `not mapped in crosswalk` | — |
| `DVA:s-1:L241:ii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L244:j` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L250:economic-abuse` | `s 1(1)` | — |
| `DVA:s-1:L252:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L257:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L260:c` | `not mapped in crosswalk` | — |
| `DVA:s-1:L262:d` | `not mapped in crosswalk` | — |
| `DVA:s-1:L264:i` | `not mapped in crosswalk` | — |
| `DVA:s-1:L266:ii` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L269:educator` | `s 1(1)` | — |
| `DVA:s1-def:L278:elder-abuse` | `s 1(1)` | — |
| `DVA:s1-def:L281:electronic-communication` | `s 1(1)` | — |
| `DVA:s1-def:L286:electronic-communications-identity-number` | `s 1(1)` | — |
| `DVA:s1-def:L289:electronic-communications-network` | `s 1(1)` | — |
| `DVA:s1-def:L293:electronic-communications-service` | `s 1(1)` | — |
| `DVA:s1-def:L297:electronic-communications-service-provider` | `s 1(1)` | — |
| `DVA:s1-def:L301:emergency-monetary-relief` | `s 1(1)` | — |
| `DVA:s-1:L303:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L306:i` | `not mapped in crosswalk` | — |
| `DVA:s-1:L308:ii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L310:iii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L312:iv` | `not mapped in crosswalk` | — |
| `DVA:s-1:L314:v` | `not mapped in crosswalk` | — |
| `DVA:s-1:L316:vi` | `not mapped in crosswalk` | — |
| `DVA:s-1:L318:vii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L320:b` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L324:emotional-verbal-or-psychological-abuse` | `s 1(1)` | — |
| `DVA:s-1:L328:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L330:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L332:c` | `not mapped in crosswalk` | — |
| `DVA:s-1:L335:d` | `not mapped in crosswalk` | — |
| `DVA:s-1:L337:e` | `not mapped in crosswalk` | — |
| `DVA:s-1:L340:f` | `not mapped in crosswalk` | — |
| `DVA:s-1:L343:g` | `not mapped in crosswalk` | — |
| `DVA:s-1:L346:h` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L348:expose-a-child-to-domestic-violence` | `s 1(1)` | — |
| `DVA:s-1:L350:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L352:b` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L354:functionary` | `s 1(1)` | — |
| `DVA:s-1:L356:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L359:b` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L361:harassment` | `s 1(1)` | — |
| `DVA:s-1:L363:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L365:i` | `not mapped in crosswalk` | — |
| `DVA:s-1:L368:ii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L374:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L377:i` | `not mapped in crosswalk` | — |
| `DVA:s-1:L379:ii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L381:c` | `not mapped in crosswalk` | — |
| `DVA:s-1:L385:d` | `not mapped in crosswalk` | — |
| `DVA:s-1:L387:e` | `not mapped in crosswalk` | — |
| `DVA:s-1:L391:f` | `not mapped in crosswalk` | — |
| `DVA:s-1:L394:g` | `not mapped in crosswalk` | — |
| `DVA:s-1:L397:h` | `not mapped in crosswalk` | — |
| `DVA:s-1:L400:i` | `not mapped in crosswalk` | — |
| `DVA:s-1:L402:ii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L404:iii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L407:i` | `not mapped in crosswalk` | — |
| `DVA:s-1:L410:i` | `not mapped in crosswalk` | — |
| `DVA:s-1:L412:ii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L414:iii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L416:iv` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L419:health-care-personnel` | `s 1(1)` | — |
| `DVA:s1-def:L423:integrated-electronic-repository` | `s 1(1)` | — |
| `DVA:s1-def:L426:intimidation` | `s 1(1)` | — |
| `DVA:s-1:L428:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L430:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L433:c` | `not mapped in crosswalk` | — |
| `DVA:s-1:L435:d` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L442:medical-practitioner` | `s 1(1)` | — |
| `DVA:s1-def:L445:member-of-the-south-african-police-service` | `s 1(1)` | — |
| `DVA:s1-def:L448:minister` | `s 1(1)` | — |
| `DVA:s1-def:L450:official-in-the-employ-of-a-public-health-establishment` | `s 1(1)` | — |
| `DVA:s-1:L452:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L455:b` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L458:peace-officer` | `s 1(1)` | — |
| `DVA:s1-def:L460:physical-abuse` | `s 1(1)` | — |
| `DVA:s-1:L462:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L464:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L466:c` | `not mapped in crosswalk` | — |
| `DVA:s-1:L468:i` | `not mapped in crosswalk` | — |
| `DVA:s-1:L470:ii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L475:iii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L480:d` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L482:prescribed` | `s 1(1)` | — |
| `DVA:s1-def:L484:protection-order` | `s 1(1)` | — |
| `DVA:s1-def:L484:section6-interim-exclusion` | `'DVA:s1-def:L484:protection-order'` | — |
| `DVA:s1-def:L487:related-person` | `s 1(1)` | — |
| `DVA:s1-def:L490:related-person-abuse` | `s 1(1)` | — |
| `DVA:s-1:L492:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L495:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L498:c` | `not mapped in crosswalk` | — |
| `DVA:s-1:L501:d` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L506:residence` | `s 1(1)` | — |
| `DVA:s1-def:L506:residence-examples` | `'DVA:s1-def:L506:residence'` | — |
| `DVA:s1-def:L507:residence-use-condition` | `'DVA:s1-def:L506:residence'` | — |
| `DVA:s1-def:L509:respondent` | `s 1(1)` | — |
| `DVA:s-1:L512:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L514:b` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L516:common-object` | `'DVA:s1-def:L509:respondent'` | — |
| `DVA:s1-def:L518:sexual-abuse` | `s 1(1)` | — |
| `DVA:s1-def:L518:sexual-abuse-nonlimitation` | `'DVA:s1-def:L518:sexual-abuse'` | — |
| `DVA:s1-def:L522:sexual-harassment` | `s 1(1)` | — |
| `DVA:s-1:L524:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L527:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L531:i` | `not mapped in crosswalk` | — |
| `DVA:s-1:L533:ii` | `not mapped in crosswalk` | — |
| `DVA:s-1:L539:c` | `not mapped in crosswalk` | — |
| `DVA:s-1:L542:d` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L545:sheriff` | `s 1(1)` | — |
| `DVA:s1-def:L548:social-worker` | `s 1(1)` | — |
| `DVA:s1-def:L551:spiritual-abuse` | `s 1(1)` | — |
| `DVA:s-1:L553:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L556:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L560:c` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L563:third-party-actor` | `s 1(1)` | — |
| `DVA:s-1:L565:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L567:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L570:c` | `not mapped in crosswalk` | — |
| `DVA:s-1:L572:i` | `not mapped in crosswalk` | — |
| `DVA:s-1:L575:ii` | `not mapped in crosswalk` | — |
| `DVA:s1-def:L578:this-act` | `s 1(1)` | — |
| `DVA:s1-def:L580:weapon` | `s 1(1)` | — |
| `DVA:s-1:L582:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L585:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L588:2` | `not mapped in crosswalk` | — |
| `DVA:s-1:L589:a` | `not mapped in crosswalk` | — |
| `DVA:s-1:L594:b` | `not mapped in crosswalk` | — |
| `DVA:s-1:L597:c` | `not mapped in crosswalk` | — |
| `DVA:component:s-2` | `not mapped in crosswalk` | — |
| `DVA:s-2:L607:a` | `not mapped in crosswalk` | `AR-001` |
| `DVA:s-2:L611:b` | `not mapped in crosswalk` | `AR-001` |
| `DVA:s-2:L614:c` | `s 2` | `AR-001` |
| `DVA:component:s-2a` | `not mapped in crosswalk` | — |
| `DVA:s-2a:L621:1` | `not mapped in crosswalk` | `AR-002` |
| `DVA:s-2a:L623:a` | `not mapped in crosswalk` | `AR-002` |
| `DVA:s-2a:L625:b` | `not mapped in crosswalk` | `AR-002` |
| `DVA:s-2a:L627:2` | `not mapped in crosswalk` | `AR-003` |
| `DVA:s-2a:L632:a` | `not mapped in crosswalk` | `AR-003` |
| `DVA:s-2a:L634:i` | `not mapped in crosswalk` | `AR-003` |
| `DVA:s-2a:L637:ii` | `not mapped in crosswalk` | `AR-003` |
| `DVA:s-2a:L639:aa` | `not mapped in crosswalk` | `AR-003` |
| `DVA:s-2a:L641:bb` | `not mapped in crosswalk` | `AR-003` |
| `DVA:s-2a:L643:b` | `not mapped in crosswalk` | `AR-003` |
| `DVA:s-2a:L645:c` | `not mapped in crosswalk` | `AR-003` |
| `DVA:s-2a:L648:3` | `not mapped in crosswalk` | `AR-004` |
| `DVA:s-2a:L650:a` | `not mapped in crosswalk` | `AR-004` |
| `DVA:s-2a:L654:b` | `not mapped in crosswalk` | `AR-004` |
| `DVA:component:s-2b` | `not mapped in crosswalk` | — |
| `DVA:s-2b:L660:1` | `not mapped in crosswalk` | `AR-005` |
| `DVA:s-2b:L667:2` | `not mapped in crosswalk` | `AR-005` |
| `DVA:s-2b:L669:a` | `not mapped in crosswalk` | `AR-005` |
| `DVA:s-2b:L671:b` | `not mapped in crosswalk` | `AR-005` |
| `DVA:s-2b:L673:c` | `not mapped in crosswalk` | `AR-005` |
| `DVA:s-2b:L676:3` | `not mapped in crosswalk` | `AR-006` |
| `DVA:s-2b:L678:a` | `not mapped in crosswalk` | `AR-006` |
| `DVA:s-2b:L682:b` | `not mapped in crosswalk` | `AR-006` |
| `DVA:s-2b:L685:4` | `not mapped in crosswalk` | `AR-007` |
| `DVA:component:s-3` | `not mapped in crosswalk` | — |
| `DVA:s-3:L690:1` | `not mapped in crosswalk` | `AR-008` |
| `DVA:s-3:L694:2` | `not mapped in crosswalk` | `AR-009` |
| `DVA:s-3:L699:3` | `not mapped in crosswalk` | `AR-010` |
| `DVA:s-3:L702:a` | `not mapped in crosswalk` | `AR-010` |
| `DVA:s-3:L704:b` | `not mapped in crosswalk` | `AR-010` |
| `DVA:s-3:L707:i` | `not mapped in crosswalk` | `AR-010` |
| `DVA:s-3:L710:ii` | `not mapped in crosswalk` | `AR-010` |
| `DVA:s-3:L713:iii` | `not mapped in crosswalk` | `AR-010` |
| `DVA:s-3:L717:c` | `not mapped in crosswalk` | `AR-010` |
| `DVA:component:s-3a` | `not mapped in crosswalk` | — |
| `DVA:s-3a:L723:1` | `not mapped in crosswalk` | `AR-011` |
| `DVA:s-3a:L725:a` | `not mapped in crosswalk` | `AR-011` |
| `DVA:s-3a:L728:b` | `not mapped in crosswalk` | `AR-011` |
| `DVA:s-3a:L733:2` | `not mapped in crosswalk` | `AR-012` |
| `DVA:s-3a:L735:a` | `not mapped in crosswalk` | `AR-012` |
| `DVA:s-3a:L738:b` | `not mapped in crosswalk` | `AR-012` |
| `DVA:component:s-4` | `not mapped in crosswalk` | — |
| `DVA:s-4:L745:1` | `not mapped in crosswalk` | `AR-013` |
| `DVA:s-4:L746:a` | `not mapped in crosswalk` | `AR-013` |
| `DVA:s-4:L749:b` | `not mapped in crosswalk` | `AR-013` |
| `DVA:s-4:L750:i` | `not mapped in crosswalk` | `AR-013` |
| `DVA:s-4:L753:aa` | `not mapped in crosswalk` | `AR-013` |
| `DVA:s-4:L755:bb` | `not mapped in crosswalk` | `AR-013` |
| `DVA:s-4:L759:ii` | `not mapped in crosswalk` | `AR-013` |
| `DVA:s-4:L763:2` | `not mapped in crosswalk` | `AR-014` |
| `DVA:s-4:L767:a` | `not mapped in crosswalk` | `AR-014` |
| `DVA:s-4:L769:b` | `not mapped in crosswalk` | `AR-014` |
| `DVA:s-4:L772:3` | `not mapped in crosswalk` | `AR-015` |
| `DVA:s-4:L773:a` | `not mapped in crosswalk` | `AR-015` |
| `DVA:s-4:L777:b` | `not mapped in crosswalk` | `AR-015` |
| `DVA:s-4:L780:i` | `not mapped in crosswalk` | `AR-015` |
| `DVA:s-4:L783:ii` | `not mapped in crosswalk` | `AR-015` |
| `DVA:s-4:L785:4` | `not mapped in crosswalk` | `AR-016` |
| `DVA:s-4:L789:5` | `not mapped in crosswalk` | `AR-017` |
| `DVA:s-4:L794:6` | `not mapped in crosswalk` | — |
| `DVA:s-4:L797:7` | `not mapped in crosswalk` | `AR-018` |
| `DVA:s-4:L798:a` | `not mapped in crosswalk` | `AR-018` |
| `DVA:s-4:L802:b` | `not mapped in crosswalk` | `AR-018` |
| `DVA:component:s-4a` | `not mapped in crosswalk` | — |
| `DVA:s-4a:L808:1` | `not mapped in crosswalk` | `AR-019` |
| `DVA:s-4a:L810:a` | `not mapped in crosswalk` | `AR-019` |
| `DVA:s-4a:L814:b` | `not mapped in crosswalk` | `AR-019` |
| `DVA:s-4a:L818:2` | `not mapped in crosswalk` | `AR-019` |
| `DVA:s-4a:L820:a` | `not mapped in crosswalk` | `AR-019` |
| `DVA:s-4a:L822:b` | `not mapped in crosswalk` | `AR-019` |
| `DVA:s-4a:L825:3` | `not mapped in crosswalk` | `AR-019` |
| `DVA:s-4a:L828:4` | `not mapped in crosswalk` | `AR-019` |
| `DVA:s-4a:L831:5` | `not mapped in crosswalk` | `AR-020` |
| `DVA:s-4a:L836:6` | `not mapped in crosswalk` | `AR-020` |
| `DVA:s-4a:L839:a` | `not mapped in crosswalk` | `AR-020` |
| `DVA:s-4a:L842:b` | `not mapped in crosswalk` | `AR-020` |
| `DVA:s-4a:L846:7` | `not mapped in crosswalk` | `AR-020`, `AR-021` |
| `DVA:s-4a:L851:a` | `not mapped in crosswalk` | `AR-020`, `AR-021` |
| `DVA:s-4a:L855:b` | `not mapped in crosswalk` | `AR-020`, `AR-021` |
| `DVA:s-4a:L858:c` | `not mapped in crosswalk` | `AR-020`, `AR-021` |
| `DVA:s-4a:L860:i` | `not mapped in crosswalk` | `AR-020`, `AR-021` |
| `DVA:s-4a:L863:ii` | `not mapped in crosswalk` | `AR-020`, `AR-021` |
| `DVA:s-4a:L867:8` | `not mapped in crosswalk` | `AR-020` |
| `DVA:s-4a:L871:9` | `not mapped in crosswalk` | `AR-022` |
| `DVA:s-4a:L873:a` | `not mapped in crosswalk` | `AR-022` |
| `DVA:s-4a:L875:i` | `not mapped in crosswalk` | `AR-022` |
| `DVA:s-4a:L877:ii` | `not mapped in crosswalk` | `AR-022` |
| `DVA:s-4a:L881:iii` | `not mapped in crosswalk` | `AR-022` |
| `DVA:s-4a:L883:b` | `not mapped in crosswalk` | `AR-022` |
| `DVA:s-4a:L889:10` | `not mapped in crosswalk` | `AR-021`, `AR-022` |
| `DVA:s-4a:L892:11` | `not mapped in crosswalk` | `AR-022` |
| `DVA:s-4a:L896:12` | `not mapped in crosswalk` | `AR-023` |
| `DVA:component:s-5` | `not mapped in crosswalk` | — |
| `DVA:s-5:L903:1` | `not mapped in crosswalk` | `AR-024` |
| `DVA:s-5:L908:1A` | `not mapped in crosswalk` | `AR-024` |
| `DVA:s-5:L911:a` | `not mapped in crosswalk` | `AR-024` |
| `DVA:s-5:L916:b` | `not mapped in crosswalk` | `AR-024` |
| `DVA:s-5:L921:2` | `not mapped in crosswalk` | `AR-025` |
| `DVA:s-5:L923:a` | `not mapped in crosswalk` | `AR-025` |
| `DVA:s-5:L925:i` | `not mapped in crosswalk` | `AR-025` |
| `DVA:s-5:L927:ii` | `not mapped in crosswalk` | `AR-025` |
| `DVA:s-5:L930:b` | `not mapped in crosswalk` | `AR-025` |
| `DVA:s-5:L937:3` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L938:a` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L940:i` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L943:ii` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L945:iii` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L950:b` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L953:c` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L955:i` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L957:ii` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L959:4` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L960:a` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L966:b` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L969:c` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L973:5` | `not mapped in crosswalk` | `AR-027` |
| `DVA:s-5:L974:a` | `not mapped in crosswalk` | `AR-027` |
| `DVA:s-5:L980:b` | `not mapped in crosswalk` | `AR-027` |
| `DVA:s-5:L982:6` | `not mapped in crosswalk` | `AR-028` |
| `DVA:s-5:L985:7` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L988:a` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L990:b` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L992:c` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L994:i` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L996:ii` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L1000:8` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L1003:a` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L1005:b` | `not mapped in crosswalk` | `AR-026` |
| `DVA:s-5:L1009:9` | `not mapped in crosswalk` | `AR-028` |
| `DVA:component:s-5a` | `not mapped in crosswalk` | — |
| `DVA:s-5a:L1016:1` | `not mapped in crosswalk` | `AR-029` |
| `DVA:s-5a:L1021:2` | `not mapped in crosswalk` | `AR-030` |
| `DVA:s-5a:L1022:a` | `not mapped in crosswalk` | `AR-030` |
| `DVA:s-5a:L1025:b` | `not mapped in crosswalk` | `AR-030` |
| `DVA:s-5a:L1027:i` | `not mapped in crosswalk` | `AR-030` |
| `DVA:s-5a:L1030:ii` | `not mapped in crosswalk` | `AR-030` |
| `DVA:s-5a:L1033:3` | `not mapped in crosswalk` | `AR-030` |
| `DVA:s-5a:L1036:a` | `not mapped in crosswalk` | `AR-030` |
| `DVA:s-5a:L1038:b` | `not mapped in crosswalk` | `AR-030` |
| `DVA:s-5a:L1041:c` | `not mapped in crosswalk` | `AR-030` |
| `DVA:s-5a:L1043:d` | `not mapped in crosswalk` | `AR-030` |
| `DVA:component:s-5b` | `not mapped in crosswalk` | — |
| `DVA:s-5b:L1049:1` | `not mapped in crosswalk` | `AR-031` |
| `DVA:s-5b:L1053:a` | `not mapped in crosswalk` | `AR-031` |
| `DVA:s-5b:L1056:b` | `not mapped in crosswalk` | `AR-031` |
| `DVA:s-5b:L1060:i` | `not mapped in crosswalk` | `AR-031` |
| `DVA:s-5b:L1063:ii` | `not mapped in crosswalk` | `AR-031` |
| `DVA:s-5b:L1066:iii` | `not mapped in crosswalk` | `AR-031` |
| `DVA:s-5b:L1070:iv` | `not mapped in crosswalk` | `AR-031` |
| `DVA:s-5b:L1075:v` | `not mapped in crosswalk` | `AR-031` |
| `DVA:s-5b:L1080:vi` | `not mapped in crosswalk` | `AR-031` |
| `DVA:s-5b:L1083:aa` | `not mapped in crosswalk` | `AR-031` |
| `DVA:s-5b:L1086:bb` | `not mapped in crosswalk` | `AR-031` |
| `DVA:s-5b:L1089:2` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1094:3` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1095:a` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1099:b` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1102:i` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1106:ii` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1108:aa` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1111:bb` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1114:cc` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1117:4` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1119:a` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1121:b` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1124:c` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1126:d` | `not mapped in crosswalk` | `AR-032` |
| `DVA:s-5b:L1129:5` | `not mapped in crosswalk` | — |
| `DVA:s-5b:L1130:a` | `not mapped in crosswalk` | — |
| `DVA:s-5b:L1136:b` | `not mapped in crosswalk` | — |
| `DVA:s-5b:L1139:6` | `not mapped in crosswalk` | `AR-033` |
| `DVA:s-5b:L1140:a` | `not mapped in crosswalk` | `AR-033` |
| `DVA:s-5b:L1146:b` | `not mapped in crosswalk` | `AR-033` |
| `DVA:s-5b:L1152:c` | `not mapped in crosswalk` | `AR-033` |
| `DVA:s-5b:L1158:d` | `not mapped in crosswalk` | `AR-033` |
| `DVA:s-5b:L1162:7` | `not mapped in crosswalk` | `AR-034` |
| `DVA:s-5b:L1166:a` | `not mapped in crosswalk` | `AR-034` |
| `DVA:s-5b:L1168:b` | `not mapped in crosswalk` | `AR-034` |
| `DVA:s-5b:L1170:c` | `not mapped in crosswalk` | `AR-034` |
| `DVA:s-5b:L1172:8` | `not mapped in crosswalk` | `AR-035` |
| `DVA:s-5b:L1174:a` | `not mapped in crosswalk` | `AR-035` |
| `DVA:s-5b:L1178:b` | `not mapped in crosswalk` | `AR-035` |
| `DVA:s-5b:L1181:i` | `not mapped in crosswalk` | `AR-035` |
| `DVA:s-5b:L1183:ii` | `not mapped in crosswalk` | `AR-035` |
| `DVA:s-5b:L1185:iii` | `not mapped in crosswalk` | `AR-035` |
| `DVA:s-5b:L1187:iv` | `not mapped in crosswalk` | `AR-035` |
| `DVA:s-5b:L1190:c` | `not mapped in crosswalk` | `AR-035` |
| `DVA:s-5b:L1194:d` | `not mapped in crosswalk` | `AR-035` |
| `DVA:s-5b:L1198:9` | `not mapped in crosswalk` | `AR-036` |
| `DVA:s-5b:L1201:a` | `not mapped in crosswalk` | `AR-036` |
| `DVA:s-5b:L1203:b` | `not mapped in crosswalk` | `AR-036` |
| `DVA:s-5b:L1205:c` | `not mapped in crosswalk` | `AR-036` |
| `DVA:s-5b:L1208:10` | `not mapped in crosswalk` | `AR-037` |
| `DVA:s-5b:L1209:a` | `not mapped in crosswalk` | `AR-037` |
| `DVA:s-5b:L1215:b` | `not mapped in crosswalk` | `AR-037` |
| `DVA:s-5b:L1217:i` | `not mapped in crosswalk` | `AR-037` |
| `DVA:s-5b:L1219:ii` | `not mapped in crosswalk` | `AR-037` |
| `DVA:s-5b:L1223:c` | `not mapped in crosswalk` | `AR-037` |
| `DVA:s-5b:L1228:d` | `not mapped in crosswalk` | `AR-037` |
| `DVA:s-5b:L1231:11` | `not mapped in crosswalk` | `AR-038` |
| `DVA:s-5b:L1234:a` | `not mapped in crosswalk` | `AR-038` |
| `DVA:s-5b:L1239:b` | `not mapped in crosswalk` | `AR-038` |
| `DVA:s-5b:L1242:c` | `not mapped in crosswalk` | `AR-038` |
| `DVA:s-5b:L1245:d` | `not mapped in crosswalk` | `AR-038` |
| `DVA:s-5b:L1247:12` | `not mapped in crosswalk` | — |
| `DVA:component:s-5c` | `not mapped in crosswalk` | — |
| `DVA:s-5c:L1254:1` | `not mapped in crosswalk` | `AR-039` |
| `DVA:s-5c:L1259:2` | `not mapped in crosswalk` | `AR-040` |
| `DVA:s-5c:L1263:a` | `not mapped in crosswalk` | `AR-040` |
| `DVA:s-5c:L1265:b` | `not mapped in crosswalk` | `AR-040` |
| `DVA:s-5c:L1267:c` | `not mapped in crosswalk` | `AR-040` |
| `DVA:s-5c:L1269:3` | `not mapped in crosswalk` | `AR-041` |
| `DVA:s-5c:L1271:a` | `not mapped in crosswalk` | `AR-041` |
| `DVA:s-5c:L1273:b` | `not mapped in crosswalk` | `AR-041` |
| `DVA:s-5c:L1277:c` | `not mapped in crosswalk` | `AR-041` |
| `DVA:component:s-6` | `not mapped in crosswalk` | — |
| `DVA:s-6:L1286:1` | `not mapped in crosswalk` | `AR-042` |
| `DVA:s-6:L1289:a` | `not mapped in crosswalk` | `AR-042` |
| `DVA:s-6:L1291:b` | `not mapped in crosswalk` | `AR-042` |
| `DVA:s-6:L1296:1A` | `not mapped in crosswalk` | `AR-043` |
| `DVA:s-6:L1300:a` | `not mapped in crosswalk` | `AR-043` |
| `DVA:s-6:L1302:b` | `not mapped in crosswalk` | `AR-043` |
| `DVA:s-6:L1308:2` | `not mapped in crosswalk` | `AR-044` |
| `DVA:s-6:L1311:a` | `not mapped in crosswalk` | `AR-044` |
| `DVA:s-6:L1313:b` | `not mapped in crosswalk` | `AR-044` |
| `DVA:s-6:L1316:c` | `not mapped in crosswalk` | `AR-044` |
| `DVA:s-6:L1318:i` | `not mapped in crosswalk` | `AR-044` |
| `DVA:s-6:L1323:ii` | `not mapped in crosswalk` | `AR-044` |
| `DVA:s-6:L1325:2A` | `not mapped in crosswalk` | `AR-045` |
| `DVA:s-6:L1326:a` | `not mapped in crosswalk` | `AR-045` |
| `DVA:s-6:L1331:i` | `not mapped in crosswalk` | `AR-045` |
| `DVA:s-6:L1333:ii` | `not mapped in crosswalk` | `AR-045` |
| `DVA:s-6:L1337:b` | `not mapped in crosswalk` | `AR-045` |
| `DVA:s-6:L1340:2B` | `not mapped in crosswalk` | `AR-045` |
| `DVA:s-6:L1341:a` | `not mapped in crosswalk` | `AR-045` |
| `DVA:s-6:L1346:i` | `not mapped in crosswalk` | `AR-045` |
| `DVA:s-6:L1348:ii` | `not mapped in crosswalk` | `AR-045` |
| `DVA:s-6:L1350:b` | `not mapped in crosswalk` | `AR-045` |
| `DVA:s-6:L1353:3` | `not mapped in crosswalk` | `AR-044` |
| `DVA:s-6:L1354:a` | `not mapped in crosswalk` | `AR-044` |
| `DVA:s-6:L1357:b` | `not mapped in crosswalk` | `AR-044` |
| `DVA:s-6:L1363:a` | `not mapped in crosswalk` | `AR-044` |
| `DVA:s-6:L1365:b` | `not mapped in crosswalk` | `AR-044` |
| `DVA:s-6:L1370:4` | `not mapped in crosswalk` | `AR-044` |
| `DVA:s-6:L1374:5` | `not mapped in crosswalk` | `AR-046` |
| `DVA:s-6:L1376:a` | `not mapped in crosswalk` | `AR-046` |
| `DVA:s-6:L1379:b` | `not mapped in crosswalk` | `AR-046` |
| `DVA:s-6:L1384:6` | `not mapped in crosswalk` | `AR-046` |
| `DVA:s-6:L1385:a` | `not mapped in crosswalk` | `AR-046` |
| `DVA:s-6:L1389:b` | `not mapped in crosswalk` | `AR-046` |
| `DVA:s-6:L1391:i` | `not mapped in crosswalk` | `AR-046` |
| `DVA:s-6:L1393:ii` | `not mapped in crosswalk` | `AR-046` |
| `DVA:s-6:L1395:iii` | `not mapped in crosswalk` | `AR-046` |
| `DVA:s-6:L1397:aa` | `not mapped in crosswalk` | `AR-046` |
| `DVA:s-6:L1399:bb` | `not mapped in crosswalk` | `AR-046` |
| `DVA:s-6:L1403:7` | `not mapped in crosswalk` | `AR-047` |
| `DVA:s-6:L1406:a` | `not mapped in crosswalk` | `AR-047` |
| `DVA:s-6:L1409:b` | `not mapped in crosswalk` | `AR-047` |
| `DVA:component:s-6a` | `not mapped in crosswalk` | — |
| `DVA:s-6a:L1415:1` | `not mapped in crosswalk` | `AR-048` |
| `DVA:s-6a:L1418:2` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1419:a` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1423:b` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1425:i` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1428:ii` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1431:iii` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1433:iv` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1437:3` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1442:a` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1444:b` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1446:c` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1449:d` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1452:e` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1454:f` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1456:g` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1458:h` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1462:i` | `not mapped in crosswalk` | `AR-049` |
| `DVA:s-6a:L1464:j` | `not mapped in crosswalk` | `AR-049` |
| `DVA:component:s-7` | `not mapped in crosswalk` | — |
| `DVA:s-7:L1471:1` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1474:a` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1476:b` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1478:c` | `not mapped in crosswalk` | `AR-050`, `AR-051` |
| `DVA:s-7:L1482:d` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1484:e` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1486:f` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1488:g` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1492:gA` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1495:h` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1498:2` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1501:a` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1503:i` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1506:ii` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1509:b` | `not mapped in crosswalk` | `AR-050` |
| `DVA:s-7:L1514:3` | `not mapped in crosswalk` | `AR-051` |
| `DVA:s-7:L1518:4` | `not mapped in crosswalk` | `AR-051` |
| `DVA:s-7:L1522:4A` | `not mapped in crosswalk` | `AR-052` |
| `DVA:s-7:L1523:a` | `not mapped in crosswalk` | `AR-052` |
| `DVA:s-7:L1531:b` | `not mapped in crosswalk` | `AR-052` |
| `DVA:s-7:L1537:c` | `not mapped in crosswalk` | `AR-052` |
| `DVA:s-7:L1540:d` | `not mapped in crosswalk` | `AR-052` |
| `DVA:s-7:L1547:e` | `not mapped in crosswalk` | `AR-052` |
| `DVA:s-7:L1553:5` | `not mapped in crosswalk` | `AR-053` |
| `DVA:s-7:L1554:a` | `not mapped in crosswalk` | `AR-053` |
| `DVA:s-7:L1559:b` | `not mapped in crosswalk` | `AR-053` |
| `DVA:s-7:L1564:c` | `not mapped in crosswalk` | `AR-053` |
| `DVA:s-7:L1569:6` | `not mapped in crosswalk` | `AR-053` |
| `DVA:s-7:L1571:a` | `not mapped in crosswalk` | `AR-053` |
| `DVA:s-7:L1573:b` | `not mapped in crosswalk` | `AR-053` |
| `DVA:s-7:L1575:7` | `not mapped in crosswalk` | `AR-054` |
| `DVA:s-7:L1576:a` | `not mapped in crosswalk` | `AR-054` |
| `DVA:s-7:L1578:i` | `not mapped in crosswalk` | `AR-054` |
| `DVA:s-7:L1580:ii` | `not mapped in crosswalk` | `AR-054` |
| `DVA:s-7:L1585:b` | `not mapped in crosswalk` | `AR-054` |
| `DVA:component:s-8` | `not mapped in crosswalk` | — |
| `DVA:s-8:L1594:1` | `not mapped in crosswalk` | `AR-055` |
| `DVA:s-8:L1597:a` | `not mapped in crosswalk` | `AR-055` |
| `DVA:s-8:L1600:b` | `not mapped in crosswalk` | `AR-055` |
| `DVA:s-8:L1604:2` | `not mapped in crosswalk` | `AR-055` |
| `DVA:s-8:L1607:3` | `not mapped in crosswalk` | `AR-056` |
| `DVA:s-8:L1611:a` | `not mapped in crosswalk` | `AR-056` |
| `DVA:s-8:L1613:b` | `not mapped in crosswalk` | `AR-056` |
| `DVA:s-8:L1615:4` | `not mapped in crosswalk` | `AR-057` |
| `DVA:s-8:L1616:a` | `not mapped in crosswalk` | `AR-057` |
| `DVA:s-8:L1621:b` | `not mapped in crosswalk` | `AR-057` |
| `DVA:s-8:L1626:c` | `not mapped in crosswalk` | `AR-057` |
| `DVA:s-8:L1629:i` | `not mapped in crosswalk` | `AR-057` |
| `DVA:s-8:L1632:ii` | `not mapped in crosswalk` | `AR-057` |
| `DVA:s-8:L1636:iii` | `not mapped in crosswalk` | `AR-057` |
| `DVA:s-8:L1640:d` | `not mapped in crosswalk` | `AR-057` |
| `DVA:s-8:L1646:5` | `not mapped in crosswalk` | `AR-058` |
| `DVA:s-8:L1649:a` | `not mapped in crosswalk` | `AR-058` |
| `DVA:s-8:L1652:b` | `not mapped in crosswalk` | `AR-058` |
| `DVA:s-8:L1654:c` | `not mapped in crosswalk` | `AR-058` |
| `DVA:s-8:L1656:d` | `not mapped in crosswalk` | `AR-058` |
| `DVA:s-8:L1660:6` | `not mapped in crosswalk` | `AR-058` |
| `DVA:component:s-9` | `not mapped in crosswalk` | — |
| `DVA:s-9:L1668:1` | `not mapped in crosswalk` | `AR-059` |
| `DVA:s-9:L1674:a` | `not mapped in crosswalk` | `AR-059` |
| `DVA:s-9:L1678:b` | `not mapped in crosswalk` | `AR-059` |
| `DVA:s-9:L1681:i` | `not mapped in crosswalk` | `AR-059` |
| `DVA:s-9:L1683:ii` | `not mapped in crosswalk` | `AR-059` |
| `DVA:s-9:L1685:iii` | `not mapped in crosswalk` | `AR-059` |
| `DVA:s-9:L1687:2` | `not mapped in crosswalk` | `AR-060` |
| `DVA:s-9:L1694:3` | `not mapped in crosswalk` | `AR-060` |
| `DVA:s-9:L1697:a` | `not mapped in crosswalk` | `AR-060` |
| `DVA:s-9:L1700:b` | `not mapped in crosswalk` | `AR-060` |
| `DVA:s-9:L1706:i` | `not mapped in crosswalk` | `AR-060` |
| `DVA:s-9:L1709:ii` | `not mapped in crosswalk` | `AR-060` |
| `DVA:s-9:L1712:iii` | `not mapped in crosswalk` | `AR-060` |
| `DVA:s-9:L1716:4` | `not mapped in crosswalk` | `AR-061` |
| `DVA:s-9:L1717:a` | `not mapped in crosswalk` | `AR-061` |
| `DVA:s-9:L1722:b` | `not mapped in crosswalk` | `AR-061` |
| `DVA:s-9:L1725:i` | `not mapped in crosswalk` | `AR-061` |
| `DVA:s-9:L1728:ii` | `not mapped in crosswalk` | `AR-061` |
| `DVA:s-9:L1731:iii` | `not mapped in crosswalk` | `AR-061` |
| `DVA:component:s-10` | `not mapped in crosswalk` | — |
| `DVA:component:s-11` | `not mapped in crosswalk` | — |
| `DVA:component:s-12` | `not mapped in crosswalk` | `AR-068` |
| `DVA:component:s-13` | `not mapped in crosswalk` | — |
| `DVA:component:s-14` | `not mapped in crosswalk` | `AR-071` |
| `DVA:s-14:L1849:entitlement` | `not mapped in crosswalk` | — |
| `DVA:component:s-15` | `not mapped in crosswalk` | — |
| `DVA:component:s-16` | `not mapped in crosswalk` | `AR-074` |
| `DVA:component:s-17` | `not mapped in crosswalk` | — |
| `DVA:component:s-18` | `not mapped in crosswalk` | — |
| `DVA:s-18:L1928:1` | `not mapped in crosswalk` | `AR-082` |
| `DVA:s-18:L1930:a` | `not mapped in crosswalk` | `AR-082` |
| `DVA:s-18:L1932:b` | `not mapped in crosswalk` | `AR-082` |
| `DVA:s-18:L1934:scope` | `not mapped in crosswalk` | — |
| `DVA:s-18:L1937:i` | `not mapped in crosswalk` | `AR-082` |
| `DVA:s-18:L1940:ii` | `not mapped in crosswalk` | `AR-082` |
| `DVA:s-18:L1940:authorisation-exception` | `not mapped in crosswalk` | — |
| `DVA:s-18:L1947:2` | `not mapped in crosswalk` | `AR-083` |
| `DVA:s-18:L1953:3` | `not mapped in crosswalk` | `AR-084` |
| `DVA:s-18:L1958:4` | `not mapped in crosswalk` | `AR-085` |
| `DVA:s-18:L1959:a` | `not mapped in crosswalk` | `AR-085` |
| `DVA:s-18:L1967:b` | `not mapped in crosswalk` | `AR-085` |
| `DVA:s-18:L1972:5` | `not mapped in crosswalk` | `AR-085` |
| `DVA:s-18:L1973:a` | `not mapped in crosswalk` | `AR-085` |
| `DVA:s-18:L1978:b` | `not mapped in crosswalk` | `AR-085` |
| `DVA:s-18:L1983:c` | `not mapped in crosswalk` | `AR-085` |
| `DVA:s-18:L1988:d` | `not mapped in crosswalk` | `AR-085` |
| `DVA:s-18:L1991:iii` | `not mapped in crosswalk` | `AR-085` |
| `DVA:component:s-18a` | `not mapped in crosswalk` | — |
| `DVA:s-18a:L1996:1` | `not mapped in crosswalk` | `AR-086` |
| `DVA:s-18a:L2000:2` | `not mapped in crosswalk` | `AR-087` |
| `DVA:s-18a:L2003:3` | `not mapped in crosswalk` | `AR-086` |
| `DVA:s-18a:L2005:4` | `not mapped in crosswalk` | `AR-087` |
| `DVA:component:s-18b` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2012:1` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2015:a` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2019:b` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2025:2` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2028:a` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2031:b` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2035:c` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2037:d` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2041:e` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2046:f` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2048:g` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2050:h` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2053:3` | `not mapped in crosswalk` | `AR-088` |
| `DVA:s-18b:L2056:4` | `not mapped in crosswalk` | `AR-088` |
| `DVA:component:s-19` | `not mapped in crosswalk` | `AR-089` |
| `DVA:s-19:L2062:1` | `not mapped in crosswalk` | `AR-089` |
| `DVA:s-19:L2064:a` | `not mapped in crosswalk` | `AR-089` |
| `DVA:s-19:L2066:b` | `not mapped in crosswalk` | `AR-089` |
| `DVA:s-19:L2068:i` | `not mapped in crosswalk` | `AR-089` |
| `DVA:s-19:L2071:ii` | `not mapped in crosswalk` | `AR-089` |
| `DVA:s-19:L2073:c` | `not mapped in crosswalk` | `AR-089` |
| `DVA:s-19:L2077:d` | `not mapped in crosswalk` | `AR-089` |
| `DVA:s-19:L2079:e` | `not mapped in crosswalk` | `AR-089` |
| `DVA:s-19:L2082:2` | `not mapped in crosswalk` | `AR-089` |
| `DVA:s-19:L2084:a` | `not mapped in crosswalk` | `AR-089` |
| `DVA:s-19:L2086:b` | `not mapped in crosswalk` | `AR-089` |
| `DVA:s-19:L2089:c` | `not mapped in crosswalk` | `AR-089` |
| `DVA:component:s-19a` | `not mapped in crosswalk` | `AR-090` |
| `DVA:s-19a:L2096:1` | `not mapped in crosswalk` | `AR-090` |
| `DVA:s-19a:L2097:a` | `not mapped in crosswalk` | `AR-090` |
| `DVA:s-19a:L2100:b` | `not mapped in crosswalk` | `AR-090` |
| `DVA:s-19a:L2108:c` | `not mapped in crosswalk` | `AR-090` |
| `DVA:s-19a:L2113:2` | `not mapped in crosswalk` | `AR-090` |
| `DVA:s-19a:L2114:a` | `not mapped in crosswalk` | `AR-090` |
| `DVA:s-19a:L2119:b` | `not mapped in crosswalk` | `AR-090` |
| `DVA:s-19a:L2125:c` | `not mapped in crosswalk` | `AR-090` |
| `DVA:component:s-20` | `not mapped in crosswalk` | `AR-091` |
| `DVA:component:s-21` | `not mapped in crosswalk` | `AR-092` |
| `DVA:s-21:L2139:1` | `not mapped in crosswalk` | `AR-092` |
| `DVA:s-21:L2142:2` | `not mapped in crosswalk` | `AR-092` |
| `DVA:component:s-22` | `not mapped in crosswalk` | `AR-093` |
| `DVA:s-22:short-title:L2147` | `s 22` | — |
| `DVA:s-22:commencement-clause:L2147` | `s 22` | — |
| `DVA:component:schedule` | `not mapped in crosswalk` | — |
| `DVA:schedule:L2181:a` | `not mapped in crosswalk` | — |
| `DVA:schedule:L2191:b` | `not mapped in crosswalk` | — |
| `DVA:schedule:L2202:i` | `not mapped in crosswalk` | — |
| `DVA:schedule:L2203:ii` | `not mapped in crosswalk` | — |
| `DVA:s-15:L1853:1` | `not mapped in crosswalk` | `AR-072` |
| `DVA:s-15:L1857:2` | `not mapped in crosswalk` | `AR-073` |
| `DVA:s-15:L1860:a` | `not mapped in crosswalk` | `AR-073` |
| `DVA:s-15:L1862:b` | `not mapped in crosswalk` | `AR-073` |
| `DVA:s-15:L1864:c` | `not mapped in crosswalk` | `AR-073` |
| `DVA:s-15:L1866:d` | `not mapped in crosswalk` | `AR-073` |
| `DVA:s-10:L1737:1` | `not mapped in crosswalk` | `AR-062`, `AR-063` |
| `DVA:s-10:L1738:a` | `not mapped in crosswalk` | `AR-062`, `AR-063` |
| `DVA:s-10:L1742:b` | `not mapped in crosswalk` | `AR-062`, `AR-063` |
| `DVA:s-10:L1747:2` | `not mapped in crosswalk` | `AR-064` |
| `DVA:s-10:L1749:a` | `not mapped in crosswalk` | `AR-064` |
| `DVA:s-10:L1751:b` | `not mapped in crosswalk` | `AR-064` |
| `DVA:s-10:L1753:c` | `not mapped in crosswalk` | `AR-064` |
| `DVA:s-10:L1759:3` | `not mapped in crosswalk` | `AR-065` |
| `DVA:s-11:L1791:2` | `not mapped in crosswalk` | `AR-067` |
| `DVA:s-11:L1792:a` | `not mapped in crosswalk` | `AR-067` |
| `DVA:s-11:L1795:b` | `not mapped in crosswalk` | `AR-067` |
| `DVA:s-13:L1824:1` | `not mapped in crosswalk` | `AR-069` |
| `DVA:s-13:L1825:a` | `not mapped in crosswalk` | `AR-069` |
| `DVA:s-13:L1829:b` | `not mapped in crosswalk` | `AR-069` |
| `DVA:s-13:L1832:i` | `not mapped in crosswalk` | `AR-069` |
| `DVA:s-13:L1835:ii` | `not mapped in crosswalk` | `AR-069` |
| `DVA:s-13:L1838:c` | `not mapped in crosswalk` | `AR-069` |
| `DVA:s-13:L1843:2` | `not mapped in crosswalk` | `AR-070` |
| `DVA:s-11:L1764:1` | `not mapped in crosswalk` | `AR-066` |
| `DVA:s-11:L1765:a` | `not mapped in crosswalk` | `AR-066` |
| `DVA:s-11:L1767:a` | `not mapped in crosswalk` | `AR-066` |
| `DVA:s-11:L1769:b` | `not mapped in crosswalk` | `AR-066` |
| `DVA:s-11:L1771:c` | `not mapped in crosswalk` | `AR-066` |
| `DVA:s-11:L1774:d` | `not mapped in crosswalk` | `AR-066` |
| `DVA:s-11:L1776:e` | `not mapped in crosswalk` | `AR-066` |
| `DVA:s-11:L1778:f` | `not mapped in crosswalk` | `AR-066` |
| `DVA:s-11:L1780:g` | `not mapped in crosswalk` | `AR-066` |
| `DVA:s-11:L1783:h` | `not mapped in crosswalk` | `AR-066` |
| `DVA:s-11:L1788:b` | `not mapped in crosswalk` | `AR-066` |
| `DVA:s-12:L1804:1` | `not mapped in crosswalk` | `AR-068` |
| `DVA:s-12:L1806:a` | `not mapped in crosswalk` | `AR-068` |
| `DVA:s-12:L1809:b` | `not mapped in crosswalk` | `AR-068` |
| `DVA:s-12:L1812:c` | `not mapped in crosswalk` | `AR-068` |
| `DVA:s-12:L1817:2` | `not mapped in crosswalk` | `AR-068` |
| `DVA:s-12:L1820:3` | `not mapped in crosswalk` | `AR-068` |
| `DVA:s-17:L1878:1` | `not mapped in crosswalk` | — |
| `DVA:s-17:L1880:a` | `not mapped in crosswalk` | `AR-075` |
| `DVA:s-17:L1882:b` | `not mapped in crosswalk` | `AR-076` |
| `DVA:s-17:L1884:c` | `not mapped in crosswalk` | `AR-077` |
| `DVA:s-17:L1886:d` | `not mapped in crosswalk` | `AR-078` |
| `DVA:s-17:L1892:i` | `not mapped in crosswalk` | — |
| `DVA:s-17:L1894:aa` | `not mapped in crosswalk` | — |
| `DVA:s-17:L1897:bb` | `not mapped in crosswalk` | — |
| `DVA:s-17:L1900:ii` | `not mapped in crosswalk` | `AR-076`, `AR-077` |
| `DVA:s-17:L1902:aa` | `not mapped in crosswalk` | `AR-076`, `AR-077` |
| `DVA:s-17:L1905:bb` | `not mapped in crosswalk` | `AR-076`, `AR-077` |
| `DVA:s-17:L1908:2` | `not mapped in crosswalk` | `AR-030`, `AR-079` |
| `DVA:s-17:L1912:3` | `not mapped in crosswalk` | `AR-038`, `AR-080` |
| `DVA:s-17:L1916:a` | `not mapped in crosswalk` | `AR-038`, `AR-080` |
| `DVA:s-17:L1918:b` | `not mapped in crosswalk` | `AR-038`, `AR-080` |
| `DVA:s-17:L1921:4` | `not mapped in crosswalk` | `AR-007`, `AR-081` |
| `DVA:s-2:trigger` | `'DVA:component:s-2'` | — |
| `DVA:s-11:L1785:proviso` | `not mapped in crosswalk` | — |
| `DVA:s-12:L1814:conclusion` | `not mapped in crosswalk` | — |
| `DVA:s-16:L1872:incorporation` | `not mapped in crosswalk` | — |
| `DVA:s-17:L1890:offence-consequence` | `not mapped in crosswalk` | — |
| `DVA:s-17:L1914:actor-penalty-consequence` | `not mapped in crosswalk` | — |
| `DVA:s-20:operative-sentence:L2133` | `'DVA:component:s-20'` | — |

## Acceptance boundary

- [x] Every current nested-register row is listed once.
- [x] All available AR-to-B1 candidate attachments are inverted and retained.
- [x] Unattached rows remain visible rather than being silently dropped.
- [x] Proposed canonical IDs are linked where the crosswalk supplies them.
- [ ] Reconstruct the original 676-row generator input from a preserved input snapshot or rerun the original deterministic generator with a checked-in versioned script and explicit input filters.
- [ ] Verify each row's statutory path and canonical ID against the permitted enacted text and exact primary source locator.
- [ ] Complete B2 semantic, Lean proof/test and reverse-traceability acceptance for each attached unit.

**Status:** reproducible row-level attachment output; not legal-unit acceptance and not the missing generator/input manifest.
