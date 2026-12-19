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

`DomesticViolence/Regulations.lean` represents the two express routes separately:

- `initialOrNameIntendedAsSignature` requires `intendedAsSignature = true`;
- `advancedElectronicSignatureUnderECTA` requires the supplied proposition that the signature meets the ECT Act definition.

The model deliberately does not infer identity, authority, authenticity, integrity, informed consent, or compliance with any other form-specific execution requirement from the fact that an item qualifies as a “sign” under this regulation.

Regression coverage includes:
- a positive implication that the initial/name route requires intention;
- a positive implication that the advanced-signature route requires the ECT Act qualification; and
- a negative theorem that an initial/name mark expressly not intended as a signature does not qualify under that limb.

## Source and interpretation boundary

The Gazette's operative text is the primary source. This record is a structured interpretation of the inserted definition, not an exhaustive ECT Act formalisation and not a conclusion that any particular document has been validly executed. The ECT Act interface, form-specific signature requirements, proof of signer identity/authority, and evidentiary authentication remain separate questions.

**Verification state:** source text verified against the official one-page Gazette PDF on 19 December 2026; Lean regression added. Exact-code CI must pass before this increment is described as CI-verified.