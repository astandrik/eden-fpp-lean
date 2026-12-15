import TiltDB
import TiltImport
import Zone0753
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1507

private noncomputable def pk6028 : Packet EdenMoment.prices 6028 Bundle0753.v4 :=
  witness% EdenMoment.prices 6028 Zone753.valid4 Bundle0753.v4
private theorem check6028 : test 6028 Bundle0753.v4 (EdenMoment.prices 6028) pk6028.result = true := by decide +kernel
theorem ok6028 : Done EdenMoment.prices 6028 := ⟨Bundle0753.v4,pk6028,check6028⟩

private noncomputable def pk6029 : Packet EdenMoment.prices 6029 Bundle0753.v5 :=
  witness% EdenMoment.prices 6029 Zone753.valid5 Bundle0753.v5
private theorem check6029 : test 6029 Bundle0753.v5 (EdenMoment.prices 6029) pk6029.result = true := by decide +kernel
theorem ok6029 : Done EdenMoment.prices 6029 := ⟨Bundle0753.v5,pk6029,check6029⟩

private noncomputable def pk6030 : Packet EdenMoment.prices 6030 Bundle0753.v6 :=
  witness% EdenMoment.prices 6030 Zone753.valid6 Bundle0753.v6
private theorem check6030 : test 6030 Bundle0753.v6 (EdenMoment.prices 6030) pk6030.result = true := by decide +kernel
theorem ok6030 : Done EdenMoment.prices 6030 := ⟨Bundle0753.v6,pk6030,check6030⟩

private noncomputable def pk6031 : Packet EdenMoment.prices 6031 Bundle0753.v7 :=
  witness% EdenMoment.prices 6031 Zone753.valid7 Bundle0753.v7
private theorem check6031 : test 6031 Bundle0753.v7 (EdenMoment.prices 6031) pk6031.result = true := by decide +kernel
theorem ok6031 : Done EdenMoment.prices 6031 := ⟨Bundle0753.v7,pk6031,check6031⟩
theorem ready : Complete prices 6028 6032 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6028) (EdenMoment.single ok6029)) (EdenMoment.merge (EdenMoment.single ok6030) (EdenMoment.single ok6031)))
end TiltSeg1507
#print axioms TiltSeg1507.ready
