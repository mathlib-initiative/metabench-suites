/-
Benchmark for the `eval_real_root_count` tactic.

The benchmarks at degree 80 or higher raise `maxRecDepth`. This is needed for the part of the tactic
that uses `simp` and `polynomial` to prove that the polynomial is equal to the one for the computed
Sturm sequence.

Run from the root of this repository with:

  METABENCH=<harness checkout> ./bench-run.sh <mathlib-checkout> suites/RealRootCount.lean
-/
-- MetaBench CI exclude: #47683
module

import Mathlib.Tactic.NormRealRootCount
import MetaBench

open Polynomial
open scoped Finset

#benchmark "rootcount/sparse/10" in
example : ((X ^ 10 - 7 * X ^ 7 + 3 * X ^ 4 - X ^ 3 + 5 * X - 2 : ℚ[X]).rootSet ℝ).ncard =
    4 := by
  eval_real_root_count

#benchmark "rootcount/sparse/20" in
example : ((X ^ 20 - 3 * X ^ 17 + 7 * X ^ 11 - X ^ 6 + 2 * X - 1 : ℚ[X]).rootSet ℝ).ncard =
    2 := by
  eval_real_root_count

#benchmark "rootcount/sparse/30" in
example : ((X ^ 30 - 5 * X ^ 23 + 2 * X ^ 19 - 11 * X ^ 12 + 3 * X ^ 7 - X ^ 2 +
    4 * X - 1 : ℚ[X]).rootSet ℝ).ncard = 4 := by
  eval_real_root_count

#benchmark "rootcount/sparse/40" in
example : ((X ^ 40 - 5 * X ^ 33 + 2 * X ^ 27 - 11 * X ^ 18 + 3 * X ^ 9 - X ^ 2 +
    4 * X - 1 : ℚ[X]).rootSet ℝ).ncard = 4 := by
  eval_real_root_count

#benchmark "rootcount/sparse/60" in
example : ((X ^ 60 - 5 * X ^ 47 + 2 * X ^ 31 - 11 * X ^ 22 + 3 * X ^ 9 - X ^ 2 +
    4 * X - 1 : ℚ[X]).rootSet ℝ).ncard = 4 := by
  eval_real_root_count

set_option maxRecDepth 1024 in
#benchmark "rootcount/sparse/80" in
example : ((X ^ 80 - 5 * X ^ 63 + 2 * X ^ 41 - 11 * X ^ 22 + 3 * X ^ 9 - X ^ 2 +
    4 * X - 1 : ℚ[X]).rootSet ℝ).ncard = 4 := by
  eval_real_root_count

set_option maxRecDepth 1024 in
#benchmark "rootcount/sparse/100" in
example : ((X ^ 100 - 5 * X ^ 77 + 2 * X ^ 53 - 11 * X ^ 31 + 3 * X ^ 12 - X ^ 2 +
    4 * X - 1 : ℚ[X]).rootSet ℝ).ncard = 4 := by
  eval_real_root_count

#benchmark "rootcount/factors/3" in
example : (((X - 1) * (X - 2) * (X - 3) : ℚ[X]).rootSet ℝ).ncard = 3 := by
  eval_real_root_count

#benchmark "rootcount/factors/6" in
example : (((X - 1) * (X - 2) * (X - 3) * (X - 4) * (X - 5) * (X - 6) : ℚ[X]).rootSet
    ℝ).ncard = 6 := by
  eval_real_root_count

#benchmark "rootcount/factors/9" in
example : (((X - 1) * (X - 2) * (X - 3) * (X - 4) * (X - 5) * (X - 6) * (X - 7) *
    (X - 8) * (X - 9) : ℚ[X]).rootSet ℝ).ncard = 9 := by
  eval_real_root_count

#benchmark "rootcount/factors/12" in
example : (((X - 1) * (X - 2) * (X - 3) * (X - 4) * (X - 5) * (X - 6) * (X - 7) *
    (X - 8) * (X - 9) * (X - 10) * (X - 11) * (X - 12) : ℚ[X]).rootSet ℝ).ncard = 12 := by
  eval_real_root_count

#benchmark "rootcount/small/5" in
example : ((X ^ 5 - 4 * X + 2 : ℚ[X]).rootSet ℝ).ncard = 3 := by
  eval_real_root_count

#benchmark "rootcount/small/8" in
example : ((X ^ 8 - 3 * X ^ 5 + 2 * X ^ 3 - X + 1 : ℚ[X]).rootSet ℝ).ncard = 2 := by
  eval_real_root_count

#benchmark "rootcount/small/15" in
example : ((X ^ 15 + 5 * X ^ 13 - 2 * X ^ 8 + 4 * X ^ 6 + X ^ 3 - 7 * X ^ 2 + 3 :
    ℚ[X]).rootSet ℝ).ncard = 1 := by
  eval_real_root_count

#benchmark "rootcount/repeated/7" in
example : (((X - 1) ^ 2 * (X + 2) ^ 3 * (X ^ 2 + 1) : ℚ[X]).rootSet ℝ).ncard = 2 := by
  eval_real_root_count

#benchmark "rootcount/rational/4" in
example : ((X ^ 4 - C (5 / 2) * X ^ 2 + C (1 / 2) : ℚ[X]).rootSet ℝ).ncard = 4 := by
  eval_real_root_count

#benchmark "rootcount/int/2" in
example : ((X ^ 2 - 2 : ℤ[X]).rootSet ℝ).ncard = 2 := by
  eval_real_root_count

#benchmark "rootcount/lehmer/10" in
example : ((X ^ 10 + X ^ 9 - X ^ 7 - X ^ 6 - X ^ 5 - X ^ 4 - X ^ 3 + X + 1 :
    ℤ[X]).rootSet ℝ).ncard = 2 := by
  eval_real_root_count

#benchmark "rootcount/cyclotomic/48" in
example : ((X ^ 48 + X ^ 47 + X ^ 46 - X ^ 43 - X ^ 42 - 2 * X ^ 41 - X ^ 40 - X ^ 39 +
    X ^ 36 + X ^ 35 + X ^ 34 + X ^ 33 + X ^ 32 + X ^ 31 - X ^ 28 - X ^ 26 - X ^ 24 - X ^ 22 -
    X ^ 20 + X ^ 17 + X ^ 16 + X ^ 15 + X ^ 14 + X ^ 13 + X ^ 12 - X ^ 9 - X ^ 8 - 2 * X ^ 7 -
    X ^ 6 - X ^ 5 + X ^ 2 + X + 1 : ℤ[X]).rootSet ℝ).ncard = 0 := by
  eval_real_root_count

#benchmark "rootcount/klein/60" in
example : (((-(X ^ 20 + 1) + 228 * (X ^ 15 - X ^ 5) - 494 * X ^ 10) ^ 3 -
    1728 * 2 * (X * (X ^ 10 + 11 * X ^ 5 - 1)) ^ 5 : ℤ[X]).rootSet ℝ).ncard = 4 := by
  eval_real_root_count

#benchmark "rootcount/ioo/sparse/20" in
example : #{x ∈ ((X ^ 20 - 3 * X ^ 17 + 7 * X ^ 11 - X ^ 6 + 2 * X - 1 : ℚ[X]).aroots
    ℝ).toFinset | 0 < x ∧ x < 2} = 1 := by
  eval_real_root_count

#benchmark "rootcount/ioo/sparse/40" in
example : #{x ∈ ((X ^ 40 - 5 * X ^ 33 + 2 * X ^ 27 - 11 * X ^ 18 + 3 * X ^ 9 - X ^ 2 +
    4 * X - 1 : ℚ[X]).aroots ℝ).toFinset | 0 < x ∧ x < 2} = 3 := by
  eval_real_root_count

set_option maxRecDepth 1024 in
#benchmark "rootcount/ioo/sparse/80" in
example : #{x ∈ ((X ^ 80 - 5 * X ^ 63 + 2 * X ^ 41 - 11 * X ^ 22 + 3 * X ^ 9 - X ^ 2 +
    4 * X - 1 : ℚ[X]).aroots ℝ).toFinset | 0 < x ∧ x < 2} = 3 := by
  eval_real_root_count

#benchmark "rootcount/ioo/factors/6" in
example : #{x ∈ (((X - 1) * (X - 2) * (X - 3) * (X - 4) * (X - 5) * (X - 6) : ℚ[X]).aroots
    ℝ).toFinset | 1 / 2 < x ∧ x < 7 / 2} = 3 := by
  eval_real_root_count

#benchmark "rootcount/ioo/factors/12" in
example : #{x ∈ (((X - 1) * (X - 2) * (X - 3) * (X - 4) * (X - 5) * (X - 6) * (X - 7) *
    (X - 8) * (X - 9) * (X - 10) * (X - 11) * (X - 12) : ℚ[X]).aroots ℝ).toFinset |
    1 / 2 < x ∧ x < 13 / 2} = 6 := by
  eval_real_root_count

#benchmark "rootcount/ioo/lehmer/10" in
example : #{x ∈ ((X ^ 10 + X ^ 9 - X ^ 7 - X ^ 6 - X ^ 5 - X ^ 4 - X ^ 3 + X + 1 : ℤ[X]).aroots
    ℝ).toFinset | 1.17 < x ∧ x < 1.18} = 1 := by
  eval_real_root_count
