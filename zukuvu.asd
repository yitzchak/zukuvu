(asdf:defsystem "zukuvu"
  :description "Common Lisp REPL for documentation examples"
  :license "MIT"
  :author "Tarn W. Burton"
  :maintainer "Tarn W. Burton"
  :version (:read-file-form "version.sexp")
  :homepage "https://github.com/yitzchak/zukuvu"
  :bug-tracker "https://github.com/yitzchak/zukuvu/issues"
  :depends-on ("khazern-extension-extrinsic"
               "nontrivial-gray-streams")
  :components ((:module code
                :serial t
                :components ((:file "packages")
                             (:file "repl")))))
