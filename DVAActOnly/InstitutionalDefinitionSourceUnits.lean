import DVAActOnly.Educator
import DVAActOnly.HealthCarePersonnel
import DVAActOnly.IntegratedElectronicRepository
import DVAActOnly.MedicalPractitioner
import DVAActOnly.MemberOfSAPS
import DVAActOnly.Minister
import DVAActOnly.PublicHealthEstablishmentOfficial
import DVAActOnly.PeaceOfficer

namespace DomesticViolenceAct

/-!
# Section 1 institutional, professional and office definition source units

This batch maps eight unnumbered definition parents and the two cumulative
children of the public-health-establishment-official parent. External
statutory qualifications and directive designation contents remain opaque.
The source hierarchy is represented independently of those external tests.
-/

inductive DVASection1InstitutionalDefinitionSourceUnit
  | educator
  | healthCarePersonnel
  | integratedElectronicRepository
  | medicalPractitioner
  | memberOfSAPS
  | minister
  | publicHealthEstablishmentOfficial
  | publicHealthEmployment
  | publicHealthFunctionaryDesignation
  | peaceOfficer
  deriving DecidableEq, Repr

def dvaSection1InstitutionalDefinitionSourceUnits :
    List DVASection1InstitutionalDefinitionSourceUnit :=
  [ .educator, .healthCarePersonnel, .integratedElectronicRepository,
    .medicalPractitioner, .memberOfSAPS, .minister,
    .publicHealthEstablishmentOfficial, .publicHealthEmployment,
    .publicHealthFunctionaryDesignation, .peaceOfficer ]

def dvaSection1PublicHealthOfficialChildSourceUnits :
    List DVASection1InstitutionalDefinitionSourceUnit :=
  [ .publicHealthEmployment, .publicHealthFunctionaryDesignation ]

def dvaSection1InstitutionalDefinitionSourceUnitId :
    DVASection1InstitutionalDefinitionSourceUnit → String
  | .educator => "DVA:s1-def:L269:educator"
  | .healthCarePersonnel => "DVA:s1-def:L419:health-care-personnel"
  | .integratedElectronicRepository => "DVA:s1-def:L423:integrated-electronic-repository"
  | .medicalPractitioner => "DVA:s1-def:L442:medical-practitioner"
  | .memberOfSAPS => "DVA:s1-def:L445:member-of-the-south-african-police-service"
  | .minister => "DVA:s1-def:L448:minister"
  | .publicHealthEstablishmentOfficial =>
      "DVA:s1-def:L450:official-in-the-employ-of-a-public-health-establishment"
  | .publicHealthEmployment => "DVA:s-1:L452:a"
  | .publicHealthFunctionaryDesignation => "DVA:s-1:L455:b"
  | .peaceOfficer => "DVA:s1-def:L458:peace-officer"

def dvaSection1InstitutionalDefinitionSourceUnitIds : List String :=
  dvaSection1InstitutionalDefinitionSourceUnits.map
    dvaSection1InstitutionalDefinitionSourceUnitId

def dvaSection1PublicHealthOfficialChildrenForParent :
    DVASection1InstitutionalDefinitionSourceUnit →
      List DVASection1InstitutionalDefinitionSourceUnit
  | .publicHealthEstablishmentOfficial =>
      dvaSection1PublicHealthOfficialChildSourceUnits
  | _ => []

def dvaSection1PublicHealthOfficialChildCondition :
    DVASection1InstitutionalDefinitionSourceUnit →
      Option (DVASection1PublicHealthEstablishmentOfficialFacts → Prop)
  | .publicHealthEmployment =>
      some (fun f => f.employedByPublicHealthEstablishmentUnderReferencedDefinition)
  | .publicHealthFunctionaryDesignation =>
      some (fun f =>
        f.belongsToCategoryOrClassDesignatedByDirectorGeneralHealthAsFunctionaryUnderDVASection18BDirective)
  | _ => none

theorem dva_s1_institutional_definition_source_units_have_ten_entries :
    dvaSection1InstitutionalDefinitionSourceUnits.length = 10 := by
  decide

theorem dva_s1_public_health_official_parent_has_two_cumulative_children :
    dvaSection1PublicHealthOfficialChildrenForParent
      .publicHealthEstablishmentOfficial =
        dvaSection1PublicHealthOfficialChildSourceUnits := by
  rfl

theorem dva_s1_public_health_official_requires_both_source_children
    (facts : DVASection1PublicHealthEstablishmentOfficialFacts)
    (qualifies : DVASection1PublicHealthEstablishmentOfficialQualifies facts) :
    facts.employedByPublicHealthEstablishmentUnderReferencedDefinition ∧
    facts.belongsToCategoryOrClassDesignatedByDirectorGeneralHealthAsFunctionaryUnderDVASection18BDirective :=
  dva_s1_public_health_official_requires_both_conditions facts qualifies

end DomesticViolenceAct
