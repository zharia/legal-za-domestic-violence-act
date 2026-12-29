import DVAActOnly.Section3ArrestAssistance
import DVAActOnly.Section18BDirectives

namespace DomesticViolenceAct

/-!
# DVA s 3(3) / s 18B(2)(d) scene-assistance composition

The DVA-only model joins the further assistance required by s 3(3) to the
minimum scene-assistance topic required in s 18B(2)(d). It preserves the same
incident and complainant and permits the assistance actor to be the same
peace officer or assisting SAPS member already represented by s 3(3). No
directive text or external operational procedure is imported.
-/

structure DVASection3Section18BAssistanceLinkFacts where
  section3AssistanceFacts : DVASection3AssistanceFacts
  section18BDirectiveFacts : DVASection18BDirectiveContentFacts
  furtherAssistanceIncidentIdentity : Nat
  furtherAssistanceComplainantIdentity : Nat
  furtherAssistanceActorIdentity : Nat

def DVASection3Section18BAssistanceLinked
    (f : DVASection3Section18BAssistanceLinkFacts) : Prop :=
  DVASection3AssistanceCompliant f.section3AssistanceFacts ∧
  DVASection18BSubsection2Compliant f.section18BDirectiveFacts ∧
  f.furtherAssistanceIncidentIdentity =
    f.section3AssistanceFacts.arrestFacts.incidentIdentity ∧
  f.furtherAssistanceComplainantIdentity =
    f.section3AssistanceFacts.arrestFacts.complainantIdentity ∧
  (f.furtherAssistanceActorIdentity =
      f.section3AssistanceFacts.arrestFacts.peaceOfficerFacts.personIdentity ∨
    f.furtherAssistanceActorIdentity =
      f.section3AssistanceFacts.assistingMemberOfSAPSFact.personIdentity) ∧
  f.section3AssistanceFacts.furtherSection18BAssistanceProvided

theorem dva_s3_3_further_assistance_requires_s18b_scene_topic
    (f : DVASection3Section18BAssistanceLinkFacts)
    (h : DVASection3Section18BAssistanceLinked f) :
    f.section18BDirectiveFacts.requiredTopicProvided
      .sceneAssistanceBySAPSOrPeaceOfficerToComplainantAndAffectedChildren :=
  h.2.1 .sceneAssistanceBySAPSOrPeaceOfficerToComplainantAndAffectedChildren

theorem dva_s3_3_further_assistance_binds_same_incident_and_complainant
    (f : DVASection3Section18BAssistanceLinkFacts)
    (h : DVASection3Section18BAssistanceLinked f) :
    f.furtherAssistanceIncidentIdentity =
        f.section3AssistanceFacts.arrestFacts.incidentIdentity ∧
      f.furtherAssistanceComplainantIdentity =
        f.section3AssistanceFacts.arrestFacts.complainantIdentity :=
  ⟨h.2.2.1, h.2.2.2.1⟩

theorem dva_s3_3_further_assistance_actor_is_same_peace_officer_or_saps_member
    (f : DVASection3Section18BAssistanceLinkFacts)
    (h : DVASection3Section18BAssistanceLinked f) :
    f.furtherAssistanceActorIdentity =
        f.section3AssistanceFacts.arrestFacts.peaceOfficerFacts.personIdentity ∨
      f.furtherAssistanceActorIdentity =
        f.section3AssistanceFacts.assistingMemberOfSAPSFact.personIdentity :=
  h.2.2.2.2.1

theorem dva_s3_3_rejects_further_assistance_for_different_incident
    (f : DVASection3Section18BAssistanceLinkFacts)
    (hMismatch :
      f.furtherAssistanceIncidentIdentity ≠
        f.section3AssistanceFacts.arrestFacts.incidentIdentity) :
    ¬ DVASection3Section18BAssistanceLinked f := by
  intro h
  exact hMismatch h.2.2.1

theorem dva_s3_3_rejects_further_assistance_for_different_complainant
    (f : DVASection3Section18BAssistanceLinkFacts)
    (hMismatch :
      f.furtherAssistanceComplainantIdentity ≠
        f.section3AssistanceFacts.arrestFacts.complainantIdentity) :
    ¬ DVASection3Section18BAssistanceLinked f := by
  intro h
  exact hMismatch h.2.2.2.1

end DomesticViolenceAct
