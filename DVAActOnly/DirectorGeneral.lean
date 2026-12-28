import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): Director-General

The DVA expressly defines the unqualified office title as
"Director-General: Justice and Constitutional Development". This module
records that DVA-defined office identity only. It does not identify or
authenticate an incumbent, model appointment to the office, or import any
external public-service or departmental law.

Do not confuse this unqualified defined term with expressly named offices
such as "Director-General: Health" or "Director-General: Communications and
Digital Technologies"; those titles occur separately in the DVA text.
-/

inductive DVASection1DirectorGeneralOffice
  | justiceAndConstitutionalDevelopment
  deriving DecidableEq, Repr

def dvaSection1DirectorGeneralOffice : DVASection1DirectorGeneralOffice :=
  .justiceAndConstitutionalDevelopment

theorem dva_s1_director_general_is_justice_and_constitutional_development :
    dvaSection1DirectorGeneralOffice =
      .justiceAndConstitutionalDevelopment := rfl

end DomesticViolenceAct
