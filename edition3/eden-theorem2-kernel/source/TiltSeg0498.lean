import TiltDB
import TiltImport
import Zone0249
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0498

private noncomputable def pk1992 : Packet EdenMoment.prices 1992 Bundle0249.v0 :=
  witness% EdenMoment.prices 1992 Zone249.valid0 Bundle0249.v0
private theorem check1992 : test 1992 Bundle0249.v0 (EdenMoment.prices 1992) pk1992.result = true := by decide +kernel
theorem ok1992 : Done EdenMoment.prices 1992 := ⟨Bundle0249.v0,pk1992,check1992⟩

private noncomputable def pk1993 : Packet EdenMoment.prices 1993 Bundle0249.v1 :=
  witness% EdenMoment.prices 1993 Zone249.valid1 Bundle0249.v1
private theorem check1993 : test 1993 Bundle0249.v1 (EdenMoment.prices 1993) pk1993.result = true := by decide +kernel
theorem ok1993 : Done EdenMoment.prices 1993 := ⟨Bundle0249.v1,pk1993,check1993⟩

private noncomputable def pk1994 : Packet EdenMoment.prices 1994 Bundle0249.v2 :=
  witness% EdenMoment.prices 1994 Zone249.valid2 Bundle0249.v2
private theorem check1994 : test 1994 Bundle0249.v2 (EdenMoment.prices 1994) pk1994.result = true := by decide +kernel
theorem ok1994 : Done EdenMoment.prices 1994 := ⟨Bundle0249.v2,pk1994,check1994⟩

private noncomputable def pk1995 : Packet EdenMoment.prices 1995 Bundle0249.v3 :=
  witness% EdenMoment.prices 1995 Zone249.valid3 Bundle0249.v3
private theorem check1995 : test 1995 Bundle0249.v3 (EdenMoment.prices 1995) pk1995.result = true := by decide +kernel
theorem ok1995 : Done EdenMoment.prices 1995 := ⟨Bundle0249.v3,pk1995,check1995⟩
theorem ready : Complete prices 1992 1996 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1992) (EdenMoment.single ok1993)) (EdenMoment.merge (EdenMoment.single ok1994) (EdenMoment.single ok1995)))
end TiltSeg0498
#print axioms TiltSeg0498.ready
