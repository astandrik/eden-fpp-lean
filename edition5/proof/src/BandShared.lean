import BandFanAt000
import BandFanAt016
import BandFanAt032
import BandFanAt048
import BandFanAt064
import BandFanAt080
import BandFanAt096
import BandFanAt112
import BandFanAt128
import BandFanAt144
import BandFanAt160
import BandFanAt176
import BandFanAt192
import BandFanAt208
import BandFanAt224
import BandFanAt240
import BandFanAt256
import BandFanAt272
import BandFanAt288
import BandFanAt304
import BandFanAt320
import BandFanAt336
import BandFanAt352
import BandFanAt368
import BandFanAt384
import BandFanAt400
import BandFanAt416
import BandFanAt432

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem allFans : ∀ t < 447, fan t = true :=
  finish (join (join (join (join fanSpan000 (join fanSpan016 fanSpan032)) (join (join fanSpan048 fanSpan064) (join fanSpan080 fanSpan096))) (join (join fanSpan112 (join fanSpan128 fanSpan144)) (join (join fanSpan160 fanSpan176) (join fanSpan192 fanSpan208)))) (join (join (join fanSpan224 (join fanSpan240 fanSpan256)) (join (join fanSpan272 fanSpan288) (join fanSpan304 fanSpan320))) (join (join fanSpan336 (join fanSpan352 fanSpan368)) (join (join fanSpan384 fanSpan400) (join fanSpan416 fanSpan432)))))

theorem prepared : Prepared := by
  intro t ht
  exact fan_condition t (allFans t ht)

theorem fromFans (d : ℕ) (lo : 4 ≤ d) (hd : d ≤ 16) :
    ∀ i < 3*(133+d), Row d i := by
  intro i hi
  exact fan_sound d i lo hd (allFans (index d i) (by unfold index;omega))

theorem exactRows04 : ∀ i < 411, Row 4 i :=
  fromFans 4 (by decide) (by decide)

theorem exactRows05 : ∀ i < 414, Row 5 i :=
  fromFans 5 (by decide) (by decide)

theorem exactRows06 : ∀ i < 417, Row 6 i :=
  fromFans 6 (by decide) (by decide)

theorem exactRows07 : ∀ i < 420, Row 7 i :=
  fromFans 7 (by decide) (by decide)

theorem exactRows08 : ∀ i < 423, Row 8 i :=
  fromFans 8 (by decide) (by decide)

theorem exactRows09 : ∀ i < 426, Row 9 i :=
  fromFans 9 (by decide) (by decide)

theorem exactRows10 : ∀ i < 429, Row 10 i :=
  fromFans 10 (by decide) (by decide)

theorem exactRows11 : ∀ i < 432, Row 11 i :=
  fromFans 11 (by decide) (by decide)

theorem exactRows12 : ∀ i < 435, Row 12 i :=
  fromFans 12 (by decide) (by decide)

theorem exactRows13 : ∀ i < 438, Row 13 i :=
  fromFans 13 (by decide) (by decide)

theorem exactRows14 : ∀ i < 441, Row 14 i :=
  fromFans 14 (by decide) (by decide)

theorem exactRows15 : ∀ i < 444, Row 15 i :=
  fromFans 15 (by decide) (by decide)

theorem exactRows16 : ∀ i < 447, Row 16 i :=
  fromFans 16 (by decide) (by decide)

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.allFans
#print axioms EdenForty.Packed.Band.prepared
#print axioms EdenForty.Packed.Band.fromFans
