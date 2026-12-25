-- Аксиоматика ZF в Lean — подход через предикаты
--
-- Здесь мы работаем с предикатами α → Prop напрямую.
-- Оставлены только необходимые аксиомы для теоремы синглтона.

variable {α : Type}

-- Пустое множество: предикат, всегда ложный
def emptySet : α → Prop := fun _ => False

-- Синглтон {a}: предикат "x равно a"
def singleton (a : α) : α → Prop := fun x => x = a

-- Пара {a, b}: предикат "x равно a или x равно b"
def pair (a b : α) : α → Prop := fun x => x = a ∨ x = b

-- Подмножество: A ⊆ B означает "∀x, A x → B x"
def subset (A B : α → Prop) : Prop := ∀ x, A x → B x

-- Экстенсиональность: A = B если и только если ∀x, A x ↔ B x
theorem ext (A B : α → Prop) : (∀ x, A x ↔ B x) → A = B := by
  intro h
  funext x
  exact propext (h x)

-- Теорема синглтона: для любого элемента a существует множество {a}.
theorem singleton_exists : ∀ (a : α), ∃ (S : α → Prop), S a ∧ ∀ x, S x → x = a := by
  intro a
  refine ⟨singleton a, ?_, ?_⟩
  · rfl
  · intro x hx
    exact hx
