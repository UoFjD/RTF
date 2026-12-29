;;;; stage.lisp — 演出输出、旁批与原生 SBCL 现场

(in-package #:honglou)

(defparameter *喧哗度* 0
  "0: 只印正文到 stdout；1: -v 印旁批到 stderr；2: -vv 兼印演出中的现场实况。")

(defparameter *停顿点* nil
  "若指定为某节点符号（如 梦玉、窗外、中秋、娇杏、冷子兴、问书、摔玉、葫芦案、梨香院、秦氏房中、薄命司、迷津、自鸣钟、玻璃炕屏、领花、焦大、识金锁、绛芸轩、李贵回话、闹书房、东角门、先看脉），演出至此停入原生 SBCL REPL。")

(defparameter *静默过场* nil
  "点读后回时，前卷仍须在同一个世界里演过一遍，唯暂不印出前卷正文。")

(defparameter *当前回次* "第一回至第十回（程甲本）")

(defvar *已演至* nil)

(defun 说书 (format-string &rest args)
  (unless *静默过场*
    (apply #'format *standard-output* format-string args)
    (terpri *standard-output*)
    (finish-output *standard-output*)))

(defun 落段 ()
  (unless *静默过场*
    (terpri *standard-output*)
    (finish-output *standard-output*)))

(defun 旁批 (format-string &rest args)
  (when (and (not *静默过场*) (>= *喧哗度* 1))
    (format *error-output* "~&[旁批] ")
    (apply #'format *error-output* format-string args)
    (terpri *error-output*)
    (finish-output *error-output*)))

(defun 实况 (format-string &rest args)
  (when (and (not *静默过场*) (>= *喧哗度* 2))
    (format *error-output* "~&[实况] ")
    (apply #'format *error-output* format-string args)
    (terpri *error-output*)
    (finish-output *error-output*)))

(defun 进原生态 (&optional 提示语 (包名 '#:honglou))
  (sb-ext:enable-debugger)
  (let ((*package* (find-package 包名)))
    (when 提示语
      (format *error-output* "~&~A~%" 提示语)
      (finish-output *error-output*))
    (catch '继续演
      (sb-impl::toplevel-repl nil))))

(defun 停在此处 (节点名 说明 &key (包名 '#:honglou))
  (when (and (not *静默过场*) (eq *停顿点* 节点名))
    (进原生态
     (format nil "~%—— 戏且停在【~A】这一处：~A~%你已身在 SBCL 原生顶层（~A 包）。可试 (现况) 或自行探看；要接着演完，输入 (续演)。"
             节点名 说明 (package-name (find-package 包名)))
     包名)))

(defun 续演 ()
  (handler-case
      (throw '继续演 t)
    (control-error ()
      (format t "眼下戏已收卷，并非停在半截。~%")
      nil)))

(defun quit ()
  (sb-ext:exit :code 0))
