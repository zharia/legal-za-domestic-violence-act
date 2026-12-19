# Firearms Control Act s 102 — DVA interface and commencement boundary

**Review date:** 19 December 2026  
**Scope:** the DVA s 9 firearm-seizure/referral interface with FCA s 102 and the five s 102(1)(a)–(e) purposes expressly referenced by SAPS National Instruction 7/1999 V04.00 topic 10(4).

## Primary sources and commencement evidence

- Original FCA 60 of 2000, Government Gazette 22214 (10 April 2001), operative s 102(1)–(4): https://www.gov.za/sites/default/files/gcis_document/201409/a60-000.pdf
- Government FCA 60 of 2000 page, which identifies the 2006, 2011 and other amendment Acts and lists their published commencement dates: https://www.gov.za/documents/firearms-control-act
- Government Firearms Control Amendment Act 28 of 2006 page and commencement schedule: https://www.gov.za/st/documents/firearms-control-amendment-act-0
- SAPS-hosted Juta consolidation, legislation updated to 22 February 2013, especially printed text at lines 1920–1955 of the PDF: https://www.saps.gov.za/resource_centre/acts/downloads/juta/2013_act60of2000.pdf
- Proclamation/commencement notice 77 of 2010: https://source.acts.co.za/firearms-control-act-2000/n77_notice_no__77_of_2010.php
- Proclamation commencing selected provisions on 1 March 2012 (Gazette 35047): https://www.polity.org.za/article/firearms-control-amendment-act-282006-commencement-gazette-no-35047-regulation-9-2012-02-17
- SAFLII consolidated FCA, updated to 14 April 2023, with express annotations identifying amendments subject to proclamation: https://www.saflii.org/za/legis/consol_act/fca2000192/

**Critical commencement finding:** Act 28 of 2006 s 24 amended FCA s 102, including the replacement wording in s 102(1)(b)–(c), the additions/changes to s 102(1), the replacement of s 102(2)(a), (c), and (e), and insertion of s 102(2A). The commencement notices listed by the Government for Act 28/2006 do not include s 24. More decisively, the SAPS-hosted Juta consolidation expressly marks the s 102 amendments in s 30 of Act 28/2006 as provisions “to be put into operation by proclamation”. The SAFLII consolidated text likewise labels the relevant replacement paragraphs and s 102(2A) as effective from a date to be proclaimed. No proclamation commencing s 24 was identified in this review.

The Protection from Harassment Act 17 of 2011 s 21 insertion of s 102(1)(aA) is also expressly marked as awaiting proclamation in the SAPS-hosted Juta consolidation. Therefore a later consolidated display that prints (aA), (f), the amended (b)–(c), amended s 102(2)(a), (c), (e), or s 102(2A) must not be mistaken for proof that those provisions are operative.

For the present model, the operative s 102 text remains the pre-2006 version, subject to confirmation against any later proclamation not located in this review. The NI's express reference to s 102(1)(a)–(e) is preserved as an Instruction cross-reference, not silently expanded to uncommenced amendments or additional grounds.

## Operative Registrar procedure — s 102(2)

The operative pre-amendment s 102(2) requires:
1. information contained in a statement under oath or affirmation as the basis for the proposed declaration;
2. written notice delivered by hand calling on the person to appear before the Registrar at the time and place stated, to advance reasons;
3. a reasonable opportunity to advance reasons;
4. the Registrar to have duly considered the matter; and
5. the Registrar to be satisfied that the person is unfit on a s 102(1) ground.

The operative s 102(2)(c) wording is the general duty to “duly consider the matter”. The more detailed formula requiring consideration of the person's sworn reasons/submissions/evidence or other sworn information/evidence is the proposed replacement in Act 28 of 2006 s 30(f), and is not imported into the operative rule while commencement remains unproven.

The original s 102(2)(e) already bars sole reliance on the same firearm-conviction facts after a favourable s 103(1)/(2) determination. Act 28 of 2006 s 30(g) proposes extending that existing bar to muzzle-loading firearms; that extension is marked uncommenced. The proposed s 102(2A) authority to proceed with an inquiry despite non-attendance after delivery/tender is also marked uncommenced.

## Formalisation

`DomesticViolence/NationalInstruction.lean` now separates:
- `FCASection102RegistrarDecisionFacts` / `FCASection102RegistrarDecisionCompliant`: operative pre-amendment s 102(2) safeguards;
- `FCASection102UncommencedEvidenceSafeguardFacts` / `FCASection102UncommencedEvidenceSafeguardCompliant`: proposed s 102(2)(c) detail;
- `FCASection102UncommencedAmendmentFacts`, `FCASection102UncommencedMuzzleLoadingPriorCourtSafeguard` and `FCASection102UncommencedInquiryMayProceed`: proposed extension of s 102(2)(e) to muzzle-loading firearms and proposed s 102(2A), explicitly not current law;
- `FCASection102AppearanceRightsFacts` / `FCASection102AppearanceRightsCompliant`: operative s 102(3) rights to legal representation, request a statement-maker's attendance and examine a person called;
- `FCASection102WitnessProcedureFacts` / `FCASection102WitnessProcedureCompliant`: operative s 102(4) incorporation of CPA ss 183 and 181, with their underlying detail retained as an external dependency.

Regression examples in `DomesticViolence/Verification.lean` test operative safeguards and the separate proposed amendment paths. The NI topic 10(4) purpose inventory remains restricted to the instruction's s 102(1)(a)–(e) reference.

## Appearance rights and witness procedure — ss 102(3)–(4)

A person appearing under the s 102(2)(a) notice is entitled to legal representation, to request the Registrar to call a person who made a statement under s 102(1), and to examine a person called under s 102(1) or on that request (personally or through the legal representative). These are procedural rights, not additional grounds for a declaration.

Section 102(4) applies CPA s 183, with necessary changes, to persons called under s 102(2)(a), including witnesses. CPA s 181 applies, with necessary changes, to a witness whose appearance was requested under s 102(3)(b). The Lean interface records these incorporation duties while leaving the detailed CPA witness procedure as an external dependency.

The Lean interface records these incorporation duties and now formalises the directly stated witness safeguards separately:

- **CPA s 183(1), as applied with necessary changes:** where the adapted written-advice trigger is present, the person must keep a full residential address or another address at which they may conveniently be found current until the inquiry is finally disposed of or they are officially advised that they are no longer required. Because s 102(4)(a) expressly requires necessary changes, the model records the written-advice trigger as an explicit adapted fact; it does not assume that the literal police-official/criminal-proceedings wording transfers unchanged to the Registrar's inquiry.
- **CPA s 183(2):** failure to comply with the address duty is represented as a separate offence trigger. The historical R300/three-month penalty wording is not imported as a current penalty determination.
- **CPA s 181, as applied with necessary changes:** where the requested witness is subpoenaed outside the relevant magisterial district, is required to travel, and demands the necessary expenses, travel and sojourn expenses must be paid at the time of service. No pre-payment duty is inferred where any of those statutory conditions is absent.

The model separates the s 181 expense trigger from the broader fact that a witness was requested, and separates s 183's offence consequence from procedural compliance. The CPA text is the official Justice-hosted consolidation, printed under Chapter 23, ss 181 and 183: https://www.justice.gov.za/legislation/acts/1977-051.pdf (printed PDF pp. 103–104; extracted text lines 3877–3886 in the 2025 consolidated source). This closes only the directly modelled statutory conditions; whether and how the Registrar must adapt the CPA's police-official notice and criminal-proceedings references remains an express legal interpretation dependency.

## Separate CPA s 20(d) ground and FCA s 102(1)(c) risk factors

FCA s 102(1)(c)'s operative wording concerns mental condition, inclination to violence or dependence on an intoxicating/narcotic substance, where firearm possession is not in the interests of the person or another. That does not rewrite CPA s 20(d), as inserted by FCA s 110(2). The latter is narrower: a firearm or ammunition must be reasonably believed to be possessed/controlled by a person whose physical or mental condition makes the person incapable of proper control or presents a danger of harm. Inclination to violence or substance dependence alone is not the s 20(d) condition. A search/seizure may still be available on an independent CPA s 20(a)–(c) article ground, but not merely because an s 102(1)(c) risk factor exists.

The NI 10(4) phrase “any weapon” is also not treated as enlarging FCA s 110(1)'s listed articles. The topic 10(4) no-warrant search model requires the article to fall within that list and to satisfy a CPA s 20 article ground plus a distinct CPA s 22 or s 25(3) warrantless gateway, as applicable.

## Appeal and post-declaration consequences: FCA ss 133 and 104

### Appeal to the Appeal Board

FCA s 133(1) provides an appeal to the Appeal Board for the listed adverse administrative decisions, including a notice of an administrative decision under the Act that may detrimentally affect rights. A Registrar's s 102 declaration is an administrative decision; the model records eligibility by the statutory category rather than assuming that every communication or police seizure is itself an appealable s 102 declaration.

Section 133(2) empowers the Board to confirm, vary or reverse the decision. Section 133(3) restricts new evidence not before the Registrar: the late presentation must be reasonably explained, and the Registrar must have sufficient opportunity to verify and answer it. Section 133(4) expressly provides that a pending appeal does not, by itself, excuse compliance with the Act. The s 133(5) subpoena-like evidence notice is marked as an uncommenced Act 28 of 2006 amendment and is not treated as operative.

Firearms Control Regulations 2004 reg 91 supplies the appeal procedure:
- appeal notice within 90 days after the Registrar's decision, in the prescribed Annexure A form;
- the decision and date, grounds of appeal and supporting written submissions must be identified/attached, together with the notification under reg 89(c);
- late filing may be condoned on good cause;
- receipt is acknowledged in writing and the decision-making official is given the appeal papers and 21 days to respond;
- the Board must finalise the appeal within 45 days after expiry of that 21-day response period and notify the appellant in writing within 14 days of its decision;
- if the Board requests oral submissions, both parties must be afforded the opportunity to make them.

The formalisation treats the 90-day filing period, official's 21-day response, Board's 45-day finalisation period and 14-day notification period as distinct clocks. It does not turn the Board's reg 91 target into a condition that suspends the appellant's continuing statutory obligations. Sources: FCA s 133 in the SAFLII consolidation (updated to 14 April 2023; last checked 3 October 2025), https://www.saflii.org/za/legis/consol_act/fca2000192/; official Government Gazette Firearms Control Regulations, 2004 (GN R.345), https://www.gov.za/ts/documents/notices/firearms-control-act-regulations-26-mar-2004-1 (reg 91, printed p. 63 in the consolidated Gazette PDF).

### Consequences of unfitness under FCA s 104

The operative firearm-only s 104 text is represented separately from the uncommenced 2006 muzzle-loading amendments:
- Under s 104(1), competency certificates, licences, authorisations and permits cease to be valid from the conviction or declaration date, as applicable. Under s 104(1)(b), unfitness remains in effect while an appeal is pending.
- Under s 104(2), the person must surrender the listed instruments, firearms and ammunition to the nearest police station within 24 hours.
- Under s 104(3), after an unsuccessful appeal, the firearm and ammunition must be disposed of within 60 days after finalisation; if no appeal is lodged, the period runs from receipt of the Registrar's written notice. The Registrar may extend the 60-day period on good cause; non-disposal after expiry results in forfeiture to the State.
- Under s 104(4), the holder of an additional licence may apply for a new licence. The additional licence lapses if the application is not made within 30 days after the appeal period expires, or after finalisation of an appeal that does not affect unfitness.
- Under s 104(5), where the decision producing unfitness is set aside, seized or surrendered firearms, ammunition and instruments must be returned.
- Under s 104(6), after five years from the decision producing unfitness, a fresh application may be made subject to s 9(3)(b) and the Act's ordinary requirements.

The 2006 amendments substituting s 104(2), (3), (5) and (6) to extend the provisions to muzzle-loading firearms are explicitly boxed as uncommenced in the SAFLII consolidation. The model therefore does not silently expand the operative firearm-only text to muzzle-loading firearms. Source: SAFLII consolidation, s 104, https://www.saflii.org/za/legis/consol_act/fca2000192/ (printed PDF pp. 81–82; extracted lines 2459–2544).

## Limits and unresolved work

This is a typed interface, not a model of the Registrar's full administrative process, appeal/review under the FCA, licence consequences, or every s 102(1) ground. The proposition that a person is unfit remains a Registrar-supplied determination, not a fact inferred by Lean. The commencement audit should be repeated against the latest Government Gazette/proclamation record before release. The exact commencement status of the 2006 s 102 amendments and 2011 s 102(1)(aA) insertion remains a source-currency item until an official proclamation search is conclusively documented.
