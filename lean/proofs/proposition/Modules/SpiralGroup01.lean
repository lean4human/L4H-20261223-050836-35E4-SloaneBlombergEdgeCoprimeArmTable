import SpiralData

theorem spiralBlock_010 : ∀ u < 10, chunkCheck 10 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_010 : intermediateState 10 10 = checkpoint 11 := by decide +kernel

theorem spiralBlock_011 : ∀ u < 10, chunkCheck 11 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_011 : intermediateState 11 10 = checkpoint 12 := by decide +kernel

theorem spiralBlock_012 : ∀ u < 10, chunkCheck 12 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_012 : intermediateState 12 10 = checkpoint 13 := by decide +kernel

theorem spiralBlock_013 : ∀ u < 10, chunkCheck 13 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_013 : intermediateState 13 10 = checkpoint 14 := by decide +kernel

theorem spiralBlock_014 : ∀ u < 10, chunkCheck 14 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_014 : intermediateState 14 10 = checkpoint 15 := by decide +kernel

theorem spiralBlock_015 : ∀ u < 10, chunkCheck 15 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_015 : intermediateState 15 10 = checkpoint 16 := by decide +kernel

theorem spiralBlock_016 : ∀ u < 10, chunkCheck 16 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_016 : intermediateState 16 10 = checkpoint 17 := by decide +kernel

theorem spiralBlock_017 : ∀ u < 10, chunkCheck 17 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_017 : intermediateState 17 10 = checkpoint 18 := by decide +kernel

theorem spiralBlock_018 : ∀ u < 10, chunkCheck 18 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_018 : intermediateState 18 10 = checkpoint 19 := by decide +kernel

theorem spiralBlock_019 : ∀ u < 10, chunkCheck 19 u := by
  intro u hu
  interval_cases u <;> unfold chunkCheck <;> decide +kernel

theorem spiralEndpoint_019 : intermediateState 19 10 = checkpoint 20 := by decide +kernel
