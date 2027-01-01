# Reconstructed B1–B2 676-row generator/input manifest

**Date:** 29 December 2026  
**Repository:** `zharia/legal-za-domestic-violence-act`  
**Historical B1 snapshot commit:** `9702a29a13676f5b11770272186eaea76f0106c2`  
**Historical register:** `source/b1-nested-source-unit-register-2026-12-23.md`  
**Historical register blob SHA:** `d3a7f82f9b4924e01e1d2082818430b380c84739`  
**Controlling join:** `source/b1-b2-candidate-source-unit-id-join-2026-12-23.md`

## Result

The historical 676-row processing set is reconstructed from the exact 686-row nested-register snapshot that preceded the 29 December integration of seven separately registered unnumbered operative units.

| Category | Included rows |
|---|---:|
| Component headings | 35 |
| Labelled source-unit candidates | 589 |
| Section 1 definition-parent candidates | 52 |
| **Reconstructed input rows** | **676** |
| Supplemental hierarchy/source-version nodes excluded from this input | 10 |
| **Historical nested-register rows** | **686** |

The classification is deterministic:
1. all 35 `DVA:component:*` rows are included as component headings;
2. all 57 `DVA:s1-def:*` rows are partitioned into 52 definition parents and five supplemental internal hierarchy units;
3. the remaining 594 historical rows are partitioned into 589 labelled candidates and five supplemental unnumbered/source-version units.

The 10 exclusions below are the only historical rows not included in the reconstructed 676-row set. The seven additional unnumbered units added on 29 December are not part of the historical 686-row snapshot and therefore are not members of the 676-row input.

## Ten supplemental nodes excluded from the 676-row input

| Source-unit ID | Reason for exclusion from the historical extraction categories |
|---|---|
| `DVA:s1-def:L484:section6-interim-exclusion` | Unnumbered contextual qualifier internal to the “protection order” definition; supplemental hierarchy node, not one of the 52 definition parents. |
| `DVA:s1-def:L506:residence-examples` | Unnumbered inclusive examples list internal to the “residence” definition. |
| `DVA:s1-def:L507:residence-use-condition` | Unnumbered qualifying-use condition internal to the “residence” definition. |
| `DVA:s1-def:L516:common-object` | Unnumbered common-object continuation internal to the “respondent” definition. |
| `DVA:s1-def:L518:sexual-abuse-nonlimitation` | Unnumbered non-limitation clause internal to the “sexual abuse” definition. |
| `DVA:s-14:L1849:entitlement` | Supplemental unnumbered operative sentence; the historical generator category count is the 35 component headings, 589 labelled candidates and 52 definition parents. |
| `DVA:s-18:L1934:scope` | Supplemental unnumbered shared scope clause in s 18(1). |
| `DVA:s-18:L1940:authorisation-exception` | Supplemental unnumbered trailing authorisation qualifier in s 18(1)(ii). |
| `DVA:s-22:short-title:L2147` | Supplemental semantic subdivision of the single s 22 operative sentence; not a separately labelled source-unit candidate. |
| `DVA:s-22:commencement-clause:L2147` | Supplemental semantic subdivision of the same s 22 sentence; not a separately labelled source-unit candidate. |

## Seven later-added unnumbered units excluded from the historical snapshot

These seven nodes were added to the nested register in commit `01ac576e73e0132a43b9d1de4ef0746504bf000e`, after the historical 686-row snapshot. They must not be retroactively inserted into the historical 676-row input:

- `DVA:s-2:trigger`
- `DVA:s-11:L1785:proviso`
- `DVA:s-12:L1814:conclusion`
- `DVA:s-16:L1872:incorporation`
- `DVA:s-17:L1890:offence-consequence`
- `DVA:s-17:L1914:actor-penalty-consequence`
- `DVA:s-20:operative-sentence:L2133`

## Reconstructed 676-row input membership

The following table is the complete row-level membership manifest, in the order of the historical nested-register snapshot. It contains every included input ID exactly once.

| Row | Historical B1 source-unit ID | Input category |
|---:|---|---|
| 001 | `DVA:component:preamble` | component-heading |
| 002 | `DVA:component:s-1` | component-heading |
| 003 | `DVA:s-1:L101:1` | labelled-source-unit |
| 004 | `DVA:s1-def:L103:capture` | definition-parent |
| 005 | `DVA:s-1:L105:a` | labelled-source-unit |
| 006 | `DVA:s-1:L107:b` | labelled-source-unit |
| 007 | `DVA:s1-def:L111:care-giver` | definition-parent |
| 008 | `DVA:s1-def:L115:child` | definition-parent |
| 009 | `DVA:s1-def:L117:clerk-of-the-court` | definition-parent |
| 010 | `DVA:s1-def:L120:close-relationship` | definition-parent |
| 011 | `DVA:s-1:L123:a` | labelled-source-unit |
| 012 | `DVA:s-1:L125:b` | labelled-source-unit |
| 013 | `DVA:s-1:L127:c` | labelled-source-unit |
| 014 | `DVA:s-1:L129:d` | labelled-source-unit |
| 015 | `DVA:s-1:L131:e` | labelled-source-unit |
| 016 | `DVA:s1-def:L135:coercive-behaviour` | definition-parent |
| 017 | `DVA:s1-def:L138:communication` | definition-parent |
| 018 | `DVA:s1-def:L142:complainant` | definition-parent |
| 019 | `DVA:s1-def:L146:controlling-behaviour` | definition-parent |
| 020 | `DVA:s-1:L149:a` | labelled-source-unit |
| 021 | `DVA:s-1:L151:b` | labelled-source-unit |
| 022 | `DVA:s-1:L153:c` | labelled-source-unit |
| 023 | `DVA:s-1:L155:d` | labelled-source-unit |
| 024 | `DVA:s1-def:L157:court` | definition-parent |
| 025 | `DVA:s1-def:L159:damage-to-property` | definition-parent |
| 026 | `DVA:s-1:L161:a` | labelled-source-unit |
| 027 | `DVA:s-1:L163:b` | labelled-source-unit |
| 028 | `DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service` | definition-parent |
| 029 | `DVA:s-1:L170:a` | labelled-source-unit |
| 030 | `DVA:s-1:L173:b` | labelled-source-unit |
| 031 | `DVA:s-1:L176:c` | labelled-source-unit |
| 032 | `DVA:s1-def:L180:director-general` | definition-parent |
| 033 | `DVA:s1-def:L182:disability` | definition-parent |
| 034 | `DVA:s1-def:L186:domestic-relationship` | definition-parent |
| 035 | `DVA:s-1:L189:a` | labelled-source-unit |
| 036 | `DVA:s-1:L192:b` | labelled-source-unit |
| 037 | `DVA:s-1:L196:c` | labelled-source-unit |
| 038 | `DVA:s-1:L199:d` | labelled-source-unit |
| 039 | `DVA:s-1:L201:e` | labelled-source-unit |
| 040 | `DVA:s-1:L204:f` | labelled-source-unit |
| 041 | `DVA:s1-def:L206:domestic-violence` | definition-parent |
| 042 | `DVA:s-1:L208:a` | labelled-source-unit |
| 043 | `DVA:s-1:L210:b` | labelled-source-unit |
| 044 | `DVA:s-1:L212:c` | labelled-source-unit |
| 045 | `DVA:s-1:L214:d` | labelled-source-unit |
| 046 | `DVA:s-1:L216:e` | labelled-source-unit |
| 047 | `DVA:s-1:L218:f` | labelled-source-unit |
| 048 | `DVA:s-1:L220:fA` | labelled-source-unit |
| 049 | `DVA:s-1:L222:fB` | labelled-source-unit |
| 050 | `DVA:s-1:L224:g` | labelled-source-unit |
| 051 | `DVA:s-1:L226:h` | labelled-source-unit |
| 052 | `DVA:s-1:L228:hA` | labelled-source-unit |
| 053 | `DVA:s-1:L230:hB` | labelled-source-unit |
| 054 | `DVA:s-1:L232:hC` | labelled-source-unit |
| 055 | `DVA:s-1:L234:hD` | labelled-source-unit |
| 056 | `DVA:s-1:L236:i` | labelled-source-unit |
| 057 | `DVA:s-1:L238:i` | labelled-source-unit |
| 058 | `DVA:s-1:L241:ii` | labelled-source-unit |
| 059 | `DVA:s-1:L244:j` | labelled-source-unit |
| 060 | `DVA:s1-def:L250:economic-abuse` | definition-parent |
| 061 | `DVA:s-1:L252:a` | labelled-source-unit |
| 062 | `DVA:s-1:L257:b` | labelled-source-unit |
| 063 | `DVA:s-1:L260:c` | labelled-source-unit |
| 064 | `DVA:s-1:L262:d` | labelled-source-unit |
| 065 | `DVA:s-1:L264:i` | labelled-source-unit |
| 066 | `DVA:s-1:L266:ii` | labelled-source-unit |
| 067 | `DVA:s1-def:L269:educator` | definition-parent |
| 068 | `DVA:s1-def:L278:elder-abuse` | definition-parent |
| 069 | `DVA:s1-def:L281:electronic-communication` | definition-parent |
| 070 | `DVA:s1-def:L286:electronic-communications-identity-number` | definition-parent |
| 071 | `DVA:s1-def:L289:electronic-communications-network` | definition-parent |
| 072 | `DVA:s1-def:L293:electronic-communications-service` | definition-parent |
| 073 | `DVA:s1-def:L297:electronic-communications-service-provider` | definition-parent |
| 074 | `DVA:s1-def:L301:emergency-monetary-relief` | definition-parent |
| 075 | `DVA:s-1:L303:a` | labelled-source-unit |
| 076 | `DVA:s-1:L306:i` | labelled-source-unit |
| 077 | `DVA:s-1:L308:ii` | labelled-source-unit |
| 078 | `DVA:s-1:L310:iii` | labelled-source-unit |
| 079 | `DVA:s-1:L312:iv` | labelled-source-unit |
| 080 | `DVA:s-1:L314:v` | labelled-source-unit |
| 081 | `DVA:s-1:L316:vi` | labelled-source-unit |
| 082 | `DVA:s-1:L318:vii` | labelled-source-unit |
| 083 | `DVA:s-1:L320:b` | labelled-source-unit |
| 084 | `DVA:s1-def:L324:emotional-verbal-or-psychological-abuse` | definition-parent |
| 085 | `DVA:s-1:L328:a` | labelled-source-unit |
| 086 | `DVA:s-1:L330:b` | labelled-source-unit |
| 087 | `DVA:s-1:L332:c` | labelled-source-unit |
| 088 | `DVA:s-1:L335:d` | labelled-source-unit |
| 089 | `DVA:s-1:L337:e` | labelled-source-unit |
| 090 | `DVA:s-1:L340:f` | labelled-source-unit |
| 091 | `DVA:s-1:L343:g` | labelled-source-unit |
| 092 | `DVA:s-1:L346:h` | labelled-source-unit |
| 093 | `DVA:s1-def:L348:expose-a-child-to-domestic-violence` | definition-parent |
| 094 | `DVA:s-1:L350:a` | labelled-source-unit |
| 095 | `DVA:s-1:L352:b` | labelled-source-unit |
| 096 | `DVA:s1-def:L354:functionary` | definition-parent |
| 097 | `DVA:s-1:L356:a` | labelled-source-unit |
| 098 | `DVA:s-1:L359:b` | labelled-source-unit |
| 099 | `DVA:s1-def:L361:harassment` | definition-parent |
| 100 | `DVA:s-1:L363:a` | labelled-source-unit |
| 101 | `DVA:s-1:L365:i` | labelled-source-unit |
| 102 | `DVA:s-1:L368:ii` | labelled-source-unit |
| 103 | `DVA:s-1:L374:b` | labelled-source-unit |
| 104 | `DVA:s-1:L377:i` | labelled-source-unit |
| 105 | `DVA:s-1:L379:ii` | labelled-source-unit |
| 106 | `DVA:s-1:L381:c` | labelled-source-unit |
| 107 | `DVA:s-1:L385:d` | labelled-source-unit |
| 108 | `DVA:s-1:L387:e` | labelled-source-unit |
| 109 | `DVA:s-1:L391:f` | labelled-source-unit |
| 110 | `DVA:s-1:L394:g` | labelled-source-unit |
| 111 | `DVA:s-1:L397:h` | labelled-source-unit |
| 112 | `DVA:s-1:L400:i` | labelled-source-unit |
| 113 | `DVA:s-1:L402:ii` | labelled-source-unit |
| 114 | `DVA:s-1:L404:iii` | labelled-source-unit |
| 115 | `DVA:s-1:L407:i` | labelled-source-unit |
| 116 | `DVA:s-1:L410:i` | labelled-source-unit |
| 117 | `DVA:s-1:L412:ii` | labelled-source-unit |
| 118 | `DVA:s-1:L414:iii` | labelled-source-unit |
| 119 | `DVA:s-1:L416:iv` | labelled-source-unit |
| 120 | `DVA:s1-def:L419:health-care-personnel` | definition-parent |
| 121 | `DVA:s1-def:L423:integrated-electronic-repository` | definition-parent |
| 122 | `DVA:s1-def:L426:intimidation` | definition-parent |
| 123 | `DVA:s-1:L428:a` | labelled-source-unit |
| 124 | `DVA:s-1:L430:b` | labelled-source-unit |
| 125 | `DVA:s-1:L433:c` | labelled-source-unit |
| 126 | `DVA:s-1:L435:d` | labelled-source-unit |
| 127 | `DVA:s1-def:L442:medical-practitioner` | definition-parent |
| 128 | `DVA:s1-def:L445:member-of-the-south-african-police-service` | definition-parent |
| 129 | `DVA:s1-def:L448:minister` | definition-parent |
| 130 | `DVA:s1-def:L450:official-in-the-employ-of-a-public-health-establishment` | definition-parent |
| 131 | `DVA:s-1:L452:a` | labelled-source-unit |
| 132 | `DVA:s-1:L455:b` | labelled-source-unit |
| 133 | `DVA:s1-def:L458:peace-officer` | definition-parent |
| 134 | `DVA:s1-def:L460:physical-abuse` | definition-parent |
| 135 | `DVA:s-1:L462:a` | labelled-source-unit |
| 136 | `DVA:s-1:L464:b` | labelled-source-unit |
| 137 | `DVA:s-1:L466:c` | labelled-source-unit |
| 138 | `DVA:s-1:L468:i` | labelled-source-unit |
| 139 | `DVA:s-1:L470:ii` | labelled-source-unit |
| 140 | `DVA:s-1:L475:iii` | labelled-source-unit |
| 141 | `DVA:s-1:L480:d` | labelled-source-unit |
| 142 | `DVA:s1-def:L482:prescribed` | definition-parent |
| 143 | `DVA:s1-def:L484:protection-order` | definition-parent |
| 144 | `DVA:s1-def:L487:related-person` | definition-parent |
| 145 | `DVA:s1-def:L490:related-person-abuse` | definition-parent |
| 146 | `DVA:s-1:L492:a` | labelled-source-unit |
| 147 | `DVA:s-1:L495:b` | labelled-source-unit |
| 148 | `DVA:s-1:L498:c` | labelled-source-unit |
| 149 | `DVA:s-1:L501:d` | labelled-source-unit |
| 150 | `DVA:s1-def:L506:residence` | definition-parent |
| 151 | `DVA:s1-def:L509:respondent` | definition-parent |
| 152 | `DVA:s-1:L512:a` | labelled-source-unit |
| 153 | `DVA:s-1:L514:b` | labelled-source-unit |
| 154 | `DVA:s1-def:L518:sexual-abuse` | definition-parent |
| 155 | `DVA:s1-def:L522:sexual-harassment` | definition-parent |
| 156 | `DVA:s-1:L524:a` | labelled-source-unit |
| 157 | `DVA:s-1:L527:b` | labelled-source-unit |
| 158 | `DVA:s-1:L531:i` | labelled-source-unit |
| 159 | `DVA:s-1:L533:ii` | labelled-source-unit |
| 160 | `DVA:s-1:L539:c` | labelled-source-unit |
| 161 | `DVA:s-1:L542:d` | labelled-source-unit |
| 162 | `DVA:s1-def:L545:sheriff` | definition-parent |
| 163 | `DVA:s1-def:L548:social-worker` | definition-parent |
| 164 | `DVA:s1-def:L551:spiritual-abuse` | definition-parent |
| 165 | `DVA:s-1:L553:a` | labelled-source-unit |
| 166 | `DVA:s-1:L556:b` | labelled-source-unit |
| 167 | `DVA:s-1:L560:c` | labelled-source-unit |
| 168 | `DVA:s1-def:L563:third-party-actor` | definition-parent |
| 169 | `DVA:s-1:L565:a` | labelled-source-unit |
| 170 | `DVA:s-1:L567:b` | labelled-source-unit |
| 171 | `DVA:s-1:L570:c` | labelled-source-unit |
| 172 | `DVA:s-1:L572:i` | labelled-source-unit |
| 173 | `DVA:s-1:L575:ii` | labelled-source-unit |
| 174 | `DVA:s1-def:L578:this-act` | definition-parent |
| 175 | `DVA:s1-def:L580:weapon` | definition-parent |
| 176 | `DVA:s-1:L582:a` | labelled-source-unit |
| 177 | `DVA:s-1:L585:b` | labelled-source-unit |
| 178 | `DVA:s-1:L588:2` | labelled-source-unit |
| 179 | `DVA:s-1:L589:a` | labelled-source-unit |
| 180 | `DVA:s-1:L594:b` | labelled-source-unit |
| 181 | `DVA:s-1:L597:c` | labelled-source-unit |
| 182 | `DVA:component:s-2` | component-heading |
| 183 | `DVA:s-2:L607:a` | labelled-source-unit |
| 184 | `DVA:s-2:L611:b` | labelled-source-unit |
| 185 | `DVA:s-2:L614:c` | labelled-source-unit |
| 186 | `DVA:component:s-2a` | component-heading |
| 187 | `DVA:s-2a:L621:1` | labelled-source-unit |
| 188 | `DVA:s-2a:L623:a` | labelled-source-unit |
| 189 | `DVA:s-2a:L625:b` | labelled-source-unit |
| 190 | `DVA:s-2a:L627:2` | labelled-source-unit |
| 191 | `DVA:s-2a:L632:a` | labelled-source-unit |
| 192 | `DVA:s-2a:L634:i` | labelled-source-unit |
| 193 | `DVA:s-2a:L637:ii` | labelled-source-unit |
| 194 | `DVA:s-2a:L639:aa` | labelled-source-unit |
| 195 | `DVA:s-2a:L641:bb` | labelled-source-unit |
| 196 | `DVA:s-2a:L643:b` | labelled-source-unit |
| 197 | `DVA:s-2a:L645:c` | labelled-source-unit |
| 198 | `DVA:s-2a:L648:3` | labelled-source-unit |
| 199 | `DVA:s-2a:L650:a` | labelled-source-unit |
| 200 | `DVA:s-2a:L654:b` | labelled-source-unit |
| 201 | `DVA:component:s-2b` | component-heading |
| 202 | `DVA:s-2b:L660:1` | labelled-source-unit |
| 203 | `DVA:s-2b:L667:2` | labelled-source-unit |
| 204 | `DVA:s-2b:L669:a` | labelled-source-unit |
| 205 | `DVA:s-2b:L671:b` | labelled-source-unit |
| 206 | `DVA:s-2b:L673:c` | labelled-source-unit |
| 207 | `DVA:s-2b:L676:3` | labelled-source-unit |
| 208 | `DVA:s-2b:L678:a` | labelled-source-unit |
| 209 | `DVA:s-2b:L682:b` | labelled-source-unit |
| 210 | `DVA:s-2b:L685:4` | labelled-source-unit |
| 211 | `DVA:component:s-3` | component-heading |
| 212 | `DVA:s-3:L690:1` | labelled-source-unit |
| 213 | `DVA:s-3:L694:2` | labelled-source-unit |
| 214 | `DVA:s-3:L699:3` | labelled-source-unit |
| 215 | `DVA:s-3:L702:a` | labelled-source-unit |
| 216 | `DVA:s-3:L704:b` | labelled-source-unit |
| 217 | `DVA:s-3:L707:i` | labelled-source-unit |
| 218 | `DVA:s-3:L710:ii` | labelled-source-unit |
| 219 | `DVA:s-3:L713:iii` | labelled-source-unit |
| 220 | `DVA:s-3:L717:c` | labelled-source-unit |
| 221 | `DVA:component:s-3a` | component-heading |
| 222 | `DVA:s-3a:L723:1` | labelled-source-unit |
| 223 | `DVA:s-3a:L725:a` | labelled-source-unit |
| 224 | `DVA:s-3a:L728:b` | labelled-source-unit |
| 225 | `DVA:s-3a:L733:2` | labelled-source-unit |
| 226 | `DVA:s-3a:L735:a` | labelled-source-unit |
| 227 | `DVA:s-3a:L738:b` | labelled-source-unit |
| 228 | `DVA:component:s-4` | component-heading |
| 229 | `DVA:s-4:L745:1` | labelled-source-unit |
| 230 | `DVA:s-4:L746:a` | labelled-source-unit |
| 231 | `DVA:s-4:L749:b` | labelled-source-unit |
| 232 | `DVA:s-4:L750:i` | labelled-source-unit |
| 233 | `DVA:s-4:L753:aa` | labelled-source-unit |
| 234 | `DVA:s-4:L755:bb` | labelled-source-unit |
| 235 | `DVA:s-4:L759:ii` | labelled-source-unit |
| 236 | `DVA:s-4:L763:2` | labelled-source-unit |
| 237 | `DVA:s-4:L767:a` | labelled-source-unit |
| 238 | `DVA:s-4:L769:b` | labelled-source-unit |
| 239 | `DVA:s-4:L772:3` | labelled-source-unit |
| 240 | `DVA:s-4:L773:a` | labelled-source-unit |
| 241 | `DVA:s-4:L777:b` | labelled-source-unit |
| 242 | `DVA:s-4:L780:i` | labelled-source-unit |
| 243 | `DVA:s-4:L783:ii` | labelled-source-unit |
| 244 | `DVA:s-4:L785:4` | labelled-source-unit |
| 245 | `DVA:s-4:L789:5` | labelled-source-unit |
| 246 | `DVA:s-4:L794:6` | labelled-source-unit |
| 247 | `DVA:s-4:L797:7` | labelled-source-unit |
| 248 | `DVA:s-4:L798:a` | labelled-source-unit |
| 249 | `DVA:s-4:L802:b` | labelled-source-unit |
| 250 | `DVA:component:s-4a` | component-heading |
| 251 | `DVA:s-4a:L808:1` | labelled-source-unit |
| 252 | `DVA:s-4a:L810:a` | labelled-source-unit |
| 253 | `DVA:s-4a:L814:b` | labelled-source-unit |
| 254 | `DVA:s-4a:L818:2` | labelled-source-unit |
| 255 | `DVA:s-4a:L820:a` | labelled-source-unit |
| 256 | `DVA:s-4a:L822:b` | labelled-source-unit |
| 257 | `DVA:s-4a:L825:3` | labelled-source-unit |
| 258 | `DVA:s-4a:L828:4` | labelled-source-unit |
| 259 | `DVA:s-4a:L831:5` | labelled-source-unit |
| 260 | `DVA:s-4a:L836:6` | labelled-source-unit |
| 261 | `DVA:s-4a:L839:a` | labelled-source-unit |
| 262 | `DVA:s-4a:L842:b` | labelled-source-unit |
| 263 | `DVA:s-4a:L846:7` | labelled-source-unit |
| 264 | `DVA:s-4a:L851:a` | labelled-source-unit |
| 265 | `DVA:s-4a:L855:b` | labelled-source-unit |
| 266 | `DVA:s-4a:L858:c` | labelled-source-unit |
| 267 | `DVA:s-4a:L860:i` | labelled-source-unit |
| 268 | `DVA:s-4a:L863:ii` | labelled-source-unit |
| 269 | `DVA:s-4a:L867:8` | labelled-source-unit |
| 270 | `DVA:s-4a:L871:9` | labelled-source-unit |
| 271 | `DVA:s-4a:L873:a` | labelled-source-unit |
| 272 | `DVA:s-4a:L875:i` | labelled-source-unit |
| 273 | `DVA:s-4a:L877:ii` | labelled-source-unit |
| 274 | `DVA:s-4a:L881:iii` | labelled-source-unit |
| 275 | `DVA:s-4a:L883:b` | labelled-source-unit |
| 276 | `DVA:s-4a:L889:10` | labelled-source-unit |
| 277 | `DVA:s-4a:L892:11` | labelled-source-unit |
| 278 | `DVA:s-4a:L896:12` | labelled-source-unit |
| 279 | `DVA:component:s-5` | component-heading |
| 280 | `DVA:s-5:L903:1` | labelled-source-unit |
| 281 | `DVA:s-5:L908:1A` | labelled-source-unit |
| 282 | `DVA:s-5:L911:a` | labelled-source-unit |
| 283 | `DVA:s-5:L916:b` | labelled-source-unit |
| 284 | `DVA:s-5:L921:2` | labelled-source-unit |
| 285 | `DVA:s-5:L923:a` | labelled-source-unit |
| 286 | `DVA:s-5:L925:i` | labelled-source-unit |
| 287 | `DVA:s-5:L927:ii` | labelled-source-unit |
| 288 | `DVA:s-5:L930:b` | labelled-source-unit |
| 289 | `DVA:s-5:L937:3` | labelled-source-unit |
| 290 | `DVA:s-5:L938:a` | labelled-source-unit |
| 291 | `DVA:s-5:L940:i` | labelled-source-unit |
| 292 | `DVA:s-5:L943:ii` | labelled-source-unit |
| 293 | `DVA:s-5:L945:iii` | labelled-source-unit |
| 294 | `DVA:s-5:L950:b` | labelled-source-unit |
| 295 | `DVA:s-5:L953:c` | labelled-source-unit |
| 296 | `DVA:s-5:L955:i` | labelled-source-unit |
| 297 | `DVA:s-5:L957:ii` | labelled-source-unit |
| 298 | `DVA:s-5:L959:4` | labelled-source-unit |
| 299 | `DVA:s-5:L960:a` | labelled-source-unit |
| 300 | `DVA:s-5:L966:b` | labelled-source-unit |
| 301 | `DVA:s-5:L969:c` | labelled-source-unit |
| 302 | `DVA:s-5:L973:5` | labelled-source-unit |
| 303 | `DVA:s-5:L974:a` | labelled-source-unit |
| 304 | `DVA:s-5:L980:b` | labelled-source-unit |
| 305 | `DVA:s-5:L982:6` | labelled-source-unit |
| 306 | `DVA:s-5:L985:7` | labelled-source-unit |
| 307 | `DVA:s-5:L988:a` | labelled-source-unit |
| 308 | `DVA:s-5:L990:b` | labelled-source-unit |
| 309 | `DVA:s-5:L992:c` | labelled-source-unit |
| 310 | `DVA:s-5:L994:i` | labelled-source-unit |
| 311 | `DVA:s-5:L996:ii` | labelled-source-unit |
| 312 | `DVA:s-5:L1000:8` | labelled-source-unit |
| 313 | `DVA:s-5:L1003:a` | labelled-source-unit |
| 314 | `DVA:s-5:L1005:b` | labelled-source-unit |
| 315 | `DVA:s-5:L1009:9` | labelled-source-unit |
| 316 | `DVA:component:s-5a` | component-heading |
| 317 | `DVA:s-5a:L1016:1` | labelled-source-unit |
| 318 | `DVA:s-5a:L1021:2` | labelled-source-unit |
| 319 | `DVA:s-5a:L1022:a` | labelled-source-unit |
| 320 | `DVA:s-5a:L1025:b` | labelled-source-unit |
| 321 | `DVA:s-5a:L1027:i` | labelled-source-unit |
| 322 | `DVA:s-5a:L1030:ii` | labelled-source-unit |
| 323 | `DVA:s-5a:L1033:3` | labelled-source-unit |
| 324 | `DVA:s-5a:L1036:a` | labelled-source-unit |
| 325 | `DVA:s-5a:L1038:b` | labelled-source-unit |
| 326 | `DVA:s-5a:L1041:c` | labelled-source-unit |
| 327 | `DVA:s-5a:L1043:d` | labelled-source-unit |
| 328 | `DVA:component:s-5b` | component-heading |
| 329 | `DVA:s-5b:L1049:1` | labelled-source-unit |
| 330 | `DVA:s-5b:L1053:a` | labelled-source-unit |
| 331 | `DVA:s-5b:L1056:b` | labelled-source-unit |
| 332 | `DVA:s-5b:L1060:i` | labelled-source-unit |
| 333 | `DVA:s-5b:L1063:ii` | labelled-source-unit |
| 334 | `DVA:s-5b:L1066:iii` | labelled-source-unit |
| 335 | `DVA:s-5b:L1070:iv` | labelled-source-unit |
| 336 | `DVA:s-5b:L1075:v` | labelled-source-unit |
| 337 | `DVA:s-5b:L1080:vi` | labelled-source-unit |
| 338 | `DVA:s-5b:L1083:aa` | labelled-source-unit |
| 339 | `DVA:s-5b:L1086:bb` | labelled-source-unit |
| 340 | `DVA:s-5b:L1089:2` | labelled-source-unit |
| 341 | `DVA:s-5b:L1094:3` | labelled-source-unit |
| 342 | `DVA:s-5b:L1095:a` | labelled-source-unit |
| 343 | `DVA:s-5b:L1099:b` | labelled-source-unit |
| 344 | `DVA:s-5b:L1102:i` | labelled-source-unit |
| 345 | `DVA:s-5b:L1106:ii` | labelled-source-unit |
| 346 | `DVA:s-5b:L1108:aa` | labelled-source-unit |
| 347 | `DVA:s-5b:L1111:bb` | labelled-source-unit |
| 348 | `DVA:s-5b:L1114:cc` | labelled-source-unit |
| 349 | `DVA:s-5b:L1117:4` | labelled-source-unit |
| 350 | `DVA:s-5b:L1119:a` | labelled-source-unit |
| 351 | `DVA:s-5b:L1121:b` | labelled-source-unit |
| 352 | `DVA:s-5b:L1124:c` | labelled-source-unit |
| 353 | `DVA:s-5b:L1126:d` | labelled-source-unit |
| 354 | `DVA:s-5b:L1129:5` | labelled-source-unit |
| 355 | `DVA:s-5b:L1130:a` | labelled-source-unit |
| 356 | `DVA:s-5b:L1136:b` | labelled-source-unit |
| 357 | `DVA:s-5b:L1139:6` | labelled-source-unit |
| 358 | `DVA:s-5b:L1140:a` | labelled-source-unit |
| 359 | `DVA:s-5b:L1146:b` | labelled-source-unit |
| 360 | `DVA:s-5b:L1152:c` | labelled-source-unit |
| 361 | `DVA:s-5b:L1158:d` | labelled-source-unit |
| 362 | `DVA:s-5b:L1162:7` | labelled-source-unit |
| 363 | `DVA:s-5b:L1166:a` | labelled-source-unit |
| 364 | `DVA:s-5b:L1168:b` | labelled-source-unit |
| 365 | `DVA:s-5b:L1170:c` | labelled-source-unit |
| 366 | `DVA:s-5b:L1172:8` | labelled-source-unit |
| 367 | `DVA:s-5b:L1174:a` | labelled-source-unit |
| 368 | `DVA:s-5b:L1178:b` | labelled-source-unit |
| 369 | `DVA:s-5b:L1181:i` | labelled-source-unit |
| 370 | `DVA:s-5b:L1183:ii` | labelled-source-unit |
| 371 | `DVA:s-5b:L1185:iii` | labelled-source-unit |
| 372 | `DVA:s-5b:L1187:iv` | labelled-source-unit |
| 373 | `DVA:s-5b:L1190:c` | labelled-source-unit |
| 374 | `DVA:s-5b:L1194:d` | labelled-source-unit |
| 375 | `DVA:s-5b:L1198:9` | labelled-source-unit |
| 376 | `DVA:s-5b:L1201:a` | labelled-source-unit |
| 377 | `DVA:s-5b:L1203:b` | labelled-source-unit |
| 378 | `DVA:s-5b:L1205:c` | labelled-source-unit |
| 379 | `DVA:s-5b:L1208:10` | labelled-source-unit |
| 380 | `DVA:s-5b:L1209:a` | labelled-source-unit |
| 381 | `DVA:s-5b:L1215:b` | labelled-source-unit |
| 382 | `DVA:s-5b:L1217:i` | labelled-source-unit |
| 383 | `DVA:s-5b:L1219:ii` | labelled-source-unit |
| 384 | `DVA:s-5b:L1223:c` | labelled-source-unit |
| 385 | `DVA:s-5b:L1228:d` | labelled-source-unit |
| 386 | `DVA:s-5b:L1231:11` | labelled-source-unit |
| 387 | `DVA:s-5b:L1234:a` | labelled-source-unit |
| 388 | `DVA:s-5b:L1239:b` | labelled-source-unit |
| 389 | `DVA:s-5b:L1242:c` | labelled-source-unit |
| 390 | `DVA:s-5b:L1245:d` | labelled-source-unit |
| 391 | `DVA:s-5b:L1247:12` | labelled-source-unit |
| 392 | `DVA:component:s-5c` | component-heading |
| 393 | `DVA:s-5c:L1254:1` | labelled-source-unit |
| 394 | `DVA:s-5c:L1259:2` | labelled-source-unit |
| 395 | `DVA:s-5c:L1263:a` | labelled-source-unit |
| 396 | `DVA:s-5c:L1265:b` | labelled-source-unit |
| 397 | `DVA:s-5c:L1267:c` | labelled-source-unit |
| 398 | `DVA:s-5c:L1269:3` | labelled-source-unit |
| 399 | `DVA:s-5c:L1271:a` | labelled-source-unit |
| 400 | `DVA:s-5c:L1273:b` | labelled-source-unit |
| 401 | `DVA:s-5c:L1277:c` | labelled-source-unit |
| 402 | `DVA:component:s-6` | component-heading |
| 403 | `DVA:s-6:L1286:1` | labelled-source-unit |
| 404 | `DVA:s-6:L1289:a` | labelled-source-unit |
| 405 | `DVA:s-6:L1291:b` | labelled-source-unit |
| 406 | `DVA:s-6:L1296:1A` | labelled-source-unit |
| 407 | `DVA:s-6:L1300:a` | labelled-source-unit |
| 408 | `DVA:s-6:L1302:b` | labelled-source-unit |
| 409 | `DVA:s-6:L1308:2` | labelled-source-unit |
| 410 | `DVA:s-6:L1311:a` | labelled-source-unit |
| 411 | `DVA:s-6:L1313:b` | labelled-source-unit |
| 412 | `DVA:s-6:L1316:c` | labelled-source-unit |
| 413 | `DVA:s-6:L1318:i` | labelled-source-unit |
| 414 | `DVA:s-6:L1323:ii` | labelled-source-unit |
| 415 | `DVA:s-6:L1325:2A` | labelled-source-unit |
| 416 | `DVA:s-6:L1326:a` | labelled-source-unit |
| 417 | `DVA:s-6:L1331:i` | labelled-source-unit |
| 418 | `DVA:s-6:L1333:ii` | labelled-source-unit |
| 419 | `DVA:s-6:L1337:b` | labelled-source-unit |
| 420 | `DVA:s-6:L1340:2B` | labelled-source-unit |
| 421 | `DVA:s-6:L1341:a` | labelled-source-unit |
| 422 | `DVA:s-6:L1346:i` | labelled-source-unit |
| 423 | `DVA:s-6:L1348:ii` | labelled-source-unit |
| 424 | `DVA:s-6:L1350:b` | labelled-source-unit |
| 425 | `DVA:s-6:L1353:3` | labelled-source-unit |
| 426 | `DVA:s-6:L1354:a` | labelled-source-unit |
| 427 | `DVA:s-6:L1357:b` | labelled-source-unit |
| 428 | `DVA:s-6:L1363:a` | labelled-source-unit |
| 429 | `DVA:s-6:L1365:b` | labelled-source-unit |
| 430 | `DVA:s-6:L1370:4` | labelled-source-unit |
| 431 | `DVA:s-6:L1374:5` | labelled-source-unit |
| 432 | `DVA:s-6:L1376:a` | labelled-source-unit |
| 433 | `DVA:s-6:L1379:b` | labelled-source-unit |
| 434 | `DVA:s-6:L1384:6` | labelled-source-unit |
| 435 | `DVA:s-6:L1385:a` | labelled-source-unit |
| 436 | `DVA:s-6:L1389:b` | labelled-source-unit |
| 437 | `DVA:s-6:L1391:i` | labelled-source-unit |
| 438 | `DVA:s-6:L1393:ii` | labelled-source-unit |
| 439 | `DVA:s-6:L1395:iii` | labelled-source-unit |
| 440 | `DVA:s-6:L1397:aa` | labelled-source-unit |
| 441 | `DVA:s-6:L1399:bb` | labelled-source-unit |
| 442 | `DVA:s-6:L1403:7` | labelled-source-unit |
| 443 | `DVA:s-6:L1406:a` | labelled-source-unit |
| 444 | `DVA:s-6:L1409:b` | labelled-source-unit |
| 445 | `DVA:component:s-6a` | component-heading |
| 446 | `DVA:s-6a:L1415:1` | labelled-source-unit |
| 447 | `DVA:s-6a:L1418:2` | labelled-source-unit |
| 448 | `DVA:s-6a:L1419:a` | labelled-source-unit |
| 449 | `DVA:s-6a:L1423:b` | labelled-source-unit |
| 450 | `DVA:s-6a:L1425:i` | labelled-source-unit |
| 451 | `DVA:s-6a:L1428:ii` | labelled-source-unit |
| 452 | `DVA:s-6a:L1431:iii` | labelled-source-unit |
| 453 | `DVA:s-6a:L1433:iv` | labelled-source-unit |
| 454 | `DVA:s-6a:L1437:3` | labelled-source-unit |
| 455 | `DVA:s-6a:L1442:a` | labelled-source-unit |
| 456 | `DVA:s-6a:L1444:b` | labelled-source-unit |
| 457 | `DVA:s-6a:L1446:c` | labelled-source-unit |
| 458 | `DVA:s-6a:L1449:d` | labelled-source-unit |
| 459 | `DVA:s-6a:L1452:e` | labelled-source-unit |
| 460 | `DVA:s-6a:L1454:f` | labelled-source-unit |
| 461 | `DVA:s-6a:L1456:g` | labelled-source-unit |
| 462 | `DVA:s-6a:L1458:h` | labelled-source-unit |
| 463 | `DVA:s-6a:L1462:i` | labelled-source-unit |
| 464 | `DVA:s-6a:L1464:j` | labelled-source-unit |
| 465 | `DVA:component:s-7` | component-heading |
| 466 | `DVA:s-7:L1471:1` | labelled-source-unit |
| 467 | `DVA:s-7:L1474:a` | labelled-source-unit |
| 468 | `DVA:s-7:L1476:b` | labelled-source-unit |
| 469 | `DVA:s-7:L1478:c` | labelled-source-unit |
| 470 | `DVA:s-7:L1482:d` | labelled-source-unit |
| 471 | `DVA:s-7:L1484:e` | labelled-source-unit |
| 472 | `DVA:s-7:L1486:f` | labelled-source-unit |
| 473 | `DVA:s-7:L1488:g` | labelled-source-unit |
| 474 | `DVA:s-7:L1492:gA` | labelled-source-unit |
| 475 | `DVA:s-7:L1495:h` | labelled-source-unit |
| 476 | `DVA:s-7:L1498:2` | labelled-source-unit |
| 477 | `DVA:s-7:L1501:a` | labelled-source-unit |
| 478 | `DVA:s-7:L1503:i` | labelled-source-unit |
| 479 | `DVA:s-7:L1506:ii` | labelled-source-unit |
| 480 | `DVA:s-7:L1509:b` | labelled-source-unit |
| 481 | `DVA:s-7:L1514:3` | labelled-source-unit |
| 482 | `DVA:s-7:L1518:4` | labelled-source-unit |
| 483 | `DVA:s-7:L1522:4A` | labelled-source-unit |
| 484 | `DVA:s-7:L1523:a` | labelled-source-unit |
| 485 | `DVA:s-7:L1531:b` | labelled-source-unit |
| 486 | `DVA:s-7:L1537:c` | labelled-source-unit |
| 487 | `DVA:s-7:L1540:d` | labelled-source-unit |
| 488 | `DVA:s-7:L1547:e` | labelled-source-unit |
| 489 | `DVA:s-7:L1553:5` | labelled-source-unit |
| 490 | `DVA:s-7:L1554:a` | labelled-source-unit |
| 491 | `DVA:s-7:L1559:b` | labelled-source-unit |
| 492 | `DVA:s-7:L1564:c` | labelled-source-unit |
| 493 | `DVA:s-7:L1569:6` | labelled-source-unit |
| 494 | `DVA:s-7:L1571:a` | labelled-source-unit |
| 495 | `DVA:s-7:L1573:b` | labelled-source-unit |
| 496 | `DVA:s-7:L1575:7` | labelled-source-unit |
| 497 | `DVA:s-7:L1576:a` | labelled-source-unit |
| 498 | `DVA:s-7:L1578:i` | labelled-source-unit |
| 499 | `DVA:s-7:L1580:ii` | labelled-source-unit |
| 500 | `DVA:s-7:L1585:b` | labelled-source-unit |
| 501 | `DVA:component:s-8` | component-heading |
| 502 | `DVA:s-8:L1594:1` | labelled-source-unit |
| 503 | `DVA:s-8:L1597:a` | labelled-source-unit |
| 504 | `DVA:s-8:L1600:b` | labelled-source-unit |
| 505 | `DVA:s-8:L1604:2` | labelled-source-unit |
| 506 | `DVA:s-8:L1607:3` | labelled-source-unit |
| 507 | `DVA:s-8:L1611:a` | labelled-source-unit |
| 508 | `DVA:s-8:L1613:b` | labelled-source-unit |
| 509 | `DVA:s-8:L1615:4` | labelled-source-unit |
| 510 | `DVA:s-8:L1616:a` | labelled-source-unit |
| 511 | `DVA:s-8:L1621:b` | labelled-source-unit |
| 512 | `DVA:s-8:L1626:c` | labelled-source-unit |
| 513 | `DVA:s-8:L1629:i` | labelled-source-unit |
| 514 | `DVA:s-8:L1632:ii` | labelled-source-unit |
| 515 | `DVA:s-8:L1636:iii` | labelled-source-unit |
| 516 | `DVA:s-8:L1640:d` | labelled-source-unit |
| 517 | `DVA:s-8:L1646:5` | labelled-source-unit |
| 518 | `DVA:s-8:L1649:a` | labelled-source-unit |
| 519 | `DVA:s-8:L1652:b` | labelled-source-unit |
| 520 | `DVA:s-8:L1654:c` | labelled-source-unit |
| 521 | `DVA:s-8:L1656:d` | labelled-source-unit |
| 522 | `DVA:s-8:L1660:6` | labelled-source-unit |
| 523 | `DVA:component:s-9` | component-heading |
| 524 | `DVA:s-9:L1668:1` | labelled-source-unit |
| 525 | `DVA:s-9:L1674:a` | labelled-source-unit |
| 526 | `DVA:s-9:L1678:b` | labelled-source-unit |
| 527 | `DVA:s-9:L1681:i` | labelled-source-unit |
| 528 | `DVA:s-9:L1683:ii` | labelled-source-unit |
| 529 | `DVA:s-9:L1685:iii` | labelled-source-unit |
| 530 | `DVA:s-9:L1687:2` | labelled-source-unit |
| 531 | `DVA:s-9:L1694:3` | labelled-source-unit |
| 532 | `DVA:s-9:L1697:a` | labelled-source-unit |
| 533 | `DVA:s-9:L1700:b` | labelled-source-unit |
| 534 | `DVA:s-9:L1706:i` | labelled-source-unit |
| 535 | `DVA:s-9:L1709:ii` | labelled-source-unit |
| 536 | `DVA:s-9:L1712:iii` | labelled-source-unit |
| 537 | `DVA:s-9:L1716:4` | labelled-source-unit |
| 538 | `DVA:s-9:L1717:a` | labelled-source-unit |
| 539 | `DVA:s-9:L1722:b` | labelled-source-unit |
| 540 | `DVA:s-9:L1725:i` | labelled-source-unit |
| 541 | `DVA:s-9:L1728:ii` | labelled-source-unit |
| 542 | `DVA:s-9:L1731:iii` | labelled-source-unit |
| 543 | `DVA:component:s-10` | component-heading |
| 544 | `DVA:component:s-11` | component-heading |
| 545 | `DVA:component:s-12` | component-heading |
| 546 | `DVA:component:s-13` | component-heading |
| 547 | `DVA:component:s-14` | component-heading |
| 548 | `DVA:component:s-15` | component-heading |
| 549 | `DVA:component:s-16` | component-heading |
| 550 | `DVA:component:s-17` | component-heading |
| 551 | `DVA:component:s-18` | component-heading |
| 552 | `DVA:s-18:L1928:1` | labelled-source-unit |
| 553 | `DVA:s-18:L1930:a` | labelled-source-unit |
| 554 | `DVA:s-18:L1932:b` | labelled-source-unit |
| 555 | `DVA:s-18:L1937:i` | labelled-source-unit |
| 556 | `DVA:s-18:L1940:ii` | labelled-source-unit |
| 557 | `DVA:s-18:L1947:2` | labelled-source-unit |
| 558 | `DVA:s-18:L1953:3` | labelled-source-unit |
| 559 | `DVA:s-18:L1958:4` | labelled-source-unit |
| 560 | `DVA:s-18:L1959:a` | labelled-source-unit |
| 561 | `DVA:s-18:L1967:b` | labelled-source-unit |
| 562 | `DVA:s-18:L1972:5` | labelled-source-unit |
| 563 | `DVA:s-18:L1973:a` | labelled-source-unit |
| 564 | `DVA:s-18:L1978:b` | labelled-source-unit |
| 565 | `DVA:s-18:L1983:c` | labelled-source-unit |
| 566 | `DVA:s-18:L1988:d` | labelled-source-unit |
| 567 | `DVA:s-18:L1991:iii` | labelled-source-unit |
| 568 | `DVA:component:s-18a` | component-heading |
| 569 | `DVA:s-18a:L1996:1` | labelled-source-unit |
| 570 | `DVA:s-18a:L2000:2` | labelled-source-unit |
| 571 | `DVA:s-18a:L2003:3` | labelled-source-unit |
| 572 | `DVA:s-18a:L2005:4` | labelled-source-unit |
| 573 | `DVA:component:s-18b` | component-heading |
| 574 | `DVA:s-18b:L2012:1` | labelled-source-unit |
| 575 | `DVA:s-18b:L2015:a` | labelled-source-unit |
| 576 | `DVA:s-18b:L2019:b` | labelled-source-unit |
| 577 | `DVA:s-18b:L2025:2` | labelled-source-unit |
| 578 | `DVA:s-18b:L2028:a` | labelled-source-unit |
| 579 | `DVA:s-18b:L2031:b` | labelled-source-unit |
| 580 | `DVA:s-18b:L2035:c` | labelled-source-unit |
| 581 | `DVA:s-18b:L2037:d` | labelled-source-unit |
| 582 | `DVA:s-18b:L2041:e` | labelled-source-unit |
| 583 | `DVA:s-18b:L2046:f` | labelled-source-unit |
| 584 | `DVA:s-18b:L2048:g` | labelled-source-unit |
| 585 | `DVA:s-18b:L2050:h` | labelled-source-unit |
| 586 | `DVA:s-18b:L2053:3` | labelled-source-unit |
| 587 | `DVA:s-18b:L2056:4` | labelled-source-unit |
| 588 | `DVA:component:s-19` | component-heading |
| 589 | `DVA:s-19:L2062:1` | labelled-source-unit |
| 590 | `DVA:s-19:L2064:a` | labelled-source-unit |
| 591 | `DVA:s-19:L2066:b` | labelled-source-unit |
| 592 | `DVA:s-19:L2068:i` | labelled-source-unit |
| 593 | `DVA:s-19:L2071:ii` | labelled-source-unit |
| 594 | `DVA:s-19:L2073:c` | labelled-source-unit |
| 595 | `DVA:s-19:L2077:d` | labelled-source-unit |
| 596 | `DVA:s-19:L2079:e` | labelled-source-unit |
| 597 | `DVA:s-19:L2082:2` | labelled-source-unit |
| 598 | `DVA:s-19:L2084:a` | labelled-source-unit |
| 599 | `DVA:s-19:L2086:b` | labelled-source-unit |
| 600 | `DVA:s-19:L2089:c` | labelled-source-unit |
| 601 | `DVA:component:s-19a` | component-heading |
| 602 | `DVA:s-19a:L2096:1` | labelled-source-unit |
| 603 | `DVA:s-19a:L2097:a` | labelled-source-unit |
| 604 | `DVA:s-19a:L2100:b` | labelled-source-unit |
| 605 | `DVA:s-19a:L2108:c` | labelled-source-unit |
| 606 | `DVA:s-19a:L2113:2` | labelled-source-unit |
| 607 | `DVA:s-19a:L2114:a` | labelled-source-unit |
| 608 | `DVA:s-19a:L2119:b` | labelled-source-unit |
| 609 | `DVA:s-19a:L2125:c` | labelled-source-unit |
| 610 | `DVA:component:s-20` | component-heading |
| 611 | `DVA:component:s-21` | component-heading |
| 612 | `DVA:s-21:L2139:1` | labelled-source-unit |
| 613 | `DVA:s-21:L2142:2` | labelled-source-unit |
| 614 | `DVA:component:s-22` | component-heading |
| 615 | `DVA:component:schedule` | component-heading |
| 616 | `DVA:schedule:L2181:a` | labelled-source-unit |
| 617 | `DVA:schedule:L2191:b` | labelled-source-unit |
| 618 | `DVA:schedule:L2202:i` | labelled-source-unit |
| 619 | `DVA:schedule:L2203:ii` | labelled-source-unit |
| 620 | `DVA:s-15:L1853:1` | labelled-source-unit |
| 621 | `DVA:s-15:L1857:2` | labelled-source-unit |
| 622 | `DVA:s-15:L1860:a` | labelled-source-unit |
| 623 | `DVA:s-15:L1862:b` | labelled-source-unit |
| 624 | `DVA:s-15:L1864:c` | labelled-source-unit |
| 625 | `DVA:s-15:L1866:d` | labelled-source-unit |
| 626 | `DVA:s-10:L1737:1` | labelled-source-unit |
| 627 | `DVA:s-10:L1738:a` | labelled-source-unit |
| 628 | `DVA:s-10:L1742:b` | labelled-source-unit |
| 629 | `DVA:s-10:L1747:2` | labelled-source-unit |
| 630 | `DVA:s-10:L1749:a` | labelled-source-unit |
| 631 | `DVA:s-10:L1751:b` | labelled-source-unit |
| 632 | `DVA:s-10:L1753:c` | labelled-source-unit |
| 633 | `DVA:s-10:L1759:3` | labelled-source-unit |
| 634 | `DVA:s-11:L1791:2` | labelled-source-unit |
| 635 | `DVA:s-11:L1792:a` | labelled-source-unit |
| 636 | `DVA:s-11:L1795:b` | labelled-source-unit |
| 637 | `DVA:s-13:L1824:1` | labelled-source-unit |
| 638 | `DVA:s-13:L1825:a` | labelled-source-unit |
| 639 | `DVA:s-13:L1829:b` | labelled-source-unit |
| 640 | `DVA:s-13:L1832:i` | labelled-source-unit |
| 641 | `DVA:s-13:L1835:ii` | labelled-source-unit |
| 642 | `DVA:s-13:L1838:c` | labelled-source-unit |
| 643 | `DVA:s-13:L1843:2` | labelled-source-unit |
| 644 | `DVA:s-11:L1764:1` | labelled-source-unit |
| 645 | `DVA:s-11:L1765:a` | labelled-source-unit |
| 646 | `DVA:s-11:L1767:a` | labelled-source-unit |
| 647 | `DVA:s-11:L1769:b` | labelled-source-unit |
| 648 | `DVA:s-11:L1771:c` | labelled-source-unit |
| 649 | `DVA:s-11:L1774:d` | labelled-source-unit |
| 650 | `DVA:s-11:L1776:e` | labelled-source-unit |
| 651 | `DVA:s-11:L1778:f` | labelled-source-unit |
| 652 | `DVA:s-11:L1780:g` | labelled-source-unit |
| 653 | `DVA:s-11:L1783:h` | labelled-source-unit |
| 654 | `DVA:s-11:L1788:b` | labelled-source-unit |
| 655 | `DVA:s-12:L1804:1` | labelled-source-unit |
| 656 | `DVA:s-12:L1806:a` | labelled-source-unit |
| 657 | `DVA:s-12:L1809:b` | labelled-source-unit |
| 658 | `DVA:s-12:L1812:c` | labelled-source-unit |
| 659 | `DVA:s-12:L1817:2` | labelled-source-unit |
| 660 | `DVA:s-12:L1820:3` | labelled-source-unit |
| 661 | `DVA:s-17:L1878:1` | labelled-source-unit |
| 662 | `DVA:s-17:L1880:a` | labelled-source-unit |
| 663 | `DVA:s-17:L1882:b` | labelled-source-unit |
| 664 | `DVA:s-17:L1884:c` | labelled-source-unit |
| 665 | `DVA:s-17:L1886:d` | labelled-source-unit |
| 666 | `DVA:s-17:L1892:i` | labelled-source-unit |
| 667 | `DVA:s-17:L1894:aa` | labelled-source-unit |
| 668 | `DVA:s-17:L1897:bb` | labelled-source-unit |
| 669 | `DVA:s-17:L1900:ii` | labelled-source-unit |
| 670 | `DVA:s-17:L1902:aa` | labelled-source-unit |
| 671 | `DVA:s-17:L1905:bb` | labelled-source-unit |
| 672 | `DVA:s-17:L1908:2` | labelled-source-unit |
| 673 | `DVA:s-17:L1912:3` | labelled-source-unit |
| 674 | `DVA:s-17:L1916:a` | labelled-source-unit |
| 675 | `DVA:s-17:L1918:b` | labelled-source-unit |
| 676 | `DVA:s-17:L1921:4` | labelled-source-unit |

## Relationship to the 93-row join output

The historical B1–B2 generator processed 676 input rows and linked 93/93 ActRule entries. The current regenerated output relation now attaches 461 distinct nested-register IDs across the 93 AR rows, with 19 IDs attached to more than one AR. Two attached IDs (the s 14 and s 16 operative sentences) are later-added nodes outside the historical 676-row input; s 4(6) is within that input. Thus 459 of the historical 676 input IDs are attached and 217 are not attached to the 93 AR anchors. Component headings, section 1 definition parents and other units remain outside the join's AR anchor granularity. The separate `source/b1-b2-row-level-attachment-manifest-2026-12-29.md` reproduces the current output relation over all 693 nested-register nodes.

The historical 676-row input contains the component headings `DVA:component:s-14` and `DVA:component:s-16`. The current output join additionally attaches the supplemental operative units `DVA:s-14:L1849:entitlement` and `DVA:s-16:L1872:incorporation` to AR-071 and AR-074 respectively. These two supplemental nodes remain correctly excluded from the historical 676-row input while being included in the current 693-row output manifest.

## Acceptance boundary

This reconstruction establishes the historical 676-row input membership from the exact 686-row register snapshot and the documented extraction-category rule. It does not convert the 676 count into a statutory-unit denominator, certify B2 semantic coverage, prove every attached ID's legal effect, or close the remaining Stage 1 acceptance gates. The 720-row crosswalk now provides the current source-path/canonical-ID map; the 676-row manifest preserves the historical input snapshot without conflating the two inventories.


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
