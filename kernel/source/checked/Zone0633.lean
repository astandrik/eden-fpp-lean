import Bundle0633
import BatchAPI
import RouteRead
import UTilePack0
import UTilePack1
import UTilePack2
import UTilePack3
import UTilePack4
import UTilePack5
import UTilePack6
import UTilePack7
import UTilePack8
import UTilePack9
import UTilePack10
import UTilePack11
import UTilePack12
import UTilePack13
import UTilePack14
import UTilePack15
import UTilePack16
import UTilePack17
import UTilePack18
import UTilePack19
import UTilePack20
import UTilePack21
import UTilePack22
import UTilePack23
import UTilePack24
import UTilePack25
open WideRoute EdenBatch EdenWorld
set_option Elab.async false
set_option maxHeartbeats 60000000
set_option maxRecDepth 8192
set_option exponentiation.threshold 1024
namespace Zone633

private noncomputable def refs0 : Deck := deck% Bundle0633.v0
private noncomputable def prog0 : List (Nat × Bool) := [(1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true), (1,false), (2,false), (4,false), (8,false), (16,false), (32,false), (64,false), (128,false), (256,false), (512,false), (1024,false), (2048,false), (4096,false), (8192,false), (16384,false), (1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true)]
private theorem route0 : checked refs0 Bundle0633.v0 80 prog0 = true := by decide +kernel
private theorem prices0 : EdenCap.accept 2048 (block 5064)
    (groups Bundle0633.v0) (deliver Bundle0633.v0) 32 = true := by decide +kernel
theorem valid0 : Certified 5064 :=
  ⟨Bundle0633.v0,members (v:=refs0) (b:=80) (program:=prog0) route0,prices0⟩

private noncomputable def refs1 : Deck := deck% Bundle0633.v1
private noncomputable def prog1 : List (Nat × Bool) := [(1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true), (1,false), (2,false), (4,false), (8,false), (16,false), (32,false), (64,false), (128,false), (256,false), (512,false), (1024,false), (2048,false), (4096,false), (8192,false), (16384,false), (1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true)]
private theorem route1 : checked refs1 Bundle0633.v1 80 prog1 = true := by decide +kernel
private theorem prices1 : EdenCap.accept 2048 (block 5065)
    (groups Bundle0633.v1) (deliver Bundle0633.v1) 32 = true := by decide +kernel
theorem valid1 : Certified 5065 :=
  ⟨Bundle0633.v1,members (v:=refs1) (b:=80) (program:=prog1) route1,prices1⟩

private noncomputable def refs2 : Deck := deck% Bundle0633.v2
private noncomputable def prog2 : List (Nat × Bool) := [(1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true), (1,false), (2,false), (4,false), (8,false), (16,false), (32,false), (64,false), (128,false), (256,false), (512,false), (1024,false), (2048,false), (4096,false), (8192,false), (16384,false), (1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true)]
private theorem route2 : checked refs2 Bundle0633.v2 80 prog2 = true := by decide +kernel
private theorem prices2 : EdenCap.accept 2048 (block 5066)
    (groups Bundle0633.v2) (deliver Bundle0633.v2) 32 = true := by decide +kernel
theorem valid2 : Certified 5066 :=
  ⟨Bundle0633.v2,members (v:=refs2) (b:=80) (program:=prog2) route2,prices2⟩

private noncomputable def refs3 : Deck := deck% Bundle0633.v3
private noncomputable def prog3 : List (Nat × Bool) := [(1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true), (1,false), (2,false), (4,false), (8,false), (16,false), (32,false), (64,false), (128,false), (256,false), (512,false), (1024,false), (2048,false), (4096,false), (8192,false), (16384,false), (32768,false), (1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true)]
private theorem route3 : checked refs3 Bundle0633.v3 80 prog3 = true := by decide +kernel
private theorem prices3 : EdenCap.accept 2048 (block 5067)
    (groups Bundle0633.v3) (deliver Bundle0633.v3) 32 = true := by decide +kernel
theorem valid3 : Certified 5067 :=
  ⟨Bundle0633.v3,members (v:=refs3) (b:=80) (program:=prog3) route3,prices3⟩

private noncomputable def refs4 : Deck := deck% Bundle0633.v4
private noncomputable def prog4 : List (Nat × Bool) := [(1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true), (1,false), (2,false), (4,false), (8,false), (16,false), (32,false), (64,false), (128,false), (256,false), (512,false), (1024,false), (2048,false), (4096,false), (8192,false), (16384,false), (1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true)]
private theorem route4 : checked refs4 Bundle0633.v4 80 prog4 = true := by decide +kernel
private theorem prices4 : EdenCap.accept 2048 (block 5068)
    (groups Bundle0633.v4) (deliver Bundle0633.v4) 32 = true := by decide +kernel
theorem valid4 : Certified 5068 :=
  ⟨Bundle0633.v4,members (v:=refs4) (b:=80) (program:=prog4) route4,prices4⟩

private noncomputable def refs5 : Deck := deck% Bundle0633.v5
private noncomputable def prog5 : List (Nat × Bool) := [(1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true), (1,false), (2,false), (4,false), (8,false), (16,false), (32,false), (64,false), (128,false), (256,false), (512,false), (1024,false), (2048,false), (4096,false), (8192,false), (16384,false), (1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true)]
private theorem route5 : checked refs5 Bundle0633.v5 80 prog5 = true := by decide +kernel
private theorem prices5 : EdenCap.accept 2048 (block 5069)
    (groups Bundle0633.v5) (deliver Bundle0633.v5) 32 = true := by decide +kernel
theorem valid5 : Certified 5069 :=
  ⟨Bundle0633.v5,members (v:=refs5) (b:=80) (program:=prog5) route5,prices5⟩

private noncomputable def refs6 : Deck := deck% Bundle0633.v6
private noncomputable def prog6 : List (Nat × Bool) := [(1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true), (1,false), (2,false), (4,false), (8,false), (16,false), (32,false), (64,false), (128,false), (256,false), (512,false), (1024,false), (2048,false), (4096,false), (8192,false), (16384,false), (1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true)]
private theorem route6 : checked refs6 Bundle0633.v6 80 prog6 = true := by decide +kernel
private theorem prices6 : EdenCap.accept 2048 (block 5070)
    (groups Bundle0633.v6) (deliver Bundle0633.v6) 32 = true := by decide +kernel
theorem valid6 : Certified 5070 :=
  ⟨Bundle0633.v6,members (v:=refs6) (b:=80) (program:=prog6) route6,prices6⟩

private noncomputable def refs7 : Deck := deck% Bundle0633.v7
private noncomputable def prog7 : List (Nat × Bool) := [(1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true), (1,false), (2,false), (4,false), (8,false), (16,false), (32,false), (64,false), (128,false), (256,false), (512,false), (1024,false), (2048,false), (4096,false), (8192,false), (16384,false), (1,true), (2,true), (4,true), (8,true), (16,true), (32,true), (64,true), (128,true), (256,true), (512,true), (1024,true), (2048,true), (4096,true), (8192,true), (16384,true), (32768,true), (16384,true), (8192,true), (4096,true), (2048,true), (1024,true), (512,true), (256,true), (128,true), (64,true), (32,true), (16,true), (8,true), (4,true), (2,true), (1,true)]
private theorem route7 : checked refs7 Bundle0633.v7 80 prog7 = true := by decide +kernel
private theorem prices7 : EdenCap.accept 2048 (block 5071)
    (groups Bundle0633.v7) (deliver Bundle0633.v7) 32 = true := by decide +kernel
theorem valid7 : Certified 5071 :=
  ⟨Bundle0633.v7,members (v:=refs7) (b:=80) (program:=prog7) route7,prices7⟩

theorem ready : Covered 5064 5072 :=
  (EdenBatch.merge (EdenBatch.merge (EdenBatch.merge (EdenBatch.single valid0) (EdenBatch.single valid1)) (EdenBatch.merge (EdenBatch.single valid2) (EdenBatch.single valid3))) (EdenBatch.merge (EdenBatch.merge (EdenBatch.single valid4) (EdenBatch.single valid5)) (EdenBatch.merge (EdenBatch.single valid6) (EdenBatch.single valid7))))
end Zone633
#print axioms Zone633.ready
