import TiltDB
import TiltImport
import Zone0122
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0244

private noncomputable def pk976 : Packet EdenMoment.prices 976 Bundle0122.v0 :=
  witness% EdenMoment.prices 976 Zone122.valid0 Bundle0122.v0
private theorem check976 : test 976 Bundle0122.v0 (EdenMoment.prices 976) pk976.result = true := by decide +kernel
theorem ok976 : Done EdenMoment.prices 976 := ⟨Bundle0122.v0,pk976,check976⟩

private noncomputable def pk977 : Packet EdenMoment.prices 977 Bundle0122.v1 :=
  witness% EdenMoment.prices 977 Zone122.valid1 Bundle0122.v1
private theorem check977 : test 977 Bundle0122.v1 (EdenMoment.prices 977) pk977.result = true := by decide +kernel
theorem ok977 : Done EdenMoment.prices 977 := ⟨Bundle0122.v1,pk977,check977⟩

private noncomputable def pk978 : Packet EdenMoment.prices 978 Bundle0122.v2 :=
  witness% EdenMoment.prices 978 Zone122.valid2 Bundle0122.v2
private theorem check978 : test 978 Bundle0122.v2 (EdenMoment.prices 978) pk978.result = true := by decide +kernel
theorem ok978 : Done EdenMoment.prices 978 := ⟨Bundle0122.v2,pk978,check978⟩

private noncomputable def pk979 : Packet EdenMoment.prices 979 Bundle0122.v3 :=
  witness% EdenMoment.prices 979 Zone122.valid3 Bundle0122.v3
private theorem check979 : test 979 Bundle0122.v3 (EdenMoment.prices 979) pk979.result = true := by decide +kernel
theorem ok979 : Done EdenMoment.prices 979 := ⟨Bundle0122.v3,pk979,check979⟩
theorem ready : Complete prices 976 980 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok976) (EdenMoment.single ok977)) (EdenMoment.merge (EdenMoment.single ok978) (EdenMoment.single ok979)))
end TiltSeg0244
#print axioms TiltSeg0244.ready
