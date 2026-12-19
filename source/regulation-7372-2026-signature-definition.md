# R.7372 of 2026 — regulation 1 definition of “sign”

**Instrument:** Government Notice R.7372, Government Gazette 54519, 17 April 2026.  
**Enabling power:** Domestic Violence Act 116 of 1998, section 19(1).  
**Amended instrument:** Domestic Violence Regulations, 2022 (R.3289 of 14 April 2023), as amended by R.5966 of 7 March 2025.  
**Official Gazette PDF:** https://www.gov.za/sites/default/files/gcis_document/202604/54519rg11932gon7372.pdf  
**Official notice page:** https://www.gov.za/documents/notices/domestic-violence-act-domestic-violence-regulations-2022-amendment-17-apr-2026

## Operative amendment

R.7372 inserts a definition of “sign” in regulation 1(1), immediately after “online portal”. The definition covers:

1. affixing or appending a signature, including an electronic signature comprising the signer's initial or name, in any font, style or size, **where the person intends it to serve as a signature**; and
2. an advanced electronic signature as provided for in the Electronic Communications and Transactions Act 25 of 2002.

“Signed” receives the corresponding meaning.

The notice is a regulation amendment made under section 19(1). It is not a section 18A clerk directive or a section 18B departmental directive. It does not amend the principal Act's definition of “electronic signature”, nor does it state that every typed name, initial, mark, scanned image or electronic communication automatically constitutes a signature.

## Formalisation

`DomesticViolence/Regulations.lean` requires `affixedOrAppended` and represents the two express routes separately:

- `initialOrNameIntendedAsSignature` requires `intendedAsSignature = true`;
- `advancedElectronicSignatureUnderECTA` requires the supplied proposition that the signature meets the ECT Act definition.

The model therefore rejects a detached initial/name and an affixed mark expressly not intended to serve as a signature.

The model deliberately does not infer identity, authority, authenticity, integrity, informed consent, or compliance with any other form-specific execution requirement from the fact that an item qualifies as a “sign” under this regulation.

Regression coverage includes:
- a positive implication that the initial/name route requires intention;
- a positive implication that the advanced-signature route requires the ECT Act qualification;
- a negative theorem that an initial/name mark expressly not intended as a signature does not qualify under that limb; and
- a negative theorem that a detached mark which is not affixed/appended cannot qualify.

## Source and interpretation boundary

The Gazette's operative text is the primary source. This record is a structured interpretation of the inserted definition, not an exhaustive ECT Act formalisation and not a conclusion that any particular document has been validly executed. The ECT Act interface, form-specific signature requirements, proof of signer identity/authority, and evidentiary authentication remain separate questions.

**Verification state:** source text verified against the official one-page Gazette PDF on 19 December 2026. Exact-code pinned Lean CI passed in run [50488387767](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50488387767), including the affixing/appending regression.

## Parliamentary tabling and referral

The amended regulations were tabled under the corrected entry in Parliament's ATC No. 68–2026 (21 April 2026, p. 4), which expressly replaces item 2(a) in ATC No. 44–2026 (12 March 2026). The corrected entry identifies “Amended Domestic Violence Regulations 2026” as the paper tabled on 12 March. The original 12 March entry had mistakenly identified the paper as amended NPA policy directives; the correction must be respected. ATC No. 79–2026 (8 May 2026, p. 3) refers R.7372 to the Portfolio Committee on Justice and Constitutional Development.

The corrected parliamentary record supports a 12 March 2026 submission before Gazette publication on 17 April 2026, satisfying the apparent prior-submission sequence in s 19(2)(a), subject to obtaining the underlying Ministerial submission/receipt record. It was nevertheless submitted after the s 19A(2)(a) twelve-month period ending 25 January 2023. No s 19A(2)(b) failure report and reasons due before the end of February 2023, or later reports at intervals Parliament determined, have been located. Section 19A(2)(c) preserves validity of late-submitted regulations made thereafter; it does not remove the reporting obligation.

The original 12 March ATC entry, as corrected, is not evidence that the amended NPA policy directives were tabled on 12 March. The separate Ministerial statement of 3 December 2025 is retained as evidence of a 2025 tabling statement about the National Policy Directives on Domestic Violence for prosecutors.
