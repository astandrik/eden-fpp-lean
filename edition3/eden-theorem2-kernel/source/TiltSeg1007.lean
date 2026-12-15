import TiltDB
import TiltImport
import Zone0503
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1007

private noncomputable def pk4028 : Packet EdenMoment.prices 4028 Bundle0503.v4 :=
  witness% EdenMoment.prices 4028 Zone503.valid4 Bundle0503.v4
private theorem check4028 : test 4028 Bundle0503.v4 (EdenMoment.prices 4028) pk4028.result = true := by decide +kernel
theorem ok4028 : Done EdenMoment.prices 4028 := ⟨Bundle0503.v4,pk4028,check4028⟩

private noncomputable def pk4029 : Packet EdenMoment.prices 4029 Bundle0503.v5 :=
  witness% EdenMoment.prices 4029 Zone503.valid5 Bundle0503.v5
private theorem check4029 : test 4029 Bundle0503.v5 (EdenMoment.prices 4029) pk4029.result = true := by decide +kernel
theorem ok4029 : Done EdenMoment.prices 4029 := ⟨Bundle0503.v5,pk4029,check4029⟩

private noncomputable def pk4030 : Packet EdenMoment.prices 4030 Bundle0503.v6 :=
  witness% EdenMoment.prices 4030 Zone503.valid6 Bundle0503.v6
private theorem check4030 : test 4030 Bundle0503.v6 (EdenMoment.prices 4030) pk4030.result = true := by decide +kernel
theorem ok4030 : Done EdenMoment.prices 4030 := ⟨Bundle0503.v6,pk4030,check4030⟩

private noncomputable def pk4031 : Packet EdenMoment.prices 4031 Bundle0503.v7 :=
  witness% EdenMoment.prices 4031 Zone503.valid7 Bundle0503.v7
private theorem check4031 : test 4031 Bundle0503.v7 (EdenMoment.prices 4031) pk4031.result = true := by decide +kernel
theorem ok4031 : Done EdenMoment.prices 4031 := ⟨Bundle0503.v7,pk4031,check4031⟩
theorem ready : Complete prices 4028 4032 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4028) (EdenMoment.single ok4029)) (EdenMoment.merge (EdenMoment.single ok4030) (EdenMoment.single ok4031)))
end TiltSeg1007
#print axioms TiltSeg1007.ready
