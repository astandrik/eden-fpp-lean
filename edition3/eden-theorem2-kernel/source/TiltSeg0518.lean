import TiltDB
import TiltImport
import Zone0259
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0518

private noncomputable def pk2072 : Packet EdenMoment.prices 2072 Bundle0259.v0 :=
  witness% EdenMoment.prices 2072 Zone259.valid0 Bundle0259.v0
private theorem check2072 : test 2072 Bundle0259.v0 (EdenMoment.prices 2072) pk2072.result = true := by decide +kernel
theorem ok2072 : Done EdenMoment.prices 2072 := ⟨Bundle0259.v0,pk2072,check2072⟩

private noncomputable def pk2073 : Packet EdenMoment.prices 2073 Bundle0259.v1 :=
  witness% EdenMoment.prices 2073 Zone259.valid1 Bundle0259.v1
private theorem check2073 : test 2073 Bundle0259.v1 (EdenMoment.prices 2073) pk2073.result = true := by decide +kernel
theorem ok2073 : Done EdenMoment.prices 2073 := ⟨Bundle0259.v1,pk2073,check2073⟩

private noncomputable def pk2074 : Packet EdenMoment.prices 2074 Bundle0259.v2 :=
  witness% EdenMoment.prices 2074 Zone259.valid2 Bundle0259.v2
private theorem check2074 : test 2074 Bundle0259.v2 (EdenMoment.prices 2074) pk2074.result = true := by decide +kernel
theorem ok2074 : Done EdenMoment.prices 2074 := ⟨Bundle0259.v2,pk2074,check2074⟩

private noncomputable def pk2075 : Packet EdenMoment.prices 2075 Bundle0259.v3 :=
  witness% EdenMoment.prices 2075 Zone259.valid3 Bundle0259.v3
private theorem check2075 : test 2075 Bundle0259.v3 (EdenMoment.prices 2075) pk2075.result = true := by decide +kernel
theorem ok2075 : Done EdenMoment.prices 2075 := ⟨Bundle0259.v3,pk2075,check2075⟩
theorem ready : Complete prices 2072 2076 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2072) (EdenMoment.single ok2073)) (EdenMoment.merge (EdenMoment.single ok2074) (EdenMoment.single ok2075)))
end TiltSeg0518
#print axioms TiltSeg0518.ready
