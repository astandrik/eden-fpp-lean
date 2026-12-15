import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads06
private theorem p96 : leaders 65536 (page 96) = true := by decide +kernel
private theorem p97 : leaders 65536 (page 97) = true := by decide +kernel
private theorem p98 : leaders 65536 (page 98) = true := by decide +kernel
private theorem p99 : leaders 65536 (page 99) = true := by decide +kernel
private theorem p100 : leaders 65536 (page 100) = true := by decide +kernel
private theorem p101 : leaders 65536 (page 101) = true := by decide +kernel
private theorem p102 : leaders 65536 (page 102) = true := by decide +kernel
private theorem p103 : leaders 65536 (page 103) = true := by decide +kernel
private theorem p104 : leaders 65536 (page 104) = true := by decide +kernel
private theorem p105 : leaders 65536 (page 105) = true := by decide +kernel
private theorem p106 : leaders 65536 (page 106) = true := by decide +kernel
private theorem p107 : leaders 65536 (page 107) = true := by decide +kernel
private theorem p108 : leaders 65536 (page 108) = true := by decide +kernel
private theorem p109 : leaders 65536 (page 109) = true := by decide +kernel
private theorem p110 : leaders 65536 (page 110) = true := by decide +kernel
private theorem p111 : leaders 65536 (page 111) = true := by decide +kernel
theorem ready : Led 96 112 := (Led.merge (Led.merge (Led.merge (Led.merge (Led.single p96) (Led.single p97)) (Led.merge (Led.single p98) (Led.single p99))) (Led.merge (Led.merge (Led.single p100) (Led.single p101)) (Led.merge (Led.single p102) (Led.single p103)))) (Led.merge (Led.merge (Led.merge (Led.single p104) (Led.single p105)) (Led.merge (Led.single p106) (Led.single p107))) (Led.merge (Led.merge (Led.single p108) (Led.single p109)) (Led.merge (Led.single p110) (Led.single p111)))))
end TiltLeads06
#print axioms TiltLeads06.ready
