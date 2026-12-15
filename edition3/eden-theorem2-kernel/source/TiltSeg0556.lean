import TiltDB
import TiltImport
import Zone0278
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0556

private noncomputable def pk2224 : Packet EdenMoment.prices 2224 Bundle0278.v0 :=
  witness% EdenMoment.prices 2224 Zone278.valid0 Bundle0278.v0
private theorem check2224 : test 2224 Bundle0278.v0 (EdenMoment.prices 2224) pk2224.result = true := by decide +kernel
theorem ok2224 : Done EdenMoment.prices 2224 := ⟨Bundle0278.v0,pk2224,check2224⟩

private noncomputable def pk2225 : Packet EdenMoment.prices 2225 Bundle0278.v1 :=
  witness% EdenMoment.prices 2225 Zone278.valid1 Bundle0278.v1
private theorem check2225 : test 2225 Bundle0278.v1 (EdenMoment.prices 2225) pk2225.result = true := by decide +kernel
theorem ok2225 : Done EdenMoment.prices 2225 := ⟨Bundle0278.v1,pk2225,check2225⟩

private noncomputable def pk2226 : Packet EdenMoment.prices 2226 Bundle0278.v2 :=
  witness% EdenMoment.prices 2226 Zone278.valid2 Bundle0278.v2
private theorem check2226 : test 2226 Bundle0278.v2 (EdenMoment.prices 2226) pk2226.result = true := by decide +kernel
theorem ok2226 : Done EdenMoment.prices 2226 := ⟨Bundle0278.v2,pk2226,check2226⟩

private noncomputable def pk2227 : Packet EdenMoment.prices 2227 Bundle0278.v3 :=
  witness% EdenMoment.prices 2227 Zone278.valid3 Bundle0278.v3
private theorem check2227 : test 2227 Bundle0278.v3 (EdenMoment.prices 2227) pk2227.result = true := by decide +kernel
theorem ok2227 : Done EdenMoment.prices 2227 := ⟨Bundle0278.v3,pk2227,check2227⟩
theorem ready : Complete prices 2224 2228 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2224) (EdenMoment.single ok2225)) (EdenMoment.merge (EdenMoment.single ok2226) (EdenMoment.single ok2227)))
end TiltSeg0556
#print axioms TiltSeg0556.ready
