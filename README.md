# Even-cycle-intersecting families: Theorem 1

This Lean package formalizes Theorem 1 of Kevin Buehler's [version 9 preprint](https://doi.org/10.5281/zenodo.25393292). If n ≥ 3 is not a power of two, an even-cycle-intersecting family in S_n has at most 2^(n−2) members, with at most 2^(n−3) members of each parity. Two distinct family members meet the condition if their quotient has a cycle of even length; in Lean the cycle is represented by a point with even least period.

## Source and scope

The original Lean development is [pinned here](https://github.com/kbuehler17/eci-lean/commit/e000665e643b3edfd4eba5d06e007184da7d9ade). This focused package retains the proof bodies in `ECI/Parity.lean` and `ECI/ThmA.lean`; it adds Lean module headers and uses explicit Mathlib imports. It neither changes the original v9 tag nor includes the other results in the preprint. `Challenge.lean` independently states all three bounds with only Mathlib imports. `Solution.lean` calls the original `ECI.thmA`; the extra two rewrites just show that the two filters are independent of the selected implementation of decidability. The intended compared declaration is `ECIRegistration.theorem1`.

Nathan Lindzey's [Eventown paper](https://arxiv.org/abs/2601.12613) gives the contextual general bound. Alexander Wilms's [separate Lean formalization](https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000111&version=1) supplies the lower bound at n = 7, not the upper bound proved by this package. No human peer review is claimed. AI assistance is disclosed in `formalization.yaml` and the preprint.

## Checks

From a trusted environment with the pinned Lean toolchain and dependencies in `lake-manifest.json`, run `lake exe cache get` then `lake build Challenge Solution`. The intentional `sorry` in `Challenge.lean` is the comparison target; it is not imported by the solution.

In the private check, the package built using the pinned dependency cache. Fresh NDJSON exports from those compiled targets were then checked with `lake comparator --paranoid` via its export-input mode. This accepted the same named statement, checked the standard axiom allowlist, and succeeded with Lean default, Lean paranoid, NanoDa, con-ron, lean4lean and con-leche. The direct sandboxed build-and-export mode was not completed locally.

The [first full Palomar preflight](https://github.com/kbuehler17/eci-theorem1-palomar/actions/runs/50487645283) passed on commit `50ced26a2662125b2e12ad96b4cee3edcbb459d8`. Separately, an AI reviewer compared `ECIRegistration.theorem1` against the published v9 statement and built `Challenge` and `Solution` from a fresh checkout of that same commit using the pinned Mathlib cache. The [second full Palomar preflight](https://github.com/kbuehler17/eci-theorem1-palomar/actions/runs/50563960718) passed on commit `9bb162d79780f8f0a21ee83a7606ac97744b8424`, the commit submitted for Palomar review.

The Lean code is Apache-2.0. The manuscript is linked separately, not bundled.
