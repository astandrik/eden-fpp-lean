import TiltDB
import TiltImport
import Zone0018
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0037

private noncomputable def pk148 : Packet EdenMoment.prices 148 Bundle0018.v4 :=
  witness% EdenMoment.prices 148 Zone18.valid4 Bundle0018.v4
private theorem check148 : test 148 Bundle0018.v4 (EdenMoment.prices 148) pk148.result = true := by decide +kernel
theorem ok148 : Done EdenMoment.prices 148 := ⟨Bundle0018.v4,pk148,check148⟩

private noncomputable def pk149 : Packet EdenMoment.prices 149 Bundle0018.v5 :=
  witness% EdenMoment.prices 149 Zone18.valid5 Bundle0018.v5
private theorem check149 : test 149 Bundle0018.v5 (EdenMoment.prices 149) pk149.result = true := by decide +kernel
theorem ok149 : Done EdenMoment.prices 149 := ⟨Bundle0018.v5,pk149,check149⟩

private noncomputable def pk150 : Packet EdenMoment.prices 150 Bundle0018.v6 :=
  witness% EdenMoment.prices 150 Zone18.valid6 Bundle0018.v6
private theorem check150 : test 150 Bundle0018.v6 (EdenMoment.prices 150) pk150.result = true := by decide +kernel
theorem ok150 : Done EdenMoment.prices 150 := ⟨Bundle0018.v6,pk150,check150⟩

private noncomputable def pk151 : Packet EdenMoment.prices 151 Bundle0018.v7 :=
  witness% EdenMoment.prices 151 Zone18.valid7 Bundle0018.v7
private theorem check151 : test 151 Bundle0018.v7 (EdenMoment.prices 151) pk151.result = true := by decide +kernel
theorem ok151 : Done EdenMoment.prices 151 := ⟨Bundle0018.v7,pk151,check151⟩
theorem ready : Complete prices 148 152 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok148) (EdenMoment.single ok149)) (EdenMoment.merge (EdenMoment.single ok150) (EdenMoment.single ok151)))
end TiltSeg0037
#print axioms TiltSeg0037.ready
