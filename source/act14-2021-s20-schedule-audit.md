# Act 14 of 2021 — DVA section 20 and Schedule amendment audit

**Review date:** 20 December 2026  
**Checklist anchors:** A1, A2  
**DVA anchors:** s 20 and Schedule (as inserted/substituted by Act 14 of 2021 s 27); cross-reference dependencies created by Schedule rows  
**Status:** primary Schedule text and commencement boundary checked; external enactment semantics deliberately not formalised.

## Primary source and commencement

Domestic Violence Amendment Act 14 of 2021, Government Gazette 45824, 28 January 2022, printed folios 64 and 66 (Act pages 64 and 66), ss 27–28 and Schedule. Official Justice Department PDF: https://www.justice.gov.za/legislation/acts/2021-014.pdf .

Section 27 substitutes DVA s 20 with the short rule that the laws mentioned in the Schedule are amended to the extent indicated in its third column. The Schedule is expressly headed “Laws Amended (Section 20)”. Section 28(1) makes commencement dependent on presidential proclamation, while s 28(2) separately brings s 19A into operation on publication. Under the binding DVA source mandate, no proclamation or other non-amending instrument is admitted to establish the commencement of s 20 or the Schedule. Their effective interval is therefore unresolved and no date is assigned. The Act's assent (25 January 2022) and publication (28 January 2022) do not themselves establish commencement of s 20 or the Schedule.

## Schedule rows — exact DVA dependency and disposition

| Schedule row | Amended external provision | Enacted operation | DVA dependency and boundary |
|---|---|---|---|
| 1 | Criminal Procedure Act 51 of 1977, s 40(1)(q) | Substitutes paragraph (q) with an arrest ground for a person reasonably suspected of committing an act of domestic violence as contemplated in DVA s 1, where that act constitutes an offence in terms of any law. The bracketed words “[in respect of which violence is an element]” are deleted. | DVA s 1 supplies the domestic-violence definition; the Schedule makes the offence qualification refer to any law, rather than retaining the prior violence-element wording. Record the interface only; do not formalise CPA s 40 generally. |
| 2 | Firearms Control Act 60 of 2000, Schedule 2 item 7(e) | Substitutes paragraph (e), deleting the bracketed reference to DVA s 18(1)(a) and stating “in terms of the Domestic Violence Act, 1998 … or the Protection from Harassment Act, 2011 …”. | The DVA reference is broadened from a specified former DVA prosecution provision to the Act generally, and the PHA is added. Record the cross-reference change; do not infer the full firearms-licensing or disqualification consequences without the controlling FCA text and its own version history. |
| 3 | Protection from Harassment Act 17 of 2011, s 1(2) and s 10(5)(a) | In s 1(2), removes “[or stalking]” from the DVA relief description. In s 10(5)(a), removes “[or stalking]” from the description of a DVA protection order that affects the PHA court's “other remedies available” proviso. | Aligns the PHA cross-references with the DVA's removal of standalone “stalking” as a defined domestic-violence category, while Act 14 s 2 expressly retains stalking within the DVA harassment definition. This does not erase stalking conduct from DVA harassment. The DVA's new s 1(2)(a)–(b) separately preserves a PHA remedy against a qualifying third-party actor and permits a simultaneous application with a DVA s 4 application. Do not formalise the PHA generally. |
| 4 | Superior Courts Act 10 of 2013, s 47(1) | Substitutes s 47(1), adding an express exception for an application made in terms of the DVA to the restriction on civil proceedings by summons/notice of motion against a Superior Court judge and service of civil subpoenas on such a judge. | Creates a DVA-specific exception to the general procedural restriction. Record the statutory interface only; do not formalise Superior Courts Act s 47 or judicial proceedings generally. |

## Gazette visual check and transcription finding

The Gazette page image for printed folio 66 was inspected. It visibly identifies the Criminal Procedure Act target as paragraph **(q)** and the replacement text itself also begins “(q)”. The extracted text layer rendered the target reference in the introductory clause as “(g)” in one search result; that is an OCR/text-extraction defect, not a discrepancy in the enacted page. The working consolidated Schedule correctly identifies paragraph (q). No source correction is required on this point.

The Gazette image also confirms the four Schedule rows and the bracketed deletions in the Firearms Control Act and Protection from Harassment Act entries. The audit follows the enacted Gazette markup, not OCR alone.

## Source-to-current-text disposition

The working comparison transcription at `source/domestic-violence-act-116-of-1998.md` contains all four Schedule entries and the correct Criminal Procedure Act paragraph (q) target. This pass checks the Schedule's structure and operative targets against the Gazette page image and text; it is not a character-by-character redline of the four external statutes, nor a certification of their current consolidated versions.

Act 14/2021 s 28(1) makes commencement of s 20 and the Schedule proclamation-dependent. Because proclamations are excluded by the binding source mandate, the effective interval remains unresolved. Section 19A's 28 January 2022 publication commencement is a distinct event and must not be applied to s 20 or the Schedule.

## Limits and remaining acceptance work

- A1 remains open: the complete Act-wide token-level redline, all source pages and all amendment instruments have not been reconciled.
- A2 remains open: no complete historical text/interval model for the four external provisions is created here.
- The four amended Acts remain external dependencies. Any future interface formalisation must be justified by a specific DVA predicate and use the relevant effective-dated provision only.
- No Lean code or tests changed. This is a source-reconstruction/documentation increment, not proof of legal correctness or independent legal review.

## Sources

- Act 14 of 2021, GG 45824, ss 27–28 and Schedule, printed folios 64 and 66: https://www.justice.gov.za/legislation/acts/2021-014.pdf


## Binding commencement-source correction — 29 December 2026

The earlier reference to Proclamation R.117/2023 and the derived 14 April 2023 effective date is superseded. Under the binding DVA source mandate, non-amending commencement instruments are excluded. Act 14/2021 s 28(1) establishes that commencement is proclamation-dependent but does not state the date. Accordingly, DVA s 20 and the inserted Schedule remain date-unassigned in this formalisation. Section 19A's 28 January 2022 publication commencement is distinct and is not imported into s 20/Schedule. The permitted source basis for this audit is Act 14/2021, GG 45824, ss 27–28 and Schedule.


## Verification update — source-boundary correction accepted

The corrected s 20/Schedule commencement record passed exact-head full CI [52567247426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52567247426) at `62991bf055d0628296ad2486c0ad7da1bf62f0f6`. The DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. This verifies the source/documentation correction; it does not establish a commencement date or close the remaining A1/A2/B2 review.
