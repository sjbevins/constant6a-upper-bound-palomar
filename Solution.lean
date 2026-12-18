/-
Copyright 2026 The Formal Conjectures Authors, Samuel Bevins, and Yunus Bidav.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Constant6aUpperBound

/-!
# Palomar Comparator Solution Entrypoint (`Constant6a.c6a_upper_bound`)

Re-exports `Constant6a.C6a` and the kernel-verified proof `Constant6a.c6a_upper_bound`
from `Constant6aUpperBound` so `lake comparator` compares `Solution` against `Challenge`.
-/
