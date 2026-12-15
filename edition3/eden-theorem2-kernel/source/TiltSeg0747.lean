import TiltDB
import TiltImport
import Zone0373
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0747

private noncomputable def pk2988 : Packet EdenMoment.prices 2988 Bundle0373.v4 :=
  witness% EdenMoment.prices 2988 Zone373.valid4 Bundle0373.v4
private theorem check2988 : test 2988 Bundle0373.v4 (EdenMoment.prices 2988) pk2988.result = true := by decide +kernel
theorem ok2988 : Done EdenMoment.prices 2988 := ⟨Bundle0373.v4,pk2988,check2988⟩

private noncomputable def pk2989 : Packet EdenMoment.prices 2989 Bundle0373.v5 :=
  witness% EdenMoment.prices 2989 Zone373.valid5 Bundle0373.v5
private theorem check2989 : test 2989 Bundle0373.v5 (EdenMoment.prices 2989) pk2989.result = true := by decide +kernel
theorem ok2989 : Done EdenMoment.prices 2989 := ⟨Bundle0373.v5,pk2989,check2989⟩

private noncomputable def pk2990 : Packet EdenMoment.prices 2990 Bundle0373.v6 :=
  witness% EdenMoment.prices 2990 Zone373.valid6 Bundle0373.v6
private theorem check2990 : test 2990 Bundle0373.v6 (EdenMoment.prices 2990) pk2990.result = true := by decide +kernel
theorem ok2990 : Done EdenMoment.prices 2990 := ⟨Bundle0373.v6,pk2990,check2990⟩

private noncomputable def pk2991 : Packet EdenMoment.prices 2991 Bundle0373.v7 :=
  witness% EdenMoment.prices 2991 Zone373.valid7 Bundle0373.v7
private theorem check2991 : test 2991 Bundle0373.v7 (EdenMoment.prices 2991) pk2991.result = true := by decide +kernel
theorem ok2991 : Done EdenMoment.prices 2991 := ⟨Bundle0373.v7,pk2991,check2991⟩
theorem ready : Complete prices 2988 2992 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2988) (EdenMoment.single ok2989)) (EdenMoment.merge (EdenMoment.single ok2990) (EdenMoment.single ok2991)))
end TiltSeg0747
#print axioms TiltSeg0747.ready
