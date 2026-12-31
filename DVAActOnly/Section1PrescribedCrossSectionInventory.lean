namespace DomesticViolenceAct

/-!
# Finite inventory of the first eight non-s 5B prescribed consumers

This inventory records the distinct s 2, 2A, 2B and 3 use-sites. It is a
navigation/completeness guard; operational consumption is established by
Section2PrescribedLink, Section2A2BPrescribedLink and Section3PrescribedLink.
-/

inductive DVASection1PrescribedCrossSectionUse
  | section2NoticeInformation
  | section2ExplanationManner
  | section2AReportForm
  | section2AReportManner
  | section2BReportForm
  | section2BReportManner
  | section3ShelterHealthList
  | section3NoticeInformation
  deriving DecidableEq, Repr

def dvaSection1PrescribedCrossSectionUses :
    List DVASection1PrescribedCrossSectionUse :=
  [ .section2NoticeInformation
  , .section2ExplanationManner
  , .section2AReportForm
  , .section2AReportManner
  , .section2BReportForm
  , .section2BReportManner
  , .section3ShelterHealthList
  , .section3NoticeInformation
  ]

theorem dva_s1_prescribed_cross_section_inventory_exact_length :
    dvaSection1PrescribedCrossSectionUses.length = 8 := by decide

theorem dva_s1_prescribed_cross_section_inventory_nodup :
    dvaSection1PrescribedCrossSectionUses.Nodup := by decide

theorem dva_s1_prescribed_cross_section_inventory_complete
    (useSite : DVASection1PrescribedCrossSectionUse) :
    useSite ∈ dvaSection1PrescribedCrossSectionUses := by
  cases useSite <;> decide

end DomesticViolenceAct
