import TiltDB
import TiltImport
import Zone0248
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0496

private noncomputable def pk1984 : Packet EdenMoment.prices 1984 Bundle0248.v0 :=
  witness% EdenMoment.prices 1984 Zone248.valid0 Bundle0248.v0
private theorem check1984 : test 1984 Bundle0248.v0 (EdenMoment.prices 1984) pk1984.result = true := by decide +kernel
theorem ok1984 : Done EdenMoment.prices 1984 := ⟨Bundle0248.v0,pk1984,check1984⟩

private noncomputable def pk1985 : Packet EdenMoment.prices 1985 Bundle0248.v1 :=
  witness% EdenMoment.prices 1985 Zone248.valid1 Bundle0248.v1
private theorem check1985 : test 1985 Bundle0248.v1 (EdenMoment.prices 1985) pk1985.result = true := by decide +kernel
theorem ok1985 : Done EdenMoment.prices 1985 := ⟨Bundle0248.v1,pk1985,check1985⟩

private noncomputable def pk1986 : Packet EdenMoment.prices 1986 Bundle0248.v2 :=
  witness% EdenMoment.prices 1986 Zone248.valid2 Bundle0248.v2
private theorem check1986 : test 1986 Bundle0248.v2 (EdenMoment.prices 1986) pk1986.result = true := by decide +kernel
theorem ok1986 : Done EdenMoment.prices 1986 := ⟨Bundle0248.v2,pk1986,check1986⟩

private noncomputable def pk1987 : Packet EdenMoment.prices 1987 Bundle0248.v3 :=
  witness% EdenMoment.prices 1987 Zone248.valid3 Bundle0248.v3
private theorem check1987 : test 1987 Bundle0248.v3 (EdenMoment.prices 1987) pk1987.result = true := by decide +kernel
theorem ok1987 : Done EdenMoment.prices 1987 := ⟨Bundle0248.v3,pk1987,check1987⟩
theorem ready : Complete prices 1984 1988 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1984) (EdenMoment.single ok1985)) (EdenMoment.merge (EdenMoment.single ok1986) (EdenMoment.single ok1987)))
end TiltSeg0496
#print axioms TiltSeg0496.ready
