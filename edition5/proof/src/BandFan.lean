import BandRows
import HourRowsSpread
import TailTarget01
import CacheSecond04
import CacheSecond05
import CacheSecond06
import CacheSecond07
import CacheSecond08
import CacheSecond09
import CacheSecond10
import CacheSecond11
import CacheSecond12
import CacheSecond13
import CacheSecond14
import CacheSecond15
import CacheSecond16

/-! Common second-transform suffix for d=4..16, proved on the real cache
expressions. The numerical goal remains the existing physical target at every
actual row. Duplicated weights are paired before multiplying. -/
namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

abbrev Twins := List (ℤ × ℤ)

def twinTerms : Twins → Terms
  | [] => []
  | (v,w) :: ps => ((v,0),w) :: ((v,1),w) :: twinTerms ps

def twinFlux (x : ℤ) (c : ℕ) : Twins → ℤ
  | [] => 0
  | (v,w) :: ps =>
      if v < x-58 ∨ x+59 < v then twinFlux x c ps
      else w * (impulseZ01 (fun a ↦ fluxInt01 a (some (v,0))) x c +
                impulseZ01 (fun a ↦ fluxInt01 a (some (v,1))) x c) + twinFlux x c ps

theorem twinFlux_eq (x : ℤ) (c : ℕ) (ps : Twins) :
    diffFlux x c (twinTerms ps) = twinFlux x c ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨v,w⟩
    by_cases h : v < x-58 ∨ x+59 < v
    · simp only [twinTerms, diffFlux, twinFlux, if_pos h, ih]
    · simp only [twinTerms, diffFlux, twinFlux, if_neg h, ih, mul_add, add_assoc]

theorem append_flux (x : ℤ) (c : ℕ) (ps qs : Terms) :
    diffFlux x c (ps ++ qs) = diffFlux x c ps + diffFlux x c qs := by
  induction ps with
  | nil => simp [diffFlux]
  | cons p ps ih =>
    simp only [List.cons_append, diffFlux]
    split <;> simp only [ih, add_assoc]

theorem tail_append (d i : ℕ) (ps : Terms) (qs : Twins) :
    tailTarget d (ps ++ twinTerms qs) i =
      tailTarget d ps i - twinFlux (-(d:ℤ) - 61 + ↑(i/3)) (i%3) qs := by
  simp only [tailTarget, reducedTarget, windowTarget, append_flux, twinFlux_eq]
  split <;> ring

def commonTerms : Twins :=
  [(1, secondTable04_16 * radix^150),
   (2, secondTable04_17 * radix^150),
   (3, secondTable04_18 * radix^150),
   (4, secondTable04_19 * radix^150),
   (5, secondTable04_20 * radix^150),
   (6, secondTable04_21 * radix^150),
   (7, secondTable04_22 * radix^150),
   (8, secondTable04_23 * radix^150),
   (9, secondTable04_24 * radix^150),
   (10, secondTable04_25 * radix^150),
   (11, secondTable04_26 * radix^150),
   (12, secondTable04_27 * radix^150),
   (13, secondTable04_28 * radix^150),
   (14, secondTable04_29 * radix^168),
   (15, secondTable04_29 * radix^171),
   (16, secondTable04_29 * radix^174),
   (17, secondTable04_29 * radix^177),
   (18, secondTable04_29 * radix^180),
   (19, secondTable04_29 * radix^183),
   (20, secondTable04_29 * radix^186),
   (21, secondTable04_29 * radix^189),
   (22, secondTable04_29 * radix^192),
   (23, secondTable04_29 * radix^195),
   (24, secondTable04_29 * radix^198),
   (25, secondTable04_29 * radix^201),
   (26, secondTable04_29 * radix^204),
   (27, secondTable04_29 * radix^207),
   (28, secondTable04_29 * radix^210),
   (29, secondTable04_29 * radix^213),
   (30, secondTable04_29 * radix^216),
   (31, secondTable04_29 * radix^219),
   (32, secondTable04_29 * radix^222),
   (33, secondTable04_29 * radix^225),
   (34, secondTable04_29 * radix^228),
   (35, secondTable04_29 * radix^231),
   (36, secondTable04_29 * radix^234),
   (37, secondTable04_29 * radix^237),
   (38, secondTable04_29 * radix^240),
   (39, secondTable04_29 * radix^243),
   (40, secondTable04_29 * radix^246),
   (41, secondTable04_29 * radix^249),
   (42, secondTable04_29 * radix^252),
   (43, secondTable04_29 * radix^255),
   (44, secondTable04_29 * radix^258),
   (45, secondTable04_29 * radix^261),
   (46, secondTable04_29 * radix^264),
   (47, secondTable04_29 * radix^267),
   (48, secondTable04_29 * radix^270),
   (49, secondTable04_29 * radix^273),
   (50, secondTable04_29 * radix^276),
   (51, secondTable04_29 * radix^279),
   (52, secondTable04_29 * radix^282),
   (53, secondTable04_29 * radix^285),
   (54, secondTable04_30 * radix^288),
   (55, secondTable04_31 * radix^291),
   (56, secondTable04_32 * radix^294),
   (57, secondTable04_33 * radix^297),
   (58, secondTable04_34 * radix^300),
   (59, secondTable04_35 * radix^303),
   (60, secondTable04_36 * radix^306),
   (61, secondTable04_37 * radix^309),
   (62, secondTable04_38 * radix^312),
   (63, secondTable04_39 * radix^315),
   (64, secondTable04_40 * radix^318),
   (65, secondTable04_41 * radix^321),
   (66, secondTable04_42 * radix^324),
   (67, secondTable04_43 * radix^327),
   (68, secondTable04_44 * radix^330),
   (69, secondTable04_45 * radix^333),
   (70, secondTable04_46 * radix^336),
   (71, secondTable04_47 * radix^339),
   (72, secondTable04_48 * radix^342),
   (73, secondTable04_49 * radix^345),
   (74, secondTable04_50 * radix^348),
   (75, secondTable04_51 * radix^351),
   (76, secondTable04_52 * radix^354),
   (77, secondTable04_53 * radix^357),
   (78, secondTable04_54 * radix^360),
   (79, secondTable04_55 * radix^363),
   (80, secondTable04_56 * radix^366),
   (81, secondTable04_57 * radix^369),
   (82, secondTable04_58 * radix^372),
   (83, secondTable04_59 * radix^375),
   (84, secondTable04_60 * radix^378),
   (85, secondTable04_61 * radix^381),
   (86, secondTable04_62 * radix^384),
   (87, secondTable04_63 * radix^387),
   (88, secondTable04_64 * radix^390),
   (89, secondTable04_65 * radix^393),
   (90, secondTable04_66 * radix^396)]

def stem04 : Terms :=
  [((-6,0), secondTable04_0 * radix^150),
   ((-6,1), secondTable04_0 * radix^150),
   ((-5,0), secondTable04_1 * radix^150),
   ((-5,1), secondTable04_2 * radix^150),
   ((-5,2), secondTable04_3 * radix^150),
   ((-5,3), secondTable04_4 * radix^150),
   ((-4,0), secondTable04_5 * radix^150),
   ((-4,1), secondTable04_6 * radix^150),
   ((-4,2), secondTable04_7 * radix^150),
   ((-4,3), secondTable04_8 * radix^150),
   ((-3,0), secondTable04_9 * radix^150),
   ((-3,1), secondTable04_10 * radix^150),
   ((-3,2), secondTable04_11 * radix^150),
   ((-3,3), secondTable04_12 * radix^174),
   ((-2,0), secondTable04_13 * radix^150),
   ((-2,1), secondTable04_13 * radix^150),
   ((-1,0), secondTable04_14 * radix^150),
   ((-1,1), secondTable04_14 * radix^150),
   ((0,0), secondTable04_15 * radix^150),
   ((0,1), secondTable04_15 * radix^150)]

def stem05 : Terms :=
  [((-7,0), secondTable05_0 * radix^150),
   ((-7,1), secondTable05_0 * radix^150),
   ((-6,0), secondTable05_1 * radix^150),
   ((-6,1), secondTable05_2 * radix^150),
   ((-6,2), secondTable05_3 * radix^150),
   ((-6,3), secondTable05_4 * radix^150),
   ((-5,0), secondTable05_5 * radix^150),
   ((-5,1), secondTable05_6 * radix^150),
   ((-5,2), secondTable05_7 * radix^150),
   ((-5,3), secondTable05_8 * radix^150),
   ((-4,0), secondTable05_9 * radix^150),
   ((-4,1), secondTable05_10 * radix^150),
   ((-4,2), secondTable05_11 * radix^150),
   ((-4,3), secondTable05_12 * radix^171),
   ((-3,0), secondTable05_13 * radix^150),
   ((-3,1), secondTable05_13 * radix^150),
   ((-2,0), secondTable05_14 * radix^150),
   ((-2,1), secondTable05_14 * radix^150),
   ((-1,0), secondTable05_15 * radix^150),
   ((-1,1), secondTable05_15 * radix^150),
   ((0,0), secondTable05_16 * radix^150),
   ((0,1), secondTable05_16 * radix^150)]

def stem06 : Terms :=
  [((-8,0), secondTable06_0 * radix^150),
   ((-8,1), secondTable06_0 * radix^150),
   ((-7,0), secondTable06_1 * radix^150),
   ((-7,1), secondTable06_2 * radix^150),
   ((-7,2), secondTable06_3 * radix^150),
   ((-7,3), secondTable06_4 * radix^150),
   ((-6,0), secondTable06_5 * radix^150),
   ((-6,1), secondTable06_6 * radix^150),
   ((-6,2), secondTable06_7 * radix^150),
   ((-6,3), secondTable06_8 * radix^150),
   ((-5,0), secondTable06_9 * radix^150),
   ((-5,1), secondTable06_10 * radix^150),
   ((-5,2), secondTable06_11 * radix^150),
   ((-5,3), secondTable06_12 * radix^168),
   ((-4,0), secondTable06_13 * radix^150),
   ((-4,1), secondTable06_13 * radix^150),
   ((-3,0), secondTable06_14 * radix^150),
   ((-3,1), secondTable06_14 * radix^150),
   ((-2,0), secondTable06_15 * radix^150),
   ((-2,1), secondTable06_15 * radix^150),
   ((-1,0), secondTable06_16 * radix^150),
   ((-1,1), secondTable06_16 * radix^150),
   ((0,0), secondTable06_17 * radix^150),
   ((0,1), secondTable06_17 * radix^150)]

def stem07 : Terms :=
  [((-9,0), secondTable07_0 * radix^150),
   ((-9,1), secondTable07_0 * radix^150),
   ((-8,0), secondTable07_1 * radix^150),
   ((-8,1), secondTable07_2 * radix^150),
   ((-8,2), secondTable07_3 * radix^150),
   ((-8,3), secondTable07_4 * radix^150),
   ((-7,0), secondTable07_5 * radix^150),
   ((-7,1), secondTable07_6 * radix^150),
   ((-7,2), secondTable07_7 * radix^150),
   ((-7,3), secondTable07_8 * radix^150),
   ((-6,0), secondTable07_9 * radix^150),
   ((-6,1), secondTable07_10 * radix^150),
   ((-6,2), secondTable07_11 * radix^150),
   ((-6,3), secondTable07_12 * radix^150),
   ((-5,0), secondTable07_13 * radix^150),
   ((-5,1), secondTable07_13 * radix^150),
   ((-4,0), secondTable07_14 * radix^150),
   ((-4,1), secondTable07_14 * radix^150),
   ((-3,0), secondTable07_15 * radix^150),
   ((-3,1), secondTable07_15 * radix^150),
   ((-2,0), secondTable07_16 * radix^150),
   ((-2,1), secondTable07_16 * radix^150),
   ((-1,0), secondTable07_17 * radix^150),
   ((-1,1), secondTable07_17 * radix^150),
   ((0,0), secondTable07_18 * radix^150),
   ((0,1), secondTable07_18 * radix^150)]

def stem08 : Terms :=
  [((-10,0), secondTable08_0 * radix^150),
   ((-10,1), secondTable08_0 * radix^150),
   ((-9,0), secondTable08_1 * radix^150),
   ((-9,1), secondTable08_2 * radix^150),
   ((-9,2), secondTable08_3 * radix^150),
   ((-9,3), secondTable08_4 * radix^150),
   ((-8,0), secondTable08_5 * radix^150),
   ((-8,1), secondTable08_6 * radix^150),
   ((-8,2), secondTable08_7 * radix^150),
   ((-8,3), secondTable08_8 * radix^150),
   ((-7,0), secondTable08_9 * radix^150),
   ((-7,1), secondTable08_10 * radix^150),
   ((-7,2), secondTable08_11 * radix^150),
   ((-7,3), secondTable08_12 * radix^150),
   ((-6,0), secondTable08_13 * radix^150),
   ((-6,1), secondTable08_13 * radix^150),
   ((-5,0), secondTable08_14 * radix^150),
   ((-5,1), secondTable08_14 * radix^150),
   ((-4,0), secondTable08_15 * radix^150),
   ((-4,1), secondTable08_15 * radix^150),
   ((-3,0), secondTable08_16 * radix^150),
   ((-3,1), secondTable08_16 * radix^150),
   ((-2,0), secondTable08_17 * radix^150),
   ((-2,1), secondTable08_17 * radix^150),
   ((-1,0), secondTable08_18 * radix^150),
   ((-1,1), secondTable08_18 * radix^150),
   ((0,0), secondTable08_19 * radix^150),
   ((0,1), secondTable08_19 * radix^150)]

def stem09 : Terms :=
  [((-11,0), secondTable09_0 * radix^150),
   ((-11,1), secondTable09_0 * radix^150),
   ((-10,0), secondTable09_1 * radix^150),
   ((-10,1), secondTable09_2 * radix^150),
   ((-10,2), secondTable09_3 * radix^150),
   ((-10,3), secondTable09_4 * radix^150),
   ((-9,0), secondTable09_5 * radix^150),
   ((-9,1), secondTable09_6 * radix^150),
   ((-9,2), secondTable09_7 * radix^150),
   ((-9,3), secondTable09_8 * radix^150),
   ((-8,0), secondTable09_9 * radix^150),
   ((-8,1), secondTable09_10 * radix^150),
   ((-8,2), secondTable09_11 * radix^150),
   ((-8,3), secondTable09_12 * radix^150),
   ((-7,0), secondTable09_13 * radix^150),
   ((-7,1), secondTable09_13 * radix^150),
   ((-6,0), secondTable09_14 * radix^150),
   ((-6,1), secondTable09_14 * radix^150),
   ((-5,0), secondTable09_15 * radix^150),
   ((-5,1), secondTable09_15 * radix^150),
   ((-4,0), secondTable09_16 * radix^150),
   ((-4,1), secondTable09_16 * radix^150),
   ((-3,0), secondTable09_17 * radix^150),
   ((-3,1), secondTable09_17 * radix^150),
   ((-2,0), secondTable09_18 * radix^150),
   ((-2,1), secondTable09_18 * radix^150),
   ((-1,0), secondTable09_19 * radix^150),
   ((-1,1), secondTable09_19 * radix^150),
   ((0,0), secondTable09_20 * radix^150),
   ((0,1), secondTable09_20 * radix^150)]

def stem10 : Terms :=
  [((-12,0), secondTable10_0 * radix^150),
   ((-12,1), secondTable10_0 * radix^150),
   ((-11,0), secondTable10_1 * radix^150),
   ((-11,1), secondTable10_2 * radix^150),
   ((-11,2), secondTable10_3 * radix^150),
   ((-11,3), secondTable10_4 * radix^150),
   ((-10,0), secondTable10_5 * radix^150),
   ((-10,1), secondTable10_6 * radix^150),
   ((-10,2), secondTable10_7 * radix^150),
   ((-10,3), secondTable10_8 * radix^150),
   ((-9,0), secondTable10_9 * radix^150),
   ((-9,1), secondTable10_10 * radix^150),
   ((-9,2), secondTable10_11 * radix^150),
   ((-9,3), secondTable10_12 * radix^150),
   ((-8,0), secondTable10_13 * radix^150),
   ((-8,1), secondTable10_13 * radix^150),
   ((-7,0), secondTable10_14 * radix^150),
   ((-7,1), secondTable10_14 * radix^150),
   ((-6,0), secondTable10_15 * radix^150),
   ((-6,1), secondTable10_15 * radix^150),
   ((-5,0), secondTable10_16 * radix^150),
   ((-5,1), secondTable10_16 * radix^150),
   ((-4,0), secondTable10_17 * radix^150),
   ((-4,1), secondTable10_17 * radix^150),
   ((-3,0), secondTable10_18 * radix^150),
   ((-3,1), secondTable10_18 * radix^150),
   ((-2,0), secondTable10_19 * radix^150),
   ((-2,1), secondTable10_19 * radix^150),
   ((-1,0), secondTable10_20 * radix^150),
   ((-1,1), secondTable10_20 * radix^150),
   ((0,0), secondTable10_21 * radix^150),
   ((0,1), secondTable10_21 * radix^150)]

def stem11 : Terms :=
  [((-13,0), secondTable11_0 * radix^150),
   ((-13,1), secondTable11_0 * radix^150),
   ((-12,0), secondTable11_1 * radix^150),
   ((-12,1), secondTable11_2 * radix^150),
   ((-12,2), secondTable11_3 * radix^150),
   ((-12,3), secondTable11_4 * radix^150),
   ((-11,0), secondTable11_5 * radix^150),
   ((-11,1), secondTable11_6 * radix^150),
   ((-11,2), secondTable11_7 * radix^150),
   ((-11,3), secondTable11_8 * radix^150),
   ((-10,0), secondTable11_9 * radix^150),
   ((-10,1), secondTable11_10 * radix^150),
   ((-10,2), secondTable11_11 * radix^150),
   ((-10,3), secondTable11_12 * radix^150),
   ((-9,0), secondTable11_13 * radix^150),
   ((-9,1), secondTable11_13 * radix^150),
   ((-8,0), secondTable11_14 * radix^150),
   ((-8,1), secondTable11_14 * radix^150),
   ((-7,0), secondTable11_15 * radix^150),
   ((-7,1), secondTable11_15 * radix^150),
   ((-6,0), secondTable11_16 * radix^150),
   ((-6,1), secondTable11_16 * radix^150),
   ((-5,0), secondTable11_17 * radix^150),
   ((-5,1), secondTable11_17 * radix^150),
   ((-4,0), secondTable11_18 * radix^150),
   ((-4,1), secondTable11_18 * radix^150),
   ((-3,0), secondTable11_19 * radix^150),
   ((-3,1), secondTable11_19 * radix^150),
   ((-2,0), secondTable11_20 * radix^150),
   ((-2,1), secondTable11_20 * radix^150),
   ((-1,0), secondTable11_21 * radix^150),
   ((-1,1), secondTable11_21 * radix^150),
   ((0,0), secondTable11_22 * radix^150),
   ((0,1), secondTable11_22 * radix^150)]

def stem12 : Terms :=
  [((-14,0), secondTable12_0 * radix^150),
   ((-14,1), secondTable12_0 * radix^150),
   ((-13,0), secondTable12_1 * radix^150),
   ((-13,1), secondTable12_2 * radix^150),
   ((-13,2), secondTable12_3 * radix^150),
   ((-13,3), secondTable12_4 * radix^150),
   ((-12,0), secondTable12_5 * radix^150),
   ((-12,1), secondTable12_6 * radix^150),
   ((-12,2), secondTable12_7 * radix^150),
   ((-12,3), secondTable12_8 * radix^150),
   ((-11,0), secondTable12_9 * radix^150),
   ((-11,1), secondTable12_10 * radix^150),
   ((-11,2), secondTable12_11 * radix^150),
   ((-11,3), secondTable12_12 * radix^150),
   ((-10,0), secondTable12_13 * radix^150),
   ((-10,1), secondTable12_13 * radix^150),
   ((-9,0), secondTable12_14 * radix^150),
   ((-9,1), secondTable12_14 * radix^150),
   ((-8,0), secondTable12_15 * radix^150),
   ((-8,1), secondTable12_15 * radix^150),
   ((-7,0), secondTable12_16 * radix^150),
   ((-7,1), secondTable12_16 * radix^150),
   ((-6,0), secondTable12_17 * radix^150),
   ((-6,1), secondTable12_17 * radix^150),
   ((-5,0), secondTable12_18 * radix^150),
   ((-5,1), secondTable12_18 * radix^150),
   ((-4,0), secondTable12_19 * radix^150),
   ((-4,1), secondTable12_19 * radix^150),
   ((-3,0), secondTable12_20 * radix^150),
   ((-3,1), secondTable12_20 * radix^150),
   ((-2,0), secondTable12_21 * radix^150),
   ((-2,1), secondTable12_21 * radix^150),
   ((-1,0), secondTable12_22 * radix^150),
   ((-1,1), secondTable12_22 * radix^150),
   ((0,0), secondTable12_23 * radix^150),
   ((0,1), secondTable12_23 * radix^150)]

def stem13 : Terms :=
  [((-15,0), secondTable13_0 * radix^150),
   ((-15,1), secondTable13_0 * radix^150),
   ((-14,0), secondTable13_1 * radix^150),
   ((-14,1), secondTable13_2 * radix^150),
   ((-14,2), secondTable13_3 * radix^150),
   ((-14,3), secondTable13_4 * radix^150),
   ((-13,0), secondTable13_5 * radix^150),
   ((-13,1), secondTable13_6 * radix^150),
   ((-13,2), secondTable13_7 * radix^150),
   ((-12,0), secondTable13_8 * radix^150),
   ((-12,1), secondTable13_9 * radix^150),
   ((-12,2), secondTable13_10 * radix^150),
   ((-12,3), secondTable13_11 * radix^150),
   ((-11,0), secondTable13_12 * radix^150),
   ((-11,1), secondTable13_12 * radix^150),
   ((-10,0), secondTable13_13 * radix^150),
   ((-10,1), secondTable13_13 * radix^150),
   ((-9,0), secondTable13_14 * radix^150),
   ((-9,1), secondTable13_14 * radix^150),
   ((-8,0), secondTable13_15 * radix^150),
   ((-8,1), secondTable13_15 * radix^150),
   ((-7,0), secondTable13_16 * radix^150),
   ((-7,1), secondTable13_16 * radix^150),
   ((-6,0), secondTable13_17 * radix^150),
   ((-6,1), secondTable13_17 * radix^150),
   ((-5,0), secondTable13_18 * radix^150),
   ((-5,1), secondTable13_18 * radix^150),
   ((-4,0), secondTable13_19 * radix^150),
   ((-4,1), secondTable13_19 * radix^150),
   ((-3,0), secondTable13_20 * radix^150),
   ((-3,1), secondTable13_20 * radix^150),
   ((-2,0), secondTable13_21 * radix^150),
   ((-2,1), secondTable13_21 * radix^150),
   ((-1,0), secondTable13_22 * radix^150),
   ((-1,1), secondTable13_22 * radix^150),
   ((0,0), secondTable13_23 * radix^150),
   ((0,1), secondTable13_23 * radix^150)]

def stem14 : Terms :=
  [((-16,0), secondTable14_0 * radix^150),
   ((-16,1), secondTable14_0 * radix^150),
   ((-15,0), secondTable14_1 * radix^150),
   ((-15,1), secondTable14_2 * radix^150),
   ((-15,2), secondTable14_3 * radix^150),
   ((-14,0), secondTable14_4 * radix^150),
   ((-14,1), secondTable14_5 * radix^150),
   ((-14,2), secondTable14_6 * radix^150),
   ((-13,0), secondTable14_7 * radix^150),
   ((-13,1), secondTable14_8 * radix^150),
   ((-13,2), secondTable14_9 * radix^150),
   ((-12,0), secondTable14_10 * radix^150),
   ((-12,1), secondTable14_10 * radix^150),
   ((-11,0), secondTable14_11 * radix^150),
   ((-11,1), secondTable14_11 * radix^150),
   ((-10,0), secondTable14_12 * radix^150),
   ((-10,1), secondTable14_12 * radix^150),
   ((-9,0), secondTable14_13 * radix^150),
   ((-9,1), secondTable14_13 * radix^150),
   ((-8,0), secondTable14_14 * radix^150),
   ((-8,1), secondTable14_14 * radix^150),
   ((-7,0), secondTable14_15 * radix^150),
   ((-7,1), secondTable14_15 * radix^150),
   ((-6,0), secondTable14_16 * radix^150),
   ((-6,1), secondTable14_16 * radix^150),
   ((-5,0), secondTable14_17 * radix^150),
   ((-5,1), secondTable14_17 * radix^150),
   ((-4,0), secondTable14_18 * radix^150),
   ((-4,1), secondTable14_18 * radix^150),
   ((-3,0), secondTable14_19 * radix^150),
   ((-3,1), secondTable14_19 * radix^150),
   ((-2,0), secondTable14_20 * radix^150),
   ((-2,1), secondTable14_20 * radix^150),
   ((-1,0), secondTable14_21 * radix^150),
   ((-1,1), secondTable14_21 * radix^150),
   ((0,0), secondTable14_22 * radix^150),
   ((0,1), secondTable14_22 * radix^150)]

def stem15 : Terms :=
  [((-11,0), secondTable15_0 * radix^150),
   ((-11,1), secondTable15_0 * radix^150),
   ((-10,0), secondTable15_1 * radix^150),
   ((-10,1), secondTable15_1 * radix^150),
   ((-9,0), secondTable15_2 * radix^150),
   ((-9,1), secondTable15_2 * radix^150),
   ((-8,0), secondTable15_3 * radix^150),
   ((-8,1), secondTable15_3 * radix^150),
   ((-7,0), secondTable15_4 * radix^150),
   ((-7,1), secondTable15_4 * radix^150),
   ((-6,0), secondTable15_5 * radix^150),
   ((-6,1), secondTable15_5 * radix^150),
   ((-5,0), secondTable15_6 * radix^150),
   ((-5,1), secondTable15_6 * radix^150),
   ((-4,0), secondTable15_7 * radix^150),
   ((-4,1), secondTable15_7 * radix^150),
   ((-3,0), secondTable15_8 * radix^150),
   ((-3,1), secondTable15_8 * radix^150),
   ((-2,0), secondTable15_9 * radix^150),
   ((-2,1), secondTable15_9 * radix^150),
   ((-1,0), secondTable15_10 * radix^150),
   ((-1,1), secondTable15_10 * radix^150),
   ((0,0), secondTable15_11 * radix^150),
   ((0,1), secondTable15_11 * radix^150)]

def stem16 : Terms :=
  [((-11,0), secondTable16_0 * radix^150),
   ((-11,1), secondTable16_0 * radix^150),
   ((-10,0), secondTable16_1 * radix^150),
   ((-10,1), secondTable16_1 * radix^150),
   ((-9,0), secondTable16_2 * radix^150),
   ((-9,1), secondTable16_2 * radix^150),
   ((-8,0), secondTable16_3 * radix^150),
   ((-8,1), secondTable16_3 * radix^150),
   ((-7,0), secondTable16_4 * radix^150),
   ((-7,1), secondTable16_4 * radix^150),
   ((-6,0), secondTable16_5 * radix^150),
   ((-6,1), secondTable16_5 * radix^150),
   ((-5,0), secondTable16_6 * radix^150),
   ((-5,1), secondTable16_6 * radix^150),
   ((-4,0), secondTable16_7 * radix^150),
   ((-4,1), secondTable16_7 * radix^150),
   ((-3,0), secondTable16_8 * radix^150),
   ((-3,1), secondTable16_8 * radix^150),
   ((-2,0), secondTable16_9 * radix^150),
   ((-2,1), secondTable16_9 * radix^150),
   ((-1,0), secondTable16_10 * radix^150),
   ((-1,1), secondTable16_10 * radix^150),
   ((0,0), secondTable16_11 * radix^150),
   ((0,1), secondTable16_11 * radix^150)]

def residual (d : ℕ) : Terms :=
  [stem04, stem05, stem06, stem07, stem08, stem09, stem10, stem11, stem12, stem13, stem14, stem15, stem16].getD (d-4) []

theorem split_exact (d : ℕ) (lo : 4 ≤ d) (hd : d ≤ 16) :
    spread (-(d:ℤ)) firstTable = residual d ++ twinTerms commonTerms := by
  have rangeCases : d=4 ∨ d=5 ∨ d=6 ∨ d=7 ∨ d=8 ∨ d=9 ∨ d=10 ∨ d=11 ∨ d=12 ∨ d=13 ∨ d=14 ∨ d=15 ∨ d=16 := by omega
  rcases rangeCases with e4 | e5 | e6 | e7 | e8 | e9 | e10 | e11 | e12 | e13 | e14 | e15 | e16
  · subst d
    exact secondTable04_eq.trans (by rfl)
  · subst d
    exact secondTable05_eq.trans (by rfl)
  · subst d
    exact secondTable06_eq.trans (by rfl)
  · subst d
    exact secondTable07_eq.trans (by rfl)
  · subst d
    exact secondTable08_eq.trans (by rfl)
  · subst d
    exact secondTable09_eq.trans (by rfl)
  · subst d
    exact secondTable10_eq.trans (by rfl)
  · subst d
    exact secondTable11_eq.trans (by rfl)
  · subst d
    exact secondTable12_eq.trans (by rfl)
  · subst d
    exact secondTable13_eq.trans (by rfl)
  · subst d
    exact secondTable14_eq.trans (by rfl)
  · subst d
    exact secondTable15_eq.trans (by rfl)
  · subst d
    exact secondTable16_eq.trans (by rfl)

def commonShift (t : ℕ) : ℤ :=
  twinFlux (-(16:ℤ)-61+↑(t/3)) (t%3) commonTerms

theorem common_shift_eq (d i : ℕ) (hd : d ≤ 16) :
    commonShift (index d i) =
      twinFlux (-(d:ℤ)-61+↑(i/3)) (i%3) commonTerms := by
  have row : -(16:ℤ)-61+↑(index d i/3) = -(d:ℤ)-61+↑(i/3) := by
    unfold index
    omega
  have channel : index d i%3 = i%3 := by
    unfold index
    omega
  rw [commonShift, row, channel]

theorem reuse_correct (d i : ℕ) (lo : 4 ≤ d) (hd : d ≤ 16) :
    target d i ≡ tailTarget d (residual d) i - commonShift (index d i)
      [ZMOD radix^399] := by
  have h := tailTarget_correct d _ (split_exact d lo hd) i
  rw [tail_append, ← common_shift_eq d i hd] at h
  exact h

def slim (t : ℕ) (lowWord highWord shared : ℤ) (d : ℕ) : Bool :=
  if 3*(16-d) ≤ t then
    let z := tailTarget d (residual d) (t - 3*(16-d)) - shared
    ok640 399 (z-lowWord) && ok640 399 (highWord-z)
  else true

def combined (t : ℕ) (c r : Triple) (shared : ℤ) : Bool :=
  (admitted c r && (if t < 36 then inTriple01 zeroTriple01 c r else true)) &&
  (List.range' 4 13).all (slim t (lowerWord (low c r)) (upperWord (high c r)) shared)

def fan (t : ℕ) : Bool :=
  combined t (fast_centerRows16 t) (fast_deltaRows16 t) (commonShift t)

theorem fan_eq (t : ℕ) :
    fan t = (condition t && (List.range' 4 13).all
      (slim t (lowerWord (low (cRow t) (rRow t))) (upperWord (high (cRow t) (rRow t))) (commonShift t))) := by
  rw [fan, fast_centerRows16_eq, fast_deltaRows16_eq]
  rfl

theorem fan_sound (d i : ℕ) (lo : 4 ≤ d) (hd : d ≤ 16)
    (ok : fan (index d i) = true) : Row d i := by
  rw [fan_eq, Bool.and_eq_true] at ok
  have slot := List.all_eq_true.mp ok.2 d (by
    have hu : d < 4+13 := by omega
    simpa using And.intro lo hu)
  have ge : 3*(16-d) ≤ index d i := by unfold index; omega
  have back : index d i - 3*(16-d) = i := by unfold index; omega
  rw [slim, if_pos ge, back] at slot
  exact ⟨_, reuse_correct d i lo hd, slot⟩

def fansCheck (start n : ℕ) : Bool := (List.range' start n).all fan

theorem fans_sound {start n : ℕ} (ok : fansCheck start n = true) :
    Range (fun t ↦ fan t = true) start (start+n) := by
  intro t lo hi
  exact List.all_eq_true.mp ok t (by simpa using And.intro lo hi)

theorem fan_condition (t : ℕ) (h : fan t = true) : condition t = true := by
  rw [fan_eq, Bool.and_eq_true] at h
  exact h.1

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.twinFlux_eq
#print axioms EdenForty.Packed.Band.append_flux
#print axioms EdenForty.Packed.Band.tail_append
#print axioms EdenForty.Packed.Band.split_exact
#print axioms EdenForty.Packed.Band.reuse_correct
#print axioms EdenForty.Packed.Band.fan_sound
#print axioms EdenForty.Packed.Band.fans_sound
#print axioms EdenForty.Packed.Band.fan_condition
