# DVA section 1(1) "electronic communications service" — Act-only formalisation — 28 December 2026

## Enacted wording

Inserted by Act 14 of 2021, section 2. Exact Gazette wording/current-transcription comparison is in `source/section-1-new-definitions-educator-through-electronic-service-provider-exact-collation.md`, definition 4 (GG 45824, printed pp. 8 and 10).

The DVA defines any service which consists wholly OR mainly of the conveyance, by any means, of electronic communication over an electronic communication network, but excludes broadcasting services as defined in section 1 of the Electronic Communications Act, 2005.

## Lean formalisation

Added `DVAActOnly/ElectronicService.lean`, integrated into `DomesticViolenceActCore` and exposed in the executable inventory. The model keeps the statutory conditions distinct:
- wholly OR mainly consists of conveyance;
- conveyance is by any means;
- the conveyed subject is electronic communication;
- conveyance is over an electronic communication network; and
- the service is NOT a broadcasting service under the external definition named by the DVA.

Positive regressions cover both the wholly and mainly routes. Negative regressions reject neither route, absence of conveyance by any means, absence of electronic communication, absence of network conveyance, and the excluded broadcasting-service class.

## Textual and scope boundary

The enacted definition uses the singular phrase "electronic communication network". This wording is preserved and not silently normalised to the separately defined plural "electronic communications network". The network condition is therefore represented as its own DVA text condition pending a carefully evidenced cross-definition join.

The broadcasting-services classification remains an opaque external qualification. No Electronic Communications Act content is imported or formalised.

## Verification

Core integration and executable inventory passed exact-head full CI [52180589278](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52180589278) at code head `2e52b8c06cc10d483a123207c5f2bfb40a733d1d`. The singular network wording remains an open cross-definition audit item.


## Typed disclosure integration — 28 December 2026

The unsupported serviceNetworkIdentity field has been removed. The service definition's singular “electronic communication network” phrase remains represented as its own service condition. The disclosure storage/link routes separately use typed facts for the DVA-defined plural “electronic communications network” term. No same-network identity condition is imposed between these separate phrases, because the DVA text does not expressly state one. No Electronic Communications Act content is imported.

The disclosure model's storage theorem now exposes both qualification of the DVA-defined plural network and the view/copy/download capability requirement. Exact-head full CI [52206775596](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52206775596) passed at 05c46f730b6340fd5121e08c818af5b619bc6f89. The singular/plural cross-definition question remains open.
