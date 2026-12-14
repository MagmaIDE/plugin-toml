# Toml language plugin — IntelliJ-style bundle.
#
# One plugin owns everything about toml: highlighting, completion,
# major mode.
(plugin/define
  {:name "toml"
   :version "0.1.0"
   :description "TOML language support — syntax highlighting, LSP"
   :author "MagmaIDE"
   :homepage "https://github.com/MagmaIDE/plugin-toml"
   :entry "main.janet"
   :languages ["toml"]
   :extensions {"toml" ["toml"]}
   :lsp {"toml" {:single-file true :args ["lsp" "stdio"]}}
   :capabilities [:process-execution :editor-access]})
