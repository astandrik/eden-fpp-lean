import TiltDB
import TiltImport
import Zone0247
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0494

private noncomputable def pk1976 : Packet EdenMoment.prices 1976 Bundle0247.v0 :=
  witness% EdenMoment.prices 1976 Zone247.valid0 Bundle0247.v0
private theorem check1976 : test 1976 Bundle0247.v0 (EdenMoment.prices 1976) pk1976.result = true := by decide +kernel
theorem ok1976 : Done EdenMoment.prices 1976 := ⟨Bundle0247.v0,pk1976,check1976⟩

private noncomputable def pk1977 : Packet EdenMoment.prices 1977 Bundle0247.v1 :=
  witness% EdenMoment.prices 1977 Zone247.valid1 Bundle0247.v1
private theorem check1977 : test 1977 Bundle0247.v1 (EdenMoment.prices 1977) pk1977.result = true := by decide +kernel
theorem ok1977 : Done EdenMoment.prices 1977 := ⟨Bundle0247.v1,pk1977,check1977⟩

private noncomputable def pk1978 : Packet EdenMoment.prices 1978 Bundle0247.v2 :=
  witness% EdenMoment.prices 1978 Zone247.valid2 Bundle0247.v2
private theorem check1978 : test 1978 Bundle0247.v2 (EdenMoment.prices 1978) pk1978.result = true := by decide +kernel
theorem ok1978 : Done EdenMoment.prices 1978 := ⟨Bundle0247.v2,pk1978,check1978⟩

private noncomputable def pk1979 : Packet EdenMoment.prices 1979 Bundle0247.v3 :=
  witness% EdenMoment.prices 1979 Zone247.valid3 Bundle0247.v3
private theorem check1979 : test 1979 Bundle0247.v3 (EdenMoment.prices 1979) pk1979.result = true := by decide +kernel
theorem ok1979 : Done EdenMoment.prices 1979 := ⟨Bundle0247.v3,pk1979,check1979⟩
theorem ready : Complete prices 1976 1980 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1976) (EdenMoment.single ok1977)) (EdenMoment.merge (EdenMoment.single ok1978) (EdenMoment.single ok1979)))
end TiltSeg0494
#print axioms TiltSeg0494.ready
