import SpiralData

theorem spiralBlock_100 : ∀ u < 10, chunkCheck 100 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_100 : intermediateState 100 10 = checkpoint 101 := by decide +kernel

theorem spiralBlock_101 : ∀ u < 10, chunkCheck 101 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_101 : intermediateState 101 10 = checkpoint 102 := by decide +kernel

theorem spiralBlock_102 : ∀ u < 10, chunkCheck 102 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_102 : intermediateState 102 10 = checkpoint 103 := by decide +kernel

theorem spiralBlock_103 : ∀ u < 10, chunkCheck 103 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_103 : intermediateState 103 10 = checkpoint 104 := by decide +kernel

theorem spiralBlock_104 : ∀ u < 10, chunkCheck 104 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_104 : intermediateState 104 10 = checkpoint 105 := by decide +kernel

theorem spiralBlock_105 : ∀ u < 10, chunkCheck 105 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_105 : intermediateState 105 10 = checkpoint 106 := by decide +kernel

theorem spiralBlock_106 : ∀ u < 10, chunkCheck 106 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_106 : intermediateState 106 10 = checkpoint 107 := by decide +kernel

theorem spiralBlock_107 : ∀ u < 10, chunkCheck 107 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_107 : intermediateState 107 10 = checkpoint 108 := by decide +kernel

theorem spiralBlock_108 : ∀ u < 10, chunkCheck 108 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_108 : intermediateState 108 10 = checkpoint 109 := by decide +kernel

theorem spiralBlock_109 : ∀ u < 10, chunkCheck 109 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_109 : intermediateState 109 10 = checkpoint 110 := by decide +kernel
