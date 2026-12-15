import TiltDB
import TiltImport
import Zone0123
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0247

private noncomputable def pk988 : Packet EdenMoment.prices 988 Bundle0123.v4 :=
  witness% EdenMoment.prices 988 Zone123.valid4 Bundle0123.v4
private theorem check988 : test 988 Bundle0123.v4 (EdenMoment.prices 988) pk988.result = true := by decide +kernel
theorem ok988 : Done EdenMoment.prices 988 := ⟨Bundle0123.v4,pk988,check988⟩

private noncomputable def pk989 : Packet EdenMoment.prices 989 Bundle0123.v5 :=
  witness% EdenMoment.prices 989 Zone123.valid5 Bundle0123.v5
private theorem check989 : test 989 Bundle0123.v5 (EdenMoment.prices 989) pk989.result = true := by decide +kernel
theorem ok989 : Done EdenMoment.prices 989 := ⟨Bundle0123.v5,pk989,check989⟩

private noncomputable def pk990 : Packet EdenMoment.prices 990 Bundle0123.v6 :=
  witness% EdenMoment.prices 990 Zone123.valid6 Bundle0123.v6
private theorem check990 : test 990 Bundle0123.v6 (EdenMoment.prices 990) pk990.result = true := by decide +kernel
theorem ok990 : Done EdenMoment.prices 990 := ⟨Bundle0123.v6,pk990,check990⟩

private noncomputable def pk991 : Packet EdenMoment.prices 991 Bundle0123.v7 :=
  witness% EdenMoment.prices 991 Zone123.valid7 Bundle0123.v7
private theorem check991 : test 991 Bundle0123.v7 (EdenMoment.prices 991) pk991.result = true := by decide +kernel
theorem ok991 : Done EdenMoment.prices 991 := ⟨Bundle0123.v7,pk991,check991⟩
theorem ready : Complete prices 988 992 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok988) (EdenMoment.single ok989)) (EdenMoment.merge (EdenMoment.single ok990) (EdenMoment.single ok991)))
end TiltSeg0247
#print axioms TiltSeg0247.ready
