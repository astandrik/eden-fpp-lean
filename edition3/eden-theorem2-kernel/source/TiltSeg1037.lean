import TiltDB
import TiltImport
import Zone0518
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1037

private noncomputable def pk4148 : Packet EdenMoment.prices 4148 Bundle0518.v4 :=
  witness% EdenMoment.prices 4148 Zone518.valid4 Bundle0518.v4
private theorem check4148 : test 4148 Bundle0518.v4 (EdenMoment.prices 4148) pk4148.result = true := by decide +kernel
theorem ok4148 : Done EdenMoment.prices 4148 := ⟨Bundle0518.v4,pk4148,check4148⟩

private noncomputable def pk4149 : Packet EdenMoment.prices 4149 Bundle0518.v5 :=
  witness% EdenMoment.prices 4149 Zone518.valid5 Bundle0518.v5
private theorem check4149 : test 4149 Bundle0518.v5 (EdenMoment.prices 4149) pk4149.result = true := by decide +kernel
theorem ok4149 : Done EdenMoment.prices 4149 := ⟨Bundle0518.v5,pk4149,check4149⟩

private noncomputable def pk4150 : Packet EdenMoment.prices 4150 Bundle0518.v6 :=
  witness% EdenMoment.prices 4150 Zone518.valid6 Bundle0518.v6
private theorem check4150 : test 4150 Bundle0518.v6 (EdenMoment.prices 4150) pk4150.result = true := by decide +kernel
theorem ok4150 : Done EdenMoment.prices 4150 := ⟨Bundle0518.v6,pk4150,check4150⟩

private noncomputable def pk4151 : Packet EdenMoment.prices 4151 Bundle0518.v7 :=
  witness% EdenMoment.prices 4151 Zone518.valid7 Bundle0518.v7
private theorem check4151 : test 4151 Bundle0518.v7 (EdenMoment.prices 4151) pk4151.result = true := by decide +kernel
theorem ok4151 : Done EdenMoment.prices 4151 := ⟨Bundle0518.v7,pk4151,check4151⟩
theorem ready : Complete prices 4148 4152 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4148) (EdenMoment.single ok4149)) (EdenMoment.merge (EdenMoment.single ok4150) (EdenMoment.single ok4151)))
end TiltSeg1037
#print axioms TiltSeg1037.ready
