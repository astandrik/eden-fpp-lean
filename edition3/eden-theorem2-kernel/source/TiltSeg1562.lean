import TiltDB
import TiltImport
import Zone0781
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1562

private noncomputable def pk6248 : Packet EdenMoment.prices 6248 Bundle0781.v0 :=
  witness% EdenMoment.prices 6248 Zone781.valid0 Bundle0781.v0
private theorem check6248 : test 6248 Bundle0781.v0 (EdenMoment.prices 6248) pk6248.result = true := by decide +kernel
theorem ok6248 : Done EdenMoment.prices 6248 := ⟨Bundle0781.v0,pk6248,check6248⟩

private noncomputable def pk6249 : Packet EdenMoment.prices 6249 Bundle0781.v1 :=
  witness% EdenMoment.prices 6249 Zone781.valid1 Bundle0781.v1
private theorem check6249 : test 6249 Bundle0781.v1 (EdenMoment.prices 6249) pk6249.result = true := by decide +kernel
theorem ok6249 : Done EdenMoment.prices 6249 := ⟨Bundle0781.v1,pk6249,check6249⟩

private noncomputable def pk6250 : Packet EdenMoment.prices 6250 Bundle0781.v2 :=
  witness% EdenMoment.prices 6250 Zone781.valid2 Bundle0781.v2
private theorem check6250 : test 6250 Bundle0781.v2 (EdenMoment.prices 6250) pk6250.result = true := by decide +kernel
theorem ok6250 : Done EdenMoment.prices 6250 := ⟨Bundle0781.v2,pk6250,check6250⟩

private noncomputable def pk6251 : Packet EdenMoment.prices 6251 Bundle0781.v3 :=
  witness% EdenMoment.prices 6251 Zone781.valid3 Bundle0781.v3
private theorem check6251 : test 6251 Bundle0781.v3 (EdenMoment.prices 6251) pk6251.result = true := by decide +kernel
theorem ok6251 : Done EdenMoment.prices 6251 := ⟨Bundle0781.v3,pk6251,check6251⟩
theorem ready : Complete prices 6248 6252 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6248) (EdenMoment.single ok6249)) (EdenMoment.merge (EdenMoment.single ok6250) (EdenMoment.single ok6251)))
end TiltSeg1562
#print axioms TiltSeg1562.ready
