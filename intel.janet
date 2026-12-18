# Pure-Janet JetBrains-style language intelligence for haskell.

(def- haskell-keywords ["as" "case" "class" "data" "default" "deriving" "do" "else" "forall" "foreign" "hiding" "if" "import" "in" "infix" "infixl" "infixr" "instance" "let" "module" "newtype" "of" "qualified" "then" "type" "where"])
(def- haskell-stdlib ["map" "filter" "foldl" "foldr" "fmap" "pure" "return" "putStrLn" "show" "Maybe" "Either" "IO"])
(def- haskell-symbol-rules [["module " "module"] ["data " "struct"] ["newtype " "struct"] ["type " "class"] ["class " "interface"]])
(def- haskell-import-prefixes ["import "])

(lang-intel/define "haskell"
  {:keywords haskell-keywords
    :completions (janet-intel/context-completions "haskell" haskell-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "haskell" buf path text haskell-symbol-rules haskell-import-prefixes))
    :hover (janet-intel/hover-with-ast "haskell")
    :inspections [(janet-intel/todo-inspection "haskell")
                  (janet-intel/trailing-ws-inspection "haskell")]
    :intentions [(janet-intel/flip-eq-intention "haskell")
                 (janet-intel/doc-comment-intention "haskell" "--")]})
