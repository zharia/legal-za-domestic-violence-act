import DomesticViolence.DepartmentalDirectives
import DomesticViolence.Institutions
import DomesticViolence.ArrestAndEntry
import DomesticViolence.Reporting
import DomesticViolence.Definitions
import DomesticViolence.Application
import DomesticViolence.InterimOrders
import DomesticViolence.FinalOrders
import DomesticViolence.ProceedingsAndCosts
import DomesticViolence.ElectronicCommunications

/-!
# Whole-Act formalisation and provision register

This module provides a structured coverage register for the statutory architecture in the repository's supplied consolidation. It identifies sections, inserted sections, subsections and the Schedule, and records principal rule families and cross-section dependencies. The catalogue is not proof that every operative paragraph has substantive semantics; descriptive ActRule entries remain open until formally modelled or given a reasoned non-mechanisable disposition. Open-textured standards remain explicit inputs, and external Acts are not silently imported.
-/

namespace DomesticViolenceAct

/-- All enacted components in the supplied consolidation, including inserted
sections and the Schedule. Labels are textual because "2A" is not section 2(a). -/
inductive ActComponent
  | preamble | s1 | s2 | s2A | s2B | s3 | s3A | s4 | s4A | s5 | s5A | s5B | s5C
  | s6 | s6A | s7 | s8 | s9 | s10 | s11 | s12 | s13 | s14 | s15 | s16
  | s17 | s18 | s18A | s18B | s19 | s19A | s20 | s21 | s22 | schedule
  deriving DecidableEq, Repr

def ActComponent.label : ActComponent → String
  | .preamble => "Preamble" | .s1 => "1" | .s2 => "2" | .s2A => "2A" | .s2B => "2B"
  | .s3 => "3" | .s3A => "3A" | .s4 => "4" | .s4A => "4A"
  | .s5 => "5" | .s5A => "5A" | .s5B => "5B" | .s5C => "5C"
  | .s6 => "6" | .s6A => "6A" | .s7 => "7" | .s8 => "8"
  | .s9 => "9" | .s10 => "10" | .s11 => "11" | .s12 => "12"
  | .s13 => "13" | .s14 => "14" | .s15 => "15" | .s16 => "16"
  | .s17 => "17" | .s18 => "18" | .s18A => "18A" | .s18B => "18B"
  | .s19 => "19" | .s19A => "19A" | .s20 => "20" | .s21 => "21"
  | .s22 => "22" | .schedule => "Schedule"

def allActComponents : List ActComponent :=
  [.preamble,.s1,.s2,.s2A,.s2B,.s3,.s3A,.s4,.s4A,.s5,.s5A,.s5B,.s5C,
   .s6,.s6A,.s7,.s8,.s9,.s10,.s11,.s12,.s13,.s14,.s15,.s16,
   .s17,.s18,.s18A,.s18B,.s19,.s19A,.s20,.s21,.s22,.schedule]

theorem all_act_components_count : allActComponents.length = 35 := by decide

/-- Subsection labels are retained exactly as identifiers; paragraph labels
are not coerced into subsection numbers. -/
structure SubsectionCoverage where
  component : ActComponent
  subsections : List String
  deriving Repr

def subsectionCoverage : List SubsectionCoverage :=
  [ ⟨.preamble, [""]⟩,
    ⟨.s1, ["(1)","(2)"]⟩,
    ⟨.s2, [""]⟩,
    ⟨.s2A, ["(1)","(2)","(3)"]⟩,
    ⟨.s2B, ["(1)","(2)","(3)","(4)"]⟩,
    ⟨.s3, ["(1)","(2)","(3)"]⟩,
    ⟨.s3A, ["(1)","(2)"]⟩,
    ⟨.s4, ["(1)","(2)","(3)","(4)","(5)","(6)","(7)"]⟩,
    ⟨.s4A, ["(1)","(2)","(3)","(4)","(5)","(6)","(7)","(8)","(9)","(10)","(11)","(12)"]⟩,
    ⟨.s5, ["(1)","(1A)","(2)","(3)","(4)","(5)","(6)","(7)","(8)","(9)"]⟩,
    ⟨.s5A, ["(1)","(2)","(3)"]⟩,
    ⟨.s5B, ["(1)","(2)","(3)","(4)","(5)","(6)","(7)","(8)","(9)","(10)","(11)","(12)"]⟩,
    ⟨.s5C, ["(1)","(2)","(3)"]⟩,
    ⟨.s6, ["(1)","(1A)","(2)","(2A)","(2B)","(3)","(4)","(5)","(6)","(7)"]⟩,
    ⟨.s6A, ["(1)","(2)","(3)"]⟩,
    ⟨.s7, ["(1)","(2)","(3)","(4)","(4A)","(5)","(6)","(7)"]⟩,
    ⟨.s8, ["(1)","(2)","(3)","(4)","(5)","(6)"]⟩,
    ⟨.s9, ["(1)","(2)","(3)","(4)"]⟩,
    ⟨.s10, ["(1)","(2)","(3)"]⟩,
    ⟨.s11, ["(1)","(2)"]⟩,
    ⟨.s12, ["(1)","(2)","(3)"]⟩,
    ⟨.s13, ["(1)","(2)"]⟩,
    ⟨.s14, [""]⟩,
    ⟨.s15, ["(1)","(2)"]⟩,
    ⟨.s16, [""]⟩,
    ⟨.s17, ["(1)","(2)","(3)","(4)"]⟩,
    ⟨.s18, ["(1)","(2)","(3)","(4)","(5)"]⟩,
    ⟨.s18A, ["(1)","(2)","(3)","(4)"]⟩,
    ⟨.s18B, ["(1)","(2)","(3)","(4)"]⟩,
    ⟨.s19, ["(1)","(2)"]⟩,
    ⟨.s19A, ["(1)","(2)"]⟩,
    ⟨.s20, [""]⟩,
    ⟨.s21, ["(1)","(2)"]⟩,
    ⟨.s22, [""]⟩,
    ⟨.schedule, [""]⟩ ]

theorem subsection_coverage_has_every_component :
    subsectionCoverage.length = allActComponents.length := by decide

/-- Statutory actors, kept distinct where the Act assigns different powers. -/
inductive ActActor
  | anyPerson | partyToProceedings | complainant | respondent | relatedPerson | child | adultReporter
  | functionary | sapsMember | peaceOfficer | court | clerk | sheriff
  | familyAdvocate | designatedSocialWorker | ecsp | stationCommander
  | directorGeneralJustice | directorGeneralCommunications
  | directorGeneralHealth | directorGeneralSocialDevelopment
  | directorGeneralBasicEducation | directorGeneralHigherEducation
  | administrator | informationRegulator | minister | ndpp | dpp
  | nationalCommissionerSaps | civilianSecretariat | parliament
  | legalAidSouthAfrica | prosecutor | witness | ownerOfSeizedWeapon
  deriving DecidableEq, Repr

inductive LegalForce | duty | power | prohibition | entitlement | immunity
  deriving DecidableEq, Repr

inductive LegalEffect
  | assistanceAndRightsNotice
  | referralAndRiskAssessment
  | reportAndConfidentiality
  | warrantlessArrest
  | warrantlessEvidenceEntry
  | protectionApplication
  | safetyMonitoring
  | interimOrder
  | witnessCompulsion
  | providerDisclosureDirection
  | providerRemovalDirection
  | consolidationOfProceedings
  | finalOrder
  | repositoryEstablishmentAndGovernance
  | protectionOrderCondition
  | warrantAndBreachResponse
  | weaponSeizureAndCustody
  | variationOrSetAside
  | closedProceedingsAndPublicationBan
  | jurisdictionAndNationalEnforcement
  | serviceAndFeeAssistance
  | legalRepresentation
  | costs
  | appealAndReview
  | offenceAndPenalty
  | prosecutionPolicyAndPoliceInstructions
  | courtClerkDirectives
  | departmentalDirectives
  | regulations
  | parliamentaryReporting
  | consequentialAmendment
  | repealAndSavings
  | commencement
  deriving DecidableEq, Repr

/-- Executable catalogue row: a statutory proposition is identified by actor,
force, legal effect and exact textual anchor. The trigger and consequence are
descriptive text, not a hidden proof of the underlying facts. -/
structure ActRule where
  actor : ActActor
  force : LegalForce
  effect : LegalEffect
  trigger : String
  consequence : String
  anchor : String
  deriving Repr

def wholeActRules : List ActRule :=
  [
  ⟨.sapsMember,.duty,.assistanceAndRightsNotice,"attends incident or receives report","assist; facilitate shelter and medical care; provide and explain rights notice where reasonably possible","s 2(a)-(c)"⟩,
  ⟨.minister,.power,.referralAndRiskAssessment,"class or category designated by Gazette notice","designate additional functionaries","s 2A(1)"⟩,
  ⟨.functionary,.duty,.reportAndConfidentiality,"reasonable grounds after evaluation to believe or suspect vulnerable person may be complainant","complete and submit report without delay; conduct risk assessment; refer or provide further services where appropriate","s 2A(2)"⟩,
  ⟨.functionary,.immunity,.reportAndConfidentiality,"report made in good faith under s 2A","immunity from civil, criminal or disciplinary action on basis of report; identity confidential unless interests of justice require otherwise","s 2A(3)"⟩,
  ⟨.adultReporter,.duty,.reportAndConfidentiality,"knows, believes or reasonably suspects domestic violence against child, person with disability or older person","report as soon as possible in prescribed form and manner","s 2B(1)-(2)"⟩,
  ⟨.adultReporter,.immunity,.reportAndConfidentiality,"good-faith report under s 2B","reporting immunity and identity confidentiality, subject to interests of justice","s 2B(3)"⟩,
  ⟨.adultReporter,.duty,.offenceAndPenalty,"failure to make report required by s 2B(1)","criminal offence; penalty in s 17(4)","s 2B(4); s 17(4)"⟩,
  ⟨.peaceOfficer,.power,.warrantlessArrest,"reasonable suspicion respondent committed domestic-violence act constituting offence","may arrest without warrant at incident scene","s 3(1)"⟩,
  ⟨.peaceOfficer,.duty,.warrantlessArrest,"reasonable grounds to believe respondent committed offence containing element of violence against complainant at scene","must arrest without warrant","s 3(2)"⟩,
  ⟨.peaceOfficer,.duty,.assistanceAndRightsNotice,"non-SAPS peace officer responds to incident","arrange medical attention where needed; provide shelter/health and rights information and further assistance where applicable","s 3(3)"⟩,
  ⟨.sapsMember,.power,.warrantlessEvidenceEntry,"report of offence involving physical violence and reasonable suspicion an information-holder is in private residence","may enter without warrant to interrogate and obtain statement","s 3A(1)"⟩,
  ⟨.sapsMember,.duty,.warrantlessEvidenceEntry,"entry under s 3A(1)","audibly demand admission and state purpose; force only as reasonably necessary if admission refused","s 3A(2)"⟩,
  ⟨.complainant,.entitlement,.protectionApplication,"domestic-violence allegation and competent court","may apply ex parte in prescribed form; electronic lodging and urgent out-of-hours route are available","s 4(1)"⟩,
  ⟨.clerk,.duty,.protectionApplication,"unrepresented applicant","inform applicant of relief and separate criminal-complaint right","s 4(2)"⟩,
  ⟨.functionary,.entitlement,.protectionApplication,"material interest in complainant wellbeing","may apply on complainant's behalf with written consent, subject to child best-interests and inability-to-consent exceptions","s 4(3)"⟩,
  ⟨.child,.entitlement,.protectionApplication,"child seeks protection","may apply personally or through another person without parental consent or assistance","s 4(4)"⟩,
  ⟨.court,.power,.protectionApplication,"reasonable belief harm may occur if application not dealt with immediately","may consider application outside ordinary court hours or on non-court day","s 4(5)"⟩,
  ⟨.clerk,.duty,.protectionApplication,"application, supporting affidavits and prescribed information received","capture and immediately submit application material to court","s 4(7)"⟩,
  ⟨.complainant,.entitlement,.safetyMonitoring,"complainant and respondent share joint residence and application is procedurally eligible","may apply for safety-monitoring notice at the stages specified by the section","s 4A(1)-(4)"⟩,
  ⟨.court,.power,.safetyMonitoring,"oath/affirmation evidence supports shared residence and reasonable suspicion of threat","may issue monitoring notice with prescribed actions and conditions","s 4A(5)-(8)"⟩,
  ⟨.sapsMember,.duty,.safetyMonitoring,"monitoring notice directs periodic contact, visits or private communication","perform specified monitoring; entry and proportionate force only in statutory circumstances","s 4A(7),(10)"⟩,
  ⟨.clerk,.duty,.safetyMonitoring,"monitoring application or notice processed","notify parties, serve/forward copies and capture prescribed records","s 4A(9)-(11)"⟩,
  ⟨.nationalCommissionerSaps,.duty,.safetyMonitoring,"implementation of s 4A by SAPS","issue national instructions in consultation with Director-General","s 4A(12)"⟩,
  ⟨.court,.duty,.interimOrder,"application received","consider as soon as reasonably possible; may receive further evidence and direct child-welfare investigations","s 5(1),(1A)"⟩,
  ⟨.court,.duty,.interimOrder,"prima facie domestic violence, harm suffered or likely, and immediate necessity","issue interim order notwithstanding absence of prior notice to respondent","s 5(2)"⟩,
  ⟨.clerk,.duty,.interimOrder,"interim order issued or refused","serve process, notify complainant, record service and repository material, forward warrant and certified copy","s 5(3),(4),(7)-(8)"⟩,
  ⟨.respondent,.entitlement,.interimOrder,"return date set","receive at least ten days after service, unless respondent anticipates on at least 24 hours' written notice","s 5(5)"⟩,
  ⟨.court,.duty,.interimOrder,"interim order made","order takes effect on service of its existence and content and remains until set aside","s 5(6),(9)"⟩,
  ⟨.court,.power,.witnessCompulsion,"evidence or document appears essential to just decision","may subpoena witness or production at any stage","s 5A(1)"⟩,
  ⟨.witness,.duty,.witnessCompulsion,"subpoena or judicial warning to remain","attend, remain and produce specified material; non-compliance is offence","s 5A(2)-(3); s 17(2)"⟩,
  ⟨.court,.power,.providerDisclosureDirection,"provider particulars needed to determine who disclosed electronic communication","may adjourn and direct provider to furnish specified identity, routing, hosting and removal-capability information by affidavit","s 5B(1)"⟩,
  ⟨.ecsp,.duty,.providerDisclosureDirection,"direction served","furnish information within five ordinary court days, subject to permitted extension or cancellation application","s 5B(2)-(4)"⟩,
  ⟨.ecsp,.duty,.providerRemovalDirection,"protection order issues and provider service hosted/disclosed relevant communication","immediately remove communication or disable access; provider may challenge within 14 days","s 5B(6)"⟩,
  ⟨.ecsp,.duty,.providerDisclosureDirection,"provider furnished information to court","notify respondent within 48 hours with information, direction reference and court address","s 5B(7)"⟩,
  ⟨.directorGeneralCommunications,.duty,.providerDisclosureDirection,"provider identification list required","compile, maintain and make provider list available to courts","s 5B(8)"⟩,
  ⟨.minister,.duty,.providerDisclosureDirection,"provider work under s 5B","prescribe reasonable compensation tariffs by Gazette notice","s 5B(9)"⟩,
  ⟨.court,.power,.providerDisclosureDirection,"complainant means inquiry and circumstances considered","may allocate provider costs, including State payment within available resources and repayment directions","s 5B(10)"⟩,
  ⟨.ecsp,.duty,.offenceAndPenalty,"specified provider failure, material false affidavit or failure to obey removal/notification duty","provider or employee commits offence with differentiated penalty","s 5B(11); s 17(3)"⟩,
  ⟨.court,.duty,.consolidationOfProceedings,"before interim or final order","establish whether other relevant orders exist","s 5C(1)"⟩,
  ⟨.court,.duty,.consolidationOfProceedings,"parallel application between same parties","deal with applications together, adjourn for s 6 hearing and direct notice/service","s 5C(2)"⟩,
  ⟨.court,.duty,.consolidationOfProceedings,"existing relevant orders","record and avoid contradiction; urgent temporary relief may be granted with limited duration to permit variation elsewhere","s 5C(3)"⟩,
  ⟨.court,.duty,.finalOrder,"respondent absent after interim order and proper service plus prima facie evidence","issue final order","s 6(1)"⟩,
  ⟨.court,.duty,.finalOrder,"respondent absent after no-interim route and proper service","hear evidence and issue final order only on balance of probabilities","s 6(1A)"⟩,
  ⟨.court,.duty,.finalOrder,"respondent opposes order","hear evidence; manage disputes of fact and extend interim order where required","s 6(2)-(4)"⟩,
  ⟨.court,.duty,.finalOrder,"non-appearance combinations on return date","apply distinct extension, notification, new-date or discharge routes","s 6(2A)-(2B)"⟩,
  ⟨.clerk,.duty,.finalOrder,"final order issued","serve original on respondent within 48 hours or as soon as reasonably possible; serve certified copy and warrant on complainant; forward and capture records","s 6(5)-(6)"⟩,
  ⟨.court,.duty,.finalOrder,"final order issued","order effective on service of existence and content; remains until set aside; appeal does not itself stay execution","s 6(7)"⟩,
  ⟨.directorGeneralJustice,.duty,.repositoryEstablishmentAndGovernance,"s 6A commenced and applicable","establish and maintain integrated electronic repository","s 6A(1)"⟩,
  ⟨.directorGeneralJustice,.duty,.repositoryEstablishmentAndGovernance,"repository governance required","appoint fit and proper administrator; issue technical, access, security, retention and capture directives with required consultation","s 6A(2)-(3)"⟩,
  ⟨.court,.power,.protectionOrderCondition,"protection-order proceeding","prohibit specified conduct, entry, third-party enlistment and disclosure; impose reasonably necessary safety conditions","s 7(1)-(2)"⟩,
  ⟨.court,.power,.protectionOrderCondition,"shared-residence exclusion or monetary conditions considered","consider best interests and financial needs/resources; may order rent, mortgage and emergency monetary relief","s 7(1)(c),(3)-(4)"⟩,
  ⟨.court,.power,.protectionOrderCondition,"evidence supports substance-abuse statutory threshold","may direct appearance for statutory enquiry and related process","s 7(4A)"⟩,
  ⟨.court,.duty,.protectionOrderCondition,"order drafted or child affected","protect addresses/contact details; apply child-address restriction; determine child contact by best interests","s 7(5)-(6)"⟩,
  ⟨.court,.prohibition,.protectionOrderCondition,"other remedies exist","must not refuse relief merely because another legal remedy exists; may time-limit provisions to permit relief under other law","s 7(7)"⟩,
  ⟨.court,.duty,.warrantAndBreachResponse,"interim or final order issued","authorise warrant and suspend its execution while order terms are obeyed","s 8(1)-(2)"⟩,
  ⟨.clerk,.duty,.warrantAndBreachResponse,"existing warrant executed/cancelled, lost or destroyed and complainant files affidavit","issue further warrant","s 8(3)"⟩,
  ⟨.sapsMember,.duty,.warrantAndBreachResponse,"warrant and prescribed affidavit presented; reasonable grounds complainant may suffer harm","immediately arrest respondent; otherwise issue notice to appear and transmit duplicate","s 8(4)"⟩,
  ⟨.sapsMember,.duty,.warrantAndBreachResponse,"assessing harm risk on alleged breach","consider safety, seriousness, elapsed time and prior harm; explain criminal-charge right","s 8(5)-(6)"⟩,
  ⟨.court,.duty,.weaponSeizureAndCustody,"specified threat or possession not in best interests on statutory grounds","order SAPS seizure notwithstanding employment possession requirements","s 9(1)"⟩,
  ⟨.sapsMember,.duty,.weaponSeizureAndCustody,"weapon seized","retain firearm-class weapon and refer evidence; mark and retain other weapon; return only by court order; possible forfeiture","s 9(2)-(3)"⟩,
  ⟨.stationCommander,.duty,.weaponSeizureAndCustody,"final order against respondent","determine firearm authorisation and fitness under Firearms Control Act; notify National Commissioner","s 9(4)"⟩,
  ⟨.complainant,.entitlement,.variationOrSetAside,"final order in force","may apply on written notice to vary or set aside","s 10(1)"⟩,
  ⟨.respondent,.entitlement,.variationOrSetAside,"final order in force","may apply on written notice; opposing party has ten days to respond","s 10(1)"⟩,
  ⟨.court,.power,.variationOrSetAside,"material change, good cause and proper service established","may vary or set aside; complainant application must be free and voluntary","s 10(2)"⟩,
  ⟨.clerk,.duty,.variationOrSetAside,"order varied or set aside","notify complainant and respondent","s 10(3)"⟩,
  ⟨.court,.power,.closedProceedingsAndPublicationBan,"proceedings under Act","limit attendance to listed persons and permitted support persons; may exclude where interests of justice","s 11(1)"⟩,
  ⟨.anyPerson,.prohibition,.closedProceedingsAndPublicationBan,"identity of party may be revealed directly or indirectly","no person may publish identifying information; court may prohibit other publication subject to bona fide law-report exception","s 11(2)"⟩,
  ⟨.court,.entitlement,.jurisdictionAndNationalEnforcement,"complainant or respondent residence, study, business or employment, or cause of action within area","court has jurisdiction; no minimum residence period; order enforceable throughout Republic","s 12"⟩,
  ⟨.clerk,.duty,.serviceAndFeeAssistance,"document requires service","serve immediately by clerk, sheriff or peace officer at prescribed address; personal hand service in specified shared-residence cases; court may authorise alternative method","s 13(1)"⟩,
  ⟨.minister,.duty,.serviceAndFeeAssistance,"party lacks means to pay service fees","regulations must provide State financial assistance","s 13(2)"⟩,
  ⟨.partyToProceedings,.entitlement,.legalRepresentation,"party to proceedings","any party may be represented by a legal representative","s 14"⟩,
  ⟨.court,.power,.costs,"frivolous, vexatious or unreasonable conduct","may award costs against party","s 15(1)"⟩,
  ⟨.court,.duty,.costs,"final protection order issued","must award specified service, provider-information and removal costs against respondent","s 15(2)"⟩,
  ⟨.court,.entitlement,.appealAndReview,"proceedings under Act","appeal and review rules of Magistrates' Courts Act and Superior Courts Act apply","s 16"⟩,
  ⟨.respondent,.prohibition,.offenceAndPenalty,"prohibition, condition, obligation or order under s 7","contravention is offence; penalty escalates on repeat conviction","s 17(1)(a)"⟩,
  ⟨.anyPerson,.prohibition,.offenceAndPenalty,"contravenes section 11(2)(a) publication prohibition","offence; first conviction fine or imprisonment up to two years or both; repeat conviction up to four years or fine or both","s 17(1)(b); s 17(1)(ii)"⟩,
  ⟨.anyPerson,.prohibition,.offenceAndPenalty,"fails to comply with a direction under section 11(2)(b)","offence; first conviction fine or imprisonment up to two years or both; repeat conviction up to four years or fine or both","s 17(1)(c); s 17(1)(ii)"⟩,
  ⟨.anyPerson,.prohibition,.offenceAndPenalty,"wilfully makes a materially false statement in an affidavit under s 8(4)(a) or a declaration relating to any application under the Act","offence; first conviction fine or imprisonment up to two years or both; repeat conviction up to four years or fine or both","s 17(1)(d), as substituted by s 19 of Act 15 of 2023"⟩,
  ⟨.witness,.prohibition,.offenceAndPenalty,"failure to comply with witness subpoena/warning","offence; maximum six months or fine or both","s 17(2)"⟩,
  ⟨.ecsp,.prohibition,.offenceAndPenalty,"provider contravention listed in s 5B(11)","provider fine up to R10 000; employee fine or imprisonment up to six months or both","s 17(3)"⟩,
  ⟨.adultReporter,.prohibition,.offenceAndPenalty,"failure to report under s 2B(1)","offence; maximum three months or fine or both","s 17(4)"⟩,
  ⟨.prosecutor,.prohibition,.prosecutionPolicyAndPoliceInstructions,"specified serious domestic-relationship offences","may not refuse prosecution or withdraw charge absent prescribed DPP authorisation","s 18(1)"⟩,
  ⟨.ndpp,.duty,.prosecutionPolicyAndPoliceInstructions,"offences arising from domestic-violence incident","determine prosecution policy and issue directives after statutory consultations","s 18(2)"⟩,
  ⟨.nationalCommissionerSaps,.duty,.prosecutionPolicyAndPoliceInstructions,"SAPS execution of Act","issue Gazette-published national instructions binding members","s 18(3)"⟩,
  ⟨.civilianSecretariat,.duty,.parliamentaryReporting,"reported SAPS non-compliance","receive immediate notice; Secretariat and SAPS undertake statutory discipline and six-month reporting","s 18(4)-(5)"⟩,
  ⟨.directorGeneralJustice,.duty,.courtClerkDirectives,"clerks performing functions under the Act","issue and Gazette-publish directives governing clerk functions, including adequate disciplinary steps for non-compliance","s 18A(1),(3)"⟩,
  ⟨.minister,.duty,.courtClerkDirectives,"Director-General issues directives under s 18A(1)","submit the directives to Parliament before they take effect; amendments and withdrawals follow the same manner","s 18A(2),(4)"⟩,
  ⟨.directorGeneralHealth,.duty,.departmentalDirectives,"functionary and service delivery implementation","publish cross-department directives after prescribed consultation, including services, risk assessment, shelters, education and discipline","s 18B"⟩,
  ⟨.minister,.power,.regulations,"forms, financial assistance, legal aid and matters necessary to Act's objects","may make regulations subject to parliamentary submission and finance consultation where expenditure results; regulation may create offence within one-year ceiling","s 19"⟩,
  ⟨.directorGeneralJustice,.duty,.parliamentaryReporting,"directive or regulation submission timetable","submit within 12 months of assent; report failure and reasons; late submission does not invalidate later instruments","s 19A"⟩,
  ⟨.parliament,.entitlement,.consequentialAmendment,"Schedule identifies consequential amendments","amendments to listed Acts take effect to stated extent","s 20; Schedule"⟩,
  ⟨.parliament,.duty,.repealAndSavings,"application made, proceedings instituted or interdict granted under the predecessor Act and pending when the DVA commenced","repeal the five specified predecessor-Act provisions; deem only the three specified classes of predecessor-Act matter pending at DVA commencement to have been made, instituted or granted under this Act","s 21"⟩,
  ⟨.minister,.power,.commencement,"date fixed by President by Gazette proclamation","short title is Domestic Violence Act, 1998; Act commences on proclaimed date","s 22"⟩
  ]

theorem whole_act_rule_catalogue_count : wholeActRules.length = 93 := by decide

theorem whole_act_rule_catalogue_nonempty : wholeActRules.length > 80 := by decide

/-- Section 5's two return-date routes are distinct and preserve both statutory
minimums without treating ordinary calendar days as court days. -/
structure ReturnDateCompliance where
  serviceToReturnDays : Nat
  anticipated : Bool
  writtenNoticeHours : Nat

def ReturnDateCompliance.Valid (r : ReturnDateCompliance) : Prop :=
  if r.anticipated then 24 ≤ r.writtenNoticeHours
  else 10 ≤ r.serviceToReturnDays

theorem anticipated_return_requires_written_notice
    (r : ReturnDateCompliance) (h : r.Valid) (ha : r.anticipated) :
    24 ≤ r.writtenNoticeHours := by
  simp [ReturnDateCompliance.Valid, ha] at h
  exact h

theorem ordinary_return_requires_ten_days
    (r : ReturnDateCompliance) (h : r.Valid) (ha : r.anticipated = false) :
    10 ≤ r.serviceToReturnDays := by
  simp [ReturnDateCompliance.Valid, ha] at h
  exact h

/-- Whole-Act section 3A vocabulary is an alias of the operative
section-specific facts. Do not maintain a parallel, weaker entry model. -/
abbrev EvidenceEntryAssessment := Section3AEntryFacts

/-- A compliant evidence-entry record must satisfy both the statutory
entry gateway and the entry procedure, including the conditional force rule. -/
def EvidenceEntryCompliant (e : EvidenceEntryAssessment) : Prop :=
  Section3AMayEnter e ∧ Section3AEntryProcedureCompliant e

/-- Whole-Act aliases retain the public coverage vocabulary while
reusing the operative section 2A/2B reporting semantics. No parallel Boolean
reporting model is maintained here. -/
abbrev FunctionaryReportAssessment := Section2AReportFacts
abbrev FunctionaryReportCompliant := Section2ACompliant

abbrev AdultReportAssessment := Section2BReportFacts
abbrev AdultReportCompliant := Section2BCompliant

/-- Section 2A's functionary reporter is now represented by the
reporting-module identity link. These projections keep the whole-Act
qualification consumers aligned with that single canonical structure. -/
theorem section2a_linked_compliance_preserves_qualification
    (link : Section2AFunctionaryDefinitionLink)
    (h : Section2AFunctionaryDefinitionLinkedCompliant link) :
    IsFunctionary link.reporterQualification ∧
      Section2ACompliant link.facts :=
  ⟨h.2.2, h.1⟩

theorem section2a_linked_compliance_preserves_coherence
    (link : Section2AFunctionaryDefinitionLink)
    (h : Section2AFunctionaryDefinitionLinkedCompliant link) :
    (link.facts.reporterIsFunctionary ↔ IsFunctionary link.reporterQualification) :=
  ⟨fun _ => h.2.2, fun _ => h.1.1⟩


/-- When the medical-practitioner limb is the asserted section 1
functionary route, its imported Health Professions Act registration
qualification must support that route. Other functionary routes remain
independent. -/
def FunctionaryMedicalPractitionerRouteCoherent
    (functionary : FunctionaryQualification)
    (medicalPractitioner : MedicalPractitionerQualification) : Prop :=
  functionary.registeredMedicalPractitioner →
    (functionary.medicalPractitionerEvidence = some medicalPractitioner ∧
      IsDvaMedicalPractitioner medicalPractitioner)

/-- Section 2A reporter linkage with the imported medical-practitioner
definition made explicit for the medical-practitioner functionary route. -/
structure Section2AFunctionaryMedicalPractitionerDefinitionLink where
  functionaryLink : Section2AFunctionaryDefinitionLink
  medicalPractitioner : MedicalPractitionerQualification

def Section2AFunctionaryMedicalPractitionerDefinitionLinkedCompliant
    (link : Section2AFunctionaryMedicalPractitionerDefinitionLink) : Prop :=
  Section2AFunctionaryDefinitionLinkedCompliant link.functionaryLink ∧
  FunctionaryMedicalPractitionerRouteCoherent
    link.functionaryLink.reporterQualification link.medicalPractitioner

theorem section2a_medical_practitioner_functionary_requires_hpa_registration
    (link : Section2AFunctionaryMedicalPractitionerDefinitionLink)
    (h : Section2AFunctionaryMedicalPractitionerDefinitionLinkedCompliant link)
    (hRoute :
      link.functionaryLink.reporterQualification.registeredMedicalPractitioner) :
    IsDvaMedicalPractitioner link.medicalPractitioner :=
  (h.2 hRoute).2


/-- The direct social-worker functionary route must satisfy the DVA's
incorporated Social Service Professions Act registration definition. -/
def FunctionarySocialWorkerRouteCoherent
    (functionary : FunctionaryQualification)
    (socialWorker : SocialWorkerQualification) : Prop :=
  functionary.qualifiesAsSocialWorker →
    (functionary.socialWorkerEvidence = some socialWorker ∧
      IsDvaSocialWorker socialWorker)

structure Section2AFunctionarySocialWorkerDefinitionLink where
  functionaryLink : Section2AFunctionaryDefinitionLink
  socialWorker : SocialWorkerQualification

def Section2AFunctionarySocialWorkerDefinitionLinkedCompliant
    (link : Section2AFunctionarySocialWorkerDefinitionLink) : Prop :=
  Section2AFunctionaryDefinitionLinkedCompliant link.functionaryLink ∧
  FunctionarySocialWorkerRouteCoherent
    link.functionaryLink.reporterQualification link.socialWorker

theorem section2a_social_worker_functionary_requires_registration
    (link : Section2AFunctionarySocialWorkerDefinitionLink)
    (h : Section2AFunctionarySocialWorkerDefinitionLinkedCompliant link)
    (hRoute : link.functionaryLink.reporterQualification.qualifiesAsSocialWorker) :
    IsDvaSocialWorker link.socialWorker :=
  (h.2 hRoute).2


/-- The educator functionary route must satisfy the DVA's typed institution
and educational-activity definition, including its express activity scope. -/
def FunctionaryEducatorRouteCoherent
    (functionary : FunctionaryQualification)
    (educator : EducatorQualification) : Prop :=
  functionary.educator →
    (functionary.educatorEvidence = some educator ∧ IsDvaEducator educator)

structure Section2AFunctionaryEducatorDefinitionLink where
  functionaryLink : Section2AFunctionaryDefinitionLink
  educator : EducatorQualification

def Section2AFunctionaryEducatorDefinitionLinkedCompliant
    (link : Section2AFunctionaryEducatorDefinitionLink) : Prop :=
  Section2AFunctionaryDefinitionLinkedCompliant link.functionaryLink ∧
  FunctionaryEducatorRouteCoherent
    link.functionaryLink.reporterQualification link.educator

theorem section2a_educator_functionary_requires_statutory_qualification
    (link : Section2AFunctionaryEducatorDefinitionLink)
    (h : Section2AFunctionaryEducatorDefinitionLinkedCompliant link)
    (hRoute : link.functionaryLink.reporterQualification.educator) :
    IsDvaEducator link.educator :=
  (h.2 hRoute).2


/-- The direct care-giver functionary route must satisfy the DVA's
adult-age and alternative care-responsibility/substantial-contact limbs. -/
def FunctionaryCareGiverRouteCoherent
    (functionary : FunctionaryQualification)
    (careGiver : CareGiverQualification) : Prop :=
  functionary.careGiver →
    (functionary.careGiverEvidence = some careGiver ∧ IsDvaCareGiver careGiver)

structure Section2AFunctionaryCareGiverDefinitionLink where
  functionaryLink : Section2AFunctionaryDefinitionLink
  careGiver : CareGiverQualification

def Section2AFunctionaryCareGiverDefinitionLinkedCompliant
    (link : Section2AFunctionaryCareGiverDefinitionLink) : Prop :=
  Section2AFunctionaryDefinitionLinkedCompliant link.functionaryLink ∧
  FunctionaryCareGiverRouteCoherent
    link.functionaryLink.reporterQualification link.careGiver

theorem section2a_care_giver_functionary_requires_statutory_qualification
    (link : Section2AFunctionaryCareGiverDefinitionLink)
    (h : Section2AFunctionaryCareGiverDefinitionLinkedCompliant link)
    (hRoute : link.functionaryLink.reporterQualification.careGiver) :
    IsDvaCareGiver link.careGiver :=
  (h.2 hRoute).2


/-- Section 4(3): where the representative applicant relies on being a
functionary, that status must satisfy the section 1 qualification and match
the applicant identity recorded on the application. The alternative
material-interest route remains independent and does not invent a
functionary qualification. -/
structure Section4RepresentativeFunctionaryDefinitionLink where
  qualification : FunctionaryQualification
  qualificationIdentity : Nat
  facts : RepresentativeApplicationFacts

def Section4RepresentativeFunctionaryDefinitionLinkedCompliant
    (link : Section4RepresentativeFunctionaryDefinitionLink) : Prop :=
  RepresentativeApplicationPermitted link.facts ∧
    (link.facts.applicantIsFunctionary →
      (link.facts.applicantFunctionaryIdentity = some link.qualificationIdentity ∧
        IsFunctionary link.qualification))

theorem section4_functionary_applicant_requires_statutory_qualification
    (link : Section4RepresentativeFunctionaryDefinitionLink)
    (h : Section4RepresentativeFunctionaryDefinitionLinkedCompliant link)
    (hFunctionary : link.facts.applicantIsFunctionary) :
    IsFunctionary link.qualification :=
  (h.2 hFunctionary).2

theorem section4_functionary_applicant_requires_same_identity
    (link : Section4RepresentativeFunctionaryDefinitionLink)
    (h : Section4RepresentativeFunctionaryDefinitionLinkedCompliant link)
    (hFunctionary : link.facts.applicantIsFunctionary) :
    link.facts.applicantFunctionaryIdentity = some link.qualificationIdentity :=
  (h.2 hFunctionary).1


/-- Section 4(3) representative-applicant linkage with the imported
medical-practitioner definition applied whenever that is the functionary
route relied upon. The material-interest alternative remains unaffected. -/
structure Section4RepresentativeMedicalPractitionerDefinitionLink where
  functionaryLink : Section4RepresentativeFunctionaryDefinitionLink
  medicalPractitioner : MedicalPractitionerQualification

def Section4RepresentativeMedicalPractitionerDefinitionLinkedCompliant
    (link : Section4RepresentativeMedicalPractitionerDefinitionLink) : Prop :=
  Section4RepresentativeFunctionaryDefinitionLinkedCompliant link.functionaryLink ∧
  (link.functionaryLink.facts.applicantIsFunctionary →
    FunctionaryMedicalPractitionerRouteCoherent
      link.functionaryLink.qualification link.medicalPractitioner)

theorem section4_medical_practitioner_functionary_requires_hpa_registration
    (link : Section4RepresentativeMedicalPractitionerDefinitionLink)
    (h : Section4RepresentativeMedicalPractitionerDefinitionLinkedCompliant link)
    (hFunctionary : link.functionaryLink.facts.applicantIsFunctionary)
    (hMedicalRoute :
      link.functionaryLink.qualification.registeredMedicalPractitioner) :
    IsDvaMedicalPractitioner link.medicalPractitioner :=
  (h.2 hFunctionary hMedicalRoute).2


structure Section4RepresentativeSocialWorkerDefinitionLink where
  functionaryLink : Section4RepresentativeFunctionaryDefinitionLink
  socialWorker : SocialWorkerQualification

def Section4RepresentativeSocialWorkerDefinitionLinkedCompliant
    (link : Section4RepresentativeSocialWorkerDefinitionLink) : Prop :=
  Section4RepresentativeFunctionaryDefinitionLinkedCompliant link.functionaryLink ∧
  (link.functionaryLink.facts.applicantIsFunctionary →
    FunctionarySocialWorkerRouteCoherent
      link.functionaryLink.qualification link.socialWorker)

theorem section4_social_worker_functionary_requires_registration
    (link : Section4RepresentativeSocialWorkerDefinitionLink)
    (h : Section4RepresentativeSocialWorkerDefinitionLinkedCompliant link)
    (hFunctionary : link.functionaryLink.facts.applicantIsFunctionary)
    (hSocialWorkerRoute :
      link.functionaryLink.qualification.qualifiesAsSocialWorker) :
    IsDvaSocialWorker link.socialWorker :=
  (h.2 hFunctionary hSocialWorkerRoute).2


structure Section4RepresentativeEducatorDefinitionLink where
  functionaryLink : Section4RepresentativeFunctionaryDefinitionLink
  educator : EducatorQualification

def Section4RepresentativeEducatorDefinitionLinkedCompliant
    (link : Section4RepresentativeEducatorDefinitionLink) : Prop :=
  Section4RepresentativeFunctionaryDefinitionLinkedCompliant link.functionaryLink ∧
  (link.functionaryLink.facts.applicantIsFunctionary →
    FunctionaryEducatorRouteCoherent
      link.functionaryLink.qualification link.educator)

theorem section4_educator_functionary_requires_statutory_qualification
    (link : Section4RepresentativeEducatorDefinitionLink)
    (h : Section4RepresentativeEducatorDefinitionLinkedCompliant link)
    (hFunctionary : link.functionaryLink.facts.applicantIsFunctionary)
    (hEducatorRoute : link.functionaryLink.qualification.educator) :
    IsDvaEducator link.educator :=
  (h.2 hFunctionary hEducatorRoute).2


structure Section4RepresentativeCareGiverDefinitionLink where
  functionaryLink : Section4RepresentativeFunctionaryDefinitionLink
  careGiver : CareGiverQualification

def Section4RepresentativeCareGiverDefinitionLinkedCompliant
    (link : Section4RepresentativeCareGiverDefinitionLink) : Prop :=
  Section4RepresentativeFunctionaryDefinitionLinkedCompliant link.functionaryLink ∧
  (link.functionaryLink.facts.applicantIsFunctionary →
    FunctionaryCareGiverRouteCoherent
      link.functionaryLink.qualification link.careGiver)

theorem section4_care_giver_functionary_requires_statutory_qualification
    (link : Section4RepresentativeCareGiverDefinitionLink)
    (h : Section4RepresentativeCareGiverDefinitionLinkedCompliant link)
    (hFunctionary : link.functionaryLink.facts.applicantIsFunctionary)
    (hCareGiverRoute : link.functionaryLink.qualification.careGiver) :
    IsDvaCareGiver link.careGiver :=
  (h.2 hFunctionary hCareGiverRoute).2

/-- The s 2A(1) designation route is reserved for an "other person":
it is not a substitute for one of the directly enumerated functionary
classes in s 1(1)(a). -/
def Section2AOtherPersonNotOtherwiseEnumerated
    (q : FunctionaryQualification) : Prop :=
  ¬ (q.registeredMedicalPractitioner ∨
    q.qualifiesAsSocialWorker ∨
    q.educator ∨
    q.careGiver ∨
    (q.healthCarePersonnelUnderNationalHealthAct ∧
      q.healthCarePersonnelCategoryDesignatedByDGHealthUnder18B) ∨
    (q.employedByPublicHealthEstablishment ∧
      q.publicHealthOfficialCategoryDesignatedByDGHealthUnder18B))

/-- Section 2A(1) Ministerial designation is tied to the section 1
Minister definition and to the effective-dated ministerial portfolio. The
same office-holder must issue the Gazette notice, and the same designated
person must be represented in the section 1 functionary qualification.
The two statutory designation alternatives remain distinct evidence inputs. -/
structure Section2AMinisterialDesignationDefinitionLink where
  minister : MinisterQualification
  designationDate : ResponsibilityDate
  ministerialPortfolio : DomesticViolenceActMinister
  functionary : FunctionaryQualification
  noticeIssuedByMinister : Prop
  noticePublishedInGazette : Prop
  sameMinisterAsIssuer : Prop
  sameDesignatedPersonAsFunctionary : Prop
  personBelongsToDesignatedClassOrCategory : Prop
  personEmployedByDesignatedClassOrCategoryOfEntities : Prop

def Section2AMinisterialDesignationDefinitionLinked
    (link : Section2AMinisterialDesignationDefinitionLink) : Prop :=
  IsDvaMinister link.minister ∧
  20230414 ≤ link.designationDate.code ∧
  link.ministerialPortfolio = ministerResponsibleOn link.designationDate ∧
  link.noticeIssuedByMinister ∧
  link.noticePublishedInGazette ∧
  link.sameMinisterAsIssuer ∧
  link.sameDesignatedPersonAsFunctionary ∧
  (link.personBelongsToDesignatedClassOrCategory ↔
    link.functionary.otherPersonInGazettedMinisterialClassOrCategoryUnder2A1) ∧
  (link.personEmployedByDesignatedClassOrCategoryOfEntities ↔
    link.functionary.otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1) ∧
  (link.personBelongsToDesignatedClassOrCategory ∨
    link.personEmployedByDesignatedClassOrCategoryOfEntities) ∧
  Section2AOtherPersonNotOtherwiseEnumerated link.functionary

theorem section2a_ministerial_designation_requires_statutory_minister
    (link : Section2AMinisterialDesignationDefinitionLink)
    (h : Section2AMinisterialDesignationDefinitionLinked link) :
    IsDvaMinister link.minister :=
  h.1

theorem section2a_ministerial_designation_requires_gazette_notice
    (link : Section2AMinisterialDesignationDefinitionLink)
    (h : Section2AMinisterialDesignationDefinitionLinked link) :
    link.noticePublishedInGazette :=
  h.2.2.2.2.1

theorem section2a_ministerial_designation_respects_effective_dated_portfolio
    (link : Section2AMinisterialDesignationDefinitionLink)
    (h : Section2AMinisterialDesignationDefinitionLinked link) :
    link.ministerialPortfolio = ministerResponsibleOn link.designationDate :=
  h.2.2.1

theorem section2a_ministerial_designation_yields_functionary
    (link : Section2AMinisterialDesignationDefinitionLink)
    (h : Section2AMinisterialDesignationDefinitionLinked link) :
    IsFunctionary link.functionary := by
  rcases h with ⟨_, _, _, _, _, _, _, hClass, hEmployment, hRoute, _⟩
  unfold IsFunctionary
  rcases hRoute with hPerson | hEmployee
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (hClass.mp hPerson)))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (hEmployment.mp hEmployee)))))))


/-- Section 4 clerk duties are attributable only to a person satisfying
the Act's incorporated clerk/assistant-clerk definition. -/
structure Section4ClerkDefinitionLink where
  qualification : ClerkQualification
  information : Section4ClerkInformationFacts
  repositoryCapture : Section4RepositoryCaptureFacts
  immediateSubmission : Section4ImmediateSubmissionFacts
  section4AProcessing : Option Section4AProcessingFacts

def Section4ClerkDefinitionLinkedCompliant
    (link : Section4ClerkDefinitionLink) : Prop :=
  IsDvaClerkOfCourt link.qualification ∧
  Section4ClerkInformationDuty link.information ∧
  Section4RepositoryCaptureComplete link.repositoryCapture ∧
  Section4ImmediateSubmissionCompliant link.immediateSubmission ∧
  (link.section4AProcessing.elim True Section4AProcessingCompliant)


/-- Section 4(7)(a): ties the document-level capture evidence to the
statutory clerk qualification and the existing capture-duty record. -/
structure Section4ClerkCaptureDefinitionLink where
  qualification : ClerkQualification
  captureFacts : Section4RepositoryCaptureFacts
  captureEvidence : Section4RepositoryCaptureEvidence
  clerkIdentity : Person

def Section4ClerkCaptureDefinitionLinkedCompliant
    (link : Section4ClerkCaptureDefinitionLink) : Prop :=
  IsDvaClerkOfCourt link.qualification ∧
  Section4RepositoryCaptureComplete link.captureFacts ∧
  link.captureEvidence.clerkIdentity = link.clerkIdentity ∧
  Section4RepositoryCaptureEvidenceComplete link.captureEvidence ∧
  (link.captureEvidence.application.eventOccurred →
    link.captureEvidence.application.captureDutySatisfied) ∧
  link.captureFacts.applicationCaptured =
    link.captureEvidence.application.captureDutySatisfied ∧
  link.captureFacts.supportingAffidavitsCaptured =
    (∀ item ∈ link.captureEvidence.supportingAffidavits,
      item.captureDutySatisfied) ∧
  link.captureFacts.otherPrescribedInformationCaptured =
    (∀ item ∈ link.captureEvidence.prescribedInformation,
      item.captureDutySatisfied)

theorem section4_capture_link_requires_qualified_clerk
    (link : Section4ClerkCaptureDefinitionLink)
    (h : Section4ClerkCaptureDefinitionLinkedCompliant link) :
    IsDvaClerkOfCourt link.qualification :=
  h.1

theorem section4_capture_link_requires_same_clerk_identity
    (link : Section4ClerkCaptureDefinitionLink)
    (h : Section4ClerkCaptureDefinitionLinkedCompliant link) :
    link.captureEvidence.clerkIdentity = link.clerkIdentity :=
  h.2.2.1


theorem section4_capture_link_matches_aggregate_document_flags
    (link : Section4ClerkCaptureDefinitionLink)
    (h : Section4ClerkCaptureDefinitionLinkedCompliant link) :
    link.captureFacts.applicationCaptured =
      link.captureEvidence.application.captureDutySatisfied ∧
    link.captureFacts.supportingAffidavitsCaptured =
      (∀ item ∈ link.captureEvidence.supportingAffidavits,
        item.captureDutySatisfied) ∧
    link.captureFacts.otherPrescribedInformationCaptured =
      (∀ item ∈ link.captureEvidence.prescribedInformation,
        item.captureDutySatisfied) := by
  rcases h with ⟨_, _, _, _, _, hApplication, hAffidavits, hInformation⟩
  exact ⟨hApplication, hAffidavits, hInformation⟩


/-- Combined section 4 clerk link: the existing application/information/
submission consumer and the document-specific capture qualification must
use the same statutory clerk and the same section 4 capture-duty record. -/
structure Section4ClerkDefinitionAndCaptureLink where
  existingDefinitionLink : Section4ClerkDefinitionLink
  captureDefinitionLink : Section4ClerkCaptureDefinitionLink

def Section4ClerkDefinitionAndCaptureLinkedCompliant
    (link : Section4ClerkDefinitionAndCaptureLink) : Prop :=
  Section4ClerkDefinitionLinkedCompliant link.existingDefinitionLink ∧
  Section4ClerkCaptureDefinitionLinkedCompliant link.captureDefinitionLink ∧
  link.existingDefinitionLink.qualification =
    link.captureDefinitionLink.qualification ∧
  link.existingDefinitionLink.repositoryCapture =
    link.captureDefinitionLink.captureFacts

theorem section4_combined_clerk_link_preserves_existing_duties
    (link : Section4ClerkDefinitionAndCaptureLink)
    (h : Section4ClerkDefinitionAndCaptureLinkedCompliant link) :
    Section4ClerkDefinitionLinkedCompliant link.existingDefinitionLink :=
  h.1

theorem section4_combined_clerk_link_uses_same_capture_record
    (link : Section4ClerkDefinitionAndCaptureLink)
    (h : Section4ClerkDefinitionAndCaptureLinkedCompliant link) :
    link.existingDefinitionLink.repositoryCapture =
      link.captureDefinitionLink.captureFacts :=
  h.2.2.2

/-- Section 4A(6)-(11): the notice lifecycle is consumed by the Whole-Act
actor map. The clerk identity and qualification are repeated at the link
boundary and must equal those carried by the lifecycle administration
record; this prevents a qualified but unrelated clerk from satisfying it. -/
structure Section4ANoticeLifecycleClerkDefinitionLink where
  qualification : ClerkQualification
  clerkIdentity : Nat
  lifecycle : Section4ANoticeLifecycleFacts

def Section4ANoticeLifecycleClerkDefinitionLinkedCompliant
    (link : Section4ANoticeLifecycleClerkDefinitionLink) : Prop :=
  Section4ANoticeLifecycleCompliant link.lifecycle ∧
    IsDvaClerkOfCourt link.qualification ∧
    link.lifecycle.clerkAdministration.qualification = link.qualification ∧
    link.lifecycle.clerkAdministration.clerkIdentity = link.clerkIdentity

theorem section4a_notice_lifecycle_requires_qualified_identified_clerk
    (link : Section4ANoticeLifecycleClerkDefinitionLink)
    (h : Section4ANoticeLifecycleClerkDefinitionLinkedCompliant link) :
    IsDvaClerkOfCourt link.lifecycle.clerkAdministration.qualification ∧
      link.lifecycle.clerkAdministration.clerkIdentity = link.clerkIdentity := by
  rcases h with ⟨_, hQualified, hQualificationSame, hIdentitySame⟩
  exact ⟨by rw [hQualificationSame]; exact hQualified, hIdentitySame⟩


/-- Section 4A(9) capture is joined to the same lifecycle and clerk
identity as the notice-administration duties. -/
structure Section4ANoticeLifecycleCaptureLink where
  lifecycleLink : Section4ANoticeLifecycleClerkDefinitionLink
  captureEvidence : Section4ACaptureEvidence

def Section4ANoticeLifecycleCaptureLinkedCompliant
    (link : Section4ANoticeLifecycleCaptureLink) : Prop :=
  Section4ANoticeLifecycleClerkDefinitionLinkedCompliant
    link.lifecycleLink ∧
  Section4ACaptureEvidenceComplete
    link.lifecycleLink.lifecycle.clerkAdministration
    link.captureEvidence ∧
  link.captureEvidence.clerkIdentity = link.lifecycleLink.clerkIdentity

theorem section4a_capture_link_preserves_lifecycle_clerk
    (link : Section4ANoticeLifecycleCaptureLink)
    (h : Section4ANoticeLifecycleCaptureLinkedCompliant link) :
    IsDvaClerkOfCourt
      link.lifecycleLink.lifecycle.clerkAdministration.qualification :=
  (section4a_notice_lifecycle_requires_qualified_identified_clerk
    link.lifecycleLink h.1).1


/-- Section 4A(4)-(11): the same statutory clerk performs the
subsection (4) application submission and the later notice-administration
duties. This composite link preserves the existing section 4 and notice
lifecycle checks while binding their clerk qualification and correlation
identity to one actor. -/
structure Section4AClerkContinuityLink where
  section4Clerk : Section4ClerkDefinitionLink
  processing : Section4AProcessingFacts
  noticeLifecycle : Section4ANoticeLifecycleClerkDefinitionLink

def Section4AClerkContinuityLinkedCompliant
    (link : Section4AClerkContinuityLink) : Prop :=
  Section4ClerkDefinitionLinkedCompliant link.section4Clerk ∧
    Section4AProcessingCompliant link.processing ∧
    Section4ANoticeLifecycleClerkDefinitionLinkedCompliant
      link.noticeLifecycle ∧
    link.noticeLifecycle.qualification = link.section4Clerk.qualification ∧
    link.section4Clerk.section4AProcessing = some link.processing ∧
    link.processing.clerkIdentity = link.noticeLifecycle.clerkIdentity

theorem section4a_continuity_requires_same_qualified_clerk
    (link : Section4AClerkContinuityLink)
    (h : Section4AClerkContinuityLinkedCompliant link) :
    IsDvaClerkOfCourt
        link.noticeLifecycle.lifecycle.clerkAdministration.qualification ∧
      link.noticeLifecycle.lifecycle.clerkAdministration.qualification =
        link.section4Clerk.qualification ∧
      link.processing.clerkIdentity =
        link.noticeLifecycle.lifecycle.clerkAdministration.clerkIdentity := by
  rcases h with
    ⟨hSection4, _, hLifecycle, hQualificationSame, _, hIdentitySame⟩
  rcases hLifecycle with ⟨_, _, hLifecycleQualificationSame,
    hLifecycleIdentitySame⟩
  refine ⟨?_, hLifecycleQualificationSame.trans hQualificationSame,
    hIdentitySame.trans hLifecycleIdentitySame.symm⟩
  rw [hLifecycleQualificationSame, hQualificationSame]
  exact hSection4.1

theorem section4a_continuity_rejects_different_clerk_identity
    (link : Section4AClerkContinuityLink)
    (hDifferent : link.processing.clerkIdentity ≠
      link.noticeLifecycle.clerkIdentity) :
    ¬ Section4AClerkContinuityLinkedCompliant link := by
  intro h
  exact hDifferent h.2.2.2.2.2

/-- Sections 5(7)-(8): the clerk's post-service capture, notification,
complainant service and police-forwarding duties retain the s 1 actor
qualification, including the assistant-clerk alternative. -/
structure Section5ClerkDefinitionLink where
  qualification : ClerkQualification
  clerkIdentity : Person
  respondentService : Section5PostRespondentService
  policeForwarding : Section5PoliceForwarding

def Section5ClerkDefinitionLinkedCompliant
    (link : Section5ClerkDefinitionLink) : Prop :=
  IsDvaClerkOfCourt link.qualification ∧
  Section5PostRespondentServiceCompliant link.respondentService ∧
  Section5PoliceForwardingCompliant link.policeForwarding


/-- Sections 5(7)-(8): each post-service return is a separate repository
event, attributable to the same identified, qualified clerk. -/
structure Section5CaptureEvidence where
  clerkIdentity : Person
  respondentReturn : DvaCaptureEventEvidence
  complainantReturn : DvaCaptureEventEvidence

def Section5CaptureEvidenceComplete
    (respondentService : Section5PostRespondentService)
    (policeForwarding : Section5PoliceForwarding)
    (e : Section5CaptureEvidence) : Prop :=
  (respondentService.respondentServiceCompletedOrReturnReceived →
    (e.respondentReturn.statutorySection = sectionRef 5 ∧
      e.respondentReturn.responsibleActor = e.clerkIdentity ∧
      e.respondentReturn.eventOccurred ∧
      DvaCaptureEventEvidenceCompliant e.respondentReturn ∧
      respondentService.returnOfServiceCaptured =
        e.respondentReturn.captureDutySatisfied)) ∧
  (policeForwarding.complainantServiceCompletedOrReturnReceived →
    (e.complainantReturn.statutorySection = sectionRef 5 ∧
      e.complainantReturn.responsibleActor = e.clerkIdentity ∧
      e.complainantReturn.eventOccurred ∧
      DvaCaptureEventEvidenceCompliant e.complainantReturn ∧
      policeForwarding.complainantServiceReturnCaptured =
        e.complainantReturn.captureDutySatisfied))

structure Section5ClerkDefinitionAndCaptureLink where
  existingDefinitionLink : Section5ClerkDefinitionLink
  captureEvidence : Section5CaptureEvidence

def Section5ClerkDefinitionAndCaptureLinkedCompliant
    (link : Section5ClerkDefinitionAndCaptureLink) : Prop :=
  Section5ClerkDefinitionLinkedCompliant link.existingDefinitionLink ∧
  Section5CaptureEvidenceComplete
    link.existingDefinitionLink.respondentService
    link.existingDefinitionLink.policeForwarding
    link.captureEvidence ∧
  link.captureEvidence.clerkIdentity =
    link.existingDefinitionLink.clerkIdentity

theorem section5_capture_link_preserves_clerk_qualification
    (link : Section5ClerkDefinitionAndCaptureLink)
    (h : Section5ClerkDefinitionAndCaptureLinkedCompliant link) :
    IsDvaClerkOfCourt link.existingDefinitionLink.qualification :=
  h.1.1


/-- The Nat fields below are opaque correlation tokens, not real-world identity proof.
Section 8(3): the clerk who issues a second or further warrant
must satisfy the section 1 clerk/assistant-clerk definition. The identity
gate activates only when the prescribed affidavit and protective-need
statement are filed and the existing warrant has been executed and
cancelled, or lost or destroyed. -/
structure Section8ReplacementWarrantClerkDefinitionLink where
  qualification : ClerkQualification
  facts : Section8ReplacementWarrantFacts
  qualificationClerkIdentity : Nat

def Section8ReplacementWarrantClerkDefinitionLinkedCompliant
    (link : Section8ReplacementWarrantClerkDefinitionLink) : Prop :=
  Section8ReplacementWarrantDuty link.facts ∧
    ((link.facts.prescribedAffidavitFiled ∧
      link.facts.statesWarrantRequiredForProtection ∧
      (link.facts.existingWarrantExecutedAndCancelled ∨
        link.facts.existingWarrantLostOrDestroyed)) →
      (link.qualificationClerkIdentity = link.facts.issuerClerkIdentity ∧
        IsDvaClerkOfCourt link.qualification))

theorem section8_replacement_warrant_requires_statutory_clerk
    (link : Section8ReplacementWarrantClerkDefinitionLink)
    (h : Section8ReplacementWarrantClerkDefinitionLinkedCompliant link)
    (hTrigger :
      link.facts.prescribedAffidavitFiled ∧
      link.facts.statesWarrantRequiredForProtection ∧
      (link.facts.existingWarrantExecutedAndCancelled ∨
        link.facts.existingWarrantLostOrDestroyed)) :
    IsDvaClerkOfCourt link.qualification :=
  (h.2 hTrigger).2


/-- The Nat fields below are opaque correlation tokens, not real-world identity proof.
Section 9(2): for a weapon within paragraph (a) of the statutory
weapon definition, the court directs the clerk to refer the evidentiary
record to the station commander. The actor link is conditional on that
weapon class; it does not impose the firearm/arm referral route on other
weapons. -/
structure Section9CustodyClerkDefinitionLink where
  qualification : ClerkQualification
  custody : Section9CustodyFacts
  qualificationClerkIdentity : Nat

def Section9CustodyClerkDefinitionLinkedCompliant
    (link : Section9CustodyClerkDefinitionLink) : Prop :=
  Section9CustodyCompliant link.custody ∧
    match link.custody.weaponClass with
    | .firearmOrArmUnderFirearmsControlAct =>
        link.qualificationClerkIdentity = link.custody.referralClerkIdentity ∧
          IsDvaClerkOfCourt link.qualification
    | .otherWeapon => True

/-- The Nat fields below are opaque correlation tokens, not real-world identity proof.
Section 9(4)(a): after a final protection order, the clerk's notice to
the station commander and National Commissioner must be both timely and in
the prescribed manner, and attributable to a qualified statutory clerk. -/
structure Section9FinalOrderClerkDefinitionLink where
  qualification : ClerkQualification
  review : Section9FinalOrderFirearmReview
  qualificationClerkIdentity : Nat

def Section9FinalOrderClerkDefinitionLinkedCompliant
    (link : Section9FinalOrderClerkDefinitionLink) : Prop :=
  Section9FinalOrderFirearmReviewDuty link.review ∧
    (link.review.finalProtectionOrderIssued →
      (link.qualificationClerkIdentity = link.review.notifierClerkIdentity ∧
        IsDvaClerkOfCourt link.qualification))

theorem section9_custody_clerk_route_requires_statutory_qualification
    (link : Section9CustodyClerkDefinitionLink)
    (h : Section9CustodyClerkDefinitionLinkedCompliant link)
    (hFirearmOrArm :
      link.custody.weaponClass = .firearmOrArmUnderFirearmsControlAct) :
    IsDvaClerkOfCourt link.qualification := by
  cases hClass : link.custody.weaponClass with
  | firearmOrArmUnderFirearmsControlAct =>
      have hQualified :
          link.qualificationClerkIdentity = link.custody.referralClerkIdentity ∧
            IsDvaClerkOfCourt link.qualification := by
        simpa [hClass] using h.2
      exact hQualified.2
  | otherWeapon =>
      simp [hClass] at hFirearmOrArm

theorem section9_final_order_clerk_route_requires_statutory_qualification
    (link : Section9FinalOrderClerkDefinitionLink)
    (h : Section9FinalOrderClerkDefinitionLinkedCompliant link)
    (hFinalOrder : link.review.finalProtectionOrderIssued) :
    IsDvaClerkOfCourt link.qualification :=
  (h.2 hFinalOrder).2


/-- Section 10(3): the clerk's notification duty following variation or
setting aside is linked to the statutory clerk qualification. -/
structure Section10ClerkDefinitionLink where
  qualification : ClerkQualification
  outcome : Section10OutcomeAdministration

def Section10ClerkDefinitionLinkedCompliant
    (link : Section10ClerkDefinitionLink) : Prop :=
  Section10OutcomeAdministrationDuty link.outcome ∧
    (link.outcome.orderVariedOrSetAside →
      IsDvaClerkOfCourt link.qualification)

/-- Section 13(1)(a): when the selected service actor is the clerk, that
actor must satisfy the section 1 clerk definition. Sheriff and peace-officer
routes remain independently available. -/
structure Section13ClerkDefinitionLink where
  qualification : ClerkQualification
  service : Section13ServiceFacts

def Section13ClerkDefinitionLinkedCompliant
    (link : Section13ClerkDefinitionLink) : Prop :=
  (link.service.actor = .clerkOfCourt →
    IsDvaClerkOfCourt link.qualification) ∧
  Section13ServiceCompliant link.service

theorem section4_clerk_link_preserves_statutory_qualification
    (link : Section4ClerkDefinitionLink)
    (h : Section4ClerkDefinitionLinkedCompliant link) :
    IsDvaClerkOfCourt link.qualification :=
  h.1

theorem section5_clerk_link_preserves_statutory_qualification
    (link : Section5ClerkDefinitionLink)
    (h : Section5ClerkDefinitionLinkedCompliant link) :
    IsDvaClerkOfCourt link.qualification :=
  h.1

theorem section10_clerk_link_preserves_statutory_qualification
    (link : Section10ClerkDefinitionLink)
    (h : Section10ClerkDefinitionLinkedCompliant link)
    (hOutcome : link.outcome.orderVariedOrSetAside) :
    IsDvaClerkOfCourt link.qualification :=
  h.2 hOutcome

theorem section13_clerk_route_requires_statutory_qualification
    (link : Section13ClerkDefinitionLink)
    (h : Section13ClerkDefinitionLinkedCompliant link)
    (hClerk : link.service.actor = .clerkOfCourt) :
    IsDvaClerkOfCourt link.qualification :=
  h.1 hClerk


/-- Section 13(1)(a): when the selected service actor is a sheriff, that
actor must satisfy the DVA's incorporated sheriff/acting-sheriff definition. -/
structure Section13SheriffDefinitionLink where
  qualification : SheriffQualification
  service : Section13ServiceFacts

def Section13SheriffDefinitionLinkedCompliant
    (link : Section13SheriffDefinitionLink) : Prop :=
  (link.service.actor = .sheriff →
    IsDvaSheriff link.qualification) ∧
  Section13ServiceCompliant link.service

theorem section13_sheriff_route_requires_statutory_qualification
    (link : Section13SheriffDefinitionLink)
    (h : Section13SheriffDefinitionLinkedCompliant link)
    (hSheriff : link.service.actor = .sheriff) :
    IsDvaSheriff link.qualification :=
  h.1 hSheriff

/-- Section 13(1)(a): when the selected service actor is a peace officer,
the actor must satisfy the DVA's incorporated CPA definition. -/
structure Section13PeaceOfficerDefinitionLink where
  qualification : PeaceOfficerQualification
  service : Section13ServiceFacts

def Section13PeaceOfficerDefinitionLinkedCompliant
    (link : Section13PeaceOfficerDefinitionLink) : Prop :=
  (link.service.actor = .peaceOfficer →
    IsDvaPeaceOfficer link.qualification) ∧
  Section13ServiceCompliant link.service

theorem section13_peace_officer_route_requires_statutory_qualification
    (link : Section13PeaceOfficerDefinitionLink)
    (h : Section13PeaceOfficerDefinitionLinkedCompliant link)
    (hPeaceOfficer : link.service.actor = .peaceOfficer) :
    IsDvaPeaceOfficer link.qualification :=
  h.1 hPeaceOfficer



/-- Section 3(1)-(2): the peace-officer identity is stored on the
arrest operation record and explicitly joined to the section 1 qualification.
The two arrest thresholds remain separate. -/
structure Section3ArrestDefinitionLink where
  facts : Section3ArrestFacts
  qualification : PeaceOfficerQualification
  qualificationIdentity : Nat

def Section3ArrestDefinitionLinkedCompliant
    (link : Section3ArrestDefinitionLink) : Prop :=
  link.facts.peaceOfficer →
    (link.qualificationIdentity = link.facts.peaceOfficerIdentity ∧
      IsDvaPeaceOfficer link.qualification)

def Section3MayArrestDefinitionLinkedPermitted
    (link : Section3ArrestDefinitionLink) : Prop :=
  Section3MayArrest link.facts ∧
    Section3ArrestDefinitionLinkedCompliant link

def Section3MustArrestDefinitionLinkedRequired
    (link : Section3ArrestDefinitionLink) : Prop :=
  Section3MustArrest link.facts ∧
    Section3ArrestDefinitionLinkedCompliant link

theorem section3_discretionary_arrest_requires_qualified_peace_officer
    (link : Section3ArrestDefinitionLink)
    (h : Section3MayArrestDefinitionLinkedPermitted link) :
    IsDvaPeaceOfficer link.qualification :=
  (h.2 h.1.1).2

theorem section3_mandatory_arrest_requires_qualified_peace_officer
    (link : Section3ArrestDefinitionLink)
    (h : Section3MustArrestDefinitionLinkedRequired link) :
    IsDvaPeaceOfficer link.qualification :=
  (h.2 h.1.1).2

theorem section3_arrest_requires_same_qualified_peace_officer_identity
    (link : Section3ArrestDefinitionLink)
    (h : Section3ArrestDefinitionLinkedCompliant link)
    (hActor : link.facts.peaceOfficer) :
    link.qualificationIdentity = link.facts.peaceOfficerIdentity ∧
      IsDvaPeaceOfficer link.qualification :=
  h hActor

theorem section3_arrest_rejects_identity_mismatch
    (link : Section3ArrestDefinitionLink)
    (h : Section3ArrestDefinitionLinkedCompliant link)
    (hActor : link.facts.peaceOfficer)
    (hMismatch :
      link.qualificationIdentity ≠ link.facts.peaceOfficerIdentity) : False :=
  hMismatch ((h hActor).1)

/-- Section 3(3): the responding non-SAPS peace officer's identity is stored
on the assistance operation record and joined to the section 1 qualification.
The response and non-SAPS conditions remain in the source model. -/
structure Section3AssistanceDefinitionLink where
  facts : Section3AssistanceFacts
  qualification : PeaceOfficerQualification
  qualificationIdentity : Nat

def Section3AssistanceDefinitionLinkedCompliant
    (link : Section3AssistanceDefinitionLink) : Prop :=
  Section3AssistanceCompliant link.facts ∧
    (link.facts.peaceOfficer →
      (link.qualificationIdentity = link.facts.peaceOfficerIdentity ∧
        IsDvaPeaceOfficer link.qualification))

theorem section3_assistance_requires_qualified_peace_officer
    (link : Section3AssistanceDefinitionLink)
    (h : Section3AssistanceDefinitionLinkedCompliant link) :
    IsDvaPeaceOfficer link.qualification :=
  (h.2 h.1.1).2

theorem section3_assistance_requires_same_qualified_peace_officer_identity
    (link : Section3AssistanceDefinitionLink)
    (h : Section3AssistanceDefinitionLinkedCompliant link) :
    link.qualificationIdentity = link.facts.peaceOfficerIdentity ∧
      IsDvaPeaceOfficer link.qualification :=
  h.2 h.1.1

theorem section3_assistance_rejects_identity_mismatch
    (link : Section3AssistanceDefinitionLink)
    (h : Section3AssistanceDefinitionLinkedCompliant link)
    (hMismatch :
      link.qualificationIdentity ≠ link.facts.peaceOfficerIdentity) : False :=
  hMismatch ((h.2 h.1.1).1)


/-- Section 3(3) is not a freestanding assistance duty for every peace
officer. Its actor is the peace officer contemplated in section 3(1) or (2).
The linked facts represent the statutory circumstances/route that identify
that officer; they do not assert that an arrest was actually effected. The
link requires the same officer and incident identities across the assessment
and assistance records. -/
structure Section3AssistanceArrestLink where
  assistance : Section3AssistanceDefinitionLink
  arrestFacts : Section3ArrestFacts

def Section3AssistanceArrestLinkedCompliant
    (link : Section3AssistanceArrestLink) : Prop :=
  Section3AssistanceDefinitionLinkedCompliant link.assistance ∧
    (Section3MayArrest link.arrestFacts ∨ Section3MustArrest link.arrestFacts) ∧
    link.assistance.facts.peaceOfficerIdentity =
      link.arrestFacts.peaceOfficerIdentity ∧
    (∃ incidentIdentity,
      link.assistance.facts.incidentIdentity = some incidentIdentity ∧
      link.arrestFacts.incidentIdentity = some incidentIdentity)

theorem section3_assistance_actor_is_contemplated_in_subsection_one_or_two
    (link : Section3AssistanceArrestLink)
    (h : Section3AssistanceArrestLinkedCompliant link) :
    Section3MayArrest link.arrestFacts ∨ Section3MustArrest link.arrestFacts :=
  h.2.1

theorem section3_assistance_and_arrest_share_officer_identity
    (link : Section3AssistanceArrestLink)
    (h : Section3AssistanceArrestLinkedCompliant link) :
    link.assistance.facts.peaceOfficerIdentity =
      link.arrestFacts.peaceOfficerIdentity :=
  h.2.2.1

theorem section3_assistance_and_arrest_share_incident_identity
    (link : Section3AssistanceArrestLink)
    (h : Section3AssistanceArrestLinkedCompliant link) :
    ∃ incidentIdentity,
      link.assistance.facts.incidentIdentity = some incidentIdentity ∧
      link.arrestFacts.incidentIdentity = some incidentIdentity :=
  h.2.2.2

theorem section3_assistance_rejects_different_arresting_officer
    (link : Section3AssistanceArrestLink)
    (h : Section3AssistanceArrestLinkedCompliant link)
    (hMismatch : link.assistance.facts.peaceOfficerIdentity ≠
      link.arrestFacts.peaceOfficerIdentity) : False :=
  hMismatch h.2.2.1

theorem section3_assistance_rejects_different_incident
    (link : Section3AssistanceArrestLink)
    (h : Section3AssistanceArrestLinkedCompliant link)
    (hMismatch :
      link.assistance.facts.incidentIdentity ≠
        link.arrestFacts.incidentIdentity) : False := by
  rcases h.2.2.2 with ⟨incidentIdentity, hAssistance, hArrest⟩
  exact hMismatch (hAssistance.trans hArrest.symm)

/-- A service event under the Act is performed by one of the three
statutory actors. The selected actor's section 1 qualification is linked to
the same section 13 service facts; a peace officer additionally requires
identification by the court where the provision so directs. -/
structure DvaServiceActorDefinitionLink where
  service : Section13ServiceFacts
  clerkQualification : ClerkQualification
  sheriffQualification : SheriffQualification
  peaceOfficerQualification : PeaceOfficerQualification
  peaceOfficerIdentifiedByCourt : Prop

def DvaServiceActorDefinitionLinkedCompliant
    (link : DvaServiceActorDefinitionLink) : Prop :=
  Section13ServiceCompliant link.service ∧
    (link.service.actor = .clerkOfCourt →
      IsDvaClerkOfCourt link.clerkQualification) ∧
    (link.service.actor = .sheriff →
      IsDvaSheriff link.sheriffQualification) ∧
    (link.service.actor = .peaceOfficer →
      (IsDvaPeaceOfficer link.peaceOfficerQualification ∧
        link.peaceOfficerIdentifiedByCourt))

/-- Section 5(3)(a): the typed section 13 service event is the same
respondent-service event recorded in the interim service packet. This
prevents the aggregate authorised-actor flag from standing in for actor
identity or statutory qualification. -/
structure Section5InterimServiceDefinitionLink where
  packet : Section5InterimServicePacket
  actorQualification : DvaServiceActorDefinitionLink
  sameRespondentServiceEventAsPacket : Prop

def Section5InterimServiceDefinitionLinkedCompliant
    (link : Section5InterimServiceDefinitionLink) : Prop :=
  Section5InterimServiceCompliant link.packet ∧
    link.sameRespondentServiceEventAsPacket ∧
    DvaServiceActorDefinitionLinkedCompliant link.actorQualification

theorem section5_interim_service_clerk_requires_statutory_qualification
    (link : Section5InterimServiceDefinitionLink)
    (h : Section5InterimServiceDefinitionLinkedCompliant link)
    (hClerk : link.actorQualification.service.actor = .clerkOfCourt) :
    IsDvaClerkOfCourt link.actorQualification.clerkQualification :=
  h.2.2.2.1 hClerk

theorem section5_interim_service_sheriff_requires_statutory_qualification
    (link : Section5InterimServiceDefinitionLink)
    (h : Section5InterimServiceDefinitionLinkedCompliant link)
    (hSheriff : link.actorQualification.service.actor = .sheriff) :
    IsDvaSheriff link.actorQualification.sheriffQualification :=
  h.2.2.2.2.1 hSheriff

theorem section5_interim_service_peace_officer_requires_qualification_and_court_identification
    (link : Section5InterimServiceDefinitionLink)
    (h : Section5InterimServiceDefinitionLinkedCompliant link)
    (hPeaceOfficer : link.actorQualification.service.actor = .peaceOfficer) :
    IsDvaPeaceOfficer link.actorQualification.peaceOfficerQualification ∧
      link.actorQualification.peaceOfficerIdentifiedByCourt :=
  h.2.2.2.2.2 hPeaceOfficer

/-- Section 6(5): respondent and complainant service are separate events.
Each event carries its own selected actor and qualification; the explicit
correspondence propositions tie those events to the final-order
administration record. -/
structure Section6FinalOrderServiceDefinitionLink where
  administration : Section6FinalOrderAdministration
  respondentServiceActor : DvaServiceActorDefinitionLink
  complainantServiceActor : DvaServiceActorDefinitionLink
  respondentServiceIsFinalOrderService : Prop
  complainantServiceIsFinalOrderService : Prop

def Section6FinalOrderServiceDefinitionLinkedCompliant
    (link : Section6FinalOrderServiceDefinitionLink) : Prop :=
  Section6FinalOrderAdministrationCompliant link.administration ∧
    link.respondentServiceIsFinalOrderService ∧
    link.complainantServiceIsFinalOrderService ∧
    DvaServiceActorDefinitionLinkedCompliant link.respondentServiceActor ∧
    DvaServiceActorDefinitionLinkedCompliant link.complainantServiceActor

theorem section6_final_order_service_respondent_sheriff_qualified
    (link : Section6FinalOrderServiceDefinitionLink)
    (h : Section6FinalOrderServiceDefinitionLinkedCompliant link)
    (hSheriff : link.respondentServiceActor.service.actor = .sheriff) :
    IsDvaSheriff link.respondentServiceActor.sheriffQualification :=
  h.2.2.2.1.2.2.1 hSheriff

theorem section6_final_order_service_complainant_peace_officer_qualified_and_identified
    (link : Section6FinalOrderServiceDefinitionLink)
    (h : Section6FinalOrderServiceDefinitionLinkedCompliant link)
    (hPeaceOfficer : link.complainantServiceActor.service.actor = .peaceOfficer) :
    IsDvaPeaceOfficer link.complainantServiceActor.peaceOfficerQualification ∧
      link.complainantServiceActor.peaceOfficerIdentifiedByCourt :=
  h.2.2.2.2.2.2.2 hPeaceOfficer


/-- The Nat fields below are opaque correlation tokens, not real-world identity proof.
Section 6(6)(a): the clerk responsible for immediately forwarding
certified copies of the final order and original warrant to the complainant's
chosen police station must satisfy the section 1 clerk/assistant-clerk
qualification. This is distinct from party service and from repository
capture under s 6(6)(b). -/
structure Section6ClerkForwardingDefinitionLink where
  qualification : ClerkQualification
  administration : Section6FinalOrderAdministration
  qualificationClerkIdentity : Nat

def Section6ClerkForwardingDefinitionLinkedCompliant
    (link : Section6ClerkForwardingDefinitionLink) : Prop :=
  Section6FinalOrderAdministrationCompliant link.administration ∧
    (link.administration.finalOrderIssued →
      (link.qualificationClerkIdentity = link.administration.forwardingClerkIdentity ∧
        IsDvaClerkOfCourt link.qualification ∧
        link.administration.orderAndWarrantForwardedImmediatelyToChosenPoliceStation))

theorem section6_clerk_forwarding_requires_qualified_clerk
    (link : Section6ClerkForwardingDefinitionLink)
    (h : Section6ClerkForwardingDefinitionLinkedCompliant link)
    (hIssued : link.administration.finalOrderIssued) :
    IsDvaClerkOfCourt link.qualification :=
  (h.2 hIssued).2.1

theorem section6_clerk_forwarding_is_linked_to_issued_final_order
    (link : Section6ClerkForwardingDefinitionLink)
    (h : Section6ClerkForwardingDefinitionLinkedCompliant link)
    (hIssued : link.administration.finalOrderIssued) :
    link.qualificationClerkIdentity = link.administration.forwardingClerkIdentity ∧
      link.administration.orderAndWarrantForwardedImmediatelyToChosenPoliceStation :=
  ⟨(h.2 hIssued).1, (h.2 hIssued).2.2⟩


/-- Section 6(6)(b): final order, warrant and each service-return document
are separately tied to the final-order event and the same qualified clerk
who administers the section 6(6) forwarding record. -/
structure Section6CaptureEvidence where
  clerkIdentity : Person
  finalOrder : DvaCaptureEventEvidence
  warrant : DvaCaptureEventEvidence
  respondentServiceReturn : DvaCaptureEventEvidence
  complainantServiceReturnCount : Nat
  complainantServiceReturns : List DvaCaptureEventEvidence

def Section6CaptureEvidenceComplete
    (administration : Section6FinalOrderAdministration)
    (e : Section6CaptureEvidence) : Prop :=
  administration.finalOrderIssued →
    (e.finalOrder.statutorySection = sectionRef 6 ∧
      e.finalOrder.responsibleActor = e.clerkIdentity ∧
      e.finalOrder.eventOccurred ∧ DvaCaptureEventEvidenceCompliant e.finalOrder ∧
      administration.finalOrderCaptured =
        e.finalOrder.captureDutySatisfied ∧
      e.warrant.statutorySection = sectionRef 6 ∧
      e.warrant.responsibleActor = e.clerkIdentity ∧
      e.warrant.eventOccurred ∧ DvaCaptureEventEvidenceCompliant e.warrant ∧
      administration.warrantCaptured = e.warrant.captureDutySatisfied ∧
      e.respondentServiceReturn.statutorySection = sectionRef 6 ∧
      e.respondentServiceReturn.responsibleActor = e.clerkIdentity ∧
      e.respondentServiceReturn.eventOccurred ∧
      DvaCaptureEventEvidenceCompliant e.respondentServiceReturn ∧
      administration.respondentServiceReturnCaptured =
        e.respondentServiceReturn.captureDutySatisfied ∧
      0 < e.complainantServiceReturnCount ∧
      e.complainantServiceReturns.length =
        e.complainantServiceReturnCount ∧
      (∀ item ∈ e.complainantServiceReturns,
        item.statutorySection = sectionRef 6 ∧
        item.responsibleActor = e.clerkIdentity ∧
        item.eventOccurred ∧ DvaCaptureEventEvidenceCompliant item) ∧
      (administration.complainantServiceReturnsCaptured ↔
        (∀ item ∈ e.complainantServiceReturns,
          item.captureDutySatisfied)))

structure Section6ClerkDefinitionAndCaptureLink where
  forwardingLink : Section6ClerkForwardingDefinitionLink
  captureEvidence : Section6CaptureEvidence

def Section6ClerkDefinitionAndCaptureLinkedCompliant
    (link : Section6ClerkDefinitionAndCaptureLink) : Prop :=
  Section6ClerkForwardingDefinitionLinkedCompliant link.forwardingLink ∧
  Section6CaptureEvidenceComplete
    link.forwardingLink.administration link.captureEvidence ∧
  link.captureEvidence.clerkIdentity =
    link.forwardingLink.administration.forwardingClerkIdentity

theorem section6_capture_link_preserves_clerk_qualification
    (link : Section6ClerkDefinitionAndCaptureLink)
    (h : Section6ClerkDefinitionAndCaptureLinkedCompliant link)
    (hIssued : link.forwardingLink.administration.finalOrderIssued) :
    IsDvaClerkOfCourt link.forwardingLink.qualification :=
  (h.1.2 hIssued).2.1



/-- The Nat fields below are opaque correlation tokens, not real-world identity proof.
Section 6(2A)(a): the clerk who notifies the complainant
(and, where both parties were absent, the respondent) of the extended
interim-order return date must satisfy the section 1 clerk definition. -/
structure Section6MandatoryExtensionClerkDefinitionLink where
  qualification : ClerkQualification
  facts : Section6MandatoryExtensionNoticeFacts
  qualificationClerkIdentity : Nat

def Section6MandatoryExtensionClerkDefinitionLinkedCompliant
    (link : Section6MandatoryExtensionClerkDefinitionLink) : Prop :=
  Section6MandatoryExtensionNoticeCompliant link.facts ∧
    (¬ link.facts.complainantAppeared →
      (link.qualificationClerkIdentity = link.facts.notificationClerkIdentity ∧
        IsDvaClerkOfCourt link.qualification))

theorem section6_mandatory_extension_notice_requires_qualified_clerk
    (link : Section6MandatoryExtensionClerkDefinitionLink)
    (h : Section6MandatoryExtensionClerkDefinitionLinkedCompliant link)
    (hTriggered : ¬ link.facts.complainantAppeared) :
    IsDvaClerkOfCourt link.qualification :=
  (h.2 hTriggered).2

/-- Section 6(2B)(b): the clerk who notifies both parties of a new
return date for oral evidence must satisfy the section 1 clerk definition.
No clerk-notification gate is imposed on the discharge branch. -/
structure Section6DiscretionaryNewDateClerkDefinitionLink where
  qualification : ClerkQualification
  facts : Section6DiscretionaryNewDateNoticeFacts
  qualificationClerkIdentity : Nat

def Section6DiscretionaryNewDateClerkDefinitionLinkedCompliant
    (link : Section6DiscretionaryNewDateClerkDefinitionLink) : Prop :=
  Section6DiscretionaryNewDateNoticeCompliant link.facts ∧
    (link.facts.disposition = some .newReturnDateForOralEvidence →
      (link.qualificationClerkIdentity = link.facts.notificationClerkIdentity ∧
        IsDvaClerkOfCourt link.qualification))

theorem section6_new_return_date_notice_requires_qualified_clerk
    (link : Section6DiscretionaryNewDateClerkDefinitionLink)
    (h : Section6DiscretionaryNewDateClerkDefinitionLinkedCompliant link)
    (hNewDate :
      link.facts.disposition = some .newReturnDateForOralEvidence) :
    IsDvaClerkOfCourt link.qualification :=
  (h.2 hNewDate).2

/-- Section 5B(1): the statutory “disclose by means of an electronic
communications service” definition is linked to the electronic communication
whose disclosure the court is empowered to investigate. -/
structure Section5BElectronicDisclosureDefinitionLink where
  disclosure : ElectronicDisclosureFacts
  directionGateway : Section5BDirectionGateway

def Section5BElectronicDisclosureDefinitionLinkCoherent
    (link : Section5BElectronicDisclosureDefinitionLink) : Prop :=
  link.directionGateway.electronicCommunicationUsedToCommitDomesticViolence ↔
    link.disclosure.isElectronicCommunication

def Section5BElectronicDisclosureLinkedDirectionPermitted
    (link : Section5BElectronicDisclosureDefinitionLink) : Prop :=
  Section5BElectronicDisclosureDefinitionLinkCoherent link ∧
  IsDvaElectronicDisclosure link.disclosure ∧
  Section5BDirectionPermitted link.directionGateway

theorem section5b_linked_direction_uses_defined_disclosure
    (link : Section5BElectronicDisclosureDefinitionLink)
    (h : Section5BElectronicDisclosureLinkedDirectionPermitted link) :
    IsDvaElectronicDisclosure link.disclosure ∧
    Section5BDirectionPermitted link.directionGateway :=
  ⟨h.2.1, h.2.2⟩


/-- Section 5B(1)(b) directs an electronic communications service provider.
The same provider is represented by the qualification and the direction
gateway; the statutory belief that it can furnish particulars remains a
separate gateway condition. -/
structure Section5BProviderDefinitionLink where
  provider : ElectronicCommunicationsProviderQualification
  directionGateway : Section5BDirectionGateway

def Section5BProviderDefinitionLinkedDirectionPermitted
    (link : Section5BProviderDefinitionLink) : Prop :=
  IsDvaElectronicCommunicationsServiceProvider link.provider ∧
  Section5BDirectionPermitted link.directionGateway


/-- Section 5B(1)(b): provider qualification and the provider-direction
gateway remain distinct from the judicial actor's defined-court
qualification. -/
def Section5BDirectionCourtLinkedPermitted
    (providerLink : Section5BProviderDefinitionLink)
    (courtLink : Section5BCourtDefinitionLink) : Prop :=
  Section5BProviderDefinitionLinkedDirectionPermitted providerLink ∧
    Section5BCourtDefinitionLinked courtLink

theorem section5b_direction_link_requires_qualified_court
    (providerLink : Section5BProviderDefinitionLink)
    (courtLink : Section5BCourtDefinitionLink)
    (h : Section5BDirectionCourtLinkedPermitted providerLink courtLink) :
    IsDvaElectronicCommunicationsServiceProvider providerLink.provider ∧
      Section5BDirectionPermitted providerLink.directionGateway ∧
      Section5BCourtDefinitionLinked courtLink := by
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem section5b_linked_direction_requires_defined_provider
    (link : Section5BProviderDefinitionLink)
    (h : Section5BProviderDefinitionLinkedDirectionPermitted link) :
    IsDvaElectronicCommunicationsServiceProvider link.provider ∧
    Section5BDirectionPermitted link.directionGateway := h


/-- Section 5B deadline is five ordinary court days, not five elapsed days.
The optional extension is a further five ordinary court days. -/
structure ProviderInformationDeadline where
  ordinaryCourtDaysElapsed : Nat
  extensionGranted : Bool
  deriving DecidableEq, Repr

def ProviderInformationDeadline.Valid (d : ProviderInformationDeadline) : Prop :=
  if d.extensionGranted then d.ordinaryCourtDaysElapsed ≤ 10
  else d.ordinaryCourtDaysElapsed ≤ 5

/-- The 48-hour respondent notification clock begins when the provider gives
the information to court, not when the direction is served. -/
structure RespondentProviderNotice where
  hoursAfterFurnishing : Nat

def RespondentProviderNotice.Valid (n : RespondentProviderNotice) : Prop :=
  n.hoursAfterFurnishing ≤ 48

/-- Section 9 distinguishes firearms-class weapons from other dangerous objects. -/
inductive SeizedWeaponCustody
  | firearmClassRetainedBySaps
  | otherObjectMarkedAndHeld
  deriving DecidableEq, Repr

structure OtherWeaponReturn where
  courtOrder : Prop
  conditionsSatisfied : Prop
  withinTwelveMonths : Prop
  safetyForfeitureGround : Prop

def OtherWeaponMayBeReturned (w : OtherWeaponReturn) : Prop :=
  w.courtOrder ∧ w.conditionsSatisfied ∧ w.withinTwelveMonths ∧
  ¬ w.safetyForfeitureGround

/-- Section 10's response period belongs to the opposing party's notice. -/
structure VariationOpposition where
  daysFromService : Nat

def VariationOpposition.InTime (o : VariationOpposition) : Prop :=
  o.daysFromService ≤ 10

/-- Section 11's attendance limit distinguishes parties, officers, witnesses,
representatives, up to three support persons per party and court-permitted
attendees. -/
structure AttendanceAssessment where
  authorisedCategory : Prop
  supportPersonForComplainant : Prop
  complainantSupportCount : Nat
  supportPersonForRespondent : Prop
  respondentSupportCount : Nat
  specificallyPermittedByCourt : Prop

def AttendancePermitted (a : AttendanceAssessment) : Prop :=
  a.authorisedCategory ∨
  (a.supportPersonForComplainant ∧ a.complainantSupportCount ≤ 3) ∨
  (a.supportPersonForRespondent ∧ a.respondentSupportCount ≤ 3) ∨
  a.specificallyPermittedByCourt

/- Section 12's operative territorial and national-enforcement
predicates are defined in ProceedingsAndCosts.lean. The earlier catalogue
sketch is intentionally removed so the whole-Act namespace cannot expose a
weaker duplicate jurisdiction test. -/

/-- The Schedule's amendments are part of the Act's operative formalisation,
not merely documentation. -/
inductive ScheduleAmendment
  | criminalProcedureActSection40
  | firearmsControlActSchedule2Item7
  | protectionFromHarassmentActSections1And10
  | superiorCourtsActSection47
  deriving DecidableEq, Repr

def scheduleAmendments : List ScheduleAmendment :=
  [.criminalProcedureActSection40,.firearmsControlActSchedule2Item7,
   .protectionFromHarassmentActSections1And10,.superiorCourtsActSection47]

theorem schedule_amendments_count : scheduleAmendments.length = 4 := by decide

/-- The Act's own amendment metadata is modelled separately from the current
commencement state of each amendment. -/
inductive AmendmentCommencement
  | commencedBefore2021
  | commenced2022
  | commenced2023
  | commenced2024
  | awaitingProclamation
  deriving DecidableEq, Repr

structure AmendmentEntry where
  amendingInstrument : String
  commencementStatus : AmendmentCommencement
  affectedProvision : String

def amendmentHistory : List AmendmentEntry :=
  [ ⟨"Judicial Matters Second Amendment Act 55 of 2003",.commencedBefore2021,"Act 116 of 1998"⟩,
    ⟨"Jurisdiction of Regional Courts Amendment Act 31 of 2008",.commencedBefore2021,"Act 116 of 1998"⟩,
    ⟨"Independent Police Investigative Directorate Act 1 of 2011",.commencedBefore2021,"s 18"⟩,
    ⟨"Domestic Violence Amendment Act 14 of 2021",.commenced2023,"principal and inserted sections except s 6A"⟩,
    ⟨"Domestic Violence Amendment Act 14 of 2021",.commenced2022,"s 19A"⟩,
    ⟨"Domestic Violence Amendment Act 14 of 2021",.awaitingProclamation,"s 6A"⟩,
    ⟨"Judicial Matters Amendment Act 15 of 2023",.commenced2024,"s 17(1)(d)"⟩ ]

theorem amendment_history_has_seven_entries : amendmentHistory.length = 7 := by decide

/-- External statutory dependencies are explicit and versionable. They are
not represented as if this Act itself supplied their full semantics. -/
def externalStatuteDependencies : List String :=
  [ "Constitution of the Republic of South Africa, 1996",
    "Magistrates' Courts Act 32 of 1944",
    "Criminal Procedure Act 51 of 1977",
    "Prevention of Family Violence Act 133 of 1993",
    "Firearms Control Act 60 of 2000",
    "Protection from Harassment Act 17 of 2011",
    "Electronic Communications Act 36 of 2005",
    "Electronic Communications and Transactions Act 25 of 2002",
    "National Health Act 61 of 2003",
    "Older Persons Act 13 of 2006",
    "Children's Act 38 of 2005",
    "Mediation in Certain Divorce Matters Act 24 of 1987",
    "Maintenance Act 99 of 1998",
    "Criminal Law (Sexual Offences and Related Matters) Amendment Act 32 of 2007",
    "Prevention of and Treatment for Substance Abuse Act 70 of 2008",
    "South African Police Service Act 68 of 1995",
    "Civilian Secretariat for Police Service Act 2 of 2011",
    "National Prosecuting Authority Act 32 of 1998",
    "Protection of Personal Information Act 4 of 2013",
    "Superior Courts Act 10 of 2013",
    "South African Schools Act 84 of 1996",
    "Further Education and Training Colleges Act 16 of 2006",
    "Higher Education Act 101 of 1997",
    "Social Service Professions Act 110 of 1978",
    "Sheriffs Act 90 of 1986" ]

theorem external_dependencies_nonempty :
    externalStatuteDependencies.length > 0 := by decide


/-- Typed identity for the 25 external enactments currently recorded by the
whole-Act audit. This register is an interface map, not imported semantics. -/
inductive ExternalStatuteKey
  | constitution
  | magistratesCourtsAct
  | criminalProcedureAct
  | preventionFamilyViolenceAct
  | firearmsControlAct
  | protectionFromHarassmentAct
  | electronicCommunicationsAct
  | electronicCommunicationsAndTransactionsAct
  | nationalHealthAct
  | olderPersonsAct
  | childrensAct
  | mediationInCertainDivorceMattersAct
  | maintenanceAct
  | sexualOffencesAct
  | substanceAbuseAct
  | sapsAct
  | civilianSecretariatAct
  | npaAct
  | popia
  | superiorCourtsAct
  | southAfricanSchoolsAct
  | fetCollegesAct
  | higherEducationAct
  | socialServiceProfessionsAct
  | sheriffsAct
  deriving DecidableEq, Repr

inductive ExternalDependencyBasis
  | constitutionalFramework
  | courtDefinitionOrJurisdiction
  | criminalProcedureAndOffence
  | historicalPredecessorOrRepeal
  | weaponsAndSchedule
  | reciprocalProtectionOrders
  | electronicCommunicationsProviderDefinition
  | electronicSignatureAndDataMessage
  | healthPersonnelAndEstablishmentDefinition
  | olderPersonDefinition
  | childAndCareDefinition
  | possibleMediationInterfaceNeedsCrosswalk
  | maintenanceRelief
  | sexualOffenceDefinitionOrOffence
  | treatmentAndReferral
  | policeMemberAndOversight
  | civilianOversight
  | prosecutionAuthority
  | personalInformationProcessing
  | superiorCourtAndSchedule
  | educatorOrSchoolDefinition
  | educatorOrCollegeDefinition
  | educatorOrHigherEducationDefinition
  | socialWorkerDefinition
  | sheriffAndService
  deriving DecidableEq, Repr

inductive ExternalDependencyVersionStatus
  | currentVersionAndEffectiveIntervalNotYetVerified
  | historicalPredecessorOnly
  deriving DecidableEq, Repr

structure ExternalDependencyInterface where
  statute : ExternalStatuteKey
  basis : ExternalDependencyBasis
  dvaProvisionOrContextAnchors : List String
  versionStatus : ExternalDependencyVersionStatus
  deriving Repr

def externalDependencyInterfaces : List ExternalDependencyInterface :=
  [ ⟨.constitution,.constitutionalFramework,[],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.magistratesCourtsAct,.courtDefinitionOrJurisdiction,["s 1","s 4","s 12"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.criminalProcedureAct,.criminalProcedureAndOffence,["s 6(1)(a): CPA s 60(12) bail interface"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.preventionFamilyViolenceAct,.historicalPredecessorOrRepeal,["s 22 repeal/history"],.historicalPredecessorOnly⟩
  , ⟨.firearmsControlAct,.weaponsAndSchedule,["s 9","Schedule"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.protectionFromHarassmentAct,.reciprocalProtectionOrders,["ss 5C, 6","Schedule"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.electronicCommunicationsAct,.electronicCommunicationsProviderDefinition,["s 5B","Regulations 32"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.electronicCommunicationsAndTransactionsAct,.electronicSignatureAndDataMessage,["s 13(1)(b)","Regulation 1","Regulation 32"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.nationalHealthAct,.healthPersonnelAndEstablishmentDefinition,["s 1","s 18B","Regulation 1"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.olderPersonsAct,.olderPersonDefinition,["s 1","Regulation 1"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.childrensAct,.childAndCareDefinition,["s 1","ss 4, 7, 8","Form 6A"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.mediationInCertainDivorceMattersAct,.possibleMediationInterfaceNeedsCrosswalk,[],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.maintenanceAct,.maintenanceRelief,["s 7"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.sexualOffencesAct,.sexualOffenceDefinitionOrOffence,["ss 1, 3, 17"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.substanceAbuseAct,.treatmentAndReferral,[],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.sapsAct,.policeMemberAndOversight,["ss 1, 3, 18, 18A, 18B"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.civilianSecretariatAct,.civilianOversight,["s 18(5)","s 18B"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.npaAct,.prosecutionAuthority,["s 18B"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.popia,.personalInformationProcessing,["ss 2A, 2B, 11","Form 6A","Regulation 32"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.superiorCourtsAct,.superiorCourtAndSchedule,["s 12","Schedule"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.southAfricanSchoolsAct,.educatorOrSchoolDefinition,[],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.fetCollegesAct,.educatorOrCollegeDefinition,[],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.higherEducationAct,.educatorOrHigherEducationDefinition,[],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.socialServiceProfessionsAct,.socialWorkerDefinition,["s 1"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  , ⟨.sheriffsAct,.sheriffAndService,["s 13","Regulation 32"],.currentVersionAndEffectiveIntervalNotYetVerified⟩
  ]

theorem external_dependency_interface_count :
    externalDependencyInterfaces.length = 25 := by decide

def externalDependencyInterfaceKeys : List ExternalStatuteKey :=
  externalDependencyInterfaces.map (fun e => e.statute)

theorem external_dependency_interface_keys_are_unique :
    externalDependencyInterfaceKeys.eraseDups.length = 25 := by decide

theorem external_dependency_historical_predecessor_count :
    (externalDependencyInterfaces.filter
      (fun e => e.versionStatus = .historicalPredecessorOnly)).length = 1 := by decide

theorem external_dependency_version_intervals_not_silently_assumed :
    (externalDependencyInterfaces.filter
      (fun e => e.versionStatus = .currentVersionAndEffectiveIntervalNotYetVerified)).length = 24 := by decide

/-- Source limitations are machine-visible status, not silently repaired. -/
inductive SourceAssurance
  | suppliedConsolidationNotIndependentlyVerified
  | amendmentCurrencyRequiresOfficialGazetteCheck
  | section6ACommencementAwaitingProclamationInSource
  deriving DecidableEq, Repr

def sourceAssurances : List SourceAssurance :=
  [.suppliedConsolidationNotIndependentlyVerified,
   .amendmentCurrencyRequiresOfficialGazetteCheck,
   .section6ACommencementAwaitingProclamationInSource]

theorem source_assurance_count : sourceAssurances.length = 3 := by decide

end DomesticViolenceAct


/-! ## Section 3(3)(c) — further assistance / section 18B directive bridge

The section 3(3)(c) event-level duty and the section 18B directive-content
requirements are distinct propositions. This bridge requires both: the
section 3(3) assistance record asserts that further assistance was provided,
and the applicable section 18B directive set specifies the peace-officer /
complainant scene-assistance route. The event carries a correlation token
for the applicable directive set; this is a traceability device, not a
statutory document or proof that the service assertion is factually true.
-/

structure Section3FurtherAssistanceDirectiveLink where
  assistance : Section3AssistanceArrestLink
  directive : Section18BFullDirectiveComplianceLink
  applicableDirectiveSetIdentity : Nat

def Section3FurtherAssistanceDirectiveLinkedCompliant
    (link : Section3FurtherAssistanceDirectiveLink) : Prop :=
  Section3AssistanceArrestLinkedCompliant link.assistance ∧
  Section18BFullDirectiveCompliant link.directive ∧
  link.assistance.assistance.facts.furtherSection18BAssistanceProvided ∧
  link.applicableDirectiveSetIdentity =
    link.directive.operationalContent.directiveSetIdentity ∧
  (∃ route,
    route ∈ link.directive.operationalContent.sceneAssistance.routes ∧
    route.responder = .peaceOfficer ∧
    route.recipient = .complainant ∧
    route.assistanceSpecified = true)

theorem section3_further_assistance_requires_recorded_delivery
    (link : Section3FurtherAssistanceDirectiveLink)
    (h : Section3FurtherAssistanceDirectiveLinkedCompliant link) :
    link.assistance.assistance.facts.furtherSection18BAssistanceProvided :=
  h.2.2.1

theorem section3_further_assistance_requires_applicable_directive_set
    (link : Section3FurtherAssistanceDirectiveLink)
    (h : Section3FurtherAssistanceDirectiveLinkedCompliant link) :
    link.applicableDirectiveSetIdentity =
      link.directive.operationalContent.directiveSetIdentity :=
  h.2.2.2.1

theorem section3_further_assistance_requires_peace_officer_complainant_route
    (link : Section3FurtherAssistanceDirectiveLink)
    (h : Section3FurtherAssistanceDirectiveLinkedCompliant link) :
    ∃ route,
      route ∈ link.directive.operationalContent.sceneAssistance.routes ∧
      route.responder = .peaceOfficer ∧
      route.recipient = .complainant ∧
      route.assistanceSpecified = true :=
  h.2.2.2.2

theorem section3_further_assistance_rejects_missing_directive_route
    (link : Section3FurtherAssistanceDirectiveLink)
    (h : Section3FurtherAssistanceDirectiveLinkedCompliant link)
    (hMissing : ∀ route,
      route ∈ link.directive.operationalContent.sceneAssistance.routes →
      ¬ (route.responder = .peaceOfficer ∧
        route.recipient = .complainant ∧
        route.assistanceSpecified = true)) : False := by
  obtain ⟨route, hMember, hResponder, hRecipient, hSpecified⟩ :=
    section3_further_assistance_requires_peace_officer_complainant_route link h
  exact hMissing route hMember ⟨hResponder, hRecipient, hSpecified⟩

end DomesticViolenceAct
