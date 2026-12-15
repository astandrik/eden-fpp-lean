import TiltDB
import TiltImport
import Zone0727
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1455

private noncomputable def pk5820 : Packet EdenMoment.prices 5820 Bundle0727.v4 :=
  witness% EdenMoment.prices 5820 Zone727.valid4 Bundle0727.v4
private theorem check5820 : test 5820 Bundle0727.v4 (EdenMoment.prices 5820) pk5820.result = true := by decide +kernel
theorem ok5820 : Done EdenMoment.prices 5820 := ⟨Bundle0727.v4,pk5820,check5820⟩

private noncomputable def pk5821 : Packet EdenMoment.prices 5821 Bundle0727.v5 :=
  witness% EdenMoment.prices 5821 Zone727.valid5 Bundle0727.v5
private theorem check5821 : test 5821 Bundle0727.v5 (EdenMoment.prices 5821) pk5821.result = true := by decide +kernel
theorem ok5821 : Done EdenMoment.prices 5821 := ⟨Bundle0727.v5,pk5821,check5821⟩

private noncomputable def pk5822 : Packet EdenMoment.prices 5822 Bundle0727.v6 :=
  witness% EdenMoment.prices 5822 Zone727.valid6 Bundle0727.v6
private theorem check5822 : test 5822 Bundle0727.v6 (EdenMoment.prices 5822) pk5822.result = true := by decide +kernel
theorem ok5822 : Done EdenMoment.prices 5822 := ⟨Bundle0727.v6,pk5822,check5822⟩

private noncomputable def pk5823 : Packet EdenMoment.prices 5823 Bundle0727.v7 :=
  witness% EdenMoment.prices 5823 Zone727.valid7 Bundle0727.v7
private theorem check5823 : test 5823 Bundle0727.v7 (EdenMoment.prices 5823) pk5823.result = true := by decide +kernel
theorem ok5823 : Done EdenMoment.prices 5823 := ⟨Bundle0727.v7,pk5823,check5823⟩
theorem ready : Complete prices 5820 5824 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5820) (EdenMoment.single ok5821)) (EdenMoment.merge (EdenMoment.single ok5822) (EdenMoment.single ok5823)))
end TiltSeg1455
#print axioms TiltSeg1455.ready
