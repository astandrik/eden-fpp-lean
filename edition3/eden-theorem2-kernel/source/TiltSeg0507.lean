import TiltDB
import TiltImport
import Zone0253
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0507

private noncomputable def pk2028 : Packet EdenMoment.prices 2028 Bundle0253.v4 :=
  witness% EdenMoment.prices 2028 Zone253.valid4 Bundle0253.v4
private theorem check2028 : test 2028 Bundle0253.v4 (EdenMoment.prices 2028) pk2028.result = true := by decide +kernel
theorem ok2028 : Done EdenMoment.prices 2028 := ⟨Bundle0253.v4,pk2028,check2028⟩

private noncomputable def pk2029 : Packet EdenMoment.prices 2029 Bundle0253.v5 :=
  witness% EdenMoment.prices 2029 Zone253.valid5 Bundle0253.v5
private theorem check2029 : test 2029 Bundle0253.v5 (EdenMoment.prices 2029) pk2029.result = true := by decide +kernel
theorem ok2029 : Done EdenMoment.prices 2029 := ⟨Bundle0253.v5,pk2029,check2029⟩

private noncomputable def pk2030 : Packet EdenMoment.prices 2030 Bundle0253.v6 :=
  witness% EdenMoment.prices 2030 Zone253.valid6 Bundle0253.v6
private theorem check2030 : test 2030 Bundle0253.v6 (EdenMoment.prices 2030) pk2030.result = true := by decide +kernel
theorem ok2030 : Done EdenMoment.prices 2030 := ⟨Bundle0253.v6,pk2030,check2030⟩

private noncomputable def pk2031 : Packet EdenMoment.prices 2031 Bundle0253.v7 :=
  witness% EdenMoment.prices 2031 Zone253.valid7 Bundle0253.v7
private theorem check2031 : test 2031 Bundle0253.v7 (EdenMoment.prices 2031) pk2031.result = true := by decide +kernel
theorem ok2031 : Done EdenMoment.prices 2031 := ⟨Bundle0253.v7,pk2031,check2031⟩
theorem ready : Complete prices 2028 2032 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2028) (EdenMoment.single ok2029)) (EdenMoment.merge (EdenMoment.single ok2030) (EdenMoment.single ok2031)))
end TiltSeg0507
#print axioms TiltSeg0507.ready
