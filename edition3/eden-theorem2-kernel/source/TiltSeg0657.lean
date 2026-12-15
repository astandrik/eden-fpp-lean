import TiltDB
import TiltImport
import Zone0328
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0657

private noncomputable def pk2628 : Packet EdenMoment.prices 2628 Bundle0328.v4 :=
  witness% EdenMoment.prices 2628 Zone328.valid4 Bundle0328.v4
private theorem check2628 : test 2628 Bundle0328.v4 (EdenMoment.prices 2628) pk2628.result = true := by decide +kernel
theorem ok2628 : Done EdenMoment.prices 2628 := ⟨Bundle0328.v4,pk2628,check2628⟩

private noncomputable def pk2629 : Packet EdenMoment.prices 2629 Bundle0328.v5 :=
  witness% EdenMoment.prices 2629 Zone328.valid5 Bundle0328.v5
private theorem check2629 : test 2629 Bundle0328.v5 (EdenMoment.prices 2629) pk2629.result = true := by decide +kernel
theorem ok2629 : Done EdenMoment.prices 2629 := ⟨Bundle0328.v5,pk2629,check2629⟩

private noncomputable def pk2630 : Packet EdenMoment.prices 2630 Bundle0328.v6 :=
  witness% EdenMoment.prices 2630 Zone328.valid6 Bundle0328.v6
private theorem check2630 : test 2630 Bundle0328.v6 (EdenMoment.prices 2630) pk2630.result = true := by decide +kernel
theorem ok2630 : Done EdenMoment.prices 2630 := ⟨Bundle0328.v6,pk2630,check2630⟩

private noncomputable def pk2631 : Packet EdenMoment.prices 2631 Bundle0328.v7 :=
  witness% EdenMoment.prices 2631 Zone328.valid7 Bundle0328.v7
private theorem check2631 : test 2631 Bundle0328.v7 (EdenMoment.prices 2631) pk2631.result = true := by decide +kernel
theorem ok2631 : Done EdenMoment.prices 2631 := ⟨Bundle0328.v7,pk2631,check2631⟩
theorem ready : Complete prices 2628 2632 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2628) (EdenMoment.single ok2629)) (EdenMoment.merge (EdenMoment.single ok2630) (EdenMoment.single ok2631)))
end TiltSeg0657
#print axioms TiltSeg0657.ready
