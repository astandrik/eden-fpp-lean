import TiltDB
import TiltImport
import Zone0224
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0449

private noncomputable def pk1796 : Packet EdenMoment.prices 1796 Bundle0224.v4 :=
  witness% EdenMoment.prices 1796 Zone224.valid4 Bundle0224.v4
private theorem check1796 : test 1796 Bundle0224.v4 (EdenMoment.prices 1796) pk1796.result = true := by decide +kernel
theorem ok1796 : Done EdenMoment.prices 1796 := ⟨Bundle0224.v4,pk1796,check1796⟩

private noncomputable def pk1797 : Packet EdenMoment.prices 1797 Bundle0224.v5 :=
  witness% EdenMoment.prices 1797 Zone224.valid5 Bundle0224.v5
private theorem check1797 : test 1797 Bundle0224.v5 (EdenMoment.prices 1797) pk1797.result = true := by decide +kernel
theorem ok1797 : Done EdenMoment.prices 1797 := ⟨Bundle0224.v5,pk1797,check1797⟩

private noncomputable def pk1798 : Packet EdenMoment.prices 1798 Bundle0224.v6 :=
  witness% EdenMoment.prices 1798 Zone224.valid6 Bundle0224.v6
private theorem check1798 : test 1798 Bundle0224.v6 (EdenMoment.prices 1798) pk1798.result = true := by decide +kernel
theorem ok1798 : Done EdenMoment.prices 1798 := ⟨Bundle0224.v6,pk1798,check1798⟩

private noncomputable def pk1799 : Packet EdenMoment.prices 1799 Bundle0224.v7 :=
  witness% EdenMoment.prices 1799 Zone224.valid7 Bundle0224.v7
private theorem check1799 : test 1799 Bundle0224.v7 (EdenMoment.prices 1799) pk1799.result = true := by decide +kernel
theorem ok1799 : Done EdenMoment.prices 1799 := ⟨Bundle0224.v7,pk1799,check1799⟩
theorem ready : Complete prices 1796 1800 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1796) (EdenMoment.single ok1797)) (EdenMoment.merge (EdenMoment.single ok1798) (EdenMoment.single ok1799)))
end TiltSeg0449
#print axioms TiltSeg0449.ready
