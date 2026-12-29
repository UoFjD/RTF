;;;; build.lisp — 编译源码并生成独立可执行文件 ./honglou

(setf sb-impl::*default-external-format* :utf-8)

(let* ((root (truename "."))
       (fasl-dir (merge-pathnames "build/" root)))
  (ensure-directories-exist fasl-dir)
  (flet ((build-load (rel)
           (let* ((src (merge-pathnames rel root))
                  (out (merge-pathnames (make-pathname :name (pathname-name src) :type "fasl")
                                        fasl-dir)))
             (multiple-value-bind (fasl warnings failure)
                 (compile-file src :output-file out)
               (declare (ignore warnings))
               (when failure
                 (error "编译 ~A 失败" rel))
               (load fasl)))))
    (build-load "src/package.lisp")
    (build-load "src/stage.lisp")
    (build-load "src/world.lisp")
    (build-load "src/hui-01.lisp")
    (build-load "src/hui-02.lisp")
    (build-load "src/hui-03.lisp")
    (build-load "src/hui-04.lisp")
    (build-load "src/hui-05.lisp")
    (build-load "src/hui-06.lisp")
    (build-load "src/hui-07.lisp")
    (build-load "src/hui-08.lisp")
    (build-load "src/main.lisp"))
  (sb-ext:save-lisp-and-die
   (namestring (merge-pathnames "honglou" root))
   :toplevel (symbol-function (find-symbol "MAIN" "HONGLOU"))
   :save-runtime-options t
   :executable t))
