;;;; world.lisp — 人物、器物与旧事

(in-package #:honglou)

;;; ---------- 类定义 ----------

(defclass 世人 ()
  ((名讳 :initarg :名讳 :accessor 名讳)
   (表字 :initarg :表字 :initform nil :accessor 表字)
   (别号 :initarg :别号 :initform nil :accessor 别号)
   (身份 :initarg :身份 :initform "" :accessor 身份)
   (住处 :initarg :住处 :initform "" :accessor 住处)
   (银两 :initarg :银两 :initform 0 :accessor 银两)
   (衣物 :initarg :衣物 :initform nil :accessor 衣物)
   (案头 :initarg :案头 :initform nil :accessor 案头)
   (所读书目 :initarg :所读书目 :initform nil :accessor 所读书目)
   (读书口风 :initarg :读书口风 :initform nil :accessor 读书口风)
   (体貌记认 :initarg :体貌记认 :initform nil :accessor 体貌记认)
   (小名秘记 :initarg :小名秘记 :initform nil :accessor 小名秘记)))

(defclass 婢女 (世人)
  ((主家 :initarg :主家 :initform nil :accessor 主家)
   (昔年一瞥 :initarg :昔年一瞥 :initform nil :accessor 昔年一瞥)
   (知晓者 :initarg :知晓者 :initform nil :accessor 知晓者)))

(defclass 正室夫人 (世人)
  ((夫家 :initarg :夫家 :initform nil :accessor 夫家)
   (前身来历 :initarg :前身来历 :initform nil :accessor 前身来历)
   (知晓者 :initarg :知晓者 :initform nil :accessor 知晓者)))

(defclass 仙真 ()
  ((名号 :initarg :名号 :accessor 名号)
   (形貌 :initarg :形貌 :initform "" :accessor 形貌)
   (袖中物 :initarg :袖中物 :initform nil :accessor 袖中物)))

(defclass 通灵玉 ()
  ((正面 :initarg :正面 :initform "通靈寶玉" :reader 正面)
   (背面封存 :initarg :背面封存 :reader 背面封存)
   (如今所在 :initarg :如今所在 :initform nil :accessor 如今所在)
   (经手人 :initarg :经手人 :initform nil :accessor 经手人)))

(defclass 梦中记 ()
  ((所梦之人 :initarg :所梦之人 :reader 所梦之人)
   (犹记 :initarg :犹记 :initform nil :accessor 犹记)
   (已忘 :initarg :已忘 :initform nil :accessor 已忘)))

(defclass 诗笺 ()
  ((题名 :initarg :题名 :reader 题名)
   (吟诵闭包 :initarg :吟诵闭包 :reader 吟诵闭包)
   (来历闭包 :initarg :来历闭包 :reader 来历闭包)))

(defclass 口信 ()
  ((托付人 :initarg :托付人 :reader 托付人)
   (传话人 :initarg :传话人 :reader 传话人)
   (受话人 :initarg :受话人 :reader 受话人)
   (转述闭包 :initarg :转述闭包 :reader 转述闭包)))

(defclass 荐书 ()
  ((执笔人 :initarg :执笔人 :reader 执笔人)
   (封数 :initarg :封数 :accessor 封数)
   (受荐人 :initarg :受荐人 :accessor 受荐人)
   (致函处 :initarg :致函处 :initform :尚未拟定 :accessor 致函处)
   (状态 :initarg :状态 :initform :未曾动笔 :accessor 状态)))

(defmethod print-object ((obj 世人) stream)
  (print-unreadable-object (obj stream :type t :identity t)
    (format stream "~A(~A)"
            (if (slot-boundp obj '名讳) (名讳 obj) "未名")
            (身份 obj))))

(defmethod print-object ((obj 仙真) stream)
  (print-unreadable-object (obj stream :type t :identity t)
    (format stream "~A" (名号 obj))))

(defmethod print-object ((obj 通灵玉) stream)
  (print-unreadable-object (obj stream :type t :identity t)
    (format stream "~A" (正面 obj))))

(defmethod print-object ((obj 诗笺) stream)
  (print-unreadable-object (obj stream :type t :identity t)
    (format stream "~A" (题名 obj))))

;;; ---------- 全局人物与器物 ----------

(defparameter *甄士隐* nil)
(defparameter *封氏* nil)
(defparameter *英莲* nil)
(defparameter *窗外丫鬟* nil)
(defparameter *贾雨村* nil)
(defparameter *茫茫大士* nil)
(defparameter *渺渺真人* nil)
(defparameter *葫芦庙和尚* nil)
(defparameter *门子* nil)
(defparameter *封肃* nil)
(defparameter *冷子兴* nil)
(defparameter *林如海* nil)
(defparameter *林黛玉* nil)

(defparameter *贾母* nil)
(defparameter *邢夫人* nil)
(defparameter *王夫人* nil)
(defparameter *王熙凤* nil)
(defparameter *贾政* nil)
(defparameter *贾宝玉* nil)
(defparameter *迎春* nil)
(defparameter *探春* nil)
(defparameter *惜春* nil)
(defparameter *袭人* nil)
(defparameter *鹦哥* nil)
(defparameter *雪雁* nil)
(defparameter *李纨* nil)
(defparameter *薛蟠* nil)
(defparameter *薛宝钗* nil)
(defparameter *薛姨妈* nil)
(defparameter *尤氏* nil)
(defparameter *贾珍* nil)
(defparameter *贾蓉* nil)
(defparameter *秦氏* nil)
(defparameter *晴雯* nil)
(defparameter *秋纹* nil)
(defparameter *麝月* nil)
(defparameter *警幻仙姑* nil)
(defparameter *贾元春* nil)
(defparameter *史湘云* nil)
(defparameter *妙玉* nil)
(defparameter *巧姐* nil)
(defparameter *刘姥姥* nil)
(defparameter *王狗儿* nil)
(defparameter *板儿* nil)
(defparameter *周瑞* nil)
(defparameter *周瑞家的* nil)
(defparameter *平儿* nil)
(defparameter *大姐儿* nil)
(defparameter *金钏儿* nil)
(defparameter *莺儿* nil)
(defparameter *司棋* nil)
(defparameter *侍书* nil)
(defparameter *入画* nil)
(defparameter *智能儿* nil)
(defparameter *丰儿* nil)
(defparameter *彩明* nil)
(defparameter *茜雪* nil)
(defparameter *秦钟* nil)
(defparameter *焦大* nil)
(defparameter *詹光* nil)
(defparameter *单聘仁* nil)
(defparameter *李嬷嬷* nil)
(defparameter *秦邦业* nil)
(defparameter *李贵* nil)
(defparameter *茗烟* nil)
(defparameter *贾代儒* nil)
(defparameter *贾瑞* nil)
(defparameter *贾蔷* nil)
(defparameter *金荣* nil)
(defparameter *香怜* nil)
(defparameter *玉爱* nil)
(defparameter *贾蓝* nil)
(defparameter *贾菌* nil)
(defparameter *胡氏* nil)
(defparameter *璜大奶奶* nil)
(defparameter *贾敬* nil)
(defparameter *冯紫英* nil)
(defparameter *张友士* nil)
(defparameter *宁府旧医* nil)

(defparameter *通灵宝玉* nil)
(defparameter *太虚幻境牌坊* "假作眞時眞亦假　無爲有處有還無")
(defparameter *智通寺联* "身後有餘忘縮手　眼前無路想囘頭")
(defparameter *孽海情天联* "厚地高天，堪叹古今情不尽；痴男怨女，可怜风月债难酬。")
(defparameter *薄命司联* "春恨秋悲皆自惹，花容月貌为谁妍。")
(defparameter *士隐梦记* nil)
(defparameter *宝玉梦记* nil)
(defparameter *僧人四句偈* nil)
(defparameter *好了歌* nil)
(defparameter *好了歌注* nil)
(defparameter *中秋五律* nil)
(defparameter *玉钗联* nil)
(defparameter *中秋绝句* nil)
(defparameter *五鼓留话* nil)
(defparameter *案头荐书* nil)
(defparameter *葫芦庙油锅* nil)
(defparameter *昨夜传唤封肃* nil)
(defparameter *护官符* nil)
(defparameter *葫芦案卷* nil)
(defparameter *春梦歌* nil)
(defparameter *警幻仙姑赋* nil)
(defparameter *薄命司* nil)
(defparameter *金陵十二钗正册* nil)
(defparameter *金陵十二钗副册* nil)
(defparameter *金陵十二钗又副册* nil)
(defparameter *红楼梦原稿* nil)
(defparameter *玻璃炕屏* nil)
(defparameter *自鸣钟* nil)
(defparameter *王家连宗旧账* nil)
(defparameter *冷香丸* nil)
(defparameter *宫花匣* nil)
(defparameter *分花单子* nil)
(defparameter *送花路线* nil)
(defparameter *金锁* nil)
(defparameter *绛芸轩额* nil)
(defparameter *闹书房案* nil)
(defparameter *金氏未出口之辞* nil)
(defparameter *秦氏脉息* nil)
(defparameter *益气养荣补脾和肝汤* nil)

(defparameter *雨村窗前特例方法* nil)

;;; ---------- 条件与未名之问 ----------

(define-condition 未名之问 (error)
  ((当事人 :initarg :当事人 :reader 未名当事人))
  (:report (lambda (c stream)
             (let ((p (未名当事人 c)))
               (format stream "此时此人尚无名姓：~S（~A，住~A）。"
                       p (身份 p) (住处 p))))))

(defun 称呼字面 (人)
  (if (slot-boundp 人 '名讳)
      (名讳 人)
      (format nil "无名~A" (身份 人))))

(defun 替她取名 (人 新名 &optional (来由 nil))
  "替尚未定名的人补上名讳。若不另行相告，外人仍无从得知。"
  (declare (ignore 来由))
  (setf (名讳 人) 新名)
  (when (typep 人 '婢女)
    (pushnew *甄士隐* (知晓者 人))
    (pushnew *封氏* (知晓者 人))
    (when *封肃* (pushnew *封肃* (知晓者 人))))
  新名)

(defun 告知 (听者 当事人)
  "将当事人已定之名告知某位听者。"
  (unless (slot-boundp 当事人 '名讳)
    (error '未名之问 :当事人 当事人))
  (when (or (typep 当事人 '婢女) (typep 当事人 '正室夫人))
    (pushnew 听者 (知晓者 当事人)))
  (unless *静默过场*
    (format t "~&~A已得知她唤作「~A」。~%" (称呼字面 听者) (名讳 当事人)))
  (名讳 当事人))

(defgeneric 问名 (人)
  (:documentation "向一人询问名讳。"))

(defmethod 问名 ((人 世人))
  (if (slot-boundp 人 '名讳)
      (名讳 人)
      (restart-case
          (error '未名之问 :当事人 人)
        (替她取名 (新名)
          :report "替她拟个名字，记在名下"
          :interactive (lambda ()
                         (format *query-io* "~&拟作何名（如输入 \"娇杏\"，或直接键入汉字）：")
                         (finish-output *query-io*)
                         (let ((v (read *query-io*)))
                           (list (if (symbolp v) (symbol-name v) (princ-to-string v)))))
          (替她取名 人 新名))
        (暂且不问 ()
          :report "且作无名丫鬟"
          :未名))))

;;; ---------- 通用函数：如何看取 ----------

(defgeneric 如何看取 (观者 对方)
  (:documentation "一人眼中，另一人是何等人物。"))

(defmethod 如何看取 ((观者 世人) (对方 世人))
  (format nil "~A只道是寻常~A。" (称呼字面 观者) (身份 对方)))

(defmethod 如何看取 ((观者 世人) (对方 婢女))
  (format nil "不过~A一个~A罢了。" (住处 对方) (身份 对方)))

(defmethod 如何看取 ((观者 世人) (对方 正室夫人))
  (format nil "这是~A的夫人。" (称呼字面 (夫家 对方))))

(defun 铭记窗前一眼 (雨村 丫鬟 回头数)
  "雨村见丫鬟回头，以 EQL 特例写进 #'如何看取。"
  (let* ((gf #'如何看取)
         (specs (list (sb-mop:intern-eql-specializer 雨村)
                      (sb-mop:intern-eql-specializer 丫鬟)))
         (旧 (find-method gf nil specs nil)))
    (when 旧
      (remove-method gf 旧))
    (let* ((当时在场 "姑苏仁清巷甄士隐书房")
           (当时名分 (if (slot-boundp 丫鬟 '名讳) (名讳 丫鬟) "尚无名姓的掐花丫鬟"))
           (fn (compile nil
                        (lambda (args next-methods)
                          (declare (ignore args next-methods))
                          (values
                           (format nil "此女（当日在~A，本是个~A，窗外凡~D度回顾）必是个巨眼英豪，风尘中之知己！"
                                   当时在场 当时名分 回头数)
                           :雨村窗前知己之识))))
           (meth (make-instance 'standard-method
                                :lambda-list '(观者 对方)
                                :specializers specs
                                :function fn)))
      (add-method gf meth)
      (setf *雨村窗前特例方法* meth))))

(defun 认出窗前人否 (雨村 女子)
  (multiple-value-bind (说法 识记)
      (如何看取 雨村 女子)
    (values (eq 识记 :雨村窗前知己之识) 说法)))

;;; ---------- 婢女扶正时的 CLOS 类变迁 ----------

(defmethod update-instance-for-different-class :after ((旧 婢女) (新 正室夫人) &key)
  (setf (前身来历 新) (昔年一瞥 旧)
        (知晓者 新) (知晓者 旧)))

;;; ---------- 通灵宝玉、太虚幻境、梦记半失 ----------

(defun 造通灵宝玉 ()
  (let ((正面大字 "通靈寶玉")
        (背面小字 '("莫失莫忘，仙壽恆昌"
                    "一除邪祟，二療冤疾，三知禍福")))
    (make-instance '通灵玉
                   :正面 正面大字
                   :背面封存 (lambda (&key 破封)
                               (if 破封
                                   (values 背面小字 "第八回薛姨妈处方得全览。")
                                   (throw '强夺而去 '太虚幻境))))))

(defun 玉转手至 (玉 新主 &optional 经手名)
  (setf (如今所在 玉) 新主)
  (setf (经手人 玉)
        (append (经手人 玉)
                (list (or 经手名
                          (cond
                            ((typep 新主 '世人) (称呼字面 新主))
                            ((typep 新主 '仙真) (名号 新主))
                            (t 新主)))))))

(defgeneric 细看宝玉 (观者 玉)
  (:documentation "观者取通灵宝玉端详。"))

(defmethod 细看宝玉 ((观者 世人) (玉 通灵玉))
  (let ((正 (正面 玉)))
    (funcall (背面封存 玉) :破封 nil)
    正))

(defun 揭封窥玉 (&optional (玉 *通灵宝玉*))
  (multiple-value-bind (小字 注)
      (funcall (背面封存 玉) :破封 t)
    (format t "~&正面：~A~%背面小字：~{~A~^　／　~}~%（注：~A）~%"
            (正面 玉) 小字 注)
    小字))

(defun 遗忘半数梦记 (士隐 梦记)
  (declare (ignore 士隐))
  (let ((全记 (犹记 梦记)))
    (setf (犹记 梦记)
          (remove-if (lambda (item)
                       (member (car item) '(:灵河绛珠还泪 :神瑛侍者 :背面小字)))
                     全记))
    (setf (已忘 梦记)
          (loop for item in 全记
                when (member (car item) '(:灵河绛珠还泪 :神瑛侍者 :背面小字))
                  collect (list (car item) "霹雳一声，忘于半途，唯隐约记得似乎曾有此事。")))))

;;; ---------- 读书应答 ----------

(defun 答读书 (人 &optional 问者)
  (declare (ignore 问者))
  (cond
    ((null 人) "尚无人答。")
    ((读书口风 人) (读书口风 人))
    ((所读书目 人) (format nil "刚念了~{~A~^、~}。" (所读书目 人)))
    (t "不过认几个字罢了。")))

;;; ---------- 应天府公堂断案（门子留下的护官符与暗手） ----------

(declaim (notinline 坐堂断案))

(defun 坐堂断案 (官 &key 原告 被告 死者 所争人)
  "应天府坐堂问案。依大清律发签拿人，据实究办。"
  (let ((案卷 (list :问案官 (if (typep 官 '世人) (称呼字面 官) 官)
                    :原告 原告
                    :被告 被告
                    :死者 死者
                    :所争人 (if (typep 所争人 '世人) "争买之婢" 所争人)
                    :处断 :发签拿凶犯家属拷问
                    :文书 (format nil "着即发签，差公人立刻将~A一行人等拿来拷问，务获真凶！"
                                  (or 被告 "凶犯")))))
    (push 案卷 *葫芦案卷*)
    案卷))

(defun 解析护官符名姓 (护官符纸面)
  "从门子顺袋里的《护官符》字面，读出真正受庇护的族姓。"
  (let ((行表 (cond
                ((null 护官符纸面) nil)
                ((stringp 护官符纸面) (list 护官符纸面))
                ((listp 护官符纸面) 护官符纸面)
                (t nil)))
        (族姓 nil))
    (flet ((记姓 (s)
             (when (and (stringp s) (plusp (length s)))
               (pushnew s 族姓 :test #'string=))))
      (dolist (行 行表)
        (let ((字面 (string-trim '(#\Space #\Tab #\Newline #\Return #\Ideographic_Space)
                                 (format nil "~A" 行))))
          (when (plusp (length 字面))
            (when (or (search "贾" 字面) (search "白玉为堂" 字面)
                      (search "荣国" 字面) (search "宁国" 字面))
              (记姓 "贾"))
            (when (or (search "史" 字面) (search "阿房宫" 字面))
              (记姓 "史"))
            (when (or (search "王" 字面) (search "白玉床" 字面))
              (记姓 "王"))
            (when (or (search "薛" 字面) (search "丰年" 字面) (search "大雪" 字面))
              (记姓 "薛"))
            (loop for 词尾 in '("府" "家" "族" "氏")
                  for pos = (search 词尾 字面)
                  when (and pos (>= pos 1))
                    do (记姓 (subseq 字面 (1- pos) pos)))
            (loop for 冠词 in '("金陵" "姑苏" "湖州" "维扬")
                  for pos = (search 冠词 字面)
                  when (and pos (< (+ pos (length 冠词)) (length 字面)))
                    do (let ((后字 (subseq 字面 (+ pos (length 冠词))
                                           (+ pos (length 冠词) 1))))
                         (unless (member 后字 '("一" "二" "的" "人" "城") :test #'string=)
                           (记姓 后字))))
            (when (<= (length 字面) 2)
              (记姓 (subseq 字面 0 1)))))))
    (nreverse 族姓)))

(defun 被告涉护官符否 (被告 受护族姓)
  "依《护官符》读出的族姓，查被告是否属势家权门（不误伤王二、贾雨村等）。"
  (when 受护族姓
    (let* ((世人对象 (when (typep 被告 '世人) 被告))
           (涉案文字 (if 世人对象
                         (format nil "~A ~A ~A"
                                 (称呼字面 世人对象)
                                 (身份 世人对象)
                                 (住处 世人对象))
                         (format nil "~A" (or 被告 ""))))
           (纯名 (if 世人对象 (称呼字面 世人对象) 涉案文字)))
      (unless (or (search "雨村" 纯名) (search "贾化" 纯名))
        (find-if
         (lambda (姓)
           (or
            ;; 门户名号
            (some (lambda (缀) (search (concatenate 'string 姓 缀) 涉案文字))
                  '("府" "家" "族" "氏" "宅" "公子" "老爷" "太爷" "太太"
                    "夫人" "奶奶" "小姐" "姑娘" "姐儿" "哥儿" "少爷"
                    "豪奴" "家奴" "家人" "老家人"))
            (search (concatenate 'string "金陵" 姓) 涉案文字)
            (and (string= 姓 "贾")
                 (or (search "荣国" 涉案文字) (search "宁国" 涉案文字)
                     (search "荣府" 涉案文字) (search "宁府" 涉案文字)))
            ;; 四大家族熟知名姓
            (and (string= 姓 "贾")
                 (some (lambda (名) (search 名 涉案文字))
                       '("贾母" "贾政" "贾赦" "贾珍" "贾琏" "贾蓉" "贾宝玉" "宝玉"
                         "贾兰" "贾环" "贾珠" "贾瑞" "贾芸" "贾元春" "迎春" "探春" "惜春")))
            (and (string= 姓 "史")
                 (some (lambda (名) (search 名 涉案文字))
                       '("史太君" "史湘云" "史侯" "史鼎" "史鼐")))
            (and (string= 姓 "王")
                 (some (lambda (名) (search 名 涉案文字))
                       '("王子腾" "王夫人" "王熙凤" "凤姐" "熙凤" "王仁")))
            (and (string= 姓 "薛")
                 (some (lambda (名) (search 名 涉案文字))
                       '("薛蟠" "薛宝钗" "宝钗" "薛姨妈" "薛蝌" "薛宝琴" "薛文起")))
            ;; 一般人名：以该姓起首（如「薛宝钗」「林黛玉」），且非「王二」「王老汉」等寻常百姓称谓
            (and (plusp (length 纯名))
                 (>= (length 纯名) 2)
                 (string= 姓 (subseq 纯名 0 1))
                 (not (search "百姓" 纯名))
                 (not (search "老汉" 纯名))
                 (let ((末字 (subseq 纯名 (1- (length 纯名)))))
                   (not (and (= (length 纯名) 2)
                             (member 末字 '("一" "二" "三" "四" "五" "六" "七" "八" "九" "十" "大" "小")
                                     :test #'string=)))))))
         受护族姓)))))

(defun 门子暗装护官符 (顺袋护官符 顺袋暗手)
  "门子在密室教完办法后，依《护官符》纸面所记，将扶鸾调停套在应天府公案上。"
  (when (sb-int:encapsulated-p '坐堂断案 '护官符)
    (sb-int:unencapsulate '坐堂断案 '护官符))
  (let ((受护族姓 (解析护官符名姓 顺袋护官符)))
    (when (and 受护族姓 顺袋暗手)
      (sb-int:encapsulate
       '坐堂断案
       '护官符
       (lambda (原断案 官 &key 原告 被告 死者 所争人)
         (let* ((涉案文字 (format nil "~A" (or 被告 "")))
                (涉护官符 (被告涉护官符否 被告 受护族姓)))
           (if 涉护官符
               (let* ((官面人名 (if (typep 被告 '世人)
                                    (称呼字面 被告)
                                    涉案文字))
                      (官面文书
                        (list :问案官 (if (typep 官 '世人) (称呼字面 官) 官)
                              :原告 原告
                              :被告 (list :名姓 官面人名 :官府籍册 :已报暴病身亡)
                              :死者 死者
                              :所争人 (when 所争人 "无名被拐丫头（拐子偷卖，归买主）")
                              :处断 :扶鸾批夙孽·暴病了结
                              :乩仙批语 (if 所争人
                                            (format nil "死者~A与~A原系夙孽，今狭路相遇，~A已得无名之病被魂追索而死；其祸皆由拐子而起，除拐子按法处治外，断给烧埋银子了结。"
                                                    (or 死者 "苦主") 官面人名 官面人名)
                                            (format nil "死者~A与~A原系夙孽，~A已得无名之病身亡；着亲族地方出保呈甘结，断给烧埋银子了结。"
                                                    (or 死者 "苦主") 官面人名 官面人名)))))
                 (push 官面文书 *葫芦案卷*)
                 官面文书)
               (funcall 原断案 官 :原告 原告 :被告 被告 :死者 死者 :所争人 所争人))))))))

(defun 查应天府旧案 (人名)
  "翻检应天府案牍库中关于某人的官面结果。"
  (loop for 卷 in *葫芦案卷*
        for 被告 = (getf 卷 :被告)
        when (or (and (listp 被告) (search 人名 (or (getf 被告 :名姓) "")))
                 (and (stringp 被告) (search 人名 被告)))
          collect 卷))

;;; ---------- 封存已出口之辞 ----------

(defun 封存诗笺 (题名 诗句 吟者 当时所念之人 来历说明)
  (let ((当时身份 (if (typep 吟者 '仙真)
                      (format nil "~A（~A）" (名号 吟者) (形貌 吟者))
                      (身份 吟者)))
        (当时所指 (when 当时所念之人
                      (cond
                        ((and (eq 当时所念之人 *窗外丫鬟*)
                              (or (not (slot-boundp 当时所念之人 '名讳))
                                  (not (member 吟者 (知晓者 当时所念之人)))))
                         "甄家那个尚不知姓名的看花丫鬟")
                        ((slot-boundp 当时所念之人 '名讳)
                         (名讳 当时所念之人))
                        (t
                         (format nil "那个尚不知姓名的~A" (身份 当时所念之人))))))
        (当时银两 (if (typep 吟者 '仙真) 0 (银两 吟者))))
    (make-instance '诗笺
                   :题名 题名
                   :吟诵闭包 (lambda ()
                               (copy-seq 诗句))
                   :来历闭包 (lambda ()
                               (list :吟者当时身份 当时身份
                                     :当时怀中银两 当时银两
                                     :心中所指当时名分 当时所指
                                     :当晚来历 来历说明)))))

(defun 封存口信 (托付人 传话人 受话人 话语 来历说明 &key (动身光景 "已于十六日五鼓径自买舟北上"))
  (let ((当时衣银 (list :银两 (银两 托付人) :衣物 (copy-list (衣物 托付人))))
        (当时去向 动身光景))
    (make-instance '口信
                   :托付人 托付人
                   :传话人 传话人
                   :受话人 受话人
                   :转述闭包 (lambda ()
                               (values 话语
                                       (list :留话时节 来历说明
                                             :动身光景 当时去向
                                             :携走物事 当时衣银))))))

(defgeneric 重读 (物)
  (:documentation "重读当年留下的诗笺或口信。"))

(defmethod 重读 ((物 诗笺))
  (let ((诗 (funcall (吟诵闭包 物)))
        (来历 (funcall (来历闭包 物))))
    (format t "~&【~A】~%~{~A~%~}—— 当夜来历：~S~%"
            (题名 物) 诗 来历)
    诗))

(defmethod 重读 ((物 口信))
  (multiple-value-bind (话 来历)
      (funcall (转述闭包 物))
    (if (eq (托付人 物) (传话人 物))
        (format t "~&【~A原拟向~A说的话】「~A」~%—— 来历：~S~%"
                (称呼字面 (托付人 物))
                (称呼字面 (受话人 物))
                话 来历)
        (format t "~&【~A托~A带给~A的话】「~A」~%—— 来历：~S~%"
                (称呼字面 (托付人 物))
                (if (typep (传话人 物) '仙真)
                    (名号 (传话人 物))
                    (称呼字面 (传话人 物)))
                (称呼字面 (受话人 物))
                话 来历))
    话))

;;; ---------- 此刻再开口 ----------

(defgeneric 谈及 (说者 所谈)
  (:documentation "请此刻的某人再开口谈起另一人。"))

(defmethod 谈及 ((说者 世人) (所谈 世人))
  (format nil "~A此刻提起，只道是~A。"
          (称呼字面 说者)
          (if (slot-boundp 所谈 '名讳)
              (format nil "「~A」" (名讳 所谈))
              (format nil "那个尚不知姓名的~A" (身份 所谈)))))

(defmethod 谈及 ((说者 世人) (所谈 婢女))
  (let ((识得其名 (and (slot-boundp 所谈 '名讳)
                       (member 说者 (知晓者 所谈))))
        (偏见尚在 (nth-value 0 (认出窗前人否 说者 所谈))))
    (cond
      ((eq 说者 *贾雨村*)
       (cond
         ((and 识得其名 偏见尚在)
          (format nil "雨村拈须笑道：「你是说~A？那日窗前偶逢，我早知她是个巨眼英豪。」"
                  (名讳 所谈)))
         (偏见尚在
          "雨村低吟道：「尚不知那甄家丫鬟姓字，只记得窗外曾回顾我，真风尘知己也。」")
         (识得其名
          (format nil "雨村略想了想，淡然道：「你是说~A么？不过甄家一个使唤丫头罢了，如今也不在念了。」"
                  (名讳 所谈)))
         (t
          "雨村略想了想，淡然道：「不过甄家一个使唤丫头罢了，倒记不真切了。」")))
      (t (call-next-method)))))

(defmethod 谈及 ((说者 世人) (所谈 正室夫人))
  (cond
    ((eq 说者 *贾雨村*)
     (format nil "雨村笑道：「内人~A原是甄家旧婢，偶因一回顾，竟与我有这段缘法。」"
             (称呼字面 所谈)))
    (t
     (format nil "~A提起时，只恭敬唤一声「贾夫人~A」。"
             (称呼字面 说者)
             (称呼字面 所谈)))))

;;; ---------- 物件过手与旧物察看 ----------

(defun 过手银衣 (送者 受者 银数 衣数)
  (decf (银两 送者) 银数)
  (incf (银两 受者) 银数)
  (let ((拨出 (subseq (衣物 送者) 0 (min 衣数 (length (衣物 送者))))))
    (setf (衣物 送者) (nthcdr (length 拨出) (衣物 送者)))
    (setf (衣物 受者) (append (衣物 受者) 拨出))))

;;; ---------- 第五回：太虚幻境、薄命司与红楼曲稿 ----------

(defclass 薄命判页 ()
  ((册别 :initarg :册别 :reader 册别)
   (页次 :initarg :页次 :reader 页次)
   (画意 :initarg :画意 :reader 画意)
   (判词 :initarg :判词 :reader 判词)
   (所指符号 :initarg :所指符号 :initform nil :reader 所指符号)
   (密记闭包 :initarg :密记闭包 :initform nil :reader 密记闭包)))

(defclass 薄命簿册 ()
  ((册名 :initarg :册名 :reader 册名)
   (判页列表 :initarg :判页列表 :initform nil :accessor 判页列表)
   (未启封余页 :initarg :未启封余页 :initform nil :reader 未启封余页)))

(defclass 薄命司馆 ()
  ((司名 :initarg :司名 :initform "薄命司" :reader 司名)
   (楹联 :initarg :楹联 :reader 楹联)
   (金陵三册 :initarg :金陵三册 :initform nil :accessor 金陵三册)
   (各省封橱 :initarg :各省封橱 :initform nil :reader 各省封橱)))

(defclass 仙曲 ()
  ((曲名 :initarg :曲名 :reader 曲名)
   (曲词 :initarg :曲词 :reader 曲词)
   (所咏符号 :initarg :所咏符号 :initform nil :reader 所咏符号)))

(defclass 红楼曲稿 ()
  ((稿名 :initarg :稿名 :initform "《红楼梦》原稿" :reader 稿名)
   (曲目 :initarg :曲目 :initform nil :accessor 曲目)
   (副歌注 :initarg :副歌注 :initform "方欲再歌副歌，为宝玉所止，原辞未传于世。" :reader 副歌注)))

(defclass 宫花匣 ()
  ((余花 :initarg :余花 :accessor 余花)
   (送花行踪 :initarg :送花行踪 :initform nil :accessor 送花行踪)))

(defmethod print-object ((obj 薄命判页) stream)
  (print-unreadable-object (obj stream :type t :identity t)
    (format stream "~A 第~D页" (册别 obj) (页次 obj))))

(defmethod print-object ((obj 薄命簿册) stream)
  (print-unreadable-object (obj stream :type t :identity t)
    (format stream "~A（已启~D页）" (册名 obj) (length (判页列表 obj)))))

(defmethod print-object ((obj 薄命司馆) stream)
  (print-unreadable-object (obj stream :type t :identity t)
    (format stream "~A" (司名 obj))))

(defmethod print-object ((obj 仙曲) stream)
  (print-unreadable-object (obj stream :type t :identity t)
    (format stream "【~A】" (曲名 obj))))

(defmethod print-object ((obj 红楼曲稿) stream)
  (print-unreadable-object (obj stream :type t :identity t)
    (format stream "~A（~D曲）" (稿名 obj) (length (曲目 obj)))))

(define-condition 天机未泄 (condition)
  ((页 :initarg :页 :reader 天机页)
   (观者 :initarg :观者 :reader 天机观者))
  (:report (lambda (c stream)
             (format stream "~A翻看~S，凡眼尘躯，不解其中玄机。"
                     (if (typep (天机观者 c) '世人) (称呼字面 (天机观者 c)) (天机观者 c))
                     (天机页 c)))))

(define-condition 泄漏天机 (condition)
  ((册 :initarg :册 :reader 天机册)
   (观者 :initarg :观者 :reader 天机观者))
  (:report (lambda (c stream)
             (format stream "~A犹欲再翻~A，恐泄漏天机。"
                     (if (typep (天机观者 c) '世人) (称呼字面 (天机观者 c)) (天机观者 c))
                     (册名 (天机册 c))))))

(define-condition 曲听未解 (condition)
  ((曲 :initarg :曲 :reader 所听之曲)
   (听者 :initarg :听者 :reader 曲中听者))
  (:report (lambda (c stream)
             (format stream "~A听【~A】，只觉散漫无稽，唯声韵凄婉。"
                     (if (typep (曲中听者 c) '世人) (称呼字面 (曲中听者 c)) (曲中听者 c))
                     (曲名 (所听之曲 c))))))

(define-condition 倦欲求卧 (condition)
  ((曲稿 :initarg :曲稿 :reader 所演曲稿)
   (听者 :initarg :听者 :reader 曲中听者))
  (:report (lambda (c stream)
             (format stream "~A朦胧恍惚，告醉求卧，不愿再听副歌。"
                     (if (typep (曲中听者 c) '世人) (称呼字面 (曲中听者 c)) (曲中听者 c))))))

(defun 查今世所映 (符号列表)
  "在当今红尘世界里，逐一探看簿册或仙曲所指之人是否已现世、今在何处。"
  (loop for sym in 符号列表
        for 真实符号 = (or (find-symbol (symbol-name sym) '#:honglou) sym)
        for val = (when (boundp 真实符号) (symbol-value 真实符号))
        collect (if (typep val '世人)
                    (list 真实符号 :已在书中 (称呼字面 val) :身份 (身份 val) :住处 (住处 val))
                    (list 真实符号 :尚未入场或未降生 nil))))

(defun 造判页 (册别 页次 画意 判词 所指符号)
  (let ((闭 (lambda (&key 验今世)
              (if 验今世
                  (查今世所映 所指符号)
                  (values 画意 判词)))))
    (make-instance '薄命判页
                   :册别 册别
                   :页次 页次
                   :画意 画意
                   :判词 判词
                   :所指符号 所指符号
                   :密记闭包 闭)))

(defun 翻看判页 (观者 页)
  "世人翻看薄命司判页：凡眼只见画意与诗句，终究不解。"
  (signal '天机未泄 :页 页 :观者 观者)
  (values :不解 (画意 页) (判词 页)))

(defun 细看簿册 (观者 簿册)
  (loop for 页 in (判页列表 簿册)
        collect (multiple-value-list (翻看判页 观者 页))))

(defun 听曲 (曲稿 &optional 曲名)
  "在现场重听《红楼梦》原稿中一曲或全十四首。"
  (let ((选曲 (if 曲名
                  (remove-if-not (lambda (q) (search 曲名 (曲名 q))) (曲目 曲稿))
                  (曲目 曲稿))))
    (dolist (q 选曲)
      (format t "~&【~A】~%~{~A~%~}~%" (曲名 q) (曲词 q)))
    (unless 曲名
      (format t "~&（~A）~%" (副歌注 曲稿)))
    选曲))

(defmethod 重读 ((物 红楼曲稿))
  (听曲 物))

(defmethod 重读 ((物 仙曲))
  (format t "~&【~A】~%~{~A~%~}—— 今世所映：~S~%"
          (曲名 物) (曲词 物) (查今世所映 (所咏符号 物)))
  (曲词 物))

(defmethod 重读 ((物 薄命判页))
  (format t "~&【~A 第~D页】~%画：~A~%判：~%~{  ~A~%~}今世所映：~S~%"
          (册别 物) (页次 物) (画意 物) (判词 物)
          (funcall (密记闭包 物) :验今世 t))
  (判词 物))

(defmethod 重读 ((物 薄命簿册))
  (format t "~&=== ~A ===~%" (册名 物))
  (dolist (页 (判页列表 物))
    (重读 页))
  (when (未启封余页 物)
    (format t "~&（余页：~A）~%" (未启封余页 物)))
  物)

(defun 宝玉梦醒忘却前事 (梦记 梦中呼声)
  (let ((曾见 (nreverse (犹记 梦记))))
    (setf (已忘 梦记)
          (loop for item in 曾见
                collect (list (car item)
                              (second item)
                              "自迷津惊醒，落于太虚幻境，睁眼即忘。")))
    (setf (犹记 梦记)
          (when 梦中呼声
            (list (list :梦中失声惊呼 梦中呼声 "迷津惊坠时唯一冲口而出之小名，连宝玉自己也不知何来。"))))))

(defun 察看旧物 (对象)
  (cond
    ((typep 对象 '世人)
     (format t "~&=== ~S ===~%" 对象)
     (format t "住处：~A　现存白银：~D两　衣物：~S~%"
             (住处 对象) (银两 对象) (衣物 对象))
     (when (表字 对象)
       (format t "表字：~A~%" (表字 对象)))
     (when (别号 对象)
       (format t "别号／外号：~A~%" (别号 对象)))
     (when (小名秘记 对象)
       (multiple-value-bind (名 说明) (funcall (小名秘记 对象) :自问)
         (if 名
             (format t "小名：~A（~A）~%" 名 说明)
             (format t "小名：~A~%" 说明))))
     (when (体貌记认 对象)
       (format t "记认：~A~%" (体貌记认 对象)))
     (when (所读书目 对象)
       (format t "所读书目：~{~A~^、~}~%" (所读书目 对象)))
     (when (and (typep 对象 '婢女) (昔年一瞥 对象))
       (format t "昔年一瞥：~S~%" (funcall (昔年一瞥 对象))))
     (when (and (typep 对象 '正室夫人) (前身来历 对象))
       (format t "出阁前昔年一瞥：~S~%" (funcall (前身来历 对象))))
     (when (案头 对象)
       (format t "案头：~S~%" (案头 对象))))
    ((typep 对象 '梦中记)
     (format t "~&=== 午梦残记（~A） ===~%犹记得：~%~{  - ~S~%~}已忘去：~%~{  - ~S~%~}"
             (称呼字面 (所梦之人 对象)) (犹记 对象) (已忘 对象)))
    ((typep 对象 '通灵玉)
     (format t "~&=== 通灵宝玉 ===~%正面：~A~%如今所在：~A~%经手人：~{~A~^ -> ~}~%背面：~S~%"
             (正面 对象) (如今所在 对象) (经手人 对象) (背面封存 对象)))
    ((typep 对象 '薄命司馆)
     (format t "~&=== ~A ===~%楹联：~A~%金陵三册：~{~A~^、~}~%封橱余省：~{~A~^、~}~%"
             (司名 对象) (楹联 对象)
             (mapcar #'册名 (金陵三册 对象))
             (各省封橱 对象)))
    ((typep 对象 '宫花匣)
     (format t "~&=== 宫制堆纱花匣 ===~%匣内尚余：~D 支~%周瑞家的沿途行踪：~%"
             (length (余花 对象)))
     (dolist (步 (送花行踪 对象))
       (format t "  - 送与~A ~D 支（开匣见 ~D 支，取后余 ~D 支）~%"
               (getf 步 :受花人) (getf 步 :枝数)
               (getf 步 :送前匣余) (getf 步 :送后匣余))))
    ((or (typep 对象 '薄命簿册) (typep 对象 '薄命判页)
         (typep 对象 '红楼曲稿) (typep 对象 '仙曲)
         (typep 对象 '诗笺) (typep 对象 '口信))
     (重读 对象))
    ((functionp 对象)
     (multiple-value-bind (词 附) (funcall 对象)
       (format t "~&~S~%附：~S~%" 词 附)))
    (t (describe 对象)))
  (values))

(defun 现况 ()
  (format t "~&此刻场中人物（回次进度：~S）：~%" *已演至*)
  (format t "  *甄士隐*     ~S  (住处: ~A)~%" *甄士隐* (住处 *甄士隐*))
  (format t "  *英莲*       ~S  (住处: ~A)~%" *英莲* (住处 *英莲*))
  (format t "  *窗外丫鬟*   ~S  (名讳已定否: ~S)~%"
          *窗外丫鬟* (slot-boundp *窗外丫鬟* '名讳))
  (format t "  *贾雨村*     ~S  (银~D两, 住处: ~A)~%"
          *贾雨村* (银两 *贾雨村*) (住处 *贾雨村*))
  (when *门子*
    (format t "  *门子*       ~S  (住处: ~A)~%" *门子* (住处 *门子*)))
  (when *林黛玉*
    (format t "  *林黛玉*     ~S  (表字: ~A, 住处: ~A)~%"
            *林黛玉* (or (表字 *林黛玉*) "无字") (住处 *林黛玉*)))
  (when *贾宝玉*
    (format t "  *贾宝玉*     ~S  (玉在手否: ~S)~%"
            *贾宝玉* (eq (如今所在 *通灵宝玉*) *贾宝玉*)))
  (when *薛宝钗*
    (format t "  *薛宝钗*     ~S  (住处: ~A)~%" *薛宝钗* (住处 *薛宝钗*)))
  (when *薛蟠*
    (format t "  *薛蟠*       ~S  (住处: ~A)~%" *薛蟠* (住处 *薛蟠*)))
  (when *秦氏*
    (format t "  *秦氏*       ~S  (小名外闻否: ~S, 住处: ~A)~%"
            *秦氏* (not (null (funcall (小名秘记 *秦氏*) :自问))) (住处 *秦氏*)))
  (when *晴雯*
    (format t "  *晴雯*       ~S  (住处: ~A)~%" *晴雯* (住处 *晴雯*)))
  (when *刘姥姥*
    (format t "  *刘姥姥*     ~S  (银~D两, 住处: ~A)~%" *刘姥姥* (银两 *刘姥姥*) (住处 *刘姥姥*)))
  (when *王熙凤*
    (format t "  *王熙凤*     ~S  (银~D两, 住处: ~A)~%" *王熙凤* (银两 *王熙凤*) (住处 *王熙凤*)))
  (when *秦钟*
    (format t "  *秦钟*       ~S  (住处: ~A)~%" *秦钟* (住处 *秦钟*)))
  (when *焦大*
    (format t "  *焦大*       ~S  (住处: ~A)~%" *焦大* (住处 *焦大*)))
  (when *鹦哥*
    (format t "  *鹦哥*       ~S  (住处: ~A)~%" *鹦哥* (住处 *鹦哥*)))
  (when *金荣*
    (format t "  *金荣*       ~S  (住处: ~A)~%" *金荣* (住处 *金荣*)))
  (when *贾蔷*
    (format t "  *贾蔷*       ~S  (住处: ~A)~%" *贾蔷* (住处 *贾蔷*)))
  (when *张友士*
    (format t "  *张友士*     ~S  (住处: ~A)~%" *张友士* (住处 *张友士*)))
  (format t "~%手边旧物：*通灵宝玉* *士隐梦记* *宝玉梦记* *僧人四句偈* *好了歌* *好了歌注* *中秋五律* *五鼓留话* *案头荐书* *葫芦庙油锅* *护官符* *葫芦案卷* *薄命司* *金陵十二钗正册* *金陵十二钗副册* *金陵十二钗又副册* *红楼梦原稿* *玻璃炕屏* *自鸣钟* *王家连宗旧账* *冷香丸* *宫花匣* *分花单子* *金锁* *绛芸轩额* *闹书房案* *金氏未出口之辞* *秦氏脉息* *益气养荣补脾和肝汤*~%")
  (values))

;;; ---------- 第十回：群医听口气 vs 张友士先看脉再推病源 ----------

(defgeneric 诊脉 (医者 病人 &key 主家口气)
  (:documentation "医生诊脉：宁府旧医专听主家口气添文话，张友士先切四部脉象推证病源。"))

(defmethod 诊脉 ((医者 世人) (病人 世人) &key (主家口气 ""))
  (cond
    ((eq 医者 *宁府旧医*)
     (if (and (stringp 主家口气) (plusp (length 主家口气)))
         (list :医者 (称呼字面 医者)
               :诊法 :听主家口气添几句文话
               :断语 (format nil "尊府所言「~A」，依脉看来或是喜、或是病，也须防冬至前后，且容商量着立个方儿。"
                             主家口气))
         (list :医者 (称呼字面 医者)
               :诊法 :听主家口气
               :断语 "且请问大奶奶连日如何饮食起居，方好添几句文话斟酌开方。")))
    ((eq 医者 *张友士*)
     (let* ((脉象 (if (and (eq 病人 *秦氏*) *秦氏脉息*)
                      (funcall *秦氏脉息* :切脉)
                      '(:左寸 :平和 :左关 :平和 :右寸 :平和 :右关 :平和)))
            (左寸 (getf 脉象 :左寸))
            (左关 (getf 脉象 :左关))
            (右寸 (getf 脉象 :右寸))
            (右关 (getf 脉象 :右关))
            (脉理 nil)
            (推得诸症 nil))
       ;; 依四部脉象逐一推证，不收主家半句口气
       (case 左寸
         (:沉数
          (push "左寸沉数者，乃心气虚而生火" 脉理)
          (setf 推得诸症 (append 推得诸症 '("经期不调" "夜间不寐"))))
         (:平和 (push "左寸平和" 脉理))
         (t (push (format nil "左寸见~A" 左寸) 脉理)))
       (case 左关
         (:沉伏
          (push "左关沉伏者，乃肝家气滞血亏" 脉理)
          (setf 推得诸症 (append 推得诸症 '("胁下痛胀" "月信过期" "心中发热"))))
         (:平和 (push "左关平和" 脉理))
         (t (push (format nil "左关见~A" 左关) 脉理)))
       (case 右寸
         (:细而无力
          (push "右寸细而无力者，乃肺经气分太虚" 脉理)
          (setf 推得诸症 (append 推得诸症 '("头目不时眩晕" "寅卯间必然自汗，如坐舟中"))))
         (:平和 (push "右寸平和" 脉理))
         (t (push (format nil "右寸见~A" 右寸) 脉理)))
       (case 右关
         (:虚而无神
          (push "右关虚而无神者，乃脾土被肝木克制" 脉理)
          (setf 推得诸症 (append 推得诸症 '("不思饮食" "精神倦怠" "四肢酸软"))))
         (:平和 (push "右关平和" 脉理))
         (t (push (format nil "右关见~A" 右关) 脉理)))
       (let ((全成水亏火旺 (and (eq 左寸 :沉数)
                                (eq 左关 :沉伏)
                                (eq 右寸 :细而无力)
                                (eq 右关 :虚而无神))))
         (list :医者 (称呼字面 医者)
               :诊法 :先看脉息再问病源
               :所切脉象 脉象
               :脏腑脉理 (nreverse 脉理)
               :推得症候 推得诸症
               :喜脉与否 (if 推得诸症 "或以这个为喜脉，则小弟不敢闻命矣" "脉象平和")
               :病源断语 (if 全成水亏火旺
                             "心性高强、聪明太过，不如意事常有，则思虑太过；忧虑伤脾，肝木忒旺，明显出一个水亏火旺的症候。"
                             "非水亏火旺四脉全虚之局，宜另细审。")
               :旧例推算 (when 全成水亏火旺
                           "从前行经的日子，断不是常缩，必是常长的。")
               :方名 (when 全成水亏火旺 "益气养荣补脾和肝汤")
               :预断 (when 全成水亏火旺
                       "若夜间睡得着觉，又添二分拿手；今年一冬是不相干的，总是过了春分就可望全愈了。")))))
    (t
     (list :医者 (称呼字面 医者) :断语 "非医家，未敢妄断。"))))

;;; ---------- 第九回：学里相称（辈分、年纪与背地里的称呼） ----------

(defgeneric 学中相称 (呼者 受呼者)
  (:documentation "贾家义学中一人当面或背后如何称呼另一人。"))

(defmethod 学中相称 ((呼者 世人) (受呼者 世人))
  (cond
    ((and (eq 呼者 *贾宝玉*) (eq 受呼者 *秦钟*))
     "「兄弟」或「鲸卿」（原系侄儿辈，如今不论叔侄，只论兄弟朋友）")
    ((and (eq 呼者 *秦钟*) (eq 受呼者 *贾宝玉*))
     "私下混叫「兄弟」或「宝玉」（人前本该唤「宝叔」）")
    ((and (eq 呼者 *贾蔷*) (eq 受呼者 *薛蟠*))
     "「薛大叔」（按世交攀称）")
    ((or (eq 受呼者 *香怜*) (eq 受呼者 *玉爱*))
     (format nil "「~A」（真姓名未考，满学中只叫这个外号）" (别号 受呼者)))
    ((and (eq 呼者 *茗烟*) (eq 受呼者 *金荣*))
     (if *闹书房案*
         "「姓金的东西」（原本还唤一声『金相公』）"
         "「金相公」"))
    ((and (eq 呼者 *茗烟*) (eq 受呼者 *璜大奶奶*))
     "窗外背地骂作「只会计较着打旋磨儿给琏二奶奶跪着借当头的姑妈」")
    (t (称呼字面 受呼者))))

;;; ---------- 第七回：一匣十二支宫花与分花单子 ----------

(defun 造宫花匣 ()
  (make-instance '宫花匣
                 :余花 '("堆纱宫花·一" "堆纱宫花·二" "堆纱宫花·三" "堆纱宫花·四"
                         "堆纱宫花·五" "堆纱宫花·六" "堆纱宫花·七" "堆纱宫花·八"
                         "堆纱宫花·九" "堆纱宫花·十" "堆纱宫花·十一" "堆纱宫花·十二")))

(defun 送宫花 (匣 受花人 枝数)
  "周瑞家的提着花匣沿路送去，真从匣中拨出几支，并记下开匣时匣内尚余几支。"
  (let* ((送前 (length (余花 匣)))
         (实拨 (min 枝数 送前))
         (余下 (nthcdr 实拨 (余花 匣)))
         (送后 (length 余下))
         (人名 (if (typep 受花人 '世人) (称呼字面 受花人) (format nil "~A" 受花人)))
         (一笔 (list :受花人 人名 :枝数 实拨 :送前匣余 送前 :送后匣余 送后)))
    (setf (余花 匣) 余下
          (送花行踪 匣) (append (送花行踪 匣) (list 一笔)))
    (let ((旧账 (assoc 人名 *分花单子* :test #'string=)))
      (if 旧账
          (incf (cdr 旧账) 实拨)
          (push (cons 人名 实拨) *分花单子*)))
    ;; 分花单子只按名姓归拢总数，不留先来后到的脚印
    (setf *分花单子* (sort *分花单子* #'string< :key #'car))
    一笔))

(defun 只看分花单子 ()
  "只翻那张记明『谁得几支』的分花单子，不问先走哪一头。"
  (format t "~&=== 分花单子（各人所得枝数） ===~%")
  (dolist (项 *分花单子*)
    (format t "  ~A：~D 支~%" (car 项) (cdr 项)))
  (format t "（单子上只见迎春、探春、惜春、黛玉皆是二支；却不见开匣时余下几支。）~%")
  *分花单子*)

;;; ---------- 第六回：同一门连宗远亲，各人怎样算 ----------

(defgeneric 如何论亲 (论者)
  (:documentation "同一门王家连宗远亲，不同人各按自己的眼界算远近。"))

(defmethod 如何论亲 ((论者 世人))
  (cond
    ((eq 论者 *刘姥姥*)
     (if (and *王家连宗旧账* (getf *王家连宗旧账* :出了荣国府))
         "出了荣府大门再算：隔着王家连宗又隔两代女婿，今儿偏是太太认得这宗、凤姑娘给了二十两银子和一串钱，这条路算又接上了。"
         "开口前先算着：女婿家祖上原和金陵王家连过宗，二十年前二小姐曾见过一遭，如今荣国府贾二太太还念旧，须先投陪房周瑞去。"))
    ((eq 论者 *王狗儿*)
     "祖上曾作小小京官，贪王家势利连了宗认作侄儿；先时周瑞和我父亲交过一桩事，如今要往荣府走动，须得托周瑞领路。")
    ((eq 论者 *王夫人*)
     "他们原不是一家，是当年他们的祖与老太爷在一处做官，因连了宗的；这几年不大走动，当时他们来了却也从没空过的。")
    ((eq 论者 *王熙凤*)
     (if (and *王家连宗旧账* (getf *王家连宗旧账* :凤姐已闻原委))
         "既是一家子，我原连影儿也不知道；难得大远的头一回上门，便把太太昨日给丫头做衣裳的二十两银子并一串钱先给他拿了去。"
         "我年轻不大认得，可也不知是什么辈数，竟连影儿也不知道！"))
    ((eq 论者 *周瑞家的*)
     "我们男的昔年争买田地多得狗儿之力，他又算太太的亲戚、肯认我这嫂子，我破例引他去见二奶奶；只是开口便叫板儿『你侄儿』，那蓉大爷才是侄儿呢。")
    (t
     (format nil "~A并不知城外还有这门王姓连宗远亲。" (称呼字面 论者)))))

;;; ---------- 世面初开 ----------

(defun 清理旧时特例 ()
  (when (and *雨村窗前特例方法*
             (member *雨村窗前特例方法* (sb-mop:generic-function-methods #'如何看取)))
    (remove-method #'如何看取 *雨村窗前特例方法*)
    (setf *雨村窗前特例方法* nil))
  (when (sb-int:encapsulated-p '坐堂断案 '护官符)
    (sb-int:unencapsulate '坐堂断案 '护官符)))

(defun 布置姑苏初场 ()
  (清理旧时特例)

  (setf *已演至* :未开卷
        *昨夜传唤封肃* nil
        *护官符* nil
        *葫芦案卷* nil
        *甄士隐*
        (make-instance '世人
                       :名讳 "甄费"
                       :表字 "士隐"
                       :身份 "本地望族乡宦"
                       :住处 "姑苏阊门外十里街仁清巷"
                       :银两 240
                       :衣物 '("青缎羊皮冬衣" "玄狐呢面冬衣" "青缎夹袄" "白布中衣"))
        *封氏*
        (make-instance '世人
                       :名讳 "封氏"
                       :身份 "甄士隐嫡妻"
                       :住处 "姑苏仁清巷甄宅")
        *英莲*
        (make-instance '世人
                       :名讳 "英莲"
                       :身份 "士隐之女，年方三岁"
                       :住处 "姑苏仁清巷甄宅"
                       :体貌记认 "米粒大一点胭脂痣")
        *窗外丫鬟*
        (make-instance '婢女
                       :身份 "甄家大丫鬟"
                       :住处 "姑苏仁清巷甄宅"
                       :主家 *甄士隐*)
        *贾雨村*
        (make-instance '世人
                       :名讳 "贾化"
                       :表字 "时飞"
                       :别号 "雨村"
                       :身份 "湖州落魄穷儒，暂寄庙中"
                       :住处 "仁清巷葫芦庙"
                       :银两 2
                       :衣物 '("敝巾旧服"))
        *茫茫大士*
        (make-instance '仙真
                       :名号 "茫茫大士"
                       :形貌 "癞头跣足，疯疯癫癫")
        *渺渺真人*
        (make-instance '仙真
                       :名号 "渺渺真人"
                       :形貌 "跛足蓬头，挥霍谈笑")
        *葫芦庙和尚*
        (make-instance '仙真
                       :名号 "葫芦庙和尚"
                       :形貌 "寄居古庙的住持僧")
        *门子*
        (make-instance '世人
                       :身份 "葫芦庙小沙弥"
                       :住处 "姑苏仁清巷葫芦庙"
                       :体貌记认 "曾日日哄那眉心有米粒大一点胭脂痣的甄家三岁女娃顽耍")
        *封肃* nil
        *冷子兴* nil
        *林如海* nil
        *林黛玉* nil
        *贾母* nil
        *邢夫人* nil
        *王夫人* nil
        *王熙凤* nil
        *贾政* nil
        *贾宝玉* nil
        *迎春* nil
        *探春* nil
        *惜春* nil
        *袭人* nil
        *鹦哥* nil
        *雪雁* nil
        *李纨* nil
        *薛蟠* nil
        *薛宝钗* nil
        *薛姨妈* nil
        *尤氏* nil
        *贾珍* nil
        *贾蓉* nil
        *秦氏* nil
        *晴雯* nil
        *秋纹* nil
        *麝月* nil
        *警幻仙姑* nil
        *贾元春* nil
        *史湘云* nil
        *妙玉* nil
        *巧姐* nil
        *刘姥姥* nil
        *王狗儿* nil
        *板儿* nil
        *周瑞* nil
        *周瑞家的* nil
        *平儿* nil
        *大姐儿* nil
        *金钏儿* nil
        *莺儿* nil
        *司棋* nil
        *侍书* nil
        *入画* nil
        *智能儿* nil
        *丰儿* nil
        *彩明* nil
        *茜雪* nil
        *秦钟* nil
        *焦大* nil
        *詹光* nil
        *单聘仁* nil
        *李嬷嬷* nil
        *秦邦业* nil
        *李贵* nil
        *茗烟* nil
        *贾代儒* nil
        *贾瑞* nil
        *贾蔷* nil
        *金荣* nil
        *香怜* nil
        *玉爱* nil
        *贾蓝* nil
        *贾菌* nil
        *胡氏* nil
        *璜大奶奶* nil
        *贾敬* nil
        *冯紫英* nil
        *张友士* nil
        *宁府旧医* nil
        *通灵宝玉* (造通灵宝玉)
        *士隐梦记* (make-instance '梦中记 :所梦之人 *甄士隐*)
        *宝玉梦记* nil
        *僧人四句偈* nil
        *好了歌* nil
        *好了歌注* nil
        *中秋五律* nil
        *玉钗联* nil
        *中秋绝句* nil
        *五鼓留话* nil
        *案头荐书* nil
        *春梦歌* nil
        *警幻仙姑赋* nil
        *薄命司* nil
        *金陵十二钗正册* nil
        *金陵十二钗副册* nil
        *金陵十二钗又副册* nil
        *红楼梦原稿* nil
        *玻璃炕屏* nil
        *自鸣钟* nil
        *王家连宗旧账* nil
        *冷香丸* nil
        *宫花匣* nil
        *分花单子* nil
        *送花路线* nil
        *金锁* nil
        *绛芸轩额* nil
        *闹书房案* nil
        *金氏未出口之辞* nil
        *秦氏脉息* nil
        *益气养荣补脾和肝汤* nil
        *葫芦庙油锅* (list :所在 "仁清巷葫芦庙灶下" :状态 :尚凉))

  (玉转手至 *通灵宝玉* *茫茫大士* "青埂峰下茫茫大士")
  (push *通灵宝玉* (袖中物 *茫茫大士*)))
