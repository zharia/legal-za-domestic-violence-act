import DomesticViolence.Regulations

namespace DomesticViolenceAct

/-!
# R.3289 regulation inventory

This inventory records the full 37 regulation headings as published in
GG 48428. It is a coverage register, not a claim that all subregulations
have been semantically formalised.
-/

structure RegulationRegisterEntry where
  number : Nat
  title : String
  deriving Repr

def r3289RegulationRegister : List RegulationRegisterEntry :=
  [ ⟨1,"Definitions and interpretation"⟩
  , ⟨2,"Notice containing information"⟩
  , ⟨3,"Explanation of notice"⟩
  , ⟨4,"Submission of report and risk assessment by functionary"⟩
  , ⟨5,"Reporting of knowledge, belief or suspicion of acts of domestic violence"⟩
  , ⟨6,"List of particulars and notice"⟩
  , ⟨7,"Manner of applying for protection order"⟩
  , ⟨8,"Manner in which clerk of court must inform complainant or person not represented by legal practitioner"⟩
  , ⟨9,"Documents and information to be captured in integrated electronic repository"⟩
  , ⟨10,"Domestic violence safety monitoring notice"⟩
  , ⟨11,"Issuing of interim protection order and manner of service"⟩
  , ⟨12,"Notice to show cause and manner of service of notice, application and supporting affidavits"⟩
  , ⟨13,"Manner of service of interim protection order and warrant of arrest on complainant"⟩
  , ⟨14,"Subpoena of person as witness or to provide book, document or object"⟩
  , ⟨15,"Form of direction directing electronic communications service provider to furnish information to court and manner of service"⟩
  , ⟨16,"Manner in which electronic communications service provider must furnish information to court and form of affidavit to furnish particulars to court"⟩
  , ⟨17,"Application by electronic communications service provider for extension of period within which information must be provided to court or cancellation of direction and form of affidavit"⟩
  , ⟨18,"Manner of requesting additional evidence from electronic communications service provider and form of affidavit by electronic communications service provider"⟩
  , ⟨19,"Form and manner of informing electronic communications service provider of outcome of application"⟩
  , ⟨20,"Order to remove or disable access to electronic communication, affidavit and court order for variation"⟩
  , ⟨21,"Manner in which electronic communications service providers must bring change of particulars to the attention of Director-General: Communication and Digital Technologies and list of electronic communications service providers"⟩
  , ⟨22,"Refund of tariff paid to electronic communications service provider by State"⟩
  , ⟨23,"Issuing of final protection order"⟩
  , ⟨24,"Form and manner of notifying parties of extended date of hearing"⟩
  , ⟨25,"Issuing of warrant of arrest"⟩
  , ⟨26,"Affidavit for second or further warrant of arrest"⟩
  , ⟨27,"Affidavit regarding contravention of protection order"⟩
  , ⟨28,"Written notice to respondent to appear before court"⟩
  , ⟨29,"Form and manner of informing station commander and National Commissioner of South African Police Service of final protection order"⟩
  , ⟨30,"Application for variation or setting aside of protection order"⟩
  , ⟨31,"Notice of variation or setting aside of protection order"⟩
  , ⟨32,"Service and filing of documents"⟩
  , ⟨33,"Appeals and reviews"⟩
  , ⟨34,"Financial assistance"⟩
  , ⟨35,"Granting of legal aid"⟩
  , ⟨36,"Repeal and transitional provisions"⟩
  , ⟨37,"Short title and commencement"⟩
  ]

theorem r3289_has_37_regulations : r3289RegulationRegister.length = 37 := by decide

theorem r3289_regulation_numbers_are_contiguous :
    r3289RegulationRegister.map RegulationRegisterEntry.number =
      (List.range 37).map (fun n => n + 1) := by decide

theorem r3289_special_finance_and_legal_aid_consultation_regulations :
    (r3289RegulationRegister[21]?).map RegulationRegisterEntry.number = some 22 ∧
    (r3289RegulationRegister[31]?).map RegulationRegisterEntry.number = some 32 ∧
    (r3289RegulationRegister[34]?).map RegulationRegisterEntry.number = some 35 := by decide

end DomesticViolenceAct
