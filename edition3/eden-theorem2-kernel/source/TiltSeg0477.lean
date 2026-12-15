import TiltDB
import TiltImport
import Zone0238
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0477

private noncomputable def pk1908 : Packet EdenMoment.prices 1908 Bundle0238.v4 :=
  witness% EdenMoment.prices 1908 Zone238.valid4 Bundle0238.v4
private theorem check1908 : test 1908 Bundle0238.v4 (EdenMoment.prices 1908) pk1908.result = true := by decide +kernel
theorem ok1908 : Done EdenMoment.prices 1908 := ⟨Bundle0238.v4,pk1908,check1908⟩

private noncomputable def pk1909 : Packet EdenMoment.prices 1909 Bundle0238.v5 :=
  witness% EdenMoment.prices 1909 Zone238.valid5 Bundle0238.v5
private theorem check1909 : test 1909 Bundle0238.v5 (EdenMoment.prices 1909) pk1909.result = true := by decide +kernel
theorem ok1909 : Done EdenMoment.prices 1909 := ⟨Bundle0238.v5,pk1909,check1909⟩

private noncomputable def pk1910 : Packet EdenMoment.prices 1910 Bundle0238.v6 :=
  witness% EdenMoment.prices 1910 Zone238.valid6 Bundle0238.v6
private theorem check1910 : test 1910 Bundle0238.v6 (EdenMoment.prices 1910) pk1910.result = true := by decide +kernel
theorem ok1910 : Done EdenMoment.prices 1910 := ⟨Bundle0238.v6,pk1910,check1910⟩

private noncomputable def pk1911 : Packet EdenMoment.prices 1911 Bundle0238.v7 :=
  witness% EdenMoment.prices 1911 Zone238.valid7 Bundle0238.v7
private theorem check1911 : test 1911 Bundle0238.v7 (EdenMoment.prices 1911) pk1911.result = true := by decide +kernel
theorem ok1911 : Done EdenMoment.prices 1911 := ⟨Bundle0238.v7,pk1911,check1911⟩
theorem ready : Complete prices 1908 1912 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1908) (EdenMoment.single ok1909)) (EdenMoment.merge (EdenMoment.single ok1910) (EdenMoment.single ok1911)))
end TiltSeg0477
#print axioms TiltSeg0477.ready
