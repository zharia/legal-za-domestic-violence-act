# Section 1 disability definition consumed by the s 18B(2)(a)–(b) service class

**Date:** 25 December 2026  
**Statutory anchors:** DVA s 1(1), “disability”; s 18B(2)(a)–(b)  
**Status:** Accepted; exact-head full CI [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816) passed for code head a2013a3b23a0f3cf5811a1b2ae3ffe12d884170f.

## Legal relationship

Section 18B requires departmental directives to provide for services to complainants who are children, persons with disabilities or older persons, and to specify how functionaries must deal with those complainants to protect them from further domestic violence. This is an aggregate class-level directive obligation. It does not require a particular individual complainant or a clinical record to be produced merely to define the service category.

The disability category must nevertheless retain the DVA s 1 definition: moderate-to-severe limitation of functioning or daily activities caused by an impairment in one of the six enumerated domains.

## Implementation

DepartmentalDirectives.lean adds Section18BDisabilityServiceClassDefinitionLink. It requires the vulnerable-person service obligations to be complete and binds the disability class predicate used by the directive model to IsDvaDisability by pointwise logical equivalence.

The link is deliberately class-level. It does not add an individual medical-evidence requirement to the aggregate s 18B duty, nor does it infer a diagnosis. Sections 2A, 2B and 7(4) retain their separate individual evidence links.

## Verification

Verification.lean adds a positive complete-class example, a projection that every qualifying section 1 disability status belongs to the s 18B class, and a negative exclusion theorem for non-qualifying statuses.

## Boundary

This closes the s 18B disability-class definition link only. The concrete departmental service catalogues, responsible departmental actors, consultation, publication and operational directives remain separate s 18B tasks. It does not complete section 18B or the Act.
