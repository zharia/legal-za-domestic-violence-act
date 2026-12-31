# Section 17(1)(b)–(c) — incorporated publication-offence elements

**Review date:** 20 December 2026  
**Checklist:** B9  
**DVA provisions:** ss 11(2)(a)–(b), 17(1)(b)–(c)  
**Primary-source lineage:** Act 14 of 2021 s 22 (substitution of DVA s 17), effective interval unresolved under the permitted source boundary; Act 14/2021 s 28(1) requires a proclamation, which is excluded.  
**Current paragraph (d) overlay:** Act 15 of 2023 s 19 substitutes paragraph (d) only; its effective interval is unresolved because Act 15 s 35(2) does not state a commencement date for s 19. It does not amend paragraphs (b) or (c).

## Incorporated statutory elements

### Section 17(1)(b): identity-revealing publication

The offence is contravention of DVA s 11(2)(a). The incorporated prohibition concerns publication of information that may directly or indirectly reveal the identity of a party to proceedings under the Act. The offence predicate therefore requires both:
1. information capable of directly or indirectly identifying a party; and
2. publication of that information.

The publication event is not interchangeable with possession, preparation or non-publication communication. The predicate does not import the distinct s 11(2)(b) discretionary court-direction route or its bona fide, non-identifying law-report qualification. That qualification is attached to the latter direction mechanism, not a general permission to identify a party.

### Section 17(1)(c): non-compliance with a court direction

The offence is failure to comply with a direction issued by a court under s 11(2)(b). Its two minimum incorporated facts are:
1. a court direction under s 11(2)(b) has been issued; and
2. the person fails to comply with that direction.

Mere publication of information, without an applicable direction and non-compliance with it, is not this paragraph's offence. The discretionary direction itself is constrained by the interests-of-justice condition in s 11(2)(b); this offence model records the existence of the direction and breach, rather than re-adjudicating the validity of the court's decision.

## Fault boundary

Paragraph (d) expressly requires a statement made **wilfully** and false **in a material respect**, cumulatively, in one of its qualifying document routes. Paragraphs (b) and (c) do not repeat those express qualifiers. The model does not transplant paragraph (d)'s express wilfulness/materiality requirements into paragraphs (b) or (c), nor does it declare that common-law fault is excluded. Any general mens rea presumption, statutory displacement, mistake defence or other criminal-law doctrine requires separate authoritative legal analysis and is not silently encoded as an enacted element.

Paragraph (a) likewise incorporates the contravention of a prohibition, condition, obligation or order imposed under s 7. The existing Boolean represents that underlying contravention; this increment does not purport to complete the s 7 order-term breach or criminal-defence model.

## Model and regressions

`DomesticViolence/Offences.lean` now separates:
- publication capable of identifying a party;
- the fact of publication;
- issuance of a s 11(2)(b) court direction; and
- failure to comply with that direction.

`DomesticViolence/Verification.lean` adds positive and negative regressions for both paragraphs. The tests reject identity-revealing content where no publication occurred, a publication that cannot identify a party, non-compliance where no court direction was issued, and an issued direction that was complied with. A positive case confirms the paragraph (b) predicate does not acquire a separate wilfulness field.

This is a bounded source-to-model refinement. It does not close the general criminal fault/defences question, complete paragraph (a)'s s 7 breach integration, or audit the elements/defences for subsections (2)–(4). The Act's penalty bands and historical version boundaries remain separate.

## Sources

- Act 14 of 2021, s 22, GG 45824 (28 January 2022): https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation R.117 of 2023 is excluded from the permitted source corpus and is not used to establish the effective interval.
- Act 15 of 2023, s 19, GG 50430, printed p. 22 (amendment text; publication date is not treated as a commencement date): https://www.justice.gov.za/legislation/acts/2023-015-Judicial-Matters-Amendment-Act.pdf
- Existing section 11 semantic model: `DomesticViolence/ProceedingsAndCosts.lean`.
- Existing amendment chronology: `source/sections-13-to-22-historical-text-lineage-audit.md`.
