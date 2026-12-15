import TiltDB
import TiltImport
import Zone0360
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0720

private noncomputable def pk2880 : Packet EdenMoment.prices 2880 Bundle0360.v0 :=
  witness% EdenMoment.prices 2880 Zone360.valid0 Bundle0360.v0
private theorem check2880 : test 2880 Bundle0360.v0 (EdenMoment.prices 2880) pk2880.result = true := by decide +kernel
theorem ok2880 : Done EdenMoment.prices 2880 := ⟨Bundle0360.v0,pk2880,check2880⟩

private noncomputable def pk2881 : Packet EdenMoment.prices 2881 Bundle0360.v1 :=
  witness% EdenMoment.prices 2881 Zone360.valid1 Bundle0360.v1
private theorem check2881 : test 2881 Bundle0360.v1 (EdenMoment.prices 2881) pk2881.result = true := by decide +kernel
theorem ok2881 : Done EdenMoment.prices 2881 := ⟨Bundle0360.v1,pk2881,check2881⟩

private noncomputable def pk2882 : Packet EdenMoment.prices 2882 Bundle0360.v2 :=
  witness% EdenMoment.prices 2882 Zone360.valid2 Bundle0360.v2
private theorem check2882 : test 2882 Bundle0360.v2 (EdenMoment.prices 2882) pk2882.result = true := by decide +kernel
theorem ok2882 : Done EdenMoment.prices 2882 := ⟨Bundle0360.v2,pk2882,check2882⟩

private noncomputable def pk2883 : Packet EdenMoment.prices 2883 Bundle0360.v3 :=
  witness% EdenMoment.prices 2883 Zone360.valid3 Bundle0360.v3
private theorem check2883 : test 2883 Bundle0360.v3 (EdenMoment.prices 2883) pk2883.result = true := by decide +kernel
theorem ok2883 : Done EdenMoment.prices 2883 := ⟨Bundle0360.v3,pk2883,check2883⟩
theorem ready : Complete prices 2880 2884 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2880) (EdenMoment.single ok2881)) (EdenMoment.merge (EdenMoment.single ok2882) (EdenMoment.single ok2883)))
end TiltSeg0720
#print axioms TiltSeg0720.ready
