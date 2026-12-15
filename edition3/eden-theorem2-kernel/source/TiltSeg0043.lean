import TiltDB
import TiltImport
import Zone0021
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0043

private noncomputable def pk172 : Packet EdenMoment.prices 172 Bundle0021.v4 :=
  witness% EdenMoment.prices 172 Zone21.valid4 Bundle0021.v4
private theorem check172 : test 172 Bundle0021.v4 (EdenMoment.prices 172) pk172.result = true := by decide +kernel
theorem ok172 : Done EdenMoment.prices 172 := ⟨Bundle0021.v4,pk172,check172⟩

private noncomputable def pk173 : Packet EdenMoment.prices 173 Bundle0021.v5 :=
  witness% EdenMoment.prices 173 Zone21.valid5 Bundle0021.v5
private theorem check173 : test 173 Bundle0021.v5 (EdenMoment.prices 173) pk173.result = true := by decide +kernel
theorem ok173 : Done EdenMoment.prices 173 := ⟨Bundle0021.v5,pk173,check173⟩

private noncomputable def pk174 : Packet EdenMoment.prices 174 Bundle0021.v6 :=
  witness% EdenMoment.prices 174 Zone21.valid6 Bundle0021.v6
private theorem check174 : test 174 Bundle0021.v6 (EdenMoment.prices 174) pk174.result = true := by decide +kernel
theorem ok174 : Done EdenMoment.prices 174 := ⟨Bundle0021.v6,pk174,check174⟩

private noncomputable def pk175 : Packet EdenMoment.prices 175 Bundle0021.v7 :=
  witness% EdenMoment.prices 175 Zone21.valid7 Bundle0021.v7
private theorem check175 : test 175 Bundle0021.v7 (EdenMoment.prices 175) pk175.result = true := by decide +kernel
theorem ok175 : Done EdenMoment.prices 175 := ⟨Bundle0021.v7,pk175,check175⟩
theorem ready : Complete prices 172 176 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok172) (EdenMoment.single ok173)) (EdenMoment.merge (EdenMoment.single ok174) (EdenMoment.single ok175)))
end TiltSeg0043
#print axioms TiltSeg0043.ready
