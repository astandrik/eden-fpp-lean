import TiltDB
import TiltImport
import Zone0255
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0511

private noncomputable def pk2044 : Packet EdenMoment.prices 2044 Bundle0255.v4 :=
  witness% EdenMoment.prices 2044 Zone255.valid4 Bundle0255.v4
private theorem check2044 : test 2044 Bundle0255.v4 (EdenMoment.prices 2044) pk2044.result = true := by decide +kernel
theorem ok2044 : Done EdenMoment.prices 2044 := ⟨Bundle0255.v4,pk2044,check2044⟩

private noncomputable def pk2045 : Packet EdenMoment.prices 2045 Bundle0255.v5 :=
  witness% EdenMoment.prices 2045 Zone255.valid5 Bundle0255.v5
private theorem check2045 : test 2045 Bundle0255.v5 (EdenMoment.prices 2045) pk2045.result = true := by decide +kernel
theorem ok2045 : Done EdenMoment.prices 2045 := ⟨Bundle0255.v5,pk2045,check2045⟩

private noncomputable def pk2046 : Packet EdenMoment.prices 2046 Bundle0255.v6 :=
  witness% EdenMoment.prices 2046 Zone255.valid6 Bundle0255.v6
private theorem check2046 : test 2046 Bundle0255.v6 (EdenMoment.prices 2046) pk2046.result = true := by decide +kernel
theorem ok2046 : Done EdenMoment.prices 2046 := ⟨Bundle0255.v6,pk2046,check2046⟩

private noncomputable def pk2047 : Packet EdenMoment.prices 2047 Bundle0255.v7 :=
  witness% EdenMoment.prices 2047 Zone255.valid7 Bundle0255.v7
private theorem check2047 : test 2047 Bundle0255.v7 (EdenMoment.prices 2047) pk2047.result = true := by decide +kernel
theorem ok2047 : Done EdenMoment.prices 2047 := ⟨Bundle0255.v7,pk2047,check2047⟩
theorem ready : Complete prices 2044 2048 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2044) (EdenMoment.single ok2045)) (EdenMoment.merge (EdenMoment.single ok2046) (EdenMoment.single ok2047)))
end TiltSeg0511
#print axioms TiltSeg0511.ready
