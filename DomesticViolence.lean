/-!
# LEGACY BROAD AGGREGATE — EXCLUDED FROM THE ACT-ONLY BUILD

This historical aggregate imports regulations, prescribed forms, directives,
National Instructions, delegated-instrument registers and external-statute
models. It is retained for historical reference only and is not part of the
DVA formalisation build or completion denominator. The active core is
`DomesticViolenceActCore.lean`.
-/

import DomesticViolence.Model
import DomesticViolence.Preamble
import DomesticViolence.TransitionAndCommencement
import DomesticViolence.Definitions
import DomesticViolence.Procedure
import DomesticViolence.Institutions
import DomesticViolence.WholeAct
import DomesticViolence.AmendmentChronology
import DomesticViolence.Regulations
import DomesticViolence.RegulationSemantics
import DomesticViolence.Sanctions
import DomesticViolence.Instruments
import DomesticViolence.Prosecution
import DomesticViolence.Reporting
import DomesticViolence.ArrestAndEntry
import DomesticViolence.ArrestCustody
import DomesticViolence.BailSafeguards
import DomesticViolence.BailDisclosure
import DomesticViolence.Application
import DomesticViolence.InterimOrders
import DomesticViolence.FinalOrders
import DomesticViolence.ProtectionOrders
import DomesticViolence.ProceedingsAndCosts
import DomesticViolence.Offences
import DomesticViolence.ElectronicCommunications
import DomesticViolence.Section5BServiceTiming
import DomesticViolence.Repository
import DomesticViolence.NationalInstruction
import DomesticViolence.NationalInstructionFrontMatter
import DomesticViolence.NationalInstructionAudit
import DomesticViolence.DelegatedInstrumentRegister
import DomesticViolence.PrescribedFormRegister
import DomesticViolence.RegulationRegister
import DomesticViolence.ClerkDirectives
import DomesticViolence.FormSchemas
import DomesticViolence.Form6CurrentVersion
import DomesticViolence.Schedule
import DomesticViolence.DepartmentalDirectives

-- The aggregate includes reporting, arrest and evidence-entry provisions, with regression suite imported by Main.
