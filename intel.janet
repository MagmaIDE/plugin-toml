# Pure-Janet JetBrains-style language intelligence for toml.

(def- toml-keywords ["true" "false"])
(def- toml-stdlib ["[package]" "[dependencies]" "[dev-dependencies]" "[workspace]"])
(def- toml-symbol-rules [["[" "module"]])
(def- toml-import-prefixes [])

(def- toml-dup-key-inspection
  {:id "toml.duplicate-key"
   :severity "warning"
   :check (fn [buf _ _]
            (def lines (string/split "\n" (buffer/slice buf 0 (buffer/len buf))))
            (def seen @{})
            (def out @[])
            (var section "")
            (for i 0 (length lines)
              (def trimmed (string/trim (in lines i)))
              (cond
                (string/has-prefix? "[" trimmed) (set section trimmed)
                (or (empty? trimmed) (string/has-prefix? "#" trimmed) (string/has-prefix? ";" trimmed)) nil
                (when-let [sep (or (string/find "=" trimmed) (string/find ":" trimmed))]
                  (def k (string section "::" (string/trim (string/slice trimmed 0 sep))))
                  (if (get seen k)
                    (array/push out [(+ i 1) 0 (+ i 1) sep (string "Duplicate key: " (string/trim (string/slice trimmed 0 sep)))])
                    (put seen k true)))))
            out)})
(lang-intel/define "toml"
  {:keywords toml-keywords
    :completions (janet-intel/context-completions "toml" toml-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "toml" buf path text toml-symbol-rules toml-import-prefixes))
    :hover (janet-intel/hover-with-ast "toml")
    :inspections [(janet-intel/todo-inspection "toml")
                  (janet-intel/trailing-ws-inspection "toml") toml-dup-key-inspection]
    :intentions [(janet-intel/flip-eq-intention "toml")
                 (janet-intel/doc-comment-intention "toml" "#")]})
