import TiltDB
import TiltImport
import Zone0234
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0468

private noncomputable def pk1872 : Packet EdenMoment.prices 1872 Bundle0234.v0 :=
  witness% EdenMoment.prices 1872 Zone234.valid0 Bundle0234.v0
private theorem check1872 : test 1872 Bundle0234.v0 (EdenMoment.prices 1872) pk1872.result = true := by decide +kernel
theorem ok1872 : Done EdenMoment.prices 1872 := ⟨Bundle0234.v0,pk1872,check1872⟩

private noncomputable def pk1873 : Packet EdenMoment.prices 1873 Bundle0234.v1 :=
  witness% EdenMoment.prices 1873 Zone234.valid1 Bundle0234.v1
private theorem check1873 : test 1873 Bundle0234.v1 (EdenMoment.prices 1873) pk1873.result = true := by decide +kernel
theorem ok1873 : Done EdenMoment.prices 1873 := ⟨Bundle0234.v1,pk1873,check1873⟩

private noncomputable def pk1874 : Packet EdenMoment.prices 1874 Bundle0234.v2 :=
  witness% EdenMoment.prices 1874 Zone234.valid2 Bundle0234.v2
private theorem check1874 : test 1874 Bundle0234.v2 (EdenMoment.prices 1874) pk1874.result = true := by decide +kernel
theorem ok1874 : Done EdenMoment.prices 1874 := ⟨Bundle0234.v2,pk1874,check1874⟩

private noncomputable def pk1875 : Packet EdenMoment.prices 1875 Bundle0234.v3 :=
  witness% EdenMoment.prices 1875 Zone234.valid3 Bundle0234.v3
private theorem check1875 : test 1875 Bundle0234.v3 (EdenMoment.prices 1875) pk1875.result = true := by decide +kernel
theorem ok1875 : Done EdenMoment.prices 1875 := ⟨Bundle0234.v3,pk1875,check1875⟩
theorem ready : Complete prices 1872 1876 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1872) (EdenMoment.single ok1873)) (EdenMoment.merge (EdenMoment.single ok1874) (EdenMoment.single ok1875)))
end TiltSeg0468
#print axioms TiltSeg0468.ready
