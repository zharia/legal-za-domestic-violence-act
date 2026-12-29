> **Binding scope correction — 29 December 2026:** This is a DVA text/source collation record. Any commencement date or interval below that depends on a proclamation or other non-amending instrument is superseded and must be treated as unresolved under `docs/DVA_SCOPE_MANDATE.md`. The permitted Act/amending-Act text operation remains in scope; external instruments and dates are not used. See `source/dva-provision-version-interval-register.md` for the controlling text-version treatment.

# DVA section 16 exact Gazette collation

**Status:** bounded whole-section substitution collation completed; a transcription correction was required; A1 remains open.

## Source and version

- Principal Act: Domestic Violence Act 116 of 1998, section 16.
- Amendment: Domestic Violence Amendment Act 14 of 2021, GG 45824, section 21, printed folio 54.
- Commencement: not established by the permitted Act text. Act 14/2021 s 28(1) makes commencement proclamation-dependent; proclamations are excluded by the binding source mandate and no date is used in the Act-only model.
- Operation: section 21 substitutes section 16 of the principal Act in full.

## Enacted replacement text

> **Appeal and review**
>
> **16.** The provisions in respect of appeal and review contemplated in the Magistrates’ Courts Act, 1944 (Act 32 of 1944), and the [Supreme Court Act, 1959 (Act 59 of 1959)] Superior Courts Act, 2013 (Act No. 10 of 2013), apply to any proceedings in terms of this Act.

The square-bracketed former reference to the Supreme Court Act is omission markup; the Superior Courts Act reference is the replacement wording.

## Amendment operation

Section 21 substitutes section 16 in full. The operative provision applies the appeal and review provisions contemplated in the Magistrates’ Courts Act, 1944 and the Superior Courts Act, 2013 to proceedings under the Domestic Violence Act.

The Gazette replacement expressly identifies the Magistrates’ Courts Act as Act 32 of 1944 and gives the Superior Courts Act citation as Act No. 10 of 2013. The former Supreme Court Act, 1959 reference is deleted and replaced.

## Reconciliation and correction

The working transcription already reflected the substituted heading and the change from the Supreme Court Act, 1959 to the Superior Courts Act, 2013. It did not, however, reproduce both statutory citation details exactly:

- It omitted “(Act 32 of 1944)” after “Magistrates’ Courts Act, 1944”.
- It rendered the second citation as “(Act 10 of 2013)” rather than “(Act No. 10 of 2013)”.

Both omissions have been corrected in `source/domestic-violence-act-116-of-1998.md` to follow the enacted Gazette replacement.

A source discrepancy remains noteworthy: the Department of Justice consolidated PDF updated to Gazette 48419, at its displayed section 16 text, omits “(Act 32 of 1944)” but includes “(Act No. 10 of 2013)”. The amending Act's section 21 expressly includes “(Act 32 of 1944)”. For the transcription of the substituted provision, this collation follows the enacted amending text and records the consolidated-publication variance rather than silently treating the two publications as identical.

## Page-image evidence and limits

The A1 page-image coverage register already records printed folio 54 as visually inspected in the relevant Act 14/2021 sequence. This collation relies on that existing register entry and the accessible official Gazette text; it does not claim a new screenshot or fresh image inspection.

This is a bounded collation of the whole substituted section, not a complete token-level redline of every retained provision in the principal Act. The amendment operation is established by Act 14/2021 s 21; its effective interval remains unassigned under the permitted source boundary. The provision itself states the applicable statutory appeal and review framework; this collation makes no claim about the availability, time limits or merits of an appeal or review in a particular case.

## Authorities

- Act 14 of 2021, GG 45824, s 21, printed p. 54: https://www.justice.gov.za/legislation/acts/2021-014.pdf#page=27
- Department of Justice consolidated Domestic Violence Act 116 of 1998, updated to GG 48419, s 16: https://justice.gov.za/legislation/acts/1998-116.pdf


## Proceeding identity link — 29 December 2026

The active s 16 model now binds the DVA proceeding to the proceeding identity to which the applicable appeal/review references are applied. This is an identity continuity constraint only; it does not import any procedure, jurisdictional rule, time limit or other content from the referenced external Acts. Positive original/substituted version cases and a negative wrong-proceeding identity regression are included. The substituted text's commencement interval remains unresolved under the permitted-source boundary. Exact-head CI is pending.


The same-proceeding identity increment is accepted at code head `91cb448ef8d72dd81c89c3aed57950eca39adf77`; exact-head full CI [52554837491](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52554837491) passed the DVA-only import boundary, proof-hole scan, full Lean build and executable model inventory. The identity join does not import any external appeal/review rule or assign a commencement interval.
