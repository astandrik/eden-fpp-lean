import ReadMirror
namespace EdenReads
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem perm_5 : revCheck 4 10 20 = true := by decide +kernel
#print axioms EdenReads.perm_5
end EdenReads
