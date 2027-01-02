# U-348 — electronic communications identity number five-occurrence A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition of “electronic communications identity number”; s 5B(1)(b)(i)–(iii).

## 1. Exact occurrence inventory

The A5 secondary literal index records **five** occurrences:

| Locator | Statutory context | Disposition |
|---:|---|---|
| 294 | s 1 unnumbered definition parent | Defines the term as a technical identification label representing the origin OR destination of an electronic communication. |
| 1068 | s 5B(1)(b)(i) | Origin identity number from which the electronic communication originated. |
| 1072 | s 5B(1)(b)(ii) | The number's assigned person; the person identity/name/surname/identity number/address particulars are linked to the assigned technical label. |
| 1075 | s 5B(1)(b)(iii) | Origin technical identity number in the transmission indication. |
| 1076 | s 5B(1)(b)(iii) | Complainant destination technical identity number in the same transmission indication. |

The five hits are therefore one s 1 definition occurrence and four s 5B operative occurrences. No other literal hit is recorded in the A5 index.

## 2. Definition and typed model

Canonical parent source unit: `DVA:s1-def:L286:electronic-communications-identity-number`. It maps to two alternative roles: origin OR destination. The technical label is unrestricted by the DVA wording; it is not narrowed to a telephone number, subscriber number or natural-person identifier.

The active predicate is `DVASection1ElectronicCommunicationsIdentityNumberQualifies` in `DVAActOnly/ElectronicIdentityNumber.lean`. It requires a non-empty technical identification label and preserves the origin/destination role disjunction. The previous vacuous predicate that admitted an empty label was corrected under U-331.

## 3. s 5B consumer mapping

`DVAActOnly/Section5BDirectedParticulars.lean` implements the statutory particulars:
- the origin number is represented by the originating technical label and bound to the person to whom that number is assigned;
- the complainant destination number is represented by a destination-role identity-number fact bound to the complainant;
- the origin/destination transmission indication is tied to the same electronic communication identity carried by the s 5B direction gateway.

The model proves:
- `dva_s5b_particulars_bind_origin_number_to_assigned_person`;
- `dva_s5b_particulars_bind_complainant_destination_number_to_same_communication`; and
- the joint origin/destination communication-identity link.

Positive regressions cover non-empty origin and destination labels. Negative regressions reject an empty label, a destination-only label where s 5B(1)(b)(i) requires origin, a substituted assigned person, and an origin/destination number detached from the same communication event.

The s 5B consumer does not turn the technical label into proof of a natural-person identity. Assignment particulars and technical-number role remain distinct facts. No external ECA numbering or identity scheme is imported.

## 4. Source and verification evidence

- U-283 maps the one unnumbered s 1 parent to the origin OR destination roles; exact-head CI [53279550103](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279550103) and documentation-synchronised CI [53279616900](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279616900) passed.
- U-331 corrected the vacuous predicate and accepted the one-node semantic tranche; documentation-synchronised full CI [53309086250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309086250) passed.
- The s 5B infrastructure source audit records the origin-number requirement, assigned-person link and destination-number/same-communication link; the event join passed full CI [51830127862](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51830127862).
- Latest full-repository code head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed, including full Lean build and executable model inventory.

## 5. A5 acceptance

- [x] All five literal occurrences located and assigned to exact s 1/s 5B contexts.
- [x] One definition parent mapped to the two alternative roles.
- [x] Non-empty technical label requirement formalised and tested.
- [x] s 5B origin number bound to the assigned person.
- [x] s 5B destination number bound to the complainant and same communication event.
- [x] Origin/destination role disjunction preserved; no telephone-number or natural-person restriction invented.
- [x] Positive/negative regressions and exact-head full CI evidence recorded.

**Accounting:** U-348 closes the bounded A5 “electronic communications identity number” term. The accepted-term count advances from **31/52 to 32/52**, and the remaining queue decreases from **21/52 to 20/52**. External numbering-scheme evidence and independent Act-wide legal review remain separate.
