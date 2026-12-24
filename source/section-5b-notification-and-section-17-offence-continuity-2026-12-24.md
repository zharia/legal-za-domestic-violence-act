# Section 5B notification and section 17 offence continuity — Act-only implementation note

Date: 24 December 2026

## Source boundary

This increment concerns DVA 116 of 1998 as amended, principally s 5B inserted by Act 14 of 2021 s 10 and s 17 substituted by Act 14 of 2021 s 22, with the s 17(1)(d) declaration amendment in Act 15 of 2023 s 19. The relevant s 5B and substituted s 17 provisions became operative on 14 April 2023; the s 17(1)(d) declaration alternative became operative on 3 April 2024.

Primary amendment instruments:
- Act 14 of 2021: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Act 15 of 2023: https://www.gov.za/sites/default/files/gcis_document/202404/50404act15of2023.pdf

This note does not formalise regulations, prescribed forms, tariffs, administrative systems or other statutes. Where the Act refers to prescribed manner/form or a ministerially determined tariff, the model retains the statutory dependency without inventing its content.

## Implemented contracts

### Section 5B(7): respondent notification

The notification link now requires:
- electronic notification within 48 elapsed hours of furnishing information to the court;
- the information furnished, direction reference number and issuing court address;
- continuity between the furnishing provider and notifying provider;
- continuity between the intended respondent and notified respondent; and
- continuity of the information item furnished and the information item notified.

Positive and negative regressions cover a complete notice, provider mismatch and a notice one hour outside the 48-hour limit. A failure-to-notify offence is not activated until information has actually been furnished to the court.

### Section 5B(8): provider list

The existing list-content predicate retains the provider's name and physical/postal addresses, email, telephone/facsimile and responsible-person details, the provider's update duty without undue delay, and the Director-General's duty to make the list available to all courts without undue delay.

The new identity link requires the provider, its list entry and the provider submitting a change notification to be the same entity. It does not simulate an administrative register or establish actual distribution.

### Section 5B(11)(b)-(d) and s 17(3)

The four s 5B(11) offence paths remain distinct:
1. failure to furnish the required information within the applicable five-day period or valid extension (existing model);
2. a materially false statement in an affidavit in either of the two specified contexts—s 5B(3)(b) or s 5B(6)(b);
3. failure to comply with the s 5B(6) removal/disable-access order, with the order linked to the hosting/disclosing provider; and
4. failure to notify the respondent under s 5B(7), only after information has been furnished.

The new (b)-(d) paths each project into the corresponding s 17(3) failure constructor. This preserves actor class (service provider or employee) and avoids treating any generic false statement or unrelated removal instruction as the statutory offence.

### Section 17(3): actor and penalty boundaries

The model now states and proves:
- service provider: fine not exceeding R10,000; no imprisonment under this subsection;
- employee: fine, imprisonment up to six months, or both;
- employee identity is linked to the relevant service provider through the employer identity; the provider-as-actor route remains distinct.

The employee fine has no numeric maximum stated in this subsection. The model represents that absence as no numeric ceiling value; it does not claim the fine is unlimited.

The existing temporal gate for s 17(2)-(4) from 14 April 2023 remains in force. The separate Act 15 of 2023 date gate for the declaration alternative in s 17(1)(d) remains 3 April 2024.

## Verification

The immediately preceding code head 2b0a24ec44740eabe0f8f518cacfb930731a18de passed exact-head workflow 51667199993, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory.

The new code added after that passing head is not yet accepted. Obtain and inspect exact-head CI for the latest main code commit; do not infer acceptance from the preceding run.

## Limits and outstanding review

- Identity values are formal correlation tokens, not authentication of real-world identity.
- The model does not prove that a provider actually furnished information, transmitted a notice, maintained an accurate list or complied operationally.
- “Without undue delay” remains an open-textured statutory standard; this increment does not invent a numerical deadline.
- Prescribed service, prescribed affidavit forms and tariff amounts remain external dependencies and are not formalised here.
- Continue s 5B(6)-(11) source-to-model reconciliation, s 4–6 evidence lifecycle review (U-087), s 1 close-relationship review (U-083), A1/A3 source authority and commencement work, and whole-Act semantic traceability.


## No-notice event refinement

The respondent-notification failure model now represents absence of a notification event explicitly, rather than relying only on a malformed or late timestamp. The offence trigger remains conditional on information first having been furnished to the court. A positive late-notice case and an absent-notice case are separately represented.

The corresponding latest code commit is c5ea32dfa6ecb1ebb2b6c875028776b39ff6946c. The earlier exact-head run 51668447468 applies to code head 21150761a1cca1bae3af0dc24d4a3d95f299cb87, not this subsequent refinement. Exact-head verification of c5ea32dfa6ecb1ebb2b6c875028776b39ff6946c remains outstanding.


## Regression proof correction

Exact-head workflow 51668447468 for code head 21150761a1cca1bae3af0dc24d4a3d95f299cb87 passed the full Lean build but the executable inventory identified five additional regression fixtures in Section5BServiceTiming using decide without synthesized Decidable instances. They were rewritten as explicit simp proofs. Latest code head: 9d5418775c30380a9fabbfa9fecde2365aeb8123. Exact-head CI is pending.
 

## Exact-head CI poll — 24 December 2026

For code head 9d5418775c30380a9fabbfa9fecde2365aeb8123, exact-head workflow 51668639898 has passed whitespace validation, proof-hole scan, Lake resolution and the full Lean build. The executable model inventory remains in progress; full acceptance is withheld until it completes successfully.
 

## Regression fixture correction — notification presence and late notice

Exact-head run 51668639898 for code head 9d5418775c30380a9fabbfa9fecde2365aeb8123 passed the full Lean build but executable inventory identified three remaining fixture defects: one late-notice negative still used decide, and one notification-failure fixture omitted the newly required notificationOccurred field. Both have been corrected. Latest code head: c14787bdf5189b06232a363c316520f678651e92. Exact-head CI is pending.
 

## Latest exact-head CI — 24 December 2026

Code head c14787bdf5189b06232a363c316520f678651e92 is under exact-head workflow 51668821533. Whitespace validation, proof-hole scan, Lake resolution and full Lean build have passed; executable model inventory is still running. Full acceptance remains withheld.
