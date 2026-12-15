import TiltDB
import TiltImport
import Zone0109
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0218

private noncomputable def pk872 : Packet EdenMoment.prices 872 Bundle0109.v0 :=
  witness% EdenMoment.prices 872 Zone109.valid0 Bundle0109.v0
private theorem check872 : test 872 Bundle0109.v0 (EdenMoment.prices 872) pk872.result = true := by decide +kernel
theorem ok872 : Done EdenMoment.prices 872 := ⟨Bundle0109.v0,pk872,check872⟩

private noncomputable def pk873 : Packet EdenMoment.prices 873 Bundle0109.v1 :=
  witness% EdenMoment.prices 873 Zone109.valid1 Bundle0109.v1
private theorem check873 : test 873 Bundle0109.v1 (EdenMoment.prices 873) pk873.result = true := by decide +kernel
theorem ok873 : Done EdenMoment.prices 873 := ⟨Bundle0109.v1,pk873,check873⟩

private noncomputable def pk874 : Packet EdenMoment.prices 874 Bundle0109.v2 :=
  witness% EdenMoment.prices 874 Zone109.valid2 Bundle0109.v2
private theorem check874 : test 874 Bundle0109.v2 (EdenMoment.prices 874) pk874.result = true := by decide +kernel
theorem ok874 : Done EdenMoment.prices 874 := ⟨Bundle0109.v2,pk874,check874⟩

private noncomputable def pk875 : Packet EdenMoment.prices 875 Bundle0109.v3 :=
  witness% EdenMoment.prices 875 Zone109.valid3 Bundle0109.v3
private theorem check875 : test 875 Bundle0109.v3 (EdenMoment.prices 875) pk875.result = true := by decide +kernel
theorem ok875 : Done EdenMoment.prices 875 := ⟨Bundle0109.v3,pk875,check875⟩
theorem ready : Complete prices 872 876 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok872) (EdenMoment.single ok873)) (EdenMoment.merge (EdenMoment.single ok874) (EdenMoment.single ok875)))
end TiltSeg0218
#print axioms TiltSeg0218.ready
