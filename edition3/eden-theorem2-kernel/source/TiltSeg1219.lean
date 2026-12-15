import TiltDB
import TiltImport
import Zone0609
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1219

private noncomputable def pk4876 : Packet EdenMoment.prices 4876 Bundle0609.v4 :=
  witness% EdenMoment.prices 4876 Zone609.valid4 Bundle0609.v4
private theorem check4876 : test 4876 Bundle0609.v4 (EdenMoment.prices 4876) pk4876.result = true := by decide +kernel
theorem ok4876 : Done EdenMoment.prices 4876 := ⟨Bundle0609.v4,pk4876,check4876⟩

private noncomputable def pk4877 : Packet EdenMoment.prices 4877 Bundle0609.v5 :=
  witness% EdenMoment.prices 4877 Zone609.valid5 Bundle0609.v5
private theorem check4877 : test 4877 Bundle0609.v5 (EdenMoment.prices 4877) pk4877.result = true := by decide +kernel
theorem ok4877 : Done EdenMoment.prices 4877 := ⟨Bundle0609.v5,pk4877,check4877⟩

private noncomputable def pk4878 : Packet EdenMoment.prices 4878 Bundle0609.v6 :=
  witness% EdenMoment.prices 4878 Zone609.valid6 Bundle0609.v6
private theorem check4878 : test 4878 Bundle0609.v6 (EdenMoment.prices 4878) pk4878.result = true := by decide +kernel
theorem ok4878 : Done EdenMoment.prices 4878 := ⟨Bundle0609.v6,pk4878,check4878⟩

private noncomputable def pk4879 : Packet EdenMoment.prices 4879 Bundle0609.v7 :=
  witness% EdenMoment.prices 4879 Zone609.valid7 Bundle0609.v7
private theorem check4879 : test 4879 Bundle0609.v7 (EdenMoment.prices 4879) pk4879.result = true := by decide +kernel
theorem ok4879 : Done EdenMoment.prices 4879 := ⟨Bundle0609.v7,pk4879,check4879⟩
theorem ready : Complete prices 4876 4880 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4876) (EdenMoment.single ok4877)) (EdenMoment.merge (EdenMoment.single ok4878) (EdenMoment.single ok4879)))
end TiltSeg1219
#print axioms TiltSeg1219.ready
