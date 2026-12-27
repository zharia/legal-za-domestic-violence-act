namespace DomesticViolenceAct

/-!
# Schedule — text of the DVA Schedule inserted by Act 14 of 2021

This module records only the four entries and amendment instructions printed
in the Schedule to the Domestic Violence Amendment Act, 2021, which substitutes
DVA section 20 and inserts the Schedule. It does not model, interpret or apply
the resulting law of the Criminal Procedure Act, Firearms Control Act,
Protection from Harassment Act or Superior Courts Act. Those enactments are
named here only because the DVA Schedule itself names them.
-/ 

structure DVAScheduleEntry where
  targetActNumber : Nat
  targetActYear : Nat
  targetActShortTitle : String
  targetProvision : String
  amendmentInstruction : String
  deriving Repr

/-- Literal inventory of the four rows in the DVA Schedule. Each instruction
is text from the third column; it is not an executable rule about the target
Act. -/
def dvaScheduleEntries : List DVAScheduleEntry :=
  [ ⟨51, 1977, "Criminal Procedure Act, 1977", "section 40(1)(q)",
      "Section 40 of the Criminal Procedure Act, 1977, is hereby amended by the substitution in subsection (1) for paragraph (q) of the following paragraph: “(q) who is reasonably suspected of having committed an act of domestic violence, as contemplated in section 1 of the Domestic Violence Act, 1998 and which constitutes an offence in [respect of which violence is an element] terms of any law.”."⟩
  , ⟨60, 2000, "Firearms Control Act, 2000", "Schedule 2, item 7(e)",
      "Schedule 2 to the Firearms Control Act, 2000, is hereby amended by the substitution for paragraph (e) of Item 7 of the following paragraph: “(e) in terms of [section 18(1)(a) of] the Domestic Violence Act, 1998 (Act No. 116 of 1998) or the Protection from Harassment Act, 2011 (Act No. 17 of 2011).”."⟩
  , ⟨17, 2011, "Protection from Harassment Act, 2011", "sections 1(2) and 10(5)(a)",
      "The Protection from Harassment Act, 2011, is hereby amended— (a) by the substitution for subsection (2) of section 1 of the following subsection: “(2) This Act does not prevent a person who may apply for relief against harassment [or stalking] in terms of the Domestic Violence Act, 1998 (Act No. 116 of 1998), from applying for relief in terms of this Act.”; and (b) by the substitution in subsection (5) of section 10 for paragraph (a) of the following paragraph: “(a) Provided that the complainant is not in possession of or not in the process of applying for a protection order against harassment [or stalking] as provided for in the Domestic Violence Act, 1998 (Act No. 116 of 1998), the court may not refuse— (i) to issue a protection order; or (ii) to impose any condition or make any order, which it is competent to impose or make under this section, merely on the grounds that other legal remedies are available to the complainant.”."⟩
  , ⟨10, 2013, "Superior Courts Act, 2013", "section 47(1)",
      "The Superior Courts Act, 2013, is hereby amended by the substitution for subsection (1) of section 47 of the following subsection: “(1) [Notwithstanding any other law] Except for an application made in terms of the Domestic Violence Act, 1998 (Act No. 116 of 1998), no civil proceedings by way of summons or notice of motion may be instituted against any judge of a Superior Court, and no subpoena in respect of civil proceedings may be served on any judge of a Superior Court, except with the consent of the head of that court or, in the case of a head of court or the Chief Justice, with the consent of the Chief Justice or the President of the Supreme Court of Appeal, as the case may be.”."⟩
  ]

theorem dva_schedule_has_four_entries :
    dvaScheduleEntries.length = 4 := by decide

theorem dva_schedule_target_provisions_are_four :
    (dvaScheduleEntries.map DVAScheduleEntry.targetProvision).length = 4 := by decide

end DomesticViolenceAct
