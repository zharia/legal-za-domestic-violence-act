# B1-to-B2 candidate source-unit ID join — 23 December 2026

**Purpose:** connect the 93 statutory rule catalogue entries (AR-001–AR-093) to the exact snapshot IDs in the corrected B1 nested source-unit register.  
**Source transcription:** `source/domestic-violence-act-116-of-1998.md`, updated 3 April 2024.  
**B1 register:** `source/b1-nested-source-unit-register-2026-12-23.md`.  
**B2 register:** `source/b2-actrule-93-row-crosswalk-2026-12-23.md`.  
**Status:** candidate ID join generated and checked for coverage; not yet a Gazette-verified canonical legal-unit register or a per-unit semantic acceptance decision.

## Method

For each AR row, the statutory anchor is expanded into its explicit subsection/paragraph locator prefixes. A range such as `s 4A(5)-(8)` is expanded into the four subsection prefixes. The B1 rows whose candidate locator equals one of those prefixes or is a nested descendant are attached to the AR row. Multiple AR rows may legitimately point to the same source unit; a single AR row may cover multiple nested units. Compound cross-reference fragments excluded by B1 remain excluded.

The join is intentionally limited to the anchor syntax recorded in the current B2 catalogue. It does not infer a statutory duty from a label, validate the B1 hierarchy against the Gazette, or prove that the model covers each element. For provisions with unnumbered text, component-level locators are used where the AR anchor names the whole section. Preamble, Schedule and section 1 definition parents have separate source-unit treatment and are not silently considered covered by this 93-rule join.

## Coverage result

- B1 table rows processed: **676** (includes component headings, definition parents and labelled source-unit candidates).
- B2 rules processed: **93 / 93**.
- B2 rules with at least one candidate B1 ID: **93 / 93**.
- Candidate B1 IDs attached to at least one AR: **483** distinct IDs in the current output relation (the historical join snapshot had 458 before 25 later attachments: the s 14 and s 16 operative sentences; s 4(6); the three s 5B(5) nodes; s 5B(12); and 18 unnumbered/nested operative nodes attached across the existing AR rows).
- Candidate B1 IDs appearing under more than one AR: **19**.
- B2 rules with no candidate ID: **0**.
- Section 1 definition-parent IDs are not in this join and remain part of A5.
- The remaining B1 IDs not attached to an AR are not automatically omissions: they include component headings, s 1 definitions, unnumbered Preamble/Schedule units and source units outside the present AR anchor granularity. They require separate legal-effect disposition.

## Candidate join table

| AR ID | DVA anchor | Candidate B1 source-unit IDs | Count |
|---|---|---|---:|
| AR-001 | s 2 opening clause; s 2(a)–(c) | `DVA:s-2:L607:a`; `DVA:s-2:L611:b`; `DVA:s-2:L614:c`; `DVA:s-2:trigger` | 4 |
| AR-002 | s 2A(1) | `DVA:s-2a:L621:1`; `DVA:s-2a:L623:a`; `DVA:s-2a:L625:b` | 3 |
| AR-003 | s 2A(2) | `DVA:s-2a:L627:2`; `DVA:s-2a:L632:a`; `DVA:s-2a:L634:i`; `DVA:s-2a:L637:ii`; `DVA:s-2a:L639:aa`; `DVA:s-2a:L641:bb`; `DVA:s-2a:L643:b`; `DVA:s-2a:L645:c` | 8 |
| AR-004 | s 2A(3) | `DVA:s-2a:L648:3`; `DVA:s-2a:L650:a`; `DVA:s-2a:L654:b` | 3 |
| AR-005 | s 2B(1)-(2) | `DVA:s-2b:L660:1`; `DVA:s-2b:L667:2`; `DVA:s-2b:L669:a`; `DVA:s-2b:L671:b`; `DVA:s-2b:L673:c` | 5 |
| AR-006 | s 2B(3) | `DVA:s-2b:L676:3`; `DVA:s-2b:L678:a`; `DVA:s-2b:L682:b` | 3 |
| AR-007 | s 2B(4); s 17(4) | `DVA:s-2b:L685:4`; `DVA:s-17:L1921:4` | 2 |
| AR-008 | s 3(1) | `DVA:s-3:L690:1` | 1 |
| AR-009 | s 3(2) | `DVA:s-3:L694:2` | 1 |
| AR-010 | s 3(3) | `DVA:s-3:L699:3`; `DVA:s-3:L702:a`; `DVA:s-3:L704:b`; `DVA:s-3:L707:i`; `DVA:s-3:L710:ii`; `DVA:s-3:L713:iii`; `DVA:s-3:L717:c` | 7 |
| AR-011 | s 3A(1) | `DVA:s-3a:L723:1`; `DVA:s-3a:L725:a`; `DVA:s-3a:L728:b` | 3 |
| AR-012 | s 3A(2) | `DVA:s-3a:L733:2`; `DVA:s-3a:L735:a`; `DVA:s-3a:L738:b` | 3 |
| AR-013 | s 4(1) | `DVA:s-4:L745:1`; `DVA:s-4:L746:a`; `DVA:s-4:L749:b`; `DVA:s-4:L750:i`; `DVA:s-4:L753:aa`; `DVA:s-4:L755:bb`; `DVA:s-4:L759:ii` | 7 |
| AR-014 | s 4(2) | `DVA:s-4:L763:2`; `DVA:s-4:L767:a`; `DVA:s-4:L769:b` | 3 |
| AR-015 | s 4(3) | `DVA:s-4:L772:3`; `DVA:s-4:L773:a`; `DVA:s-4:L777:b`; `DVA:s-4:L780:i`; `DVA:s-4:L783:ii` | 5 |
| AR-016 | s 4(4) | `DVA:s-4:L785:4` | 1 |
| AR-017 | s 4(5)–(6) | `DVA:s-4:L789:5`; `DVA:s-4:L794:6` | 2 |
| AR-018 | s 4(7) | `DVA:s-4:L797:7`; `DVA:s-4:L798:a`; `DVA:s-4:L802:b` | 3 |
| AR-019 | s 4A(1)-(4) | `DVA:s-4a:L808:1`; `DVA:s-4a:L810:a`; `DVA:s-4a:L814:b`; `DVA:s-4a:L818:2`; `DVA:s-4a:L820:a`; `DVA:s-4a:L822:b`; `DVA:s-4a:L825:3`; `DVA:s-4a:L828:4` | 8 |
| AR-020 | s 4A(5)-(8) | `DVA:s-4a:L831:5`; `DVA:s-4a:L836:6`; `DVA:s-4a:L839:a`; `DVA:s-4a:L842:b`; `DVA:s-4a:L846:7`; `DVA:s-4a:L851:a`; `DVA:s-4a:L855:b`; `DVA:s-4a:L858:c`; `DVA:s-4a:L860:i`; `DVA:s-4a:L863:ii`; `DVA:s-4a:L867:8` | 11 |
| AR-021 | s 4A(7),(10) | `DVA:s-4a:L846:7`; `DVA:s-4a:L851:a`; `DVA:s-4a:L855:b`; `DVA:s-4a:L858:c`; `DVA:s-4a:L860:i`; `DVA:s-4a:L863:ii`; `DVA:s-4a:L889:10` | 7 |
| AR-022 | s 4A(9)-(11) | `DVA:s-4a:L871:9`; `DVA:s-4a:L873:a`; `DVA:s-4a:L875:i`; `DVA:s-4a:L877:ii`; `DVA:s-4a:L881:iii`; `DVA:s-4a:L883:b`; `DVA:s-4a:L889:10`; `DVA:s-4a:L892:11` | 8 |
| AR-023 | s 4A(12) | `DVA:s-4a:L896:12` | 1 |
| AR-024 | s 5(1),(1A) | `DVA:s-5:L903:1`; `DVA:s-5:L908:1A`; `DVA:s-5:L911:a`; `DVA:s-5:L916:b` | 4 |
| AR-025 | s 5(2) | `DVA:s-5:L921:2`; `DVA:s-5:L923:a`; `DVA:s-5:L925:i`; `DVA:s-5:L927:ii`; `DVA:s-5:L930:b` | 5 |
| AR-026 | s 5(3),(4),(7)-(8) | `DVA:s-5:L937:3`; `DVA:s-5:L938:a`; `DVA:s-5:L940:i`; `DVA:s-5:L943:ii`; `DVA:s-5:L945:iii`; `DVA:s-5:L950:b`; `DVA:s-5:L953:c`; `DVA:s-5:L955:i`; `DVA:s-5:L957:ii`; `DVA:s-5:L959:4`; `DVA:s-5:L960:a`; `DVA:s-5:L966:b`; `DVA:s-5:L969:c`; `DVA:s-5:L985:7`; `DVA:s-5:L988:a`; `DVA:s-5:L990:b`; `DVA:s-5:L992:c`; `DVA:s-5:L994:i`; `DVA:s-5:L996:ii`; `DVA:s-5:L1000:8`; `DVA:s-5:L1003:a`; `DVA:s-5:L1005:b` | 22 |
| AR-027 | s 5(5) | `DVA:s-5:L973:5`; `DVA:s-5:L974:a`; `DVA:s-5:L980:b` | 3 |
| AR-028 | s 5(6),(9) | `DVA:s-5:L982:6`; `DVA:s-5:L1009:9` | 2 |
| AR-029 | s 5A(1) | `DVA:s-5a:L1016:1` | 1 |
| AR-030 | s 5A(2)-(3); s 17(2) | `DVA:s-5a:L1021:2`; `DVA:s-5a:L1022:a`; `DVA:s-5a:L1025:b`; `DVA:s-5a:L1027:i`; `DVA:s-5a:L1030:ii`; `DVA:s-5a:L1033:3`; `DVA:s-5a:L1036:a`; `DVA:s-5a:L1038:b`; `DVA:s-5a:L1041:c`; `DVA:s-5a:L1043:d`; `DVA:s-17:L1908:2` | 11 |
| AR-031 | s 5B(1) | `DVA:s-5b:L1049:1`; `DVA:s-5b:L1053:a`; `DVA:s-5b:L1056:b`; `DVA:s-5b:L1060:i`; `DVA:s-5b:L1063:ii`; `DVA:s-5b:L1066:iii`; `DVA:s-5b:L1070:iv`; `DVA:s-5b:L1075:v`; `DVA:s-5b:L1080:vi`; `DVA:s-5b:L1083:aa`; `DVA:s-5b:L1086:bb` | 11 |
| AR-032 | s 5B(2)–(5) | `DVA:s-5b:L1089:2`; `DVA:s-5b:L1094:3`; `DVA:s-5b:L1095:a`; `DVA:s-5b:L1099:b`; `DVA:s-5b:L1102:i`; `DVA:s-5b:L1106:ii`; `DVA:s-5b:L1108:aa`; `DVA:s-5b:L1111:bb`; `DVA:s-5b:L1114:cc`; `DVA:s-5b:L1117:4`; `DVA:s-5b:L1119:a`; `DVA:s-5b:L1121:b`; `DVA:s-5b:L1124:c`; `DVA:s-5b:L1126:d`; `DVA:s-5b:L1129:5`; `DVA:s-5b:L1130:a`; `DVA:s-5b:L1136:b` | 17 |
| AR-033 | s 5B(6), with s 5B(12) host definition | `DVA:s-5b:L1139:6`; `DVA:s-5b:L1140:a`; `DVA:s-5b:L1146:b`; `DVA:s-5b:L1152:c`; `DVA:s-5b:L1158:d`; `DVA:s-5b:L1247:12` | 6 |
| AR-034 | s 5B(7) | `DVA:s-5b:L1162:7`; `DVA:s-5b:L1166:a`; `DVA:s-5b:L1168:b`; `DVA:s-5b:L1170:c` | 4 |
| AR-035 | s 5B(8) | `DVA:s-5b:L1172:8`; `DVA:s-5b:L1174:a`; `DVA:s-5b:L1178:b`; `DVA:s-5b:L1181:i`; `DVA:s-5b:L1183:ii`; `DVA:s-5b:L1185:iii`; `DVA:s-5b:L1187:iv`; `DVA:s-5b:L1190:c`; `DVA:s-5b:L1194:d` | 9 |
| AR-036 | s 5B(9) | `DVA:s-5b:L1198:9`; `DVA:s-5b:L1201:a`; `DVA:s-5b:L1203:b`; `DVA:s-5b:L1205:c` | 4 |
| AR-037 | s 5B(10) | `DVA:s-5b:L1208:10`; `DVA:s-5b:L1209:a`; `DVA:s-5b:L1215:b`; `DVA:s-5b:L1217:i`; `DVA:s-5b:L1219:ii`; `DVA:s-5b:L1223:c`; `DVA:s-5b:L1228:d` | 7 |
| AR-038 | s 5B(11); s 17(3), actor/penalty connector | `DVA:s-5b:L1231:11`; `DVA:s-5b:L1234:a`; `DVA:s-5b:L1239:b`; `DVA:s-5b:L1242:c`; `DVA:s-5b:L1245:d`; `DVA:s-17:L1912:3`; `DVA:s-17:L1916:a`; `DVA:s-17:L1918:b`; `DVA:s-17:L1914:actor-penalty-consequence` | 9 |
| AR-039 | s 5C(1) | `DVA:s-5c:L1254:1` | 1 |
| AR-040 | s 5C(2) | `DVA:s-5c:L1259:2`; `DVA:s-5c:L1263:a`; `DVA:s-5c:L1265:b`; `DVA:s-5c:L1267:c` | 4 |
| AR-041 | s 5C(3) | `DVA:s-5c:L1269:3`; `DVA:s-5c:L1271:a`; `DVA:s-5c:L1273:b`; `DVA:s-5c:L1277:c` | 4 |
| AR-042 | s 6(1) | `DVA:s-6:L1286:1`; `DVA:s-6:L1289:a`; `DVA:s-6:L1291:b` | 3 |
| AR-043 | s 6(1A) | `DVA:s-6:L1296:1A`; `DVA:s-6:L1300:a`; `DVA:s-6:L1302:b` | 3 |
| AR-044 | s 6(2)-(4) | `DVA:s-6:L1308:2`; `DVA:s-6:L1311:a`; `DVA:s-6:L1313:b`; `DVA:s-6:L1316:c`; `DVA:s-6:L1318:i`; `DVA:s-6:L1323:ii`; `DVA:s-6:L1353:3`; `DVA:s-6:L1354:a`; `DVA:s-6:L1357:b`; `DVA:s-6:L1363:a`; `DVA:s-6:L1365:b`; `DVA:s-6:L1370:4` | 12 |
| AR-045 | s 6(2A)-(2B) | `DVA:s-6:L1325:2A`; `DVA:s-6:L1326:a`; `DVA:s-6:L1331:i`; `DVA:s-6:L1333:ii`; `DVA:s-6:L1337:b`; `DVA:s-6:L1340:2B`; `DVA:s-6:L1341:a`; `DVA:s-6:L1346:i`; `DVA:s-6:L1348:ii`; `DVA:s-6:L1350:b` | 10 |
| AR-046 | s 6(5)-(6) | `DVA:s-6:L1374:5`; `DVA:s-6:L1376:a`; `DVA:s-6:L1379:b`; `DVA:s-6:L1384:6`; `DVA:s-6:L1385:a`; `DVA:s-6:L1389:b`; `DVA:s-6:L1391:i`; `DVA:s-6:L1393:ii`; `DVA:s-6:L1395:iii`; `DVA:s-6:L1397:aa`; `DVA:s-6:L1399:bb` | 11 |
| AR-047 | s 6(7) | `DVA:s-6:L1403:7`; `DVA:s-6:L1406:a`; `DVA:s-6:L1409:b` | 3 |
| AR-048 | s 6A(1) | `DVA:s-6a:L1415:1` | 1 |
| AR-049 | s 6A(2)-(3) | `DVA:s-6a:L1418:2`; `DVA:s-6a:L1419:a`; `DVA:s-6a:L1423:b`; `DVA:s-6a:L1425:i`; `DVA:s-6a:L1428:ii`; `DVA:s-6a:L1431:iii`; `DVA:s-6a:L1433:iv`; `DVA:s-6a:L1437:3`; `DVA:s-6a:L1442:a`; `DVA:s-6a:L1444:b`; `DVA:s-6a:L1446:c`; `DVA:s-6a:L1449:d`; `DVA:s-6a:L1452:e`; `DVA:s-6a:L1454:f`; `DVA:s-6a:L1456:g`; `DVA:s-6a:L1458:h`; `DVA:s-6a:L1462:i`; `DVA:s-6a:L1464:j` | 18 |
| AR-050 | s 7(1)-(2) | `DVA:s-7:L1471:1`; `DVA:s-7:L1474:a`; `DVA:s-7:L1476:b`; `DVA:s-7:L1478:c`; `DVA:s-7:L1482:d`; `DVA:s-7:L1484:e`; `DVA:s-7:L1486:f`; `DVA:s-7:L1488:g`; `DVA:s-7:L1492:gA`; `DVA:s-7:L1495:h`; `DVA:s-7:L1498:2`; `DVA:s-7:L1501:a`; `DVA:s-7:L1503:i`; `DVA:s-7:L1506:ii`; `DVA:s-7:L1509:b` | 15 |
| AR-051 | s 7(1)(c),(3)-(4) | `DVA:s-7:L1478:c`; `DVA:s-7:L1514:3`; `DVA:s-7:L1518:4` | 3 |
| AR-052 | s 7(4A) | `DVA:s-7:L1522:4A`; `DVA:s-7:L1523:a`; `DVA:s-7:L1531:b`; `DVA:s-7:L1537:c`; `DVA:s-7:L1540:d`; `DVA:s-7:L1547:e` | 6 |
| AR-053 | s 7(5)-(6) | `DVA:s-7:L1553:5`; `DVA:s-7:L1554:a`; `DVA:s-7:L1559:b`; `DVA:s-7:L1564:c`; `DVA:s-7:L1569:6`; `DVA:s-7:L1571:a`; `DVA:s-7:L1573:b` | 7 |
| AR-054 | s 7(7) | `DVA:s-7:L1575:7`; `DVA:s-7:L1576:a`; `DVA:s-7:L1578:i`; `DVA:s-7:L1580:ii`; `DVA:s-7:L1585:b` | 5 |
| AR-055 | s 8(1)-(2) | `DVA:s-8:L1594:1`; `DVA:s-8:L1597:a`; `DVA:s-8:L1600:b`; `DVA:s-8:L1604:2` | 4 |
| AR-056 | s 8(3) | `DVA:s-8:L1607:3`; `DVA:s-8:L1611:a`; `DVA:s-8:L1613:b` | 3 |
| AR-057 | s 8(4) | `DVA:s-8:L1615:4`; `DVA:s-8:L1616:a`; `DVA:s-8:L1621:b`; `DVA:s-8:L1626:c`; `DVA:s-8:L1629:i`; `DVA:s-8:L1632:ii`; `DVA:s-8:L1636:iii`; `DVA:s-8:L1640:d` | 8 |
| AR-058 | s 8(5)-(6) | `DVA:s-8:L1646:5`; `DVA:s-8:L1649:a`; `DVA:s-8:L1652:b`; `DVA:s-8:L1654:c`; `DVA:s-8:L1656:d`; `DVA:s-8:L1660:6` | 6 |
| AR-059 | s 9(1) | `DVA:s-9:L1668:1`; `DVA:s-9:L1674:a`; `DVA:s-9:L1678:b`; `DVA:s-9:L1681:i`; `DVA:s-9:L1683:ii`; `DVA:s-9:L1685:iii` | 6 |
| AR-060 | s 9(2)-(3) | `DVA:s-9:L1687:2`; `DVA:s-9:L1694:3`; `DVA:s-9:L1697:a`; `DVA:s-9:L1700:b`; `DVA:s-9:L1706:i`; `DVA:s-9:L1709:ii`; `DVA:s-9:L1712:iii` | 7 |
| AR-061 | s 9(4) | `DVA:s-9:L1716:4`; `DVA:s-9:L1717:a`; `DVA:s-9:L1722:b`; `DVA:s-9:L1725:i`; `DVA:s-9:L1728:ii`; `DVA:s-9:L1731:iii` | 6 |
| AR-062 | s 10(1) | `DVA:s-10:L1737:1`; `DVA:s-10:L1738:a`; `DVA:s-10:L1742:b` | 3 |
| AR-063 | s 10(1) | `DVA:s-10:L1737:1`; `DVA:s-10:L1738:a`; `DVA:s-10:L1742:b` | 3 |
| AR-064 | s 10(2) | `DVA:s-10:L1747:2`; `DVA:s-10:L1749:a`; `DVA:s-10:L1751:b`; `DVA:s-10:L1753:c` | 4 |
| AR-065 | s 10(3) | `DVA:s-10:L1759:3` | 1 |
| AR-066 | s 11(1) | `DVA:s-11:L1764:1`; `DVA:s-11:L1765:a`; `DVA:s-11:L1767:a`; `DVA:s-11:L1769:b`; `DVA:s-11:L1771:c`; `DVA:s-11:L1774:d`; `DVA:s-11:L1776:e`; `DVA:s-11:L1778:f`; `DVA:s-11:L1780:g`; `DVA:s-11:L1783:h`; `DVA:s-11:L1788:b`; `DVA:s-11:L1785:proviso` | 12 |
| AR-067 | s 11(2) | `DVA:s-11:L1791:2`; `DVA:s-11:L1792:a`; `DVA:s-11:L1795:b` | 3 |
| AR-068 | s 12 | `DVA:component:s-12`; `DVA:s-12:L1804:1`; `DVA:s-12:L1806:a`; `DVA:s-12:L1809:b`; `DVA:s-12:L1812:c`; `DVA:s-12:L1817:2`; `DVA:s-12:L1820:3`; `DVA:s-12:L1814:conclusion` | 8 |
| AR-069 | s 13(1) | `DVA:s-13:L1824:1`; `DVA:s-13:L1825:a`; `DVA:s-13:L1829:b`; `DVA:s-13:L1832:i`; `DVA:s-13:L1835:ii`; `DVA:s-13:L1838:c` | 6 |
| AR-070 | s 13(2) | `DVA:s-13:L1843:2` | 1 |
| AR-071 | s 14 | `DVA:component:s-14`, `DVA:s-14:L1849:entitlement` | 2 |
| AR-072 | s 15(1) | `DVA:s-15:L1853:1` | 1 |
| AR-073 | s 15(2) | `DVA:s-15:L1857:2`; `DVA:s-15:L1860:a`; `DVA:s-15:L1862:b`; `DVA:s-15:L1864:c`; `DVA:s-15:L1866:d` | 5 |
| AR-074 | s 16 | `DVA:component:s-16`, `DVA:s-16:L1872:incorporation` | 2 |
| AR-075 | s 17(1)(a), shared s 17(1) connector and penalty subunits | `DVA:s-17:L1880:a`; `DVA:s-17:L1878:1`; `DVA:s-17:L1890:offence-consequence`; `DVA:s-17:L1892:i`; `DVA:s-17:L1894:aa`; `DVA:s-17:L1897:bb` | 6 |
| AR-076 | s 17(1)(b); s 17(1)(ii), shared s 17(1) connector | `DVA:s-17:L1882:b`; `DVA:s-17:L1900:ii`; `DVA:s-17:L1902:aa`; `DVA:s-17:L1905:bb`; `DVA:s-17:L1878:1`; `DVA:s-17:L1890:offence-consequence` | 6 |
| AR-077 | s 17(1)(c); s 17(1)(ii), shared s 17(1) connector | `DVA:s-17:L1884:c`; `DVA:s-17:L1900:ii`; `DVA:s-17:L1902:aa`; `DVA:s-17:L1905:bb`; `DVA:s-17:L1878:1`; `DVA:s-17:L1890:offence-consequence` | 6 |
| AR-078 | s 17(1)(d), shared s 17(1) connector | `DVA:s-17:L1886:d`; `DVA:s-17:L1878:1`; `DVA:s-17:L1890:offence-consequence` | 3 |
| AR-079 | s 17(2) | `DVA:s-17:L1908:2` | 1 |
| AR-080 | s 17(3), actor/penalty connector | `DVA:s-17:L1912:3`; `DVA:s-17:L1916:a`; `DVA:s-17:L1918:b`; `DVA:s-17:L1914:actor-penalty-consequence` | 4 |
| AR-081 | s 17(4) | `DVA:s-17:L1921:4` | 1 |
| AR-082 | s 18(1), shared scope and trailing authorisation qualifier | `DVA:s-18:L1928:1`; `DVA:s-18:L1930:a`; `DVA:s-18:L1932:b`; `DVA:s-18:L1937:i`; `DVA:s-18:L1940:ii`; `DVA:s-18:L1934:scope`; `DVA:s-18:L1940:authorisation-exception` | 7 |
| AR-083 | s 18(2) | `DVA:s-18:L1947:2` | 1 |
| AR-084 | s 18(3) | `DVA:s-18:L1953:3` | 1 |
| AR-085 | s 18(4)-(5) | `DVA:s-18:L1958:4`; `DVA:s-18:L1959:a`; `DVA:s-18:L1967:b`; `DVA:s-18:L1972:5`; `DVA:s-18:L1973:a`; `DVA:s-18:L1978:b`; `DVA:s-18:L1983:c`; `DVA:s-18:L1988:d`; `DVA:s-18:L1991:iii` | 9 |
| AR-086 | s 18A(1),(3) | `DVA:s-18a:L1996:1`; `DVA:s-18a:L2003:3` | 2 |
| AR-087 | s 18A(2),(4) | `DVA:s-18a:L2000:2`; `DVA:s-18a:L2005:4` | 2 |
| AR-088 | s 18B | `DVA:component:s-18b`; `DVA:s-18b:L2012:1`; `DVA:s-18b:L2015:a`; `DVA:s-18b:L2019:b`; `DVA:s-18b:L2025:2`; `DVA:s-18b:L2028:a`; `DVA:s-18b:L2031:b`; `DVA:s-18b:L2035:c`; `DVA:s-18b:L2037:d`; `DVA:s-18b:L2041:e`; `DVA:s-18b:L2046:f`; `DVA:s-18b:L2048:g`; `DVA:s-18b:L2050:h`; `DVA:s-18b:L2053:3`; `DVA:s-18b:L2056:4` | 15 |
| AR-089 | s 19 | `DVA:component:s-19`; `DVA:s-19:L2062:1`; `DVA:s-19:L2064:a`; `DVA:s-19:L2066:b`; `DVA:s-19:L2068:i`; `DVA:s-19:L2071:ii`; `DVA:s-19:L2073:c`; `DVA:s-19:L2077:d`; `DVA:s-19:L2079:e`; `DVA:s-19:L2082:2`; `DVA:s-19:L2084:a`; `DVA:s-19:L2086:b`; `DVA:s-19:L2089:c` | 13 |
| AR-090 | s 19A | `DVA:component:s-19a`; `DVA:s-19a:L2096:1`; `DVA:s-19a:L2097:a`; `DVA:s-19a:L2100:b`; `DVA:s-19a:L2108:c`; `DVA:s-19a:L2113:2`; `DVA:s-19a:L2114:a`; `DVA:s-19a:L2119:b`; `DVA:s-19a:L2125:c` | 9 |
| AR-091 | s 20 operative sentence; Schedule | `DVA:component:s-20`; `DVA:s-20:operative-sentence:L2133`; `DVA:schedule:L2181:a`; `DVA:schedule:L2191:b`; `DVA:schedule:L2202:i`; `DVA:schedule:L2203:ii` | 6 |
| AR-092 | s 21 | `DVA:component:s-21`; `DVA:s-21:L2139:1`; `DVA:s-21:L2142:2` | 3 |
| AR-093 | s 22 short title and commencement mechanism | `DVA:component:s-22`; `DVA:s-22:short-title:L2147`; `DVA:s-22:commencement-clause:L2147` | 3 |

## Mandatory next audit

For each attached ID, assess (i) whether the locator is a complete legal unit or a nested child; (ii) authoritative instrument, Gazette locator and effective interval; (iii) legal-effect class (operative duty, power, prohibition, entitlement, immunity, offence/penalty, definition, exception, discretion, savings, transitional rule, or non-operative context); (iv) exact statutory actor, trigger, conditions, consequence, exception and deadline; and (v) whether the Lean declaration and regressions express those elements. Mark exact, partial, absent, non-mechanisable with reason, or awaiting legal review. A source-unit ID match alone is not formalisation.

**Known limitations:** the AR catalogue itself is a coarse rule-family abstraction; some AR anchors deliberately span several paragraphs or more than one statutory provision. The parser handles the current explicit section/subsection/range forms but the generated mapping still requires human legal review, particularly where nested numbering or source layout is atypical. No source unit is marked legally complete by this document.


## Bounded primary-source validation — section 15 (23 December 2026)

The five B1 candidates for s 15(2) and the s 15(1) parent candidate have now been checked against Act 14/2021 s 20, GG 45824, printed p. 54. Section 20 substitutes s 15 in full and commenced on 14 April 2023. The exact hierarchy is s 15(2) parent with (a)–(d) children. The subsection and each child now have a primary Gazette locator, effective interval and legal-effect classification recorded in the B1 register, source/b1-nested-source-unit-register-2026-12-23.md, bounded section 15 validation.

The s 15(2)(c)–(d) reference anomaly is not normalized: the source-unit validation confirms the enacted text and links to s 5B(6)–(7) as written. The separate typed Lean map confirms the apparent subject/reference mismatches. U-076 remains open for independent legal interpretation.

This validates only the s 15 source-unit slice. The overall 589-candidate B1 register, all other source joins, and all B2 semantic dispositions remain incomplete.


## Bounded primary-source validation — sections 10, 11(2) and 13 (23 December 2026)

Eighteen B1 candidates across s 10(1)–(3), s 11(2)(a)–(b), and s 13(1)–(2) have now been checked against the principal Act and Act 14/2021. The principal Act commenced 15 December 1999 (Proc. R.97, GG 20469). Act 14/2021 s 16 substitutes s 10(1)–(2), s 17 substitutes s 11(2), and s 19 substitutes s 13(1) only; these operations commenced 14 April 2023 under Proc. R.117, GG 48419. Section 10(3) and s 13(2) remain the original Act text. Exact primary locators, hierarchy, effective intervals and legal-effect classes are recorded in the B1 register under “Bounded primary-authority validation — sections 10, 11(2) and 13”.

This is a bounded validation slice only. It does not close s 11(1), every source unit in ss 10–13, the 589-unit B1 register, or B2 semantic acceptance. The candidate ID join remains a navigation layer; the primary source locator and legal-effect table are the source authority layer. The unnumbered s 11(1)(a) exclusion proviso and s 12(1) jurisdictional conclusion are two additional operative source units not counted among the 589 parenthesised candidates in the original extraction; both are now separately represented in the B1 ledger.


## Bounded primary-source validation — section 14 (23 December 2026)

The sole B1 candidate for AR-071, `DVA:component:s-14`, has been checked against Act 116/1998, GG 19537, printed p. 18. Section 14 is an unnumbered one-sentence permissive entitlement, and the A1 instrument manifest records no amendment operation to it in the currently mapped amending instruments. It has been assigned the original Act commencement interval from 15 December 1999. The phrase “legal representative” remains an explicit external qualification interface; the source-unit mapping does not invent a closed class. See source/section-14-representation-identity-link.md and the B1 register section 14 validation.


## Bounded primary-source validation — section 11(1) (23 December 2026)

The 11 labelled B1 candidates for s 11(1) have been checked against Act 116/1998, GG 19537, printed p. 16. Act 14/2021 s 17 substitutes s 11(2) only, leaving s 11(1) in its original form from 15 December 1999. The B1 hierarchy preserves the opening paragraph (a), its nested attendee list items (a)–(h), the unnumbered interests-of-justice exclusion proviso attached to (a), and the later sibling paragraph (b) as distinct legal units. The unnumbered proviso is now recorded as a separate B1 ledger row, in addition to the 11 labelled candidates. Exact source locators, hierarchy and legal-effect classes are in `source/b1-primary-source-reconciliation-section-11-2026-12-24.md` and the B1 ledger. This is a bounded source slice; AR-066 remains partial pending full semantic review.


## Bounded primary-source validation — section 12 (23 December 2026)

The six B1 candidates for s 12(1)–(3) are checked against the original Act and Act 14/2021 s 18. The amendment substitutes only s 12(1) and (2), effective 14 April 2023; s 12(3) is retained. The exact parent/paragraph hierarchy, Gazette locators, effective intervals and legal-effect classes are recorded in the B1 register under “Bounded primary-authority validation — section 12”. This is a bounded source slice; AR-068 remains partial pending complete B1/B2 semantic review.


## Bounded primary-source validation — section 16 (23 December 2026)

The sole B1 candidate for AR-074, `DVA:component:s-16`, is confirmed as the unnumbered section body. The original reference to the Supreme Court Act 1959 is replaced by the Superior Courts Act 2013 reference by Act 14/2021 s 21; the Magistrates' Courts Act reference remains. Act 14/2021 s 28(1) makes commencement proclamation-dependent. The proclamation is excluded by the binding source mandate, so the effective interval remains unassigned; the B1 register records the original and substituted text versions without a derived date. This is a bounded source slice; AR-074 remains partial pending complete source/semantic review.


## Bounded primary-source validation — section 17 (23 December 2026)

The current s 17(1)–(4) source hierarchy is validated against Act 14/2021 s 22, GG 45824, printed p. 56. The original Act s 17 was unnumbered and had no subsections (2)–(4); the substituted section commenced 14 April 2023. The s 17(1)(d) unit has a further amendment interval from Act 15/2023 s 19, GG 50430, printed p. 22, effective 3 April 2024. All 17 candidate source units and their nested penalty branches are recorded in the B1 register under “Bounded primary-authority validation — section 17”. The offence-date/penalty version model is documented in source/section-17-versioned-offence-penalties-2026-12-23.md. This validates only the s 17 source slice; AR-075–081 remain partial pending full semantic review.


## B1 source verification overlay — sections 2 to 3A (24 December 2026)

The candidate join remains a navigation aid, not a semantic acceptance claim. The B1 register now has primary-Gazette and parent-child reconciliation for 41 labelled units plus five component headings across ss 2, 2A, 2B, 3 and 3A. Those same snapshot IDs are therefore source-validated for this bounded tranche, but the 93-row AR mapping still requires full semantic reconciliation. See `source/b1-primary-source-reconciliation-sections-2-to-3a-2026-12-24.md` and the updated B1 register.


## B1 source verification overlay — sections 4 and 4A (24 December 2026)

The B1 register now records primary-source and hierarchy validation for 49 labelled source units plus two component headings in ss 4 and 4A. The 93-row AR mapping remains a candidate join pending full semantic reconciliation. The source note identifies the nested filing/consent structure and separate s 4A notice stages; it also preserves the s 6A dependency for repository capture without treating that provision as commenced.


## B1 source-hierarchy reconciliation — sections 5 and 5A (24 December 2026)

The candidate IDs attached to AR-024–AR-030 now have primary-source hierarchy dispositions in `source/b1-primary-source-reconciliation-sections-5-and-5a-2026-12-24.md`. This validates the locator/parent-child layer for s 5 and s 5A only. It does not convert the candidate join into semantic evidence: AR-024–AR-030 remain subject to B2 assessment of actors, triggers, cumulative conditions, exceptions, consequences, temporal rules and Lean regressions. The 2003 former s 5(1A) interval is distinct from the current 2021 subsection (1A).


## B1 source-hierarchy reconciliation — sections 5B and 5C (24 December 2026)

The candidate IDs attached to AR-031–AR-041 now have primary-source hierarchy dispositions in `source/b1-primary-source-reconciliation-sections-5b-and-5c-2026-12-24.md`. This validates source-unit identity and parent-child structure only. B2 semantic acceptance remains open, particularly for the provider direction/response and removal process, provider and court deadlines, tariff/cost allocation, four offence routes, same-party application identity, existing-order consistency, and the limited urgent-relief exception. The s 5C pending-proceedings temporal question remains unresolved.


## B1 source-hierarchy reconciliation — section 6 (24 December 2026)

The candidate IDs attached to AR-042–AR-046 now have primary-source hierarchy dispositions in `source/b1-primary-source-reconciliation-section-6-2026-12-24.md`. This validates source-unit identity and hierarchy only. B2 semantic acceptance remains open, including the different evidential standards, s 5(3)/s 5(4) return-date tracks, non-appearance branches, cross-examination safeguards, service recipients, repository capture objects and appeal/effect qualifications.


## B1 source-hierarchy reconciliation — section 7 (24 December 2026)

The candidate IDs attached to AR-050–AR-054 now have primary-source hierarchy dispositions in `source/b1-primary-source-reconciliation-section-7-2026-12-24.md`. This validates the locator and amendment-version layer only. B2 semantic acceptance remains open for the discretionary prohibition/condition powers, shared-residence proviso, cumulative/list conjunctions, s 7(4A) PTSAA referral/warrant/report/deeming/evidence chain, address privacy exception and child rule, child-contact alternatives, and s 7(7)'s no-refusal and limited-duration mechanisms.


## B1 source-hierarchy reconciliation — section 8 (24 December 2026)

The candidate IDs attached to AR-055–AR-058 now have primary-source hierarchy dispositions in `source/b1-primary-source-reconciliation-section-8-2026-12-24.md`. This validates locator and amendment-version structure only. B2/A5 remains open for the complete warrant lifecycle, including issue/suspension, duration/cancellation, replacement-warrant gateway, the SAPS arrest/notice alternatives, notice content and duplicate-original evidentiary effect, the four harm-assessment factors, and the distinct complainant charge-information duty.


## B1 source validation — section 9 (24 December 2026)

The candidate joins AR-059 (six IDs), AR-060 (seven IDs) and AR-061 (six IDs) map to 19 labelled section 9 source units. All 19 locators and their parent-child hierarchy have been reconciled against Act 14/2021 s 15, GG 45824, printed pp. 50–52, with effective date 14 April 2023. The source note distinguishes the two weapon-definition limbs, the three alternative forfeiture grounds, and the final-protection-order firearm-fitness workflow. This validates the B1 identities and version anchors only; AR-059–061 remain open for semantic assessment and Lean acceptance. See `source/b1-primary-source-reconciliation-section-9-2026-12-24.md`.


## Bounded primary-source validation — section 13 (24 December 2026)

The B1 hierarchy for the eight current s 13 component/labelled units is now reconciled in `source/b1-primary-source-reconciliation-section-13-2026-12-24.md`. Act 14/2021 s 19 substitutes s 13(1) only; retained s 13(2) remains the mandatory regulation-making duty for State assistance with service fees. The hierarchy preserves ordinary immediate service, the shared-residence trigger with nested respondent/complainant personal-hand-service branches, and the separate conditional alternative-service power. No additional unnumbered operative unit was identified in the current s 13 transcription. AR-069–070 remain partial pending B2 semantic assessment.


## Bounded primary-source validation — section 14 (24 December 2026)

Section 14's sole operative sentence is unnumbered and is now separately represented in the B1 ledger as `DVA:14-legal-representation:L1849:entitlement`. The bounded five-instrument amendment map identifies no amendment to s 14; the provision is classified as a permissive representation entitlement for any party to DVA proceedings. Source note: `source/b1-primary-source-reconciliation-section-14-2026-12-24.md`. The B1 ledger's manually added unnumbered operative units now comprise the s 11(1)(a) exclusion proviso, s 12(1) jurisdictional conclusion and s 14 representation entitlement. B2 representation semantics and independent legal review remain open.


## Bounded primary-source validation — section 15 (24 December 2026)

The B1 hierarchy for s 15 is reconciled in `source/b1-primary-source-reconciliation-section-15-2026-12-24.md`. Act 14/2021 s 20 substitutes the whole section: the discretionary conduct-based s 15(1) and the mandatory respondent-cost rule in s 15(2) are distinct, with four sibling cost heads. The enacted s 5B(6)/(7) references in s 15(2)(c)/(d) are preserved despite their apparent subject-matter mismatch; U-076 remains unresolved. AR-072–073 remain partial pending B2 semantic review and legal interpretation.


## Bounded primary-source validation — section 16 (24 December 2026)

Section 16's sole unnumbered operative sentence is now separately represented in the B1 ledger as `DVA:16-appeal-and-review:L1872:incorporation`. Act 14/2021 s 21 substitutes the whole section, effective 14 April 2023: the original Supreme Court Act 1959 reference is replaced by the Superior Courts Act 2013 reference, while the Magistrates' Courts Act reference remains. The Gazette's express “Act 32 of 1944” citation and its omission in the Department of Justice consolidation are preserved as a source variance. Source note: `source/b1-primary-source-reconciliation-section-16-2026-12-24.md`. AR-074 remains partial pending B2 and external-procedure assessment.
