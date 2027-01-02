import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): clerk of the court

The DVA definition covers a clerk of the court appointed under section 13
of the Magistrates' Courts Act, 1944, and expressly includes an assistant
clerk of the court so appointed. Both role descriptions retain the same
opaque DVA cross-reference qualification. No Magistrates' Courts Act
content or appointment procedure is imported.

Canonical source unit: DVA:s1-def:L117:clerk-of-the-court.
-/

inductive DVASection1ClerkOfCourtRole
  | clerk
  | assistantClerk
  deriving DecidableEq, Repr

def dvaSection1ClerkOfCourtRoles : List DVASection1ClerkOfCourtRole :=
  [.clerk,.assistantClerk]

theorem dva_s1_clerk_of_court_has_two_included_roles :
    dvaSection1ClerkOfCourtRoles.length = 2 := by decide

/-- The clerk-role inventory contains no duplicate roles. -/
theorem dva_s1_clerk_of_court_roles_are_nodup :
    dvaSection1ClerkOfCourtRoles.Nodup := by
  decide

/-- Every constructor in the clerk-role type occurs in the inventory. -/
theorem dva_s1_clerk_of_court_role_is_in_inventory
    (role : DVASection1ClerkOfCourtRole) :
    role ∈ dvaSection1ClerkOfCourtRoles := by
  cases role <;> decide

structure DVASection1ClerkOfCourtFacts where
  personIdentity : Nat
  role : DVASection1ClerkOfCourtRole
  appointedUnderReferencedMagistratesCourtsActSection13 : Prop

def DVASection1ClerkOfCourtQualifies
    (f : DVASection1ClerkOfCourtFacts) : Prop :=
  f.appointedUnderReferencedMagistratesCourtsActSection13

theorem dva_s1_clerk_of_court_requires_section13_appointment
    (f : DVASection1ClerkOfCourtFacts)
    (h : DVASection1ClerkOfCourtQualifies f) :
    f.appointedUnderReferencedMagistratesCourtsActSection13 :=
  h

example : DVASection1ClerkOfCourtQualifies
    { personIdentity := 1
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True } := by
  simp [DVASection1ClerkOfCourtQualifies]

example : DVASection1ClerkOfCourtQualifies
    { personIdentity := 2
      role := .assistantClerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True } := by
  simp [DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection1ClerkOfCourtQualifies
    { personIdentity := 3
      role := .assistantClerk
      appointedUnderReferencedMagistratesCourtsActSection13 := False } := by
  simp [DVASection1ClerkOfCourtQualifies]

end DomesticViolenceAct
