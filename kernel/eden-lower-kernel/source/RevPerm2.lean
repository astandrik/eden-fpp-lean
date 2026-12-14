import ReadMirror
namespace EdenReads
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem perm_2 : revCheck 6 7 19 = true := by decide +kernel
#print axioms EdenReads.perm_2
end EdenReads
