;;;; main.lisp — 命令行入口

(in-package #:honglou)

(defun 打印用法 ()
  (format t "《红楼梦》· Common Lisp（SBCL）~%")
  (format t "已成卷目：~A~%~%" *当前回次*)
  (format t "用法：~%")
  (format t "  honglou                             连读第一至八回（stdout）~%")
  (format t "  honglou 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8  按回点读，亦可连写如 honglou 7 8~%")
  (format t "  honglou -v                          随行读一点旁批（stderr）~%")
  (format t "  honglou -vv                         兼看演出中的现场实况（stderr）~%")
  (format t "  honglou --repl                      读完后留在方才那个 SBCL 现场~%")
  (format t "  honglou --stop <节点>               演到半截停入 SBCL（梦玉、窗外、中秋、娇杏、冷子兴、问书、摔玉、葫芦案、梨香院、秦氏房中、薄命司、迷津、自鸣钟、玻璃炕屏、领花、焦大、识金锁、绛芸轩）~%")
  (format t "  honglou -h | --help                 显示本说明~%"))

(defun 解析停顿点 (词)
  (cond
    ((string= 词 "梦玉") '梦玉)
    ((string= 词 "窗外") '窗外)
    ((string= 词 "中秋") '中秋)
    ((string= 词 "娇杏") '娇杏)
    ((string= 词 "冷子兴") '冷子兴)
    ((string= 词 "问书") '问书)
    ((string= 词 "摔玉") '摔玉)
    ((string= 词 "葫芦案") '葫芦案)
    ((string= 词 "梨香院") '梨香院)
    ((string= 词 "秦氏房中") '秦氏房中)
    ((string= 词 "薄命司") '薄命司)
    ((string= 词 "迷津") '迷津)
    ((string= 词 "自鸣钟") '自鸣钟)
    ((string= 词 "玻璃炕屏") '玻璃炕屏)
    ((string= 词 "领花") '领花)
    ((string= 词 "焦大") '焦大)
    ((string= 词 "识金锁") '识金锁)
    ((string= 词 "绛芸轩") '绛芸轩)
    (t (format *error-output* "未认得停顿节点「~A」（可选：梦玉、窗外、中秋、娇杏、冷子兴、问书、摔玉、葫芦案、梨香院、秦氏房中、薄命司、迷津、自鸣钟、玻璃炕屏、领花、焦大、识金锁、绛芸轩）。~%" 词)
       (sb-ext:exit :code 2))))

(defun 解析回号 (词)
  (cond
    ((string= 词 "1") 1)
    ((string= 词 "2") 2)
    ((string= 词 "3") 3)
    ((string= 词 "4") 4)
    ((string= 词 "5") 5)
    ((string= 词 "6") 6)
    ((string= 词 "7") 7)
    ((string= 词 "8") 8)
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
                  (format *error-output* "--stop 后须指明节点。~%")
                  (sb-ext:exit :code 2))
                (setf 停点 (解析停顿点 (pop args))))
               ((解析回号 arg)
                (push (解析回号 arg) 点读表))
               (t
                (format *error-output* "未知参数：~A（试 --help）~%" arg)
                (sb-ext:exit :code 2))))
    (setf 点读表 (if 点读表 (nreverse 点读表) '(1 2 3 4 5 6 7 8))
          *喧哗度* 喧哗
          *停顿点* 停点
          *静默过场* nil
          *已演至* :未开卷)
    (handler-case
        (dolist (回号 点读表)
          (ecase 回号
            (1 (第一回 :重开天地 (eq *已演至* :未开卷)))
            (2 (第二回 :若未演前卷则补之 t))
            (3 (第三回 :若未演前卷则补之 t))
            (4 (第四回 :若未演前卷则补之 t))
            (5 (第五回 :若未演前卷则补之 t))
            (6 (第六回 :若未演前卷则补之 t))
            (7 (第七回 :若未演前卷则补之 t))
            (8 (第八回 :若未演前卷则补之 t))))
      (sb-int:broken-pipe ()
        (sb-ext:exit :code 0)))
    (when 进repl
      (进原生态
       (format nil "—— 已演至 ~S，你仍留在方才那个现场（HONGLOU 包）。
可试 (现况)、~A~A，或 (quit)。"
               *已演至*
               (cond
                 ((eq *已演至* :第五回已讫) "(察看旧物 *薄命司*)、(察看旧物 *红楼梦原稿*)、(察看旧物 *秦氏*)")
                 ((eq *已演至* :第六回已讫) "(如何论亲 *刘姥姥*)、(如何论亲 *王熙凤*)、(察看旧物 *王家连宗旧账*)")
                 ((eq *已演至* :第七回已讫) "(只看分花单子)、(察看旧物 *宫花匣*)、(察看旧物 *金陵十二钗副册*)")
                 ((eq *已演至* :第八回已讫) "(察看旧物 *通灵宝玉*)、(察看旧物 *金锁*)、(重读 *绛芸轩额*)")
                 (t "(察看旧物 *英莲*)、(察看旧物 *通灵宝玉*)、(重读 *中秋五律*)"))
               (cond
                 ((eq *已演至* :第一回已讫) "、(续读第二回)")
                 ((eq *已演至* :第二回已讫) "、(续读第三回)")
                 ((eq *已演至* :第三回已讫) "、(续读第四回)")
                 ((eq *已演至* :第四回已讫) "、(续读第五回)")
                 ((eq *已演至* :第五回已讫) "、(续读第六回)")
                 ((eq *已演至* :第六回已讫) "、(续读第七回)")
                 ((eq *已演至* :第七回已讫) "、(续读第八回)")
                 (t "")))))
    (sb-ext:exit :code 0)))
