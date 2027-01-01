# DVA s 4A(7) — station commander and servicing police-station identity

**Date:** 1 January 2027
**Primary source:** current consolidated DVA transcription, section 4A(7), anchored in Act 14 of 2021, section 8.
**Model:** `DVAActOnly/Section4A7MonitoringDirections.lean`; active-core projections in `DomesticViolenceActCore.lean`.

## Enacted relationship

Section 4A(7) authorises a direction to the station commander of the police station servicing the area where the complainant resides. That station commander then directs a member of SAPS under their command. The statutory description therefore links the station commander to the same police station whose service area is relevant to the complainant's residence.

## Identified gap and correction

The former model separately recorded that a station commander was assigned to a police station and that a police station served the complainant's residence area. Those facts were represented by independent propositions and were not joined by a shared station identity. The model could therefore admit a commander assigned to station A while treating station B as the station serving the complainant's residence.

The direction facts now include `stationCommanderAssignedPoliceStationIdentity` in addition to `policeStationIdentity`. `DVASection4A7DirectionCompliant` requires equality. The pre-existing qualification, assignment, service-area and member-command conditions remain.

## Evidence

The module proves the equality for every compliant direction and rejects a direction whose commander is assigned to a different station. The active core exposes both the positive identity extraction and negative mismatch rejection. No police-station allocation rules external to the DVA are imported.

Exact-head full CI passed at `f8dd5547e459d04800d6a1576857274780108689`, [workflow 53149874740](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53149874740), including DVA-only boundary, proof-hole scan, full Lean build and executable model inventory.

## Disposition

U-179 is closed for the identified s 4A(7) identity gap. The broader Batch 16A actor/protected-person audit remains open.