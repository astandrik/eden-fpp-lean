import TiltDB
import TiltImport
import Zone0748
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1497

private noncomputable def pk5988 : Packet EdenMoment.prices 5988 Bundle0748.v4 :=
  witness% EdenMoment.prices 5988 Zone748.valid4 Bundle0748.v4
private theorem check5988 : test 5988 Bundle0748.v4 (EdenMoment.prices 5988) pk5988.result = true := by decide +kernel
theorem ok5988 : Done EdenMoment.prices 5988 := ⟨Bundle0748.v4,pk5988,check5988⟩

private noncomputable def pk5989 : Packet EdenMoment.prices 5989 Bundle0748.v5 :=
  witness% EdenMoment.prices 5989 Zone748.valid5 Bundle0748.v5
private theorem check5989 : test 5989 Bundle0748.v5 (EdenMoment.prices 5989) pk5989.result = true := by decide +kernel
theorem ok5989 : Done EdenMoment.prices 5989 := ⟨Bundle0748.v5,pk5989,check5989⟩

private noncomputable def pk5990 : Packet EdenMoment.prices 5990 Bundle0748.v6 :=
  witness% EdenMoment.prices 5990 Zone748.valid6 Bundle0748.v6
private theorem check5990 : test 5990 Bundle0748.v6 (EdenMoment.prices 5990) pk5990.result = true := by decide +kernel
theorem ok5990 : Done EdenMoment.prices 5990 := ⟨Bundle0748.v6,pk5990,check5990⟩

private noncomputable def pk5991 : Packet EdenMoment.prices 5991 Bundle0748.v7 :=
  witness% EdenMoment.prices 5991 Zone748.valid7 Bundle0748.v7
private theorem check5991 : test 5991 Bundle0748.v7 (EdenMoment.prices 5991) pk5991.result = true := by decide +kernel
theorem ok5991 : Done EdenMoment.prices 5991 := ⟨Bundle0748.v7,pk5991,check5991⟩
theorem ready : Complete prices 5988 5992 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5988) (EdenMoment.single ok5989)) (EdenMoment.merge (EdenMoment.single ok5990) (EdenMoment.single ok5991)))
end TiltSeg1497
#print axioms TiltSeg1497.ready
