# Stage 1 section 1 semantic tranche — electronic definition parents (4 units) — U-319

**Date:** 2 January 2027  
**Status:** ACCEPTED — exact-head full CI [53306874492](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306874492) passed  
**Scope:** four unnumbered section 1 definition parents: electronic communication, electronic communications network, electronic communications service and electronic communications service provider.

## Unit-by-unit semantic disposition

| Canonical source unit | Statutory meaning | Active DVA-only model and proof/test disposition |
|---|---|---|
| `DVA:s1-def:L281:electronic-communication` | Electronic representation of information in any form; open-ended “includes without limitation” examples. | `DVASection1ElectronicCommunicationQualifies`: information representation AND qualifying DVA disclosure AND same disclosed communication identity. Thirteen explicit/open representation forms; positive/negative evidence for representation, disclosure and identity. |
| `DVA:s1-def:L289:electronic-communications-network` | Network within opaque referenced ECA s 1 definition OR a computer system expressly included by the DVA. | `DVASection1ElectronicCommunicationsNetworkQualifies`: external route remains opaque; computer-system route qualifies directly. Positive and negative examples preserve the two alternatives. |
| `DVA:s1-def:L293:electronic-communications-service` | Service wholly OR mainly consisting of conveyance, by any means, of electronic communication over a network, excluding a broadcasting service under the referenced external definition. | `DVASection1ElectronicCommunicationsServiceQualifies`: all five conditions retained; wholly/mainly are alternatives; broadcasting exclusion is opaque. Positive/negative examples exercise wholly and mainly, missing conveyance/network and broadcasting exclusion. |
| `DVA:s1-def:L297:electronic-communications-service-provider` | Entity OR person licensed OR exempted under external Chapter 3 to provide a DVA-qualifying electronic communications service. | `DVASection1ElectronicCommunicationsServiceProviderQualifies`: four provider-kind/authorisation combinations; external licensed/exempted status remains opaque; provided service must independently satisfy the DVA service predicate. Positive/negative examples cover both authorisation routes and DVA service failure. |

## Consumer and identity continuity

The electronic-communication definition is used within the harassment-specific communication class and the DVA electronic-disclosure routes. It requires the same communication identity between the represented information and the qualifying disclosure. U-318 separately maps the disclosure paragraph (a) send, (b) store and (c) link routes. Storage/link require a qualifying network and view/copy/download capability; the send route does not inherit storage/network-access conditions. The service provider must qualify under the DVA's own service definition; external ECA and Chapter 3 qualifications remain opaque.

## Boundary

The external Electronic Communications Act network definition, broadcasting-service definition and Chapter 3 licensing/exemption criteria are not imported. The DVA's computer-system inclusion is represented directly. The 13 representation forms remain an open inventory, not an exhaustive list. The model does not collapse the singular “network” wording in the service definition into an external definition not stated there. Source/version and commencement remain separate gates.

## Verification

The source-unit mappings U-282/U-284/U-285/U-286 have their own documentation-synchronised exact-head full CI evidence: [53279400676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279400676), [53279897061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279897061), [53280021455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280021455) and [53280731564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280731564). Current whole-repository full CI [53306468780](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306468780) passed the full Lean build and executable model inventory at head `4dc4e5d54406b9437ef84b4697145e7192a82e02`. U-319 accepted: exact-head full CI [53306874492](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306874492) passed all stages, including executable model inventory.

## Quantification

U-319 adds four detailed semantic source units. It is not yet counted in the accepted 136/184 section 1 semantic numerator or 672/720 unit-evidence numerator. If accepted, those counts advance to 140/184 and 676/720, leaving 44/184 and 44/720.
