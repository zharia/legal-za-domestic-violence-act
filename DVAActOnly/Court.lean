import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): court — amendment-aware definition

The model preserves the three enacted text states:
* original Act 116 of 1998: any court contemplated in the Magistrates'
  Courts Act OR any family court established in terms of an Act of Parliament;
* Act 31 of 2008, Schedule 1 item 1: any magistrate's court for a district
  contemplated in the Magistrates' Courts Act; the family-court alternative
  is omitted;
* Act 14 of 2021, section 2: the district magistrates' court formulation is
  retained, with the parenthetical Act citation omitted.

All institutional classifications are opaque inputs. No Magistrates' Courts
Act content or external court/jurisdiction rule is imported.
-/

inductive DVASection1CourtTextVersion
  | originalAct116
  | act31Of2008Schedule1Item1
  | act14Of2021Section2
  deriving DecidableEq, Repr

def dvaSection1CourtTextVersions : List DVASection1CourtTextVersion :=
  [.originalAct116,.act31Of2008Schedule1Item1,.act14Of2021Section2]

theorem dva_s1_court_has_three_enacted_text_states :
    dvaSection1CourtTextVersions.length = 3 := by decide

structure DVASection1CourtFacts where
  courtIdentity : Nat
  anyCourtContemplatedUnderReferencedMagistratesCourtsAct : Prop
  familyCourtEstablishedInTermsOfAnActOfParliament : Prop
  magistratesCourtForDistrictContemplatedUnderReferencedAct : Prop

def DVASection1CourtQualifiesForVersion :
    DVASection1CourtTextVersion → DVASection1CourtFacts → Prop
  | .originalAct116, f =>
      f.anyCourtContemplatedUnderReferencedMagistratesCourtsAct ∨
      f.familyCourtEstablishedInTermsOfAnActOfParliament
  | .act31Of2008Schedule1Item1, f =>
      f.magistratesCourtForDistrictContemplatedUnderReferencedAct
  | .act14Of2021Section2, f =>
      f.magistratesCourtForDistrictContemplatedUnderReferencedAct

/-- Current DVA text as substituted by Act 14 of 2021, s 2. Its commencement interval is unresolved under the binding source mandate because the amending Act requires a proclamation and that proclamation is outside the permitted corpus. -/
def DVASection1CourtQualifies (f : DVASection1CourtFacts) : Prop :=
  DVASection1CourtQualifiesForVersion .act14Of2021Section2 f

theorem dva_s1_court_original_text_has_two_alternatives
    (f : DVASection1CourtFacts)
    (h : DVASection1CourtQualifiesForVersion .originalAct116 f) :
    f.anyCourtContemplatedUnderReferencedMagistratesCourtsAct ∨
    f.familyCourtEstablishedInTermsOfAnActOfParliament :=
  h

theorem dva_s1_court_2008_text_requires_district_magistrates_court
    (f : DVASection1CourtFacts)
    (h : DVASection1CourtQualifiesForVersion .act31Of2008Schedule1Item1 f) :
    f.magistratesCourtForDistrictContemplatedUnderReferencedAct :=
  h

theorem dva_s1_court_2021_text_requires_district_magistrates_court
    (f : DVASection1CourtFacts)
    (h : DVASection1CourtQualifies f) :
    f.magistratesCourtForDistrictContemplatedUnderReferencedAct :=
  h

theorem dva_s1_court_2008_and_2021_substantive_class_matches
    (f : DVASection1CourtFacts) :
    DVASection1CourtQualifiesForVersion .act31Of2008Schedule1Item1 f =
    DVASection1CourtQualifiesForVersion .act14Of2021Section2 f :=
  rfl

example : DVASection1CourtQualifiesForVersion .originalAct116
    { courtIdentity := 1
      anyCourtContemplatedUnderReferencedMagistratesCourtsAct := True
      familyCourtEstablishedInTermsOfAnActOfParliament := False
      magistratesCourtForDistrictContemplatedUnderReferencedAct := False } := by
  simp [DVASection1CourtQualifiesForVersion]

example : DVASection1CourtQualifiesForVersion .originalAct116
    { courtIdentity := 2
      anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
      familyCourtEstablishedInTermsOfAnActOfParliament := True
      magistratesCourtForDistrictContemplatedUnderReferencedAct := False } := by
  simp [DVASection1CourtQualifiesForVersion]

example : ¬ DVASection1CourtQualifiesForVersion .act31Of2008Schedule1Item1
    { courtIdentity := 3
      anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
      familyCourtEstablishedInTermsOfAnActOfParliament := True
      magistratesCourtForDistrictContemplatedUnderReferencedAct := False } := by
  simp [DVASection1CourtQualifiesForVersion]

example : DVASection1CourtQualifiesForVersion .act31Of2008Schedule1Item1
    { courtIdentity := 4
      anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
      familyCourtEstablishedInTermsOfAnActOfParliament := False
      magistratesCourtForDistrictContemplatedUnderReferencedAct := True } := by
  simp [DVASection1CourtQualifiesForVersion]

example : DVASection1CourtQualifies
    { courtIdentity := 5
      anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
      familyCourtEstablishedInTermsOfAnActOfParliament := True
      magistratesCourtForDistrictContemplatedUnderReferencedAct := True } := by
  simp [DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

example : ¬ DVASection1CourtQualifies
    { courtIdentity := 6
      anyCourtContemplatedUnderReferencedMagistratesCourtsAct := True
      familyCourtEstablishedInTermsOfAnActOfParliament := True
      magistratesCourtForDistrictContemplatedUnderReferencedAct := False } := by
  simp [DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

end DomesticViolenceAct
