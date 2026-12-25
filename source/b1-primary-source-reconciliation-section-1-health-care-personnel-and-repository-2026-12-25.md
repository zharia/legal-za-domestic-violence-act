# B1 primary-source reconciliation — health-care personnel and integrated repository

**Review date:** 25 December 2026  
**DVA anchors:** s 1(1), definitions of “health care personnel” and “integrated electronic repository”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 14  
**External instruments:** National Health Act 61 of 2003; DVA s 18B and s 6A  
**Status:** both source parents and semantic correspondences reconciled; designation and commencement boundaries remain open.

## 1. Health-care personnel

The definition is one unnumbered parent with no enacted paragraph children. It incorporates two cumulative conditions:
1. the person is “health care personnel” as defined in s 1 of the National Health Act 61 of 2003; **and**
2. the person belongs to a category or class of health-care personnel designated by the Director-General: Health under DVA s 18B(1).

The model's `HealthCarePersonnelQualification` and `IsDvaHealthCarePersonnel` preserve this conjunction. The National Health Act status and the s 18B designation are not interchangeable. The actual category/class designation instruments remain unresolved under U-003; the model does not invent their contents.

## 2. Integrated electronic repository

The definition is one unnumbered parent with no enacted paragraph children. It refers to the integrated electronic repository for domestic violence contemplated in s 6A. The model's `IntegratedRepositoryQualification` preserves two distinct facts: establishment under s 6A and purpose for domestic-violence protection orders.

Section 6A was excluded from the 14 April 2023 commencement proclamation. The definition exists in the substituted s 1 text, but the operational duties in s 6A must not be treated as commenced merely because the defined term is present. The repository qualification is therefore a structural/future-state definition until the relevant commencement instrument takes effect.

## 3. Acceptance

- [x] Validate two unnumbered definition parents with no paragraph children.
- [x] Preserve the National Health Act definition AND s 18B(1) designated-class requirement.
- [x] Preserve the repository's s 6A establishment and domestic-violence-order purpose.
- [x] Keep s 6A's commencement exception separate from the existence of the defined term.
- [ ] Resolve U-003 by verifying the actual DG Health designation instruments; do not infer their contents.
- [ ] Monitor and verify any proclamation commencing s 6A before activating operational duties.
- [ ] Independent legal review of the incorporated definitions and commencement boundary.

**This closes two bounded B1 definition hierarchies only. U-003 and s 6A commencement remain open.**


The current model build passed in run 51771861073. U-003 designation evidence and s 6A commencement remain open external obligations.
