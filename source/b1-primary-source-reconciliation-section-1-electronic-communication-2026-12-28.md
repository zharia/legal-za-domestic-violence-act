# B1 primary-source reconciliation — DVA s 1(1) "electronic communication"

**Anchor:** DVA s 1(1), definition "electronic communication"  
**Amending text:** Act 14 of 2021 s 2, GG 45824, printed pp. 6 and 8  
**Exact collation:** `source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md`, definition 4  
**Hierarchy:** one unnumbered definition parent; no enacted paragraph children.  
**Status:** exact wording/current transcription match; Act-only module accepted in exact-head full CI 52177875549.

## Source decomposition

1. Subject: electronic representations of information.
2. Breadth: "in any form".
3. Non-exhaustive examples: voice, sound, data, text, video, animation, visual images, moving images, pictures (real, simulated or manipulated), and any combination or part.
4. Additional condition: those representations are disclosed by means of an electronic communications service.

The list is not closed. The picture-nature alternatives are three distinct cases. The service-disclosure clause qualifies the communication, not merely the listed examples.

## Act-only formalisation

`DVAActOnly/ElectronicCommunication.lean` records the open representation list and the two-part qualifying predicate. The service qualification remains an internal DVA proposition pending the separate DVA definition and identity join. The Electronic Communications Act is not imported or formalised.

## Verification

Exact-head full CI [52177875549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52177875549) passed at `d8b0c6f0cd758ad121dd25e09a5c97714305c7ab`.


## Typed disclosure-to-service join acceptance

The later DVA-only refinement adds `DVASection1ElectronicCommunicationDisclosureFacts`: communication and service identity tokens must match the communication and nested DVA service facts, and the disclosure relation must hold. Regressions reject mismatched communication and service tokens. Exact-head full CI [52181742744](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52181742744) passed at `ab6657a864b9cf562e5a5c06a1855510d2f53b95`.
