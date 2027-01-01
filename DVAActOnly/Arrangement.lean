/-!
# Arrangement of Sections — source inventory

The Arrangement is a navigational index, not a source of independent powers,
duties, remedies, offences or commencement. This module records the 33
numbered section headings and Schedule in their enacted order.
-/

namespace DomesticViolenceAct

structure DVAActArrangementEntry where
  sectionNumber : String
  heading : String
  deriving DecidableEq, Repr

def dvaActArrangementEntries : List DVAActArrangementEntry :=
  [ ⟨"1", "Definitions and interpretation"⟩
  , ⟨"2", "Duty to assist and inform complainant of rights"⟩
  , ⟨"2A", "Obligations of functionaries relating to domestic violence"⟩
  , ⟨"2B", "Obligation to report domestic violence and to provide information"⟩
  , ⟨"3", "Arrest by peace officer without warrant and assistance to complainant"⟩
  , ⟨"3A", "Entering of private dwelling for purposes of obtaining evidence"⟩
  , ⟨"4", "Application for protection order"⟩
  , ⟨"4A", "Domestic violence safety monitoring notice"⟩
  , ⟨"5", "Consideration of application and issuing of interim protection order"⟩
  , ⟨"5A", "Attendance of witnesses"⟩
  , ⟨"5B", "Electronic communications service provider to furnish particulars to court"⟩
  , ⟨"5C", "Existing and reciprocal orders or applications"⟩
  , ⟨"6", "Issuing of final protection order"⟩
  , ⟨"6A", "Integrated electronic repository for domestic violence protection orders"⟩
  , ⟨"7", "Court’s powers in respect of protection order"⟩
  , ⟨"8", "Warrant of arrest upon issuing of protection order"⟩
  , ⟨"9", "Seizure of weapons"⟩
  , ⟨"10", "Variation or setting aside of protection order"⟩
  , ⟨"11", "Attendance of proceedings and prohibition of publication of certain information"⟩
  , ⟨"12", "Jurisdiction"⟩
  , ⟨"13", "Service of documents"⟩
  , ⟨"14", "Legal representation"⟩
  , ⟨"15", "Orders as to costs of service and directions"⟩
  , ⟨"16", "Appeal and review"⟩
  , ⟨"17", "Offences"⟩
  , ⟨"18", "Application of Act by prosecuting authority and members of South African Police Service"⟩
  , ⟨"18A", "Directives for clerks of court"⟩
  , ⟨"18B", "Directives by Departments of Health, Social Development, Basic Education, Higher Education and Training and Communications and Digital Technologies"⟩
  , ⟨"19", "Regulations"⟩
  , ⟨"19A", "Period within which directives and regulations must be submitted to Parliament"⟩
  , ⟨"20", "Amendment of laws"⟩
  , ⟨"21", "Repeal of laws and savings"⟩
  , ⟨"22", "Short title and commencement"⟩
  , ⟨"Schedule", "Schedule"⟩
  ]

theorem dva_act_arrangement_entry_count :
    dvaActArrangementEntries.length = 34 := by decide

theorem dva_act_arrangement_entries_are_unique :
    dvaActArrangementEntries.eraseDups.length = 34 := by decide

theorem dva_act_arrangement_schedule_is_last :
    dvaActArrangementEntries.getLast? =
      some ⟨"Schedule", "Schedule"⟩ := by decide

theorem dva_act_arrangement_has_thirty_three_numbered_sections :
    (dvaActArrangementEntries.filter (fun entry => entry.sectionNumber != "Schedule")).length = 33 := by
  decide

set_option maxRecDepth 10000 in
/-- Exact ordered projection of the current statutory Arrangement. This
guards against a same-length but incomplete, duplicated or mislabelled index. -/
theorem dva_act_arrangement_exact_order_and_headings :
    dvaActArrangementEntries.map
      (fun entry => (entry.sectionNumber, entry.heading)) =
    [ ("1", "Definitions and interpretation")
    , ("2", "Duty to assist and inform complainant of rights")
    , ("2A", "Obligations of functionaries relating to domestic violence")
    , ("2B", "Obligation to report domestic violence and to provide information")
    , ("3", "Arrest by peace officer without warrant and assistance to complainant")
    , ("3A", "Entering of private dwelling for purposes of obtaining evidence")
    , ("4", "Application for protection order")
    , ("4A", "Domestic violence safety monitoring notice")
    , ("5", "Consideration of application and issuing of interim protection order")
    , ("5A", "Attendance of witnesses")
    , ("5B", "Electronic communications service provider to furnish particulars to court")
    , ("5C", "Existing and reciprocal orders or applications")
    , ("6", "Issuing of final protection order")
    , ("6A", "Integrated electronic repository for domestic violence protection orders")
    , ("7", "Court’s powers in respect of protection order")
    , ("8", "Warrant of arrest upon issuing of protection order")
    , ("9", "Seizure of weapons")
    , ("10", "Variation or setting aside of protection order")
    , ("11", "Attendance of proceedings and prohibition of publication of certain information")
    , ("12", "Jurisdiction")
    , ("13", "Service of documents")
    , ("14", "Legal representation")
    , ("15", "Orders as to costs of service and directions")
    , ("16", "Appeal and review")
    , ("17", "Offences")
    , ("18", "Application of Act by prosecuting authority and members of South African Police Service")
    , ("18A", "Directives for clerks of court")
    , ("18B", "Directives by Departments of Health, Social Development, Basic Education, Higher Education and Training and Communications and Digital Technologies")
    , ("19", "Regulations")
    , ("19A", "Period within which directives and regulations must be submitted to Parliament")
    , ("20", "Amendment of laws")
    , ("21", "Repeal of laws and savings")
    , ("22", "Short title and commencement")
    , ("Schedule", "Schedule")
    ] := by decide

end DomesticViolenceAct
