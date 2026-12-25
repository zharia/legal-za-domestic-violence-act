# Section 1 — educator and electronic-communications definitions

**Audit date:** 19 December 2026  
**Primary source:** Domestic Violence Act 116 of 1998, s 1(1), official Justice consolidation updated to GG 48419 (14 April 2023), read with the incorporated Electronic Communications Act 36 of 2005, South African Schools Act 84 of 1996, Further Education and Training Colleges Act 16 of 2006 and Higher Education Act 101 of 1997.

## Educator

The DVA definition is not limited to classroom teachers or persons with a particular job title. It covers a person who teaches, educates or trains others, or provides professional educational services. The express inclusions are professional therapy and educational psychological services. The institutional scope is bounded by the named statutory classes: public and independent schools; public and private colleges; public and private further education and training institutions established, declared or registered under the FET Colleges Act; and public and private higher-education institutions within the Higher Education Act definition.

The text expressly includes a person appointed exclusively to perform extracurricular duties. That clause removes an appointment-type exclusion; it does not remove the requirement that the person perform one of the specified educational activities at an institution within the statutory list.

The Lean model uses a closed `EducatorInstitution` type for the four institutional classes and a separate `EducatorActivity` record for the statutory activities. The extracurricular appointment is retained as a field but is not a disqualifier. Tests cover professional therapy, educational psychological services and an exclusively extracurricular appointee.

## Electronic communications concepts

The following statutory boundaries are separately modelled:

- **Network:** the ECA s 1 electronic communications network definition is imported, with a computer system expressly included by the DVA.
- **Service:** the service must consist wholly or mainly of conveying electronic communication over a qualifying network. Broadcasting services are expressly excluded.
- **Service provider:** the provider may be a person or entity, but must be licensed or exempt from licensing under Chapter 3 of the ECA to provide the qualifying service.
- **Electronic communications identity number:** a technical identification label representing the origin or destination of electronic communication; it is not assumed to be a telephone number or a personal identifier.
- **Communication:** the DVA's general “communication” definition excludes electronic communication. The model keeps the two categories distinct because the harassment definition uses both.

The model adds explicit qualification structures and predicates. Regressions test the computer-system network inclusion, the broadcasting exclusion, the licence-or-exemption requirement, and the non-electronic/electronic communication distinction.

## Remaining evidence and interface work

This increment does not purport to define the full ECA licensing regime or determine whether a particular provider holds a current licence/exemption. Those are external evidence inputs. The exact definitions and current amendments of the four incorporated enactments remain part of E1–E2. Nor does this increment close the remaining s 1 terms, which include court, clerk, sheriff, peace officer, social worker, Director-General, Minister, capture, integrated electronic repository and incorporated statutory concepts. It is a targeted A5 semantic increment only.

## Source locator

Official Justice consolidation, section 1 definitions:
https://www.justice.gov.za/legislation/acts/1998-116.pdf

The DVA incorporates ECA s 1 for the network concept and refers to the ECA Chapter 3 licensing/exemption scheme. The institutional scope of educator is incorporated by reference to the three education statutes identified above. No licence status, institutional registration status or individual professional qualification is inferred by this model.


## B1 source-unit updates — 25 December 2026

The educator definition and electronic-communication definition are each one unnumbered s 1 parent with no enacted paragraph children. B1 dispositions: `source/b1-primary-source-reconciliation-section-1-educator-2026-12-25.md` and `source/b1-primary-source-reconciliation-section-1-electronic-communication-2026-12-25.md`. The electronic payload type now preserves the non-exhaustive “includes without limitation” wording. The qualifying-service condition remains separate; event/service/provider identity linkage remains a distinct open consumer obligation.
