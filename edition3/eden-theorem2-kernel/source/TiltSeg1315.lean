import TiltDB
import TiltImport
import Zone0657
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1315

private noncomputable def pk5260 : Packet EdenMoment.prices 5260 Bundle0657.v4 :=
  witness% EdenMoment.prices 5260 Zone657.valid4 Bundle0657.v4
private theorem check5260 : test 5260 Bundle0657.v4 (EdenMoment.prices 5260) pk5260.result = true := by decide +kernel
theorem ok5260 : Done EdenMoment.prices 5260 := ⟨Bundle0657.v4,pk5260,check5260⟩

private noncomputable def pk5261 : Packet EdenMoment.prices 5261 Bundle0657.v5 :=
  witness% EdenMoment.prices 5261 Zone657.valid5 Bundle0657.v5
private theorem check5261 : test 5261 Bundle0657.v5 (EdenMoment.prices 5261) pk5261.result = true := by decide +kernel
theorem ok5261 : Done EdenMoment.prices 5261 := ⟨Bundle0657.v5,pk5261,check5261⟩

private noncomputable def pk5262 : Packet EdenMoment.prices 5262 Bundle0657.v6 :=
  witness% EdenMoment.prices 5262 Zone657.valid6 Bundle0657.v6
private theorem check5262 : test 5262 Bundle0657.v6 (EdenMoment.prices 5262) pk5262.result = true := by decide +kernel
theorem ok5262 : Done EdenMoment.prices 5262 := ⟨Bundle0657.v6,pk5262,check5262⟩

private noncomputable def pk5263 : Packet EdenMoment.prices 5263 Bundle0657.v7 :=
  witness% EdenMoment.prices 5263 Zone657.valid7 Bundle0657.v7
private theorem check5263 : test 5263 Bundle0657.v7 (EdenMoment.prices 5263) pk5263.result = true := by decide +kernel
theorem ok5263 : Done EdenMoment.prices 5263 := ⟨Bundle0657.v7,pk5263,check5263⟩
theorem ready : Complete prices 5260 5264 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5260) (EdenMoment.single ok5261)) (EdenMoment.merge (EdenMoment.single ok5262) (EdenMoment.single ok5263)))
end TiltSeg1315
#print axioms TiltSeg1315.ready
