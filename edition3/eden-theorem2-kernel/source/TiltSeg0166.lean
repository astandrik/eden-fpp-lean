import TiltDB
import TiltImport
import Zone0083
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0166

private noncomputable def pk664 : Packet EdenMoment.prices 664 Bundle0083.v0 :=
  witness% EdenMoment.prices 664 Zone83.valid0 Bundle0083.v0
private theorem check664 : test 664 Bundle0083.v0 (EdenMoment.prices 664) pk664.result = true := by decide +kernel
theorem ok664 : Done EdenMoment.prices 664 := ⟨Bundle0083.v0,pk664,check664⟩

private noncomputable def pk665 : Packet EdenMoment.prices 665 Bundle0083.v1 :=
  witness% EdenMoment.prices 665 Zone83.valid1 Bundle0083.v1
private theorem check665 : test 665 Bundle0083.v1 (EdenMoment.prices 665) pk665.result = true := by decide +kernel
theorem ok665 : Done EdenMoment.prices 665 := ⟨Bundle0083.v1,pk665,check665⟩

private noncomputable def pk666 : Packet EdenMoment.prices 666 Bundle0083.v2 :=
  witness% EdenMoment.prices 666 Zone83.valid2 Bundle0083.v2
private theorem check666 : test 666 Bundle0083.v2 (EdenMoment.prices 666) pk666.result = true := by decide +kernel
theorem ok666 : Done EdenMoment.prices 666 := ⟨Bundle0083.v2,pk666,check666⟩

private noncomputable def pk667 : Packet EdenMoment.prices 667 Bundle0083.v3 :=
  witness% EdenMoment.prices 667 Zone83.valid3 Bundle0083.v3
private theorem check667 : test 667 Bundle0083.v3 (EdenMoment.prices 667) pk667.result = true := by decide +kernel
theorem ok667 : Done EdenMoment.prices 667 := ⟨Bundle0083.v3,pk667,check667⟩
theorem ready : Complete prices 664 668 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok664) (EdenMoment.single ok665)) (EdenMoment.merge (EdenMoment.single ok666) (EdenMoment.single ok667)))
end TiltSeg0166
#print axioms TiltSeg0166.ready
