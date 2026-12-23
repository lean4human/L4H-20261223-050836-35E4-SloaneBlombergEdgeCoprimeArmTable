import SpiralData

theorem spiralBlock_000 : ∀ u < 10, chunkCheck 0 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_000 : intermediateState 0 10 = checkpoint 1 := by decide +kernel

theorem spiralBlock_001 : ∀ u < 10, chunkCheck 1 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_001 : intermediateState 1 10 = checkpoint 2 := by decide +kernel

theorem spiralBlock_002 : ∀ u < 10, chunkCheck 2 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_002 : intermediateState 2 10 = checkpoint 3 := by decide +kernel

theorem spiralBlock_003 : ∀ u < 10, chunkCheck 3 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_003 : intermediateState 3 10 = checkpoint 4 := by decide +kernel

theorem spiralBlock_004 : ∀ u < 10, chunkCheck 4 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_004 : intermediateState 4 10 = checkpoint 5 := by decide +kernel

theorem spiralBlock_005 : ∀ u < 10, chunkCheck 5 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_005 : intermediateState 5 10 = checkpoint 6 := by decide +kernel

theorem spiralBlock_006 : ∀ u < 10, chunkCheck 6 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_006 : intermediateState 6 10 = checkpoint 7 := by decide +kernel

theorem spiralBlock_007 : ∀ u < 10, chunkCheck 7 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_007 : intermediateState 7 10 = checkpoint 8 := by decide +kernel

theorem spiralBlock_008 : ∀ u < 10, chunkCheck 8 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_008 : intermediateState 8 10 = checkpoint 9 := by decide +kernel

theorem spiralBlock_009 : ∀ u < 10, chunkCheck 9 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_009 : intermediateState 9 10 = checkpoint 10 := by decide +kernel
