import TiltDB
import TiltImport
import Zone0099
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0199

private noncomputable def pk796 : Packet EdenMoment.prices 796 Bundle0099.v4 :=
  witness% EdenMoment.prices 796 Zone99.valid4 Bundle0099.v4
private theorem check796 : test 796 Bundle0099.v4 (EdenMoment.prices 796) pk796.result = true := by decide +kernel
theorem ok796 : Done EdenMoment.prices 796 := ⟨Bundle0099.v4,pk796,check796⟩

private noncomputable def pk797 : Packet EdenMoment.prices 797 Bundle0099.v5 :=
  witness% EdenMoment.prices 797 Zone99.valid5 Bundle0099.v5
private theorem check797 : test 797 Bundle0099.v5 (EdenMoment.prices 797) pk797.result = true := by decide +kernel
theorem ok797 : Done EdenMoment.prices 797 := ⟨Bundle0099.v5,pk797,check797⟩

private noncomputable def pk798 : Packet EdenMoment.prices 798 Bundle0099.v6 :=
  witness% EdenMoment.prices 798 Zone99.valid6 Bundle0099.v6
private theorem check798 : test 798 Bundle0099.v6 (EdenMoment.prices 798) pk798.result = true := by decide +kernel
theorem ok798 : Done EdenMoment.prices 798 := ⟨Bundle0099.v6,pk798,check798⟩

private noncomputable def pk799 : Packet EdenMoment.prices 799 Bundle0099.v7 :=
  witness% EdenMoment.prices 799 Zone99.valid7 Bundle0099.v7
private theorem check799 : test 799 Bundle0099.v7 (EdenMoment.prices 799) pk799.result = true := by decide +kernel
theorem ok799 : Done EdenMoment.prices 799 := ⟨Bundle0099.v7,pk799,check799⟩
theorem ready : Complete prices 796 800 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok796) (EdenMoment.single ok797)) (EdenMoment.merge (EdenMoment.single ok798) (EdenMoment.single ok799)))
end TiltSeg0199
#print axioms TiltSeg0199.ready
