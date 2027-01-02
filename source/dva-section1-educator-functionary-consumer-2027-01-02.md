# DVA section 1 “educator” — functionary and s 18B(3) consumer proof/test closure

**Issue:** U-293  
**Date:** 2 January 2027  
**Definition source unit:** `DVA:s1-def:L269:educator`  
**Functionary source units:** `DVA:s1-def:L354:functionary`, paragraph (a) `DVA:s-1:L356:a`

## Statutory consumer

The section 1 educator definition is a constituent route of the section 1 functionary definition. The operative downstream consumer is s 18B(3): adequate disciplinary steps are required where a functionary or any other person fails to comply with a directive. The functionary route consumes the seven-route DVA functionary definition; the “any other person” route remains independent and does not acquire educator qualification requirements.

The model path is DVASection1EducatorFacts → DVASection1EducatorQualifies → educator branch of DVASection1FunctionaryDetailedQualifies → DVASection18BFunctionaryFailureLinked.

The nested educator identity must equal the functionary identity, which in turn must equal the person identity in the s 18B(3) directive-failure record.

## Defect found and correction

The existing educator module had positive/negative examples for school, college, further-education and higher-education institution qualification, and the functionary predicate had an educator extraction theorem. However, the functionary-level fixtures did not exercise the educator route, and the s 18B(3) consumer fixtures exercised health-care personnel but not educator evidence. Thus the consumer bridge had a missing route-specific regression, despite the generic route being present.

U-293 adds a positive functionary educator fixture, negative functionary wrong-person rejection, positive s 18B(3) educator-functionary failure evidence, negative s 18B(3) nested identity substitution, and negative s 18B(3) failed school qualification.

No statutory predicate was weakened. The typed activity enumeration retains the enacted teaching/educating/training/professional-educational-services alternatives; institution qualification remains governed by the corresponding DVA cross-reference. Extracurricular-only appointment remains recorded but is not made an additional gate.

## External and interpretive boundaries

The named education enactments remain opaque qualification inputs. No external school, college, FET or higher-education definition is imported. The model does not establish real-world employment, appointment or institutional status. Source/effective-interval reconciliation remains under A1/B1.

## Verification

U-293 is accepted at implementation/documentation head `a9efb092703395792086b74ee31f21647fd7863b`. Exact-head full CI [53295161006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53295161006) passed the DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution, full Lean build and executable model inventory.