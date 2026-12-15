import TiltDB
import TiltImport
import Zone0734
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1469

private noncomputable def pk5876 : Packet EdenMoment.prices 5876 Bundle0734.v4 :=
  witness% EdenMoment.prices 5876 Zone734.valid4 Bundle0734.v4
private theorem check5876 : test 5876 Bundle0734.v4 (EdenMoment.prices 5876) pk5876.result = true := by decide +kernel
theorem ok5876 : Done EdenMoment.prices 5876 := ⟨Bundle0734.v4,pk5876,check5876⟩

private noncomputable def pk5877 : Packet EdenMoment.prices 5877 Bundle0734.v5 :=
  witness% EdenMoment.prices 5877 Zone734.valid5 Bundle0734.v5
private theorem check5877 : test 5877 Bundle0734.v5 (EdenMoment.prices 5877) pk5877.result = true := by decide +kernel
theorem ok5877 : Done EdenMoment.prices 5877 := ⟨Bundle0734.v5,pk5877,check5877⟩

private noncomputable def pk5878 : Packet EdenMoment.prices 5878 Bundle0734.v6 :=
  witness% EdenMoment.prices 5878 Zone734.valid6 Bundle0734.v6
private theorem check5878 : test 5878 Bundle0734.v6 (EdenMoment.prices 5878) pk5878.result = true := by decide +kernel
theorem ok5878 : Done EdenMoment.prices 5878 := ⟨Bundle0734.v6,pk5878,check5878⟩

private noncomputable def pk5879 : Packet EdenMoment.prices 5879 Bundle0734.v7 :=
  witness% EdenMoment.prices 5879 Zone734.valid7 Bundle0734.v7
private theorem check5879 : test 5879 Bundle0734.v7 (EdenMoment.prices 5879) pk5879.result = true := by decide +kernel
theorem ok5879 : Done EdenMoment.prices 5879 := ⟨Bundle0734.v7,pk5879,check5879⟩
theorem ready : Complete prices 5876 5880 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5876) (EdenMoment.single ok5877)) (EdenMoment.merge (EdenMoment.single ok5878) (EdenMoment.single ok5879)))
end TiltSeg1469
#print axioms TiltSeg1469.ready
