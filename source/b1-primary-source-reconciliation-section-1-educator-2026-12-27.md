# B1 primary-source reconciliation — DVA section 1(1) "educator"

**DVA anchor:** s 1(1), definition of "educator"  
**Amendment:** Act 14 of 2021 s 2, substituting s 1 in full  
**Exact-text source:** `source/section-1-new-definitions-educator-through-electronic-service-provider-exact-collation.md`, §1  
**Status:** exact Gazette/current-transcription match; DVA-only model accepted in exact-head full CI 52177572803.

## Enacted structure

One unnumbered definition parent. The person/activity class is:
- teaches OR educates OR trains other persons; OR
- provides professional educational services, including professional therapy and education psychological services.

The institutional scope is four groups: public/independent schools; public/private colleges; public/private further education and training institutions; and public/private higher education institutions. The definition expressly includes a person appointed to exclusively perform extracurricular duties.

## Formalisation boundary

`DVAActOnly/Educator.lean` preserves the DVA's own activity and institution classes. External statutory definitions/statuses are opaque inputs only. No other Act is imported or formalised. The DVA's "public and private colleges" phrase is modelled without inventing an external statutory qualification not stated in that phrase.

## Regression coverage

Teaching, education, training, professional therapy, education psychological services and other professional educational services; all eight institution classes; missing external qualifications; and the exclusively-extracurricular inclusion.


Exact-head full CI [52177572803](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52177572803) passed at `495b9d145762d9f536db1db2c38cd59b071eaaa2`.
