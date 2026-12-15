import TiltDB
import TiltImport
import Zone0498
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0997

private noncomputable def pk3988 : Packet EdenMoment.prices 3988 Bundle0498.v4 :=
  witness% EdenMoment.prices 3988 Zone498.valid4 Bundle0498.v4
private theorem check3988 : test 3988 Bundle0498.v4 (EdenMoment.prices 3988) pk3988.result = true := by decide +kernel
theorem ok3988 : Done EdenMoment.prices 3988 := ⟨Bundle0498.v4,pk3988,check3988⟩

private noncomputable def pk3989 : Packet EdenMoment.prices 3989 Bundle0498.v5 :=
  witness% EdenMoment.prices 3989 Zone498.valid5 Bundle0498.v5
private theorem check3989 : test 3989 Bundle0498.v5 (EdenMoment.prices 3989) pk3989.result = true := by decide +kernel
theorem ok3989 : Done EdenMoment.prices 3989 := ⟨Bundle0498.v5,pk3989,check3989⟩

private noncomputable def pk3990 : Packet EdenMoment.prices 3990 Bundle0498.v6 :=
  witness% EdenMoment.prices 3990 Zone498.valid6 Bundle0498.v6
private theorem check3990 : test 3990 Bundle0498.v6 (EdenMoment.prices 3990) pk3990.result = true := by decide +kernel
theorem ok3990 : Done EdenMoment.prices 3990 := ⟨Bundle0498.v6,pk3990,check3990⟩

private noncomputable def pk3991 : Packet EdenMoment.prices 3991 Bundle0498.v7 :=
  witness% EdenMoment.prices 3991 Zone498.valid7 Bundle0498.v7
private theorem check3991 : test 3991 Bundle0498.v7 (EdenMoment.prices 3991) pk3991.result = true := by decide +kernel
theorem ok3991 : Done EdenMoment.prices 3991 := ⟨Bundle0498.v7,pk3991,check3991⟩
theorem ready : Complete prices 3988 3992 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3988) (EdenMoment.single ok3989)) (EdenMoment.merge (EdenMoment.single ok3990) (EdenMoment.single ok3991)))
end TiltSeg0997
#print axioms TiltSeg0997.ready
