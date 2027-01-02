# Section 1 “communication” — DVA-only consumer audit

**Date:** 28 December 2026  
**Scope:** Domestic Violence Act 116 of 1998, section 1 definition of “communication” and its uses within the DVA.

## Definition boundary

The DVA defines “communication”, expressly “referred to in the definition of harassment”, as anything used to impart information or ideas, including a letter, text, photo, video recording and audio recording, but excluding an electronic communication.

The limiting phrase is preserved. The definition is not treated as a general definition for every occurrence of the word “communication” elsewhere in the Act.

## In-scope harassment consumers

The source-first reading identifies these uses in the section 1 harassment definition:

- **Paragraph (c):** repeated sending/delivery of packages, communications or other objects, or leaving them for discovery. The “communication” branch is non-electronic under the section 1 definition.
- **Paragraph (d), first alternative:** unauthorised access to a complainant's communication. The separate electronic-communication alternative uses the typed electronic-communication model.
- **Paragraph (h), second alternative:** causing the complainant to receive a communication. The first alternative, disclosure of an electronic communication to the complainant, remains separately typed.
- **Paragraph (i), second alternative:** making a communication available to another person concerning the complainant. The first alternative, disclosure of an electronic communication to another person, remains separately typed.

## Lean model

`DVAActOnly/Harassment.lean` represents:
- `DVASection1HarassmentCommunicationClass.communication` for the non-electronic DVA “communication” class;
- `DVASection1HarassmentCommunicationClass.electronicCommunication` for the separately defined electronic-communication class, carrying `DVASection1ElectronicCommunicationFacts`;
- distinct event constructors for each statutory branch;
- event identity continuity between the harassment evidence record and the communication record.

The event predicate does not permit the electronic-communication class to satisfy a non-electronic “communication” event, or the non-electronic class to satisfy an electronic-communication event. The residual non-electronic medium is explicitly typed as `otherNonElectronicMeansOfImpartingInformationOrIdeas`; positive and negative fixtures cover the residual branch rather than leaving “other means” open to an electronic reading. New negative regressions explicitly exercise this separation.

## Other occurrence: section 7(1)(gA)

Section 7(1)(gA) refers to “making available any communication” as may be specified in a protection order. The section 1 definition is expressly limited to communication referred to in the definition of harassment. Accordingly, `DVAActOnly/Section7ElectronicCommunicationOrderTerm.lean` retains the section 7 “communication” alternative as an opaque identity; it does not import the harassment-only definition into section 7.

## Boundary

No external communications legislation, electronic-service test, regulation, prescribed form or non-DVA definition is imported. The electronic branch uses only the DVA's own electronic-communication definition and its typed disclosure predicate.

**Verification:** the new non-electronic/electronic cross-class regressions, harassment model and section 7 consumer passed exact-head full CI [run 52283035544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52283035544), including the executable model inventory. The strengthened residual-medium classification and U-253 source-unit output are separately awaiting exact-head CI.

## A5 literal occurrence disposition — 105/105 singular/plural hits

The exact search `\bcommunications?\b` finds **105** hits across the current repository consolidated transcription. Every hit is classified below. The s 1 “communication” definition is expressly limited to the definition of harassment; electronic communications and generic communications elsewhere are not silently treated as consumers of that definition.

| Section/context | Hits | Classification |
|---|---:|---|
| front-matter/TOC | 2 | non-operative contents headings |
| s 1 | 37 | definition, electronic-communication exclusion, harassment paragraph uses, and other section 1 definition references; only the non-electronic harassment communication branches consume the defined class |
| s 5B | 55 | electronic communications, provider particulars, removal/disable-access and hosting; electronic branch is excluded from the s 1 non-electronic communication definition |
| s 7 | 2 | electronic communication branch plus a separate generic communication alternative; latter remains opaque under Section7ElectronicCommunicationOrderTerm |
| s 15 | 1 | electronic communication removal/disable-access reference; not the s 1 harassment-only communication definition |
| s 17 | 4 | electronic communications service provider/employee offence text; not the s 1 communication definition |
| s 18B | 4 | Ministry title and public education/communication initiative; generic administrative wording, not the s 1 definition |

### Exact line-level occurrences

| Line | Section/context | Hits | Forms | Excerpt |
|---:|---|---:|---|---|
| 80 | front-matter/TOC | 1 | communications | - 5B.   Electronic communications service provider to furnish particulars to court |
| 98 | front-matter/TOC | 1 | Communications | and Training and Communications and Digital Technologies |
| 146 | s 1 | 1 | communication | “communication”, referred to in the definition of “harassment”, means anything that is used to impart |
| 148 | s 1 | 1 | communication | excludes an electronic communication; |
| 176 | s 1 | 1 | communications | “disclose by means of an electronic communications service” means to— |
| 178 | s 1 | 1 | communication | (a)     send an electronic communication to a person who is the intended recipient of the |
| 179 | s 1 | 1 | communication | electronic communication or any other person; |
| 181 | s 1 | 2 | communication, communications | (b)     store an electronic communication on an electronic communications network, where the |
| 182 | s 1 | 1 | communication | electronic communication can be viewed, copied or downloaded; or |
| 184 | s 1 | 1 | communication | (c)     send or otherwise make available to a person, a link to an electronic communication that |
| 185 | s 1 | 1 | communications | has been stored on an electronic communications network, where the electronic |
| 186 | s 1 | 1 | communication | communication can be viewed, copied or downloaded; |
| 191 | s 1 | 1 | communication | activities as a result of a physical, sensory, communication, intellectual, mental or psychological |
| 289 | s 1 | 1 | communication | “electronic communication” means electronic representations of information in any form, and |
| 292 | s 1 | 1 | communications | means of an electronic communications service; |
| 294 | s 1 | 1 | communications | “electronic communications identity number” means a technical identification label which |
| 295 | s 1 | 1 | communication | represents the origin or destination of electronic communication; |
| 297 | s 1 | 2 | communications, communications | “electronic communications network” means an “electronic communications network” as |
| 298 | s 1 | 1 | Communications | defined in section 1 of the Electronic Communications Act, 2005 (Act No. 36 of 2005), and includes a |
| 301 | s 1 | 1 | communications | “electronic communications service” means any service which consists wholly or mainly of the |
| 302 | s 1 | 2 | communication, communication | conveyance by any means of electronic communication over an electronic communication network, but |
| 303 | s 1 | 1 | Communications | excludes broadcasting services, as defined in section 1 of the Electronic Communications Act, 2005; |
| 305 | s 1 | 1 | communications | “electronic communications service provider” means an entity or a person who is licensed or |
| 306 | s 1 | 1 | Communications | exempted from being licensed in terms of Chapter 3 of the Electronic Communications Act, 2005, to |
| 307 | s 1 | 1 | communications | provide an electronic communications service; |
| 382 | s 1 | 1 | communications | (b)   to repeatedly contact the complainant by means of an electronic communications service, |
| 389 | s 1 | 1 | communications | (c)   the repeated sending or delivering of packages, communications or other objects to the |
| 393 | s 1 | 2 | communication, communication | (d)   the unauthorised access to a complainant’s communication or electronic communication; |
| 405 | s 1 | 1 | communication | (h)    to disclose an electronic communication to the complainant, or cause the complainant to |
| 406 | s 1 | 1 | communication | receive a communication, which— |
| 415 | s 1 | 2 | communication, communication | (i)    to disclose an electronic communication, or to make a communication available, to another |
| 445 | s 1 | 1 | communication | through electronic communication, |
| 536 | s 1 | 2 | communications, communications | communications sent or delivered, or electronic communications disclosed, to the |
| 1055 | s 5B | 1 | communications | ## 5B. Electronic communications service provider to furnish particulars to court |
| 1058 | s 5B | 1 | communication | determine whether an electronic communication, which was used to commit an act of domestic |
| 1064 | s 5B | 1 | communications | (b)   issue a direction in the prescribed form, directing an electronic communications service |
| 1068 | s 5B | 1 | communications | (i)     the electronic communications identity number from where the electronic |
| 1069 | s 5B | 1 | communication | communication originated; |
| 1072 | s 5B | 1 | communications | electronic communications identity number has been assigned; |
| 1074 | s 5B | 1 | communication | (iii)   any information which indicates that the electronic communication was or was not |
| 1075 | s 5B | 1 | communications | sent from the electronic communications identity number of the person to the |
| 1076 | s 5B | 1 | communications | electronic communications identity number of the complainant; |
| 1078 | s 5B | 1 | communications | (iv)    any information that is available to an electronic communications service provider |
| 1080 | s 5B | 2 | communication, communications | electronic communication or the electronic communications service provider, that |
| 1083 | s 5B | 1 | communications | (v)     any information that is available to an electronic communications service provider |
| 1084 | s 5B | 1 | communications | which may be of assistance to the court to identify the electronic communications |
| 1086 | s 5B | 1 | communication | electronic communication in question; or |
| 1088 | s 5B | 1 | communications | (vi)    an assessment whether or not the electronic communications service provider is in |
| 1091 | s 5B | 1 | communication | (aa)   to remove the electronic communication or a link to the electronic |
| 1092 | s 5B | 1 | communication | communication; or |
| 1094 | s 5B | 1 | communication | (bb)   to disable access to such electronic communication or a link to such electronic |
| 1095 | s 5B | 1 | communication | communication. |
| 1098 | s 5B | 1 | communications | be served on the electronic communications service provider in the prescribed manner: Provided, |
| 1105 | s 5B | 1 | communications | communications service provider. |
| 1107 | s 5B | 1 | communications | (b)   An electronic communications service provider on which a direction is served, may in the |
| 1116 | s 5B | 1 | communications | (aa)   it does not provide an electronic communications service to the complainant |
| 1120 | s 5B | 1 | communications | communications service provider; or |
| 1123 | s 5B | 1 | communication | communication in question. |
| 1130 | s 5B | 1 | communications | from the electronic communications service provider as it deems fit; |
| 1134 | s 5B | 1 | communications | (d)   must inform the electronic communications service provider in the prescribed form and in |
| 1138 | s 5B | 1 | communications | (a)   The court may, on receipt of an affidavit from an electronic communications service |
| 1149 | s 5B | 1 | communications | form and manner, issue an order to the electronic communications service provider whose |
| 1150 | s 5B | 1 | communications | electronic communications service is used to host or disclose the electronic |
| 1151 | s 5B | 1 | communication | communication which was used to commit an act of domestic violence, to immediately |
| 1152 | s 5B | 1 | communication | remove or disable access to the electronic communication. |
| 1154 | s 5B | 1 | communications | (b)   An electronic communications service provider who is ordered to remove or disable access |
| 1155 | s 5B | 1 | communication | to an electronic communication in terms of paragraph (a), may, within 14 days after the |
| 1163 | s 5B | 1 | communications | from the electronic communications service provider as it deems fit, which must form part |
| 1168 | s 5B | 1 | communications | communications service provider of the outcome of the application. |
| 1170 | s 5B | 1 | communications | (7)   An electronic communications service provider must, within 48 hours after providing the |
| 1171 | s 5B | 1 | communication | information referred to in subsection (1)(b) to the court, by means of an electronic communication, |
| 1182 | s 5B | 1 | Communications | (a)   The Director-General: Communications and Digital Technologies, must compile and |
| 1183 | s 5B | 1 | communications | maintain a list of electronic communications service providers that can provide the courts |
| 1187 | s 5B | 1 | communications | electronic communications service provider: |
| 1198 | s 5B | 1 | communications | (c)   An electronic communications service provider must, in the prescribed manner and without |
| 1200 | s 5B | 1 | Communications | attention of the Director-General: Communications and Digital Technologies. |
| 1202 | s 5B | 1 | Communications | (d)   The Director-General: Communications and Digital Technologies must, in the prescribed |
| 1207 | s 5B | 1 | communications | to electronic communications service providers for— |
| 1213 | s 5B | 1 | communications | (c)   removing or disabling access to the electronic communications which was used to commit |
| 1221 | s 5B | 1 | communication | to the electronic communication, referred to in subsection (6)(a). |
| 1239 | s 5B | 2 | communications, communications | (11)   Any electronic communications service provider or employee of an electronic communications |
| 1243 | s 5B | 1 | communications | the direction is served on such electronic communications service provider to a court in |
| 1250 | s 5B | 1 | communications | (c)   fails to comply with an order to remove or disable access to the electronic communications |
| 1255 | s 5B | 1 | communication | (12)   For purposes of this section “host” means to store an electronic communication on an electronic |
| 1256 | s 5B | 2 | communications, communications | communications network that is used to provide an electronic communications service, where it |
| 1500 | s 7 | 2 | communication, communication | (gA) disclosing any electronic communication or making available any communication, as may |
| 1874 | s 15 | 1 | communication | (d)    removal of, or disabling of access to, electronic communication contemplated in section |
| 1920 | s 17 | 2 | communications, communications | (3)   Any electronic communications service provider or employee of an electronic communications |
| 1924 | s 17 | 1 | communications | (a)     an electronic communications service provider, to a fine not exceeding R10 000; or |
| 1926 | s 17 | 1 | communications | (b)     an employee of an electronic communications service provider, to a fine or imprisonment |
| 2018 | s 18B | 1 | Communications | Education and Training and Communications and Digital Technologies |
| 2021 | s 18B | 1 | Communications | Training and Communications and Digital Technologies must— |
| 2024 | s 18B | 1 | communications | education, higher education, science and innovation, police and communications and |
| 2049 | s 18B | 1 | communication | (e)   a public education and communication initiative to educate the public on the provisions of |

**Disposition:** the s 1 defined non-electronic “communication” class is used only by the harassment definition's communication branches; the other occurrences are electronic communications, generic administrative communication, or the separately opaque s 7 alternative. The exact primary-source section collation and source-unit mapping remain the authority; this consolidated-text search is the occurrence locator.
