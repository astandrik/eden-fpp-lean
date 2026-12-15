import TiltDB
import TiltImport
import Zone0688
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1376

private noncomputable def pk5504 : Packet EdenMoment.prices 5504 Bundle0688.v0 :=
  witness% EdenMoment.prices 5504 Zone688.valid0 Bundle0688.v0
private theorem check5504 : test 5504 Bundle0688.v0 (EdenMoment.prices 5504) pk5504.result = true := by decide +kernel
theorem ok5504 : Done EdenMoment.prices 5504 := ⟨Bundle0688.v0,pk5504,check5504⟩

private noncomputable def pk5505 : Packet EdenMoment.prices 5505 Bundle0688.v1 :=
  witness% EdenMoment.prices 5505 Zone688.valid1 Bundle0688.v1
private theorem check5505 : test 5505 Bundle0688.v1 (EdenMoment.prices 5505) pk5505.result = true := by decide +kernel
theorem ok5505 : Done EdenMoment.prices 5505 := ⟨Bundle0688.v1,pk5505,check5505⟩

private noncomputable def pk5506 : Packet EdenMoment.prices 5506 Bundle0688.v2 :=
  witness% EdenMoment.prices 5506 Zone688.valid2 Bundle0688.v2
private theorem check5506 : test 5506 Bundle0688.v2 (EdenMoment.prices 5506) pk5506.result = true := by decide +kernel
theorem ok5506 : Done EdenMoment.prices 5506 := ⟨Bundle0688.v2,pk5506,check5506⟩

private noncomputable def pk5507 : Packet EdenMoment.prices 5507 Bundle0688.v3 :=
  witness% EdenMoment.prices 5507 Zone688.valid3 Bundle0688.v3
private theorem check5507 : test 5507 Bundle0688.v3 (EdenMoment.prices 5507) pk5507.result = true := by decide +kernel
theorem ok5507 : Done EdenMoment.prices 5507 := ⟨Bundle0688.v3,pk5507,check5507⟩
theorem ready : Complete prices 5504 5508 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5504) (EdenMoment.single ok5505)) (EdenMoment.merge (EdenMoment.single ok5506) (EdenMoment.single ok5507)))
end TiltSeg1376
#print axioms TiltSeg1376.ready
