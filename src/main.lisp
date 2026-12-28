;;;; main.lisp — 命令行入口（支持点读、连读、旁批实况、半截停步与原生 REPL）

(in-package #:honglou)

(defun 打印用法 ()
  (format t "《红楼梦》· Common Lisp（SBCL）~%")
  (format t "已成卷目：~A~%~%" *当前回次*)
  (format t "用法：~%")
  (format t "  honglou                  连读已成各回（第一、二回）~%")
  (format t "  honglou 1                点读第一回~%")
  (format t "  honglou 2                点读第二回（前事暗中接通）~%")
  (format t "  honglou 1 2              连读第一、二回~%")
  (format t "  honglou -v               随行读一点旁批（stderr）~%")
  (format t "  honglou -vv              兼看本次演出的 Lisp 现场实况（stderr）~%")
  (format t "  honglou --repl           读完后留在方才那个 SBCL 现场~%")
  (format t "  honglou --stop <节点>    演到半截停下进 SBCL（梦玉、窗外、中秋、娇杏、冷子兴），输入 (续演) 接着演~%")
  (format t "  honglou -h | --help      显示本说明~%"))

(defun 解析停顿点 (词)
  (cond
    ((string= 词 "梦玉") '梦玉)
    ((string= 词 "窗外") '窗外)
    ((string= 词 "中秋") '中秋)
    ((string= 词 "娇杏") '娇杏)
    ((string= 词 "冷子兴") '冷子兴)
    (t (format *error-output* "未认得停顿节点「~A」（可选：梦玉、窗外、中秋、娇杏、冷子兴）。~%" 词)
       (sb-ext:exit :code 2))))

(defun 解析回号 (词)
  (cond
    ((string= 词 "1") 1)
    ((string= 词 "2") 2)
    (t nil)))

(defun main ()
  (setf sb-impl::*default-external-format* :utf-8)
  (let ((args (cdr sb-ext:*posix-argv*))
        (喧哗 0)
        (进repl nil)
        (停点 nil)
        (点读表 nil))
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
                  (format *error-output* "--stop 后须指明节点：梦玉、窗外、中秋、娇杏 或 冷子兴。~%")
                  (sb-ext:exit :code 2))
                (setf 停点 (解析停顿点 (pop args))))
               ((解析回号 arg)
                (push (解析回号 arg) 点读表))
               (t
                (format *error-output* "未知参数：~A（试 --help）~%" arg)
                (sb-ext:exit :code 2))))
    (setf 点读表 (if 点读表 (nreverse 点读表) '(1 2))
          *喧哗度* 喧哗
          *停顿点* 停点
          *静默过场* nil
          *已演至* :未开卷)
    (handler-case
        (progn
          ;; 若单点第 1 回或从第 1 回连读，第一回开卷时重置天地；之后各回不再重置
          (dolist (回号 点读表)
            (ecase 回号
              (1 (第一回 :重开天地 (eq *已演至* :未开卷)))
              (2 (第二回 :若未演前卷则补之 t)))))
      (sb-int:broken-pipe ()
        (sb-ext:exit :code 0)))
    (when 进repl
      (进原生态
       (format nil "—— 所读卷目已演讫（当前进度：~S），你仍留在方才那个活着的现场（HONGLOU 包）。
可试 (现况)、(察看旧物 *窗外丫鬟*)、(sb-mop:generic-function-methods #'如何看取)、(重读 *中秋五律*)~A，或 (quit)。"
               *已演至*
               (if (eq *已演至* :第一回已讫) "、(续读第二回)" ""))))
    (sb-ext:exit :code 0)))
