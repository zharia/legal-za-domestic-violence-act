import DomesticViolence.FormSchemas

namespace DomesticViolenceAct

/-!
# Prescribed form inventory — Domestic Violence Regulations 2022

This is an instrument-level inventory, not a claim that each form has a
complete field-level semantic schema. Form 6A is a distinct office-use form
introduced by R.5966 and must not be merged into Form 6 or served on the
respondent.
-/

inductive PrescribedFormSource
  | regulationsR3289Annexure
  | amendmentR5966Replacement
  deriving DecidableEq, Repr

structure PrescribedFormRegisterEntry where
  number : Nat
  title : String
  source : PrescribedFormSource
  deriving Repr

def prescribedForms1To42 : List PrescribedFormRegisterEntry :=
  [ ⟨1,"Notice to be handed and explained to complainant by police official in case of domestic violence",.regulationsR3289Annexure⟩
  , ⟨2,"Report and risk assessment by functionary",.regulationsR3289Annexure⟩
  , ⟨3,"Affidavit by adult to report knowledge, belief or suspicion of acts of domestic violence",.regulationsR3289Annexure⟩
  , ⟨4,"List of accessible shelters and public health establishments",.regulationsR3289Annexure⟩
  , ⟨5,"Notice to be handed and explained to complainant by peace officer in case of domestic violence",.regulationsR3289Annexure⟩
  , ⟨6,"Application for protection order",.amendmentR5966Replacement⟩
  , ⟨7,"Consent for another person to apply for protection order on behalf of victim",.regulationsR3289Annexure⟩
  , ⟨8,"Information notice to complainant who is not represented by legal practitioner",.regulationsR3289Annexure⟩
  , ⟨9,"Application for domestic violence safety monitoring notice",.regulationsR3289Annexure⟩
  , ⟨10,"Court order for domestic violence safety monitoring",.regulationsR3289Annexure⟩
  , ⟨11,"Report by member of South African Police Service to court",.regulationsR3289Annexure⟩
  , ⟨12,"Interim protection order",.regulationsR3289Annexure⟩
  , ⟨13,"Notice to respondent to show cause (submit reasons) why protection order should not be issued",.regulationsR3289Annexure⟩
  , ⟨14,"Subpoena for witness",.regulationsR3289Annexure⟩
  , ⟨15,"Subpoena for book, document, or objects",.regulationsR3289Annexure⟩
  , ⟨16,"Direction issued to electronic communications service provider to furnish information to court",.regulationsR3289Annexure⟩
  , ⟨17,"Court order regarding payment of costs of electronic communications service provider",.regulationsR3289Annexure⟩
  , ⟨18,"Affidavit by electronic communications service provider furnishing information to court",.regulationsR3289Annexure⟩
  , ⟨19,"Application by electronic communications service provider for extension of period within which information must be provided to court or cancellation of direction",.regulationsR3289Annexure⟩
  , ⟨20,"Request for additional evidence by court regarding extension of time period",.regulationsR3289Annexure⟩
  , ⟨21,"Affidavit by electronic communications service provider furnishing additional evidence to court regarding extension of time",.regulationsR3289Annexure⟩
  , ⟨22,"Information to electronic communications service provider of outcome of application",.regulationsR3289Annexure⟩
  , ⟨23,"Court order to electronic communications service provider to remove or disable access to electronic communication",.regulationsR3289Annexure⟩
  , ⟨24,"Application by electronic communications service provider to set aside or amend court order",.regulationsR3289Annexure⟩
  , ⟨25,"Request for additional evidence from electronic communications service provider regarding application to set aside or amend court order",.regulationsR3289Annexure⟩
  , ⟨26,"Affidavit by electronic communications service provider furnishing additional evidence to court regarding application to set aside or amend court order",.regulationsR3289Annexure⟩
  , ⟨27,"Court order setting aside or amending court order",.regulationsR3289Annexure⟩
  , ⟨28,"Court order for refund of costs paid to electronic communications service provider by State",.regulationsR3289Annexure⟩
  , ⟨29,"Final protection order where interim protection order was issued",.regulationsR3289Annexure⟩
  , ⟨30,"Final protection order where interim protection order was not issued",.regulationsR3289Annexure⟩
  , ⟨31,"Court order for the extension or discharge of interim protection order",.regulationsR3289Annexure⟩
  , ⟨32,"Notification of next date of hearing",.regulationsR3289Annexure⟩
  , ⟨33,"Warrant of arrest",.regulationsR3289Annexure⟩
  , ⟨34,"Affidavit for purposes of second or further warrant of arrest",.regulationsR3289Annexure⟩
  , ⟨35,"Affidavit regarding contravention of protection order",.regulationsR3289Annexure⟩
  , ⟨36,"Notice to appear before Court",.regulationsR3289Annexure⟩
  , ⟨37,"Information to station commander and National Commissioner of South African Police Service of final protection order",.regulationsR3289Annexure⟩
  , ⟨38,"Application for variation or setting aside of protection order",.regulationsR3289Annexure⟩
  , ⟨39,"Notice of variation or setting aside of protection order",.regulationsR3289Annexure⟩
  , ⟨40,"Return of service",.regulationsR3289Annexure⟩
  , ⟨41,"Request for authorisation of alternative manner of service",.regulationsR3289Annexure⟩
  , ⟨42,"Court order authorising alternative manner of service",.regulationsR3289Annexure⟩
  ]

structure PrescribedForm6AEntry where
  title : String
  source : PrescribedFormSource
  officeUseOnly : Bool
  mustNotBeServedOnRespondent : Bool
  deriving Repr

def prescribedForm6A : PrescribedForm6AEntry :=
  ⟨"Personal information for office use and not for service on respondent",
    .amendmentR5966Replacement,true,true⟩

theorem prescribed_form_inventory_has_42_numbered_forms :
    prescribedForms1To42.length = 42 := by decide

theorem prescribed_form_numbers_are_contiguous :
    prescribedForms1To42.map PrescribedFormRegisterEntry.number =
      (List.range 42).map (fun n => n + 1) := by decide

theorem form6_uses_2025_replacement :
    ∃ form ∈ prescribedForms1To42,
      form.number = 6 ∧ form.source = .amendmentR5966Replacement := by decide

theorem form6a_is_distinct_office_use_and_not_served :
    prescribedForm6A.officeUseOnly = true ∧
    prescribedForm6A.mustNotBeServedOnRespondent = true := by decide


theorem prescribed_form_13_exact_title :
    ∃ form ∈ prescribedForms1To42,
      form.number = 13 ∧
      form.title =
        "Notice to respondent to show cause (submit reasons) why protection order should not be issued" := by
  simp [prescribedForms1To42]

theorem prescribed_form_25_exact_title :
    ∃ form ∈ prescribedForms1To42,
      form.number = 25 ∧
      form.title =
        "Request for additional evidence from electronic communications service provider regarding application to set aside or amend court order" := by
  simp [prescribedForms1To42]

theorem prescribed_form_37_exact_title :
    ∃ form ∈ prescribedForms1To42,
      form.number = 37 ∧
      form.title =
        "Information to station commander and National Commissioner of South African Police Service of final protection order" := by
  simp [prescribedForms1To42]


theorem prescribed_form_31_exact_title :
    ∃ form ∈ prescribedForms1To42,
      form.number = 31 ∧
      form.title =
        "Court order for the extension or discharge of interim protection order" := by
  simp [prescribedForms1To42]

end DomesticViolenceAct
