import TiltDB
import TiltImport
import Zone0702
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1404

private noncomputable def pk5616 : Packet EdenMoment.prices 5616 Bundle0702.v0 :=
  witness% EdenMoment.prices 5616 Zone702.valid0 Bundle0702.v0
private theorem check5616 : test 5616 Bundle0702.v0 (EdenMoment.prices 5616) pk5616.result = true := by decide +kernel
theorem ok5616 : Done EdenMoment.prices 5616 := ⟨Bundle0702.v0,pk5616,check5616⟩

private noncomputable def pk5617 : Packet EdenMoment.prices 5617 Bundle0702.v1 :=
  witness% EdenMoment.prices 5617 Zone702.valid1 Bundle0702.v1
private theorem check5617 : test 5617 Bundle0702.v1 (EdenMoment.prices 5617) pk5617.result = true := by decide +kernel
theorem ok5617 : Done EdenMoment.prices 5617 := ⟨Bundle0702.v1,pk5617,check5617⟩

private noncomputable def pk5618 : Packet EdenMoment.prices 5618 Bundle0702.v2 :=
  witness% EdenMoment.prices 5618 Zone702.valid2 Bundle0702.v2
private theorem check5618 : test 5618 Bundle0702.v2 (EdenMoment.prices 5618) pk5618.result = true := by decide +kernel
theorem ok5618 : Done EdenMoment.prices 5618 := ⟨Bundle0702.v2,pk5618,check5618⟩

private noncomputable def pk5619 : Packet EdenMoment.prices 5619 Bundle0702.v3 :=
  witness% EdenMoment.prices 5619 Zone702.valid3 Bundle0702.v3
private theorem check5619 : test 5619 Bundle0702.v3 (EdenMoment.prices 5619) pk5619.result = true := by decide +kernel
theorem ok5619 : Done EdenMoment.prices 5619 := ⟨Bundle0702.v3,pk5619,check5619⟩
theorem ready : Complete prices 5616 5620 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5616) (EdenMoment.single ok5617)) (EdenMoment.merge (EdenMoment.single ok5618) (EdenMoment.single ok5619)))
end TiltSeg1404
#print axioms TiltSeg1404.ready
