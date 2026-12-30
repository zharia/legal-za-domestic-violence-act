import DVAActOnly.Court
import DVAActOnly.Relationships
import DVAActOnly.Section7SharedResidenceHousingPayments

namespace DomesticViolenceAct

/-!
# DVA section 7(5)(a)–(b): address/contact-detail omission and directions

Paragraph (a) imposes default omission of the specified addresses and
contact details of the complainant or related person to whom the order
relates, subject to the nature-of-the-order-terms necessity exception.
Paragraph (b) separately permits the court to issue directions against
disclosure in any manner which may endanger safety, health or wellbeing.

Paragraph (c)'s additional child-address prohibition is formalised in
Section7ChildSafeguards.lean and is not weakened or merged here.
-/

inductive DVASection7_5ProtectedPersonRole
  | complainant
  | relatedPerson
  deriving DecidableEq, Repr

inductive DVASection7_5ProtectedDetailKind
  | physicalAddress
  | homeAddress
  | studyAddress
  | workAddress
  | contactDetails
  deriving DecidableEq, Repr

def dvaSection7_5ProtectedDetailKinds : List DVASection7_5ProtectedDetailKind :=
  [.physicalAddress,.homeAddress,.studyAddress,.workAddress,.contactDetails]

theorem dva_s7_5_a_names_five_protected_detail_classes :
    dvaSection7_5ProtectedDetailKinds.length = 5 := by decide

inductive DVASection7_5EndangermentType
  | safety
  | health
  | wellbeing
  deriving DecidableEq, Repr

structure DVASection7_5ProtectedPersonFacts where
  protectionOrderIdentity : Nat
  protectionOrderSource : DVASection7ProtectionOrderSource
  complainantIdentity : Nat
  protectedPersonIdentity : Nat
  role : DVASection7_5ProtectedPersonRole
  relatedPersonEvidence : Option DVASection1RelatedPersonEvidence

def DVASection7_5ProtectedPersonQualifies
    (f : DVASection7_5ProtectedPersonFacts) : Prop :=
  match f.role with
  | .complainant =>
      f.protectedPersonIdentity = f.complainantIdentity
  | .relatedPerson =>
      ∃ relatedFacts,
        f.relatedPersonEvidence = some relatedFacts ∧
        relatedFacts.complainantIdentity = f.complainantIdentity ∧
        relatedFacts.relatedPersonIdentity = f.protectedPersonIdentity ∧
        DVASection1RelatedPersonEstablished relatedFacts

/-- Section 7(5)(a): any included protected detail must be necessitated by
the nature of the protection-order terms. An empty inclusion list preserves
the statutory default omission. -/
structure DVASection7_5AddressOmissionFacts where
  protectedPerson : DVASection7_5ProtectedPersonFacts
  detailsIncluded : List DVASection7_5ProtectedDetailKind
  detailsNecessitatedByOrderTerms : List DVASection7_5ProtectedDetailKind

def DVASection7_5AddressOmissionCompliant
    (f : DVASection7_5AddressOmissionFacts) : Prop :=
  DVASection7_5ProtectedPersonQualifies f.protectedPerson ∧
  ∀ detail, detail ∈ f.detailsIncluded →
    detail ∈ f.detailsNecessitatedByOrderTerms

/-- Section 7(5)(b): directions are discretionary. When issued, the
direction must concern the same protection order and protected person,
come from a DVA-defined court, identify at least one protected detail and
at least one statutory endangerment interest, and prevent disclosure in
the endangering manner. -/
structure DVASection7_5SafetyDirectionFacts where
  protectionOrderIdentity : Nat
  complainantIdentity : Nat
  protectedPersonIdentity : Nat
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  directionIssued : Prop
  detailKindsProtected : List DVASection7_5ProtectedDetailKind
  endangermentTypes : List DVASection7_5EndangermentType
  directionPreventsDisclosureInEndangeringManner : Prop

def DVASection7_5SafetyDirectionCompliant
    (f : DVASection7_5SafetyDirectionFacts)
    (protectedPerson : DVASection7_5ProtectedPersonFacts) : Prop :=
  f.directionIssued →
    (f.protectionOrderIdentity = protectedPerson.protectionOrderIdentity ∧
      f.complainantIdentity = protectedPerson.complainantIdentity ∧
      f.protectedPersonIdentity = protectedPerson.protectedPersonIdentity ∧
      f.courtFacts.courtIdentity = f.courtIdentity ∧
      DVASection1CourtQualifies f.courtFacts ∧
      f.detailKindsProtected ≠ [] ∧
      f.endangermentTypes ≠ [] ∧
      f.directionPreventsDisclosureInEndangeringManner)

structure DVASection7_5AddressProtectionFacts where
  omissionFacts : DVASection7_5AddressOmissionFacts
  safetyDirectionFacts : DVASection7_5SafetyDirectionFacts

def DVASection7_5AddressProtectionCompliant
    (f : DVASection7_5AddressProtectionFacts) : Prop :=
  DVASection7_5AddressOmissionCompliant f.omissionFacts ∧
  DVASection7_5SafetyDirectionCompliant
    f.safetyDirectionFacts f.omissionFacts.protectedPerson

theorem dva_s7_5_a_each_included_detail_requires_order_term_necessity
    (f : DVASection7_5AddressOmissionFacts)
    (h : DVASection7_5AddressOmissionCompliant f)
    (detail : DVASection7_5ProtectedDetailKind)
    (hIncluded : detail ∈ f.detailsIncluded) :
    detail ∈ f.detailsNecessitatedByOrderTerms :=
  h.2 detail hIncluded

theorem dva_s7_5_b_direction_requires_same_protected_person_and_DVA_court
    (f : DVASection7_5SafetyDirectionFacts)
    (protectedPerson : DVASection7_5ProtectedPersonFacts)
    (h : DVASection7_5SafetyDirectionCompliant f protectedPerson)
    (hIssued : f.directionIssued) :
    f.protectionOrderIdentity = protectedPerson.protectionOrderIdentity ∧
      f.complainantIdentity = protectedPerson.complainantIdentity ∧
      f.protectedPersonIdentity = protectedPerson.protectedPersonIdentity ∧
      DVASection1CourtQualifies f.courtFacts := by
  rcases h hIssued with
    ⟨hOrder,hComplainant,hProtectedPerson,_,hCourt,_,_,_⟩
  exact ⟨hOrder,hComplainant,hProtectedPerson,hCourt⟩

private def s7_5Complainant : DVASection7_5ProtectedPersonFacts :=
  { protectionOrderIdentity := 10
    protectionOrderSource := .section6
    complainantIdentity := 1
    protectedPersonIdentity := 1
    role := .complainant
    relatedPersonEvidence := none }

private def s7_5RelatedPersonEvidence : DVASection1RelatedPersonEvidence :=
  { complainantIdentity := 1
    relatedPersonIdentity := 2
    familyMemberOfComplainant := True
    memberOfComplainantHousehold := False
    closeRelationshipAssessment := none }

private def s7_5RelatedPerson : DVASection7_5ProtectedPersonFacts :=
  { protectionOrderIdentity := 11
    protectionOrderSource := .section5
    complainantIdentity := 1
    protectedPersonIdentity := 2
    role := .relatedPerson
    relatedPersonEvidence := some s7_5RelatedPersonEvidence }

private def s7_5CourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 3
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s7_5Direction : DVASection7_5SafetyDirectionFacts :=
  { protectionOrderIdentity := 10
    complainantIdentity := 1
    protectedPersonIdentity := 1
    courtIdentity := 3
    courtFacts := s7_5CourtFacts
    directionIssued := True
    detailKindsProtected := [.physicalAddress,.homeAddress,.contactDetails]
    endangermentTypes := [.safety,.health]
    directionPreventsDisclosureInEndangeringManner := True }



example : ¬ DVASection7_5AddressOmissionCompliant
    { protectedPerson := s7_5Complainant
      detailsIncluded := [.physicalAddress]
      detailsNecessitatedByOrderTerms := [.workAddress] } := by
  simp [DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,s7_5Complainant]

example : DVASection7_5AddressProtectionCompliant
    { omissionFacts :=
        { protectedPerson := s7_5Complainant
          detailsIncluded := []
          detailsNecessitatedByOrderTerms := [] }
      safetyDirectionFacts :=
        { s7_5Direction with directionIssued := False } } := by
  simp [DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    s7_5Complainant,s7_5Direction]

example : DVASection7_5AddressProtectionCompliant
    { omissionFacts :=
        { protectedPerson := s7_5Complainant
          detailsIncluded := [.workAddress,.contactDetails]
          detailsNecessitatedByOrderTerms := [.workAddress,.contactDetails] }
      safetyDirectionFacts := s7_5Direction } := by
  simp [DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_5Complainant,s7_5Direction,s7_5CourtFacts]

example : DVASection7_5AddressProtectionCompliant
    { omissionFacts :=
        { protectedPerson := s7_5RelatedPerson
          detailsIncluded := []
          natureOfOrderTermsNecessitatesInclusion := False }
      safetyDirectionFacts :=
        { protectionOrderIdentity := 11
          complainantIdentity := 1
          protectedPersonIdentity := 2
          courtIdentity := 3
          courtFacts := s7_5CourtFacts
          directionIssued := True
          detailKindsProtected := [.homeAddress,.workAddress]
          endangermentTypes := [.wellbeing]
          directionPreventsDisclosureInEndangeringManner := True } } := by
  simp [DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    DVASection1RelatedPersonEstablished,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_5RelatedPerson,s7_5RelatedPersonEvidence,s7_5CourtFacts]

example : ¬ DVASection7_5AddressProtectionCompliant
    { omissionFacts :=
        { protectedPerson := s7_5Complainant
          detailsIncluded := [.physicalAddress]
          detailsNecessitatedByOrderTerms := [] }
      safetyDirectionFacts :=
        { s7_5Direction with directionIssued := False } } := by
  simp [DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    s7_5Complainant,s7_5Direction]

example : ¬ DVASection7_5AddressProtectionCompliant
    { omissionFacts :=
        { protectedPerson :=
            { s7_5RelatedPerson with protectedPersonIdentity := 99 }
          detailsIncluded := []
          natureOfOrderTermsNecessitatesInclusion := False }
      safetyDirectionFacts :=
        { s7_5Direction with directionIssued := False } } := by
  simp [DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    DVASection1RelatedPersonEstablished,
    s7_5RelatedPerson,s7_5RelatedPersonEvidence,s7_5Direction]

example : ¬ DVASection7_5AddressProtectionCompliant
    { omissionFacts :=
        { protectedPerson := s7_5Complainant
          detailsIncluded := []
          natureOfOrderTermsNecessitatesInclusion := False }
      safetyDirectionFacts :=
        { s7_5Direction with
          directionIssued := True
          endangermentTypes := [] } } := by
  simp [DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_5Complainant,s7_5Direction,s7_5CourtFacts]


example : ¬ DVASection7_5AddressProtectionCompliant
    { omissionFacts :=
        { protectedPerson := s7_5Complainant
          detailsIncluded := []
          natureOfOrderTermsNecessitatesInclusion := False }
      safetyDirectionFacts :=
        { s7_5Direction with protectionOrderIdentity := 99 } } := by
  simp [DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_5Complainant,s7_5Direction,s7_5CourtFacts]

example : ¬ DVASection7_5AddressProtectionCompliant
    { omissionFacts :=
        { protectedPerson := s7_5Complainant
          detailsIncluded := []
          natureOfOrderTermsNecessitatesInclusion := False }
      safetyDirectionFacts :=
        { s7_5Direction with protectedPersonIdentity := 99 } } := by
  simp [DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_5Complainant,s7_5Direction,s7_5CourtFacts]

end DomesticViolenceAct
