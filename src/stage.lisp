;;;; stage.lisp — 演出节制、旁批、点读控制与原生 SBCL 现场

(in-package #:honglou)

(defparameter *喧哗度* 0
  "0: 只印正文到 stdout；1: -v 另印节制旁批到 stderr；2: -vv 兼印此次演出的 Lisp 现场实况。")

(defparameter *停顿点* nil
  "若指定为某节点符号（如 梦玉、窗外、中秋、买线、扶正、冷子兴），演出至此停入原生 SBCL REPL。")

(defparameter *静默过场* nil
  "当读者只点读后回时，前卷仍要在同一个世界里真演一遍以留因果，唯暂不向终端印出前卷正文。")

(defparameter *当前回次* "第一回至第二回（程甲本）")

(defvar *已演至* nil)

(defun 说书 (format-string &rest args)
  "向标准输出印出正文。"
  (unless *静默过场*
    (apply #'format *standard-output* format-string args)
    (terpri *standard-output*)
    (finish-output *standard-output*)))

(defun 落段 ()
  (unless *静默过场*
    (terpri *standard-output*)
    (finish-output *standard-output*)))

(defun 旁批 (format-string &rest args)
  "当 -v 或 -vv 开启时，向标准错误印出一两句克制的旁观话。"
  (when (and (not *静默过场*) (>= *喧哗度* 1))
    (format *error-output* "~&[旁批] ")
    (apply #'format *error-output* format-string args)
    (terpri *error-output*)
    (finish-output *error-output*)))

(defun 实况 (format-string &rest args)
  "当 -vv 开启时，向标准错误印出本次演出确实发生过的 Lisp 现场事实。"
  (when (and (not *静默过场*) (>= *喧哗度* 2))
    (format *error-output* "~&[实况] ")
    (apply #'format *error-output* format-string args)
    (terpri *error-output*)
    (finish-output *error-output*)))

(defun 进原生态 (&optional 提示语)
  "切入 HONGLOU 包并进入真正的 SBCL 原生顶层 REPL。"
  (sb-ext:enable-debugger)
  (let ((*package* (find-package '#:honglou)))
    (when 提示语
      (format *error-output* "~&~A~%" 提示语)
      (finish-output *error-output*))
    (catch '继续演
      (sb-impl::toplevel-repl nil))))

(defun 停在此处 (节点名 说明)
  (when (and (not *静默过场*) (eq *停顿点* 节点名))
    (进原生态
     (format nil "~%—— 戏且停在【~A】这一处：~A~%你已身在 SBCL 原生顶层（HONGLOU 包）。可先看一眼 (现况)，或用 (describe *窗外丫鬟*) 等自行探查；要接着演完，输入 (续演)。"
             节点名 说明))))

(defun 续演 ()
  "从半截停住的戏里回到方才那一行继续往下演。"
  (handler-case
      (throw '继续演 t)
    (control-error ()
      (format t "眼下戏已收卷，并非停在半截。~%")
      nil)))

(defun quit ()
  "离开书场。"
  (sb-ext:exit :code 0))
