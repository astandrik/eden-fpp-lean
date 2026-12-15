import TiltDB
import TiltImport
import Zone0249
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0499

private noncomputable def pk1996 : Packet EdenMoment.prices 1996 Bundle0249.v4 :=
  witness% EdenMoment.prices 1996 Zone249.valid4 Bundle0249.v4
private theorem check1996 : test 1996 Bundle0249.v4 (EdenMoment.prices 1996) pk1996.result = true := by decide +kernel
theorem ok1996 : Done EdenMoment.prices 1996 := ⟨Bundle0249.v4,pk1996,check1996⟩

private noncomputable def pk1997 : Packet EdenMoment.prices 1997 Bundle0249.v5 :=
  witness% EdenMoment.prices 1997 Zone249.valid5 Bundle0249.v5
private theorem check1997 : test 1997 Bundle0249.v5 (EdenMoment.prices 1997) pk1997.result = true := by decide +kernel
theorem ok1997 : Done EdenMoment.prices 1997 := ⟨Bundle0249.v5,pk1997,check1997⟩

private noncomputable def pk1998 : Packet EdenMoment.prices 1998 Bundle0249.v6 :=
  witness% EdenMoment.prices 1998 Zone249.valid6 Bundle0249.v6
private theorem check1998 : test 1998 Bundle0249.v6 (EdenMoment.prices 1998) pk1998.result = true := by decide +kernel
theorem ok1998 : Done EdenMoment.prices 1998 := ⟨Bundle0249.v6,pk1998,check1998⟩

private noncomputable def pk1999 : Packet EdenMoment.prices 1999 Bundle0249.v7 :=
  witness% EdenMoment.prices 1999 Zone249.valid7 Bundle0249.v7
private theorem check1999 : test 1999 Bundle0249.v7 (EdenMoment.prices 1999) pk1999.result = true := by decide +kernel
theorem ok1999 : Done EdenMoment.prices 1999 := ⟨Bundle0249.v7,pk1999,check1999⟩
theorem ready : Complete prices 1996 2000 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1996) (EdenMoment.single ok1997)) (EdenMoment.merge (EdenMoment.single ok1998) (EdenMoment.single ok1999)))
end TiltSeg0499
#print axioms TiltSeg0499.ready
