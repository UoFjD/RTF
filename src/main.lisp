;;;; main.lisp — 命令行入口

(in-package #:honglou)

(defun 打印用法 ()
  (format t "《红楼梦》· Common Lisp（SBCL）~%")
  (format t "当前范围：~A~%~%" *当前回次*)
  (format t "用法：~%")
  (format t "  honglou                  只读正文（stdout）~%")
  (format t "  honglou -v               随行读一点旁批（stderr）~%")
  (format t "  honglou -vv              兼看本次演出的 Lisp 现场实况（stderr）~%")
  (format t "  honglou --repl           读完后留在方才那个 SBCL 现场~%")
  (format t "  honglou --stop <节点>    演到半截停下进 SBCL（可选：梦玉、窗外、中秋），输入 (续演) 接着演~%")
  (format t "  honglou -h | --help      显示本说明~%"))

(defun 解析停顿点 (词)
  (cond
    ((string= 词 "梦玉") '梦玉)
    ((string= 词 "窗外") '窗外)
    ((string= 词 "中秋") '中秋)
    (t (format *error-output* "未认得停顿节点「~A」（可选：梦玉、窗外、中秋）。~%" 词)
       (sb-ext:exit :code 2))))

(defun main ()
  (setf sb-impl::*default-external-format* :utf-8)
  (let ((args (cdr sb-ext:*posix-argv*))
        (喧哗 0)
        (进repl nil)
        (停点 nil))
    (loop while args
          for arg = (pop args)
          do (cond
               ((or (string= arg "-h") (string= arg "--help"))
                (打印用法)
                (sb-ext:exit :code 0))
               ((string= arg "-v")
                (setf 喧哗 (max 喧哗 1)))
               ((string= arg "-vv")
                (setf 喧哗 (max 喧哗 2)))
               ((string= arg "--repl")
                (setf 进repl t))
               ((string= arg "--stop")
                (unless args
                  (format *error-output* "--stop 后须指明节点：梦玉、窗外 或 中秋。~%")
                  (sb-ext:exit :code 2))
                (setf 停点 (解析停顿点 (pop args))))
               (t
                (format *error-output* "未知参数：~A（试 --help）~%" arg)
                (sb-ext:exit :code 2))))
    (setf *喧哗度* 喧哗
          *停顿点* 停点
          *已经过节点* nil)
    (handler-case
        (演姑苏甄士隐)
      (sb-int:broken-pipe ()
        (sb-ext:exit :code 0)))
    (when 进repl
      (进原生态
       "—— 第一回选段已演讫，你仍留在方才那间书房与仁清巷现场（HONGLOU 包）。
可先看 (现况)，或试 (describe *窗外丫鬟*)、(sb-mop:generic-function-methods #'如何看取)、(quit)。"))
    (sb-ext:exit :code 0)))
