import TiltDB
import TiltImport
import Zone0785
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1570

private noncomputable def pk6280 : Packet EdenMoment.prices 6280 Bundle0785.v0 :=
  witness% EdenMoment.prices 6280 Zone785.valid0 Bundle0785.v0
private theorem check6280 : test 6280 Bundle0785.v0 (EdenMoment.prices 6280) pk6280.result = true := by decide +kernel
theorem ok6280 : Done EdenMoment.prices 6280 := ⟨Bundle0785.v0,pk6280,check6280⟩

private noncomputable def pk6281 : Packet EdenMoment.prices 6281 Bundle0785.v1 :=
  witness% EdenMoment.prices 6281 Zone785.valid1 Bundle0785.v1
private theorem check6281 : test 6281 Bundle0785.v1 (EdenMoment.prices 6281) pk6281.result = true := by decide +kernel
theorem ok6281 : Done EdenMoment.prices 6281 := ⟨Bundle0785.v1,pk6281,check6281⟩

private noncomputable def pk6282 : Packet EdenMoment.prices 6282 Bundle0785.v2 :=
  witness% EdenMoment.prices 6282 Zone785.valid2 Bundle0785.v2
private theorem check6282 : test 6282 Bundle0785.v2 (EdenMoment.prices 6282) pk6282.result = true := by decide +kernel
theorem ok6282 : Done EdenMoment.prices 6282 := ⟨Bundle0785.v2,pk6282,check6282⟩

private noncomputable def pk6283 : Packet EdenMoment.prices 6283 Bundle0785.v3 :=
  witness% EdenMoment.prices 6283 Zone785.valid3 Bundle0785.v3
private theorem check6283 : test 6283 Bundle0785.v3 (EdenMoment.prices 6283) pk6283.result = true := by decide +kernel
theorem ok6283 : Done EdenMoment.prices 6283 := ⟨Bundle0785.v3,pk6283,check6283⟩
theorem ready : Complete prices 6280 6284 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6280) (EdenMoment.single ok6281)) (EdenMoment.merge (EdenMoment.single ok6282) (EdenMoment.single ok6283)))
end TiltSeg1570
#print axioms TiltSeg1570.ready
