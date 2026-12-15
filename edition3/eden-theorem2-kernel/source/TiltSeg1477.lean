import TiltDB
import TiltImport
import Zone0738
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1477

private noncomputable def pk5908 : Packet EdenMoment.prices 5908 Bundle0738.v4 :=
  witness% EdenMoment.prices 5908 Zone738.valid4 Bundle0738.v4
private theorem check5908 : test 5908 Bundle0738.v4 (EdenMoment.prices 5908) pk5908.result = true := by decide +kernel
theorem ok5908 : Done EdenMoment.prices 5908 := ⟨Bundle0738.v4,pk5908,check5908⟩

private noncomputable def pk5909 : Packet EdenMoment.prices 5909 Bundle0738.v5 :=
  witness% EdenMoment.prices 5909 Zone738.valid5 Bundle0738.v5
private theorem check5909 : test 5909 Bundle0738.v5 (EdenMoment.prices 5909) pk5909.result = true := by decide +kernel
theorem ok5909 : Done EdenMoment.prices 5909 := ⟨Bundle0738.v5,pk5909,check5909⟩

private noncomputable def pk5910 : Packet EdenMoment.prices 5910 Bundle0738.v6 :=
  witness% EdenMoment.prices 5910 Zone738.valid6 Bundle0738.v6
private theorem check5910 : test 5910 Bundle0738.v6 (EdenMoment.prices 5910) pk5910.result = true := by decide +kernel
theorem ok5910 : Done EdenMoment.prices 5910 := ⟨Bundle0738.v6,pk5910,check5910⟩

private noncomputable def pk5911 : Packet EdenMoment.prices 5911 Bundle0738.v7 :=
  witness% EdenMoment.prices 5911 Zone738.valid7 Bundle0738.v7
private theorem check5911 : test 5911 Bundle0738.v7 (EdenMoment.prices 5911) pk5911.result = true := by decide +kernel
theorem ok5911 : Done EdenMoment.prices 5911 := ⟨Bundle0738.v7,pk5911,check5911⟩
theorem ready : Complete prices 5908 5912 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5908) (EdenMoment.single ok5909)) (EdenMoment.merge (EdenMoment.single ok5910) (EdenMoment.single ok5911)))
end TiltSeg1477
#print axioms TiltSeg1477.ready
