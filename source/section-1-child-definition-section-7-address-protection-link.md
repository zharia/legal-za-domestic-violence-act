# Section 1 child definition → section 7(5)(c) address-protection consumer

**Checklist:** A5 — definition-to-operative-use reconciliation  
**DVA anchors:** s 1(1), “child”; s 7(5)(a)–(c), as substituted by Act 14 of 2021 s 13(c), GG 45824, printed p. 48.  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023.  
**Primary source records:** Act 14 of 2021 ss 2 and 13(c); Proclamation R.117 of 2023; original Act 116 of 1998, s 1 and s 7.

## Statutory connection

The DVA definition of “child” is a person under 18 years of age. Section 7(5)(c), in the substituted text, provides that where the complainant or related person is a child, the specified physical, home and work addresses must not be disclosed until a children's court inquiry has been held.

Section 7(5)(a) separately requires the complainant's or related person's physical, home, study and work addresses and contact details to be omitted unless the nature of the order necessitates inclusion. Section 7(5)(b) permits court directions to prevent disclosure where disclosure may endanger safety, health or wellbeing. The stronger child-address rule in paragraph (c) is retained as a distinct condition; it is not collapsed into the paragraph (a) necessity exception or paragraph (b) directions.

## Lean consumer link

ProtectionOrders.lean now defines Section7AddressProtectionDefinitionLink and Section7AddressProtectionDefinitionLinkedCompliant. When the underlying section 7(5) facts assert that the complainant or related person is a child, the link requires:
- an age value satisfying the section 1 IsChild predicate (strictly under 18); and
- correspondence between the child subject and the person whose address is protected.

The identity values are model correlation tokens. They prevent the typed age evidence from belonging to a different person; they do not assert real-world identity authentication. When no child route is asserted, the age evidence remains optional.

The existing Section7AddressProtectionCompliant predicate is retained. The wrapper therefore preserves the paragraph (a) necessity rule, paragraph (b) safety-direction condition, and paragraph (c) restriction on child address disclosure pending the children's court inquiry.

## Regressions

Verification.lean covers:
- a 17-year-old child with matching protected-subject identity;
- rejection at age 18;
- rejection where child-age evidence refers to a different protected subject;
- rejection where the child flag is asserted but age evidence is absent; and
- the no-child boundary, which requires no child-age evidence.

## Boundaries

This is a definition-to-consumer link only. It does not determine whether disclosure is necessary under paragraph (a), whether a safety direction is required under paragraph (b), or whether a children's court inquiry has actually occurred. Age and identity remain supplied evidence. A5, the historical definition/version audit and A1/A2/A3 remain open.

**Status:** implementation and regressions added; exact-head CI pending.


**Verification:** exact-head Lean CI passed in [run 51378048701](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51378048701) for code head 55b1ba173dda7b2d43233b5328dcc182c8ce19aa. Pinned Lean 4.19.0 installation, whitespace validation, proof-hole scan, Lake workspace resolution, full 74-target formalisation build and executable model inventory all passed.
