# DVA section 18B statutory directive requirements — 27 December 2026

## Scope boundary

This module formalises section 18B of the Domestic Violence Act itself. It does not import or formalise the content of any directive, regulation, prescribed form, departmental policy or other external instrument. The DVA's references to directives remain references to instruments required by the Act; only the statutory requirements stated in section 18B are represented.

## Section 18B(1): responsible Directors-General, consultations and publication

The five responsible Director-General portfolios are enumerated: Health; Social Development; Basic Education; Higher Education and Training; and Communications and Digital Technologies.

The seven Cabinet portfolios for consultation are separately enumerated: Health; Social Development; Basic Education; Higher Education; Science and Innovation; Police; and Communications and Digital Technologies. Higher Education and Science and Innovation remain distinct because the DVA names them separately.

The three further consultation offices are represented as stated: the Director-General; the National Director of Public Prosecutions; and the National Commissioner of the South African Police Service.

Section 18B(1) compliance requires participation by each named responsible Director-General, consultation with each named Cabinet portfolio and each named consultation office, directives concerning matters reasonably necessary or expedient to be provided for and followed by functionaries and other relevant persons when dealing with domestic-violence incidents, the statutory object-purpose, and publication in the Gazette.

## Section 18B(2): minimum directive subject matters

The eight mandatory subject matters are inventoried: (a) services for child, disabled and older complainants; (b) manner of functionary treatment of those complainants to protect them against further domestic violence; (c) services for adult complainants; (d) assistance by SAPS members or peace officers attending a scene to complainants and affected children; (e) public education and communication; (f) designation of accredited shelters; (g) standards and minimum conditions for accredited-shelter services; and (h) risk-assessment manner for providing or referring complainants for further services.

The Act says this list does not limit the scope of the directives. The eight constructors therefore record mandatory minimum coverage; they do not assert that directives may address only these eight matters. No detail from the directives themselves is imported.

## Section 18B(3): disciplinary steps

The model requires adequate disciplinary steps to be provided for conditionally where a functionary or other person fails to comply with any directive. It does not require disciplinary steps against a person who has not failed to comply; that would add a condition not stated by the DVA.

## Section 18B(4): submission to Parliament

The model requires that, if directives take effect, they must have been submitted to Parliament before taking effect. The directive's actual content, parliamentary procedure and any external rules are not modelled.

## Regressions and inventory

Tests cover all eight minimum topics, rejection of a missing risk-assessment topic, submission-before-effect, rejection of effect without prior submission, and conditional disciplinary-step coverage. The core inventory records five responsible Director-General portfolios, seven Cabinet consultation portfolios, three other consultation offices and eight minimum topics.

## Verification

The first full build exposed proof issues in the separate section 1 physical-abuse module, not in Section18BDirectives. The Section18BDirectives Lean module compiled in that run. Physical-abuse proof corrections are committed and exact-head CI is pending. Do not treat the whole core as accepted until the full build and executable inventory pass.


## Section 18B(1) and (3) regression strengthening — 27 December 2026

Added a positive section 18B(1) issuance fixture and negative fixtures for omission of the Police Cabinet portfolio from consultation and for Gazette publication being absent. This tests the consultation and publication requirements rather than relying solely on the inventories. Section 18B(3) has a two-class inventory (functionary and other person); disciplinary steps are required conditionally upon failure to comply with a directive. The executable inventory now reports both classes.

The Section18BDirectives module built successfully in the run that exposed unrelated section 1 physical-abuse and section 2A proof issues. Exact-head full CI for the added section 18B(1) regressions and the latest core/executable inventories is queued; no whole-core acceptance is claimed.


## Exact-head verification accepted

Exact-head full CI [52164865994](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52164865994) passed at code head `1a4d2b618bffed7dc7725abb150aeec3a2ad2b27`, including full Lean build and executable inventory. The accepted head includes the section 18B consultation/Gazette regressions and core/executable inventories.


## Integrated core verification accepted

Exact-head integrated CI [52165034871](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52165034871) passed at `e29144daf1312693fd3c3c0854fe22560f8d901c`, including the DVA-only core and executable inventory. The model contains only the statutory requirements in DVA s 18B; actual directive and National Instruction contents remain excluded.
