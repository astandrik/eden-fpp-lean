import TiltDB
import TiltImport
import Zone0248
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0497

private noncomputable def pk1988 : Packet EdenMoment.prices 1988 Bundle0248.v4 :=
  witness% EdenMoment.prices 1988 Zone248.valid4 Bundle0248.v4
private theorem check1988 : test 1988 Bundle0248.v4 (EdenMoment.prices 1988) pk1988.result = true := by decide +kernel
theorem ok1988 : Done EdenMoment.prices 1988 := ⟨Bundle0248.v4,pk1988,check1988⟩

private noncomputable def pk1989 : Packet EdenMoment.prices 1989 Bundle0248.v5 :=
  witness% EdenMoment.prices 1989 Zone248.valid5 Bundle0248.v5
private theorem check1989 : test 1989 Bundle0248.v5 (EdenMoment.prices 1989) pk1989.result = true := by decide +kernel
theorem ok1989 : Done EdenMoment.prices 1989 := ⟨Bundle0248.v5,pk1989,check1989⟩

private noncomputable def pk1990 : Packet EdenMoment.prices 1990 Bundle0248.v6 :=
  witness% EdenMoment.prices 1990 Zone248.valid6 Bundle0248.v6
private theorem check1990 : test 1990 Bundle0248.v6 (EdenMoment.prices 1990) pk1990.result = true := by decide +kernel
theorem ok1990 : Done EdenMoment.prices 1990 := ⟨Bundle0248.v6,pk1990,check1990⟩

private noncomputable def pk1991 : Packet EdenMoment.prices 1991 Bundle0248.v7 :=
  witness% EdenMoment.prices 1991 Zone248.valid7 Bundle0248.v7
private theorem check1991 : test 1991 Bundle0248.v7 (EdenMoment.prices 1991) pk1991.result = true := by decide +kernel
theorem ok1991 : Done EdenMoment.prices 1991 := ⟨Bundle0248.v7,pk1991,check1991⟩
theorem ready : Complete prices 1988 1992 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1988) (EdenMoment.single ok1989)) (EdenMoment.merge (EdenMoment.single ok1990) (EdenMoment.single ok1991)))
end TiltSeg0497
#print axioms TiltSeg0497.ready
