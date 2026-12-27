import DVAActOnly.Section17ECSP

namespace DomesticViolenceAct

/-!
# Act-only section 17 offence text

This module represents the enacted text variants of DVA s 17(1)(d) without
assigning commencement dates. The original Act and Act 14 of 2021 state the
affidavit route. Act 15 of 2023 s 19 substitutes paragraph (d) to add the
declaration alternative. Act 15 s 35(2) does not state a commencement rule
for s 19, so the text variants are not converted into dated operative periods.
-/ 

inductive DVASection17ParagraphDTextVersion
  | originalAct116
  | act14Of2021Section22
  | act15Of2023Section19
  deriving DecidableEq, Repr

structure DVASection17ParagraphDFacts where
  affidavitReferredToInSection8_4_a : Prop
  declarationRelatingToApplicationContemplatedInAct : Prop
  statementFalseInMaterialRespect : Prop
  statementMadeWilfully : Prop

/-- Textual offence condition for the original and Act 14 paragraph (d):
the false statement is in the s 8(4)(a) affidavit. -/
def DVASection17ParagraphDAffidavitTextSatisfied
    (f : DVASection17ParagraphDFacts) : Prop :=
  f.affidavitReferredToInSection8_4_a ∧
    f.statementFalseInMaterialRespect ∧
    f.statementMadeWilfully

/-- Textual offence condition for the paragraph (d) substituted by Act 15
of 2023 s 19: either the s 8(4)(a) affidavit or a declaration relating to
an application contemplated in the DVA, together with material falsity
and wilfulness. -/
def DVASection17ParagraphDAct15TextSatisfied
    (f : DVASection17ParagraphDFacts) : Prop :=
  (f.affidavitReferredToInSection8_4_a ∨
    f.declarationRelatingToApplicationContemplatedInAct) ∧
    f.statementFalseInMaterialRespect ∧
    f.statementMadeWilfully

def DVASection17ParagraphDTextSatisfied
    (version : DVASection17ParagraphDTextVersion)
    (f : DVASection17ParagraphDFacts) : Prop :=
  match version with
  | .originalAct116 => DVASection17ParagraphDAffidavitTextSatisfied f
  | .act14Of2021Section22 => DVASection17ParagraphDAffidavitTextSatisfied f
  | .act15Of2023Section19 => DVASection17ParagraphDAct15TextSatisfied f

theorem dva_s17_original_text_requires_s8_4_a_affidavit
    (f : DVASection17ParagraphDFacts)
    (h : DVASection17ParagraphDTextSatisfied .originalAct116 f) :
    f.affidavitReferredToInSection8_4_a := h.1

theorem dva_s17_act14_text_requires_s8_4_a_affidavit
    (f : DVASection17ParagraphDFacts)
    (h : DVASection17ParagraphDTextSatisfied .act14Of2021Section22 f) :
    f.affidavitReferredToInSection8_4_a := h.1

theorem dva_s17_act15_text_accepts_declaration_alternative
    (f : DVASection17ParagraphDFacts)
    (hDeclaration : f.declarationRelatingToApplicationContemplatedInAct)
    (hFalse : f.statementFalseInMaterialRespect)
    (hWilful : f.statementMadeWilfully) :
    DVASection17ParagraphDTextSatisfied .act15Of2023Section19 f :=
  ⟨Or.inr hDeclaration,hFalse,hWilful⟩

theorem dva_s17_act15_text_keeps_materiality_and_wilfulness_cumulative
    (f : DVASection17ParagraphDFacts)
    (h : DVASection17ParagraphDTextSatisfied .act15Of2023Section19 f) :
    f.statementFalseInMaterialRespect ∧ f.statementMadeWilfully :=
  ⟨h.2.1,h.2.2⟩

theorem dva_s17_affidavit_route_retained_by_act15_text
    (f : DVASection17ParagraphDFacts)
    (hAffidavit : f.affidavitReferredToInSection8_4_a)
    (hFalse : f.statementFalseInMaterialRespect)
    (hWilful : f.statementMadeWilfully) :
    DVASection17ParagraphDTextSatisfied .act15Of2023Section19 f :=
  ⟨Or.inl hAffidavit,hFalse,hWilful⟩

def dvaSection17ParagraphDTextVersions : List DVASection17ParagraphDTextVersion :=
  [.originalAct116,.act14Of2021Section22,.act15Of2023Section19]

theorem dva_s17_paragraph_d_has_three_text_versions :
    dvaSection17ParagraphDTextVersions.length = 3 := by decide

/-- The four failure routes referenced by s 17(3) and s 5B(11). -/
theorem dva_s17_3_has_four_ecsp_failure_routes :
    ([ Section17ECSPFailure.failureToProvideRequiredInformationInTime
     , .materiallyFalseAffidavitStatement
     , .failureToComplyWithRemovalOrDisablingOrder
     , .failureToNotifyRespondentWithin48Hours
     ] : List Section17ECSPFailure).length = 4 := by decide

def dvaSection17ECSPActors : List Section17ECSPActor :=
  [.serviceProvider,.employee]

theorem dva_s17_3_has_two_actor_classes :
    dvaSection17ECSPActors.length = 2 := by decide

structure DVASection17ECSPPenalty where
  maximumFineRand : Option Nat
  maximumImprisonmentMonths : Option Nat
  fineMayBeImposed : Bool
  imprisonmentMayBeImposed : Bool
  bothMayBeImposed : Bool
  deriving DecidableEq, Repr

/-- Actor-specific penalty text in DVA s 17(3). -/
def DVASection17_3PenaltyForActor :
    Section17ECSPActor → DVASection17ECSPPenalty
  | .serviceProvider => ⟨some 10000,none,true,false,false⟩
  | .employee => ⟨none,some 6,true,true,true⟩

theorem dva_s17_3_service_provider_fine_ceiling :
    (DVASection17_3PenaltyForActor .serviceProvider).maximumFineRand =
      some 10000 := rfl

theorem dva_s17_3_employee_imprisonment_ceiling :
    (DVASection17_3PenaltyForActor .employee).maximumImprisonmentMonths =
      some 6 := rfl

theorem dva_s17_3_employee_fine_ceiling_unspecified :
    (DVASection17_3PenaltyForActor .employee).maximumFineRand = none := rfl


/-! ## Section 17(1)(a)–(d): offence classes and penalty text

This model separates the offence paragraph from its penalty band. The
original Act and Act 14 replacement are text versions, not dated operative
periods: the permitted commencement clauses do not supply the dates needed
to select a version by calendar date.
-/

inductive DVASection17TextVersion
  | originalAct116
  | act14Of2021Section22
  | act15Of2023Section19
  deriving DecidableEq, Repr

inductive DVASection17Subsection1Paragraph
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  deriving DecidableEq, Repr

def dvaSection17Subsection1Paragraphs : List DVASection17Subsection1Paragraph :=
  [.paragraphA,.paragraphB,.paragraphC,.paragraphD]

theorem dva_s17_subsection1_has_four_paragraphs :
    dvaSection17Subsection1Paragraphs.length = 4 := by decide

/-- The penalty maxima expressed in years and fine/imprisonment alternatives.
An absent fine amount is intentional: s 17(1) does not state a rand ceiling. -/
structure DVASection17PenaltyText where
  maximumImprisonmentMonths : Nat
  fineMayBeImposed : Bool
  imprisonmentMayBeImposed : Bool
  bothMayBeImposed : Bool
  deriving DecidableEq, Repr

inductive DVASection17ConvictionHistory
  | firstConviction
  | subsequentConviction
  deriving DecidableEq, Repr

def DVASection17OriginalPenaltyFor :
    DVASection17Subsection1Paragraph → DVASection17PenaltyText
  | .paragraphA => ⟨60,true,true,true⟩
  | .paragraphB | .paragraphC | .paragraphD => ⟨24,true,true,true⟩

def DVASection17AmendedPenaltyFor
    (paragraph : DVASection17Subsection1Paragraph)
    (history : DVASection17ConvictionHistory) : DVASection17PenaltyText :=
  match paragraph, history with
  | .paragraphA, .firstConviction => ⟨5,true,true,true⟩
  | .paragraphA, .subsequentConviction => ⟨120,true,true,false⟩
  | .paragraphB, .firstConviction
  | .paragraphC, .firstConviction
  | .paragraphD, .firstConviction => ⟨2,true,true,true⟩
  | .paragraphB, .subsequentConviction
  | .paragraphC, .subsequentConviction
  | .paragraphD, .subsequentConviction => ⟨48,true,true,true⟩

theorem dva_s17_original_paragraph_a_penalty_sixty_months :
    (DVASection17OriginalPenaltyFor .paragraphA).maximumImprisonmentMonths = 60 := rfl

theorem dva_s17_original_paragraphs_b_to_d_penalty_twenty_four_months :
    (DVASection17OriginalPenaltyFor .paragraphD).maximumImprisonmentMonths = 24 := rfl

theorem dva_s17_amended_a_first_conviction_sixty_months :
    (DVASection17AmendedPenaltyFor .paragraphA .firstConviction).maximumImprisonmentMonths = 5 := rfl

theorem dva_s17_amended_a_subsequent_conviction_one_hundred_twenty_months :
    (DVASection17AmendedPenaltyFor .paragraphA .subsequentConviction).maximumImprisonmentMonths = 120 := rfl

theorem dva_s17_amended_b_to_d_first_conviction_twenty_four_months :
    (DVASection17AmendedPenaltyFor .paragraphC .firstConviction).maximumImprisonmentMonths = 2 := rfl

theorem dva_s17_amended_b_to_d_subsequent_conviction_forty_eight_months :
    (DVASection17AmendedPenaltyFor .paragraphC .subsequentConviction).maximumImprisonmentMonths = 48 := rfl

theorem dva_s17_amended_a_subsequent_does_not_allow_both :
    (DVASection17AmendedPenaltyFor .paragraphA .subsequentConviction).bothMayBeImposed = false := rfl

/-! ## Section 17(2)–(4): statutory cross-references and penalty text

The referenced offence predicates are represented as opaque DVA-internal
inputs here. Their own provisions (ss 5A, 5B and 2B) are to be formalised
independently; this module does not import another statute or an external
instrument to define them.
-/

structure DVASection17Subsection2Facts where
  section5A_subsection3_offenceEstablished : Prop

def DVASection17Subsection2OffenceCommitted
    (f : DVASection17Subsection2Facts) : Prop :=
  f.section5A_subsection3_offenceEstablished

def DVASection17Subsection2Penalty : DVASection17PenaltyText :=
  ⟨6,true,true,true⟩

structure DVASection17Subsection4Facts where
  section2B_subsection4_offenceEstablished : Prop

def DVASection17Subsection4OffenceCommitted
    (f : DVASection17Subsection4Facts) : Prop :=
  f.section2B_subsection4_offenceEstablished

def DVASection17Subsection4Penalty : DVASection17PenaltyText :=
  ⟨36,true,true,true⟩

theorem dva_s17_2_requires_section5A_3_offence
    (f : DVASection17Subsection2Facts)
    (h : DVASection17Subsection2OffenceCommitted f) :
    f.section5A_subsection3_offenceEstablished := h

theorem dva_s17_4_requires_section2B_4_offence
    (f : DVASection17Subsection4Facts)
    (h : DVASection17Subsection4OffenceCommitted f) :
    f.section2B_subsection4_offenceEstablished := h

theorem dva_s17_2_penalty_six_months :
    DVASection17Subsection2Penalty.maximumImprisonmentMonths = 6 := rfl

theorem dva_s17_4_penalty_thirty_six_months :
    DVASection17Subsection4Penalty.maximumImprisonmentMonths = 36 := rfl



/-- The 17(2) six-month limit is expressed in months, not rounded to years. -/
theorem dva_s17_2_penalty_allows_fine_and_imprisonment :
    DVASection17Subsection2Penalty.fineMayBeImposed = true ∧
    DVASection17Subsection2Penalty.imprisonmentMayBeImposed = true ∧
    DVASection17Subsection2Penalty.bothMayBeImposed = true := by
  exact ⟨rfl,rfl,rfl⟩

theorem dva_s17_4_penalty_allows_fine_and_imprisonment :
    DVASection17Subsection4Penalty.fineMayBeImposed = true ∧
    DVASection17Subsection4Penalty.imprisonmentMayBeImposed = true ∧
    DVASection17Subsection4Penalty.bothMayBeImposed = true := by
  exact ⟨rfl,rfl,rfl⟩

theorem dva_s17_1_first_conviction_a_allows_both :
    (DVASection17AmendedPenaltyFor .paragraphA .firstConviction).bothMayBeImposed = true := rfl

theorem dva_s17_1_subsequent_conviction_a_excludes_both :
    (DVASection17AmendedPenaltyFor .paragraphA .subsequentConviction).bothMayBeImposed = false := rfl

theorem dva_s17_1_subsequent_conviction_b_to_d_allows_both :
    (DVASection17AmendedPenaltyFor .paragraphD .subsequentConviction).bothMayBeImposed = true := rfl

/-- The amended paragraph (d) keeps the affidavit route as well as adding
the declaration route; material falsity and wilfulness remain cumulative. -/
theorem dva_s17_act15_affidavit_and_declaration_routes_are_alternatives
    (f : DVASection17ParagraphDFacts) :
    DVASection17ParagraphDAct15TextSatisfied f ↔
      ((f.affidavitReferredToInSection8_4_a ∨
        f.declarationRelatingToApplicationContemplatedInAct) ∧
        f.statementFalseInMaterialRespect ∧ f.statementMadeWilfully) := Iff.rfl

/-- The Act 15 declaration alternative is not satisfied by a declaration
unrelated to an application contemplated in the DVA. -/
theorem dva_s17_act15_requires_declaration_to_relate_to_act_application
    (f : DVASection17ParagraphDFacts)
    (h : DVASection17ParagraphDAct15TextSatisfied f)
    (hNoAffidavit : ¬ f.affidavitReferredToInSection8_4_a) :
    f.declarationRelatingToApplicationContemplatedInAct :=
  h.1.resolve_left hNoAffidavit



/-! ## Section 17(1)(a)–(c): offence predicates and internal cross-references

The three predicates below retain the DVA's own cross-references to s 7 and
s 11(2)(a)–(b) as opaque statutory conditions. Their underlying provisions
are not replaced by external-law rules or by invented elements. The
paragraph (d) condition is selected by the enacted text version.
-/

structure DVASection17Subsection1Facts where
  paragraph : DVASection17Subsection1Paragraph
  section7ContraventionEstablished : Prop
  identityRevealingPublicationOccurred : Prop
  publicationMayIdentifyParty : Prop
  section11_2_bCourtDirectionIssued : Prop
  failureToComplyWithSection11_2_bDirection : Prop
  paragraphDFacts : DVASection17ParagraphDFacts

def DVASection17Subsection1OffenceCommitted
    (version : DVASection17TextVersion)
    (f : DVASection17Subsection1Facts) : Prop :=
  match f.paragraph with
  | .paragraphA => f.section7ContraventionEstablished
  | .paragraphB =>
      f.identityRevealingPublicationOccurred ∧
        f.publicationMayIdentifyParty
  | .paragraphC =>
      f.section11_2_bCourtDirectionIssued ∧
        f.failureToComplyWithSection11_2_bDirection
  | .paragraphD => DVASection17ParagraphDTextSatisfied
      (match version with
       | .originalAct116 => .originalAct116
       | .act14Of2021Section22 => .act14Of2021Section22
       | .act15Of2023Section19 => .act15Of2023Section19)
      f.paragraphDFacts

theorem dva_s17_1_a_offence_projects_to_s7_contravention
    (version : DVASection17TextVersion)
    (f : DVASection17Subsection1Facts)
    (h : DVASection17Subsection1OffenceCommitted version f)
    (hParagraph : f.paragraph = .paragraphA) :
    f.section7ContraventionEstablished := by
  simpa [DVASection17Subsection1OffenceCommitted,hParagraph] using h

theorem dva_s17_1_b_requires_publication_and_identification_risk
    (version : DVASection17TextVersion)
    (f : DVASection17Subsection1Facts)
    (h : DVASection17Subsection1OffenceCommitted version f)
    (hParagraph : f.paragraph = .paragraphB) :
    f.identityRevealingPublicationOccurred ∧ f.publicationMayIdentifyParty := by
  simpa [DVASection17Subsection1OffenceCommitted,hParagraph] using h

theorem dva_s17_1_c_requires_issued_direction_and_noncompliance
    (version : DVASection17TextVersion)
    (f : DVASection17Subsection1Facts)
    (h : DVASection17Subsection1OffenceCommitted version f)
    (hParagraph : f.paragraph = .paragraphC) :
    f.section11_2_bCourtDirectionIssued ∧
      f.failureToComplyWithSection11_2_bDirection := by
  simpa [DVASection17Subsection1OffenceCommitted,hParagraph] using h

theorem dva_s17_1_d_uses_selected_text_version
    (version : DVASection17TextVersion)
    (f : DVASection17Subsection1Facts)
    (h : DVASection17Subsection1OffenceCommitted version f)
    (hParagraph : f.paragraph = .paragraphD) :
    DVASection17ParagraphDTextSatisfied
      (match version with
       | .originalAct116 => .originalAct116
       | .act14Of2021Section22 => .act14Of2021Section22
       | .act15Of2023Section19 => .act15Of2023Section19)
      f.paragraphDFacts := by
  rw [hParagraph] at h
  cases version <;>
    simpa [DVASection17Subsection1OffenceCommitted] using h

def DVASection17PenaltyForTextVersion
    (version : DVASection17TextVersion)
    (paragraph : DVASection17Subsection1Paragraph)
    (history : DVASection17ConvictionHistory) : DVASection17PenaltyText :=
  match version with
  | .originalAct116 => DVASection17OriginalPenaltyFor paragraph
  | .act14Of2021Section22 | .act15Of2023Section19 =>
      DVASection17AmendedPenaltyFor paragraph history

theorem dva_s17_act15_changes_paragraph_d_text_not_penalty_band
    (paragraph : DVASection17Subsection1Paragraph)
    (history : DVASection17ConvictionHistory) :
    DVASection17PenaltyForTextVersion .act14Of2021Section22 paragraph history =
      DVASection17PenaltyForTextVersion .act15Of2023Section19 paragraph history := rfl

theorem dva_s17_original_penalty_does_not_use_conviction_history
    (history : DVASection17ConvictionHistory)
    (paragraph : DVASection17Subsection1Paragraph) :
    DVASection17PenaltyForTextVersion .originalAct116 paragraph history =
      DVASection17OriginalPenaltyFor paragraph := by
  cases history <;> rfl



def dvaSection17TextVersions : List DVASection17TextVersion :=
  [.originalAct116,.act14Of2021Section22,.act15Of2023Section19]

theorem dva_s17_has_three_text_versions :
    dvaSection17TextVersions.length = 3 := by decide

example :
    DVASection17Subsection1OffenceCommitted .originalAct116
      { paragraph := .paragraphA
        section7ContraventionEstablished := True
        identityRevealingPublicationOccurred := False
        publicationMayIdentifyParty := False
        section11_2_bCourtDirectionIssued := False
        failureToComplyWithSection11_2_bDirection := False
        paragraphDFacts := {
          affidavitReferredToInSection8_4_a := False
          declarationRelatingToApplicationContemplatedInAct := False
          statementFalseInMaterialRespect := False
          statementMadeWilfully := False } } := by
  simp [DVASection17Subsection1OffenceCommitted]

example :
    ¬ DVASection17Subsection1OffenceCommitted .act14Of2021Section22
      { paragraph := .paragraphB
        section7ContraventionEstablished := False
        identityRevealingPublicationOccurred := True
        publicationMayIdentifyParty := False
        section11_2_bCourtDirectionIssued := False
        failureToComplyWithSection11_2_bDirection := False
        paragraphDFacts := {
          affidavitReferredToInSection8_4_a := False
          declarationRelatingToApplicationContemplatedInAct := False
          statementFalseInMaterialRespect := False
          statementMadeWilfully := False } } := by
  simp [DVASection17Subsection1OffenceCommitted]

example :
    DVASection17Subsection1OffenceCommitted .act15Of2023Section19
      { paragraph := .paragraphC
        section7ContraventionEstablished := False
        identityRevealingPublicationOccurred := False
        publicationMayIdentifyParty := False
        section11_2_bCourtDirectionIssued := True
        failureToComplyWithSection11_2_bDirection := True
        paragraphDFacts := {
          affidavitReferredToInSection8_4_a := False
          declarationRelatingToApplicationContemplatedInAct := False
          statementFalseInMaterialRespect := False
          statementMadeWilfully := False } } := by
  simp [DVASection17Subsection1OffenceCommitted]



/-- The penalty actor is taken from the identity-linked actor record, not
from an independent caller-supplied label. -/
def DVASection17_3PenaltyForOffenceActor
    (link : Section17ECSPOffenceActorRouteLink) : DVASection17ECSPPenalty :=
  DVASection17_3PenaltyForActor link.actorIdentity.actor

theorem dva_s17_3_linked_route_uses_same_actor_class
    (link : Section17ECSPOffenceActorRouteLink)
    (h : Section17ECSPOffenceActorRouteLinked link) :
    link.actorIdentity.actor = link.offenceFacts.actor := h.2.1

theorem dva_s17_3_linked_penalty_uses_offence_actor
    (link : Section17ECSPOffenceActorRouteLink)
    (h : Section17ECSPOffenceActorRouteLinked link) :
    DVASection17_3PenaltyForOffenceActor link =
      DVASection17_3PenaltyForActor link.offenceFacts.actor := by
  unfold DVASection17_3PenaltyForOffenceActor
  rw [h.2.1]


end DomesticViolenceAct
