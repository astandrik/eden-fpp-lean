import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads05
private theorem p80 : leaders 65536 (page 80) = true := by decide +kernel
private theorem p81 : leaders 65536 (page 81) = true := by decide +kernel
private theorem p82 : leaders 65536 (page 82) = true := by decide +kernel
private theorem p83 : leaders 65536 (page 83) = true := by decide +kernel
private theorem p84 : leaders 65536 (page 84) = true := by decide +kernel
private theorem p85 : leaders 65536 (page 85) = true := by decide +kernel
private theorem p86 : leaders 65536 (page 86) = true := by decide +kernel
private theorem p87 : leaders 65536 (page 87) = true := by decide +kernel
private theorem p88 : leaders 65536 (page 88) = true := by decide +kernel
private theorem p89 : leaders 65536 (page 89) = true := by decide +kernel
private theorem p90 : leaders 65536 (page 90) = true := by decide +kernel
private theorem p91 : leaders 65536 (page 91) = true := by decide +kernel
private theorem p92 : leaders 65536 (page 92) = true := by decide +kernel
private theorem p93 : leaders 65536 (page 93) = true := by decide +kernel
private theorem p94 : leaders 65536 (page 94) = true := by decide +kernel
private theorem p95 : leaders 65536 (page 95) = true := by decide +kernel
theorem ready : Led 80 96 := (Led.merge (Led.merge (Led.merge (Led.merge (Led.single p80) (Led.single p81)) (Led.merge (Led.single p82) (Led.single p83))) (Led.merge (Led.merge (Led.single p84) (Led.single p85)) (Led.merge (Led.single p86) (Led.single p87)))) (Led.merge (Led.merge (Led.merge (Led.single p88) (Led.single p89)) (Led.merge (Led.single p90) (Led.single p91))) (Led.merge (Led.merge (Led.single p92) (Led.single p93)) (Led.merge (Led.single p94) (Led.single p95)))))
end TiltLeads05
#print axioms TiltLeads05.ready
