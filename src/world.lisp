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
   (体貌记认 :initarg :体貌记认 :initform nil :accessor 体貌记认)))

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

(defparameter *通灵宝玉* nil)
(defparameter *太虚幻境牌坊* "假作眞時眞亦假　無爲有處有還無")
(defparameter *智通寺联* "身後有餘忘縮手　眼前無路想囘頭")
(defparameter *士隐梦记* nil)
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

(defparameter *雨村窗前特例方法* nil)
(defparameter *黛玉改口方法* nil)
(defparameter *门子识英莲方法* nil)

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

;;; ---------- 通用函数：如何看取 与 认得否 ----------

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

(defgeneric 认得否 (观者 所见)
  (:documentation "一人见着另一人时，可还认得他原有来历。"))

(defmethod 认得否 ((观者 世人) (所见 世人))
  (values nil (format nil "~A只当眼前是~A，并不知其旧日根脚。" (称呼字面 观者) (身份 所见))))

(defun 记住眉心一点痣 (沙弥 女娃)
  "在葫芦庙里天天哄他顽耍的沙弥，牢牢记住了英莲眉心一点米粒大胭脂痣。"
  (let* ((gf #'认得否)
         (specs (list (sb-mop:intern-eql-specializer 沙弥)
                      (sb-mop:intern-eql-specializer 女娃)))
         (旧 (find-method gf nil specs nil)))
    (when 旧
      (remove-method gf 旧))
    (let* ((幼时住处 (住处 女娃))
           (幼时生父 (称呼字面 *甄士隐*))
           (记认特征 (体貌记认 女娃))
           (fn (compile nil
                        (lambda (args next-methods)
                          (declare (ignore next-methods))
                          (let ((女 (second args)))
                            (if (and (体貌记认 女)
                                     (string= (体貌记认 女) 记认特征))
                                (values t
                                        (format nil "他就是当日~A~A老爷的女儿，小名英莲的；眉心原有~A，纵隔七八年也认得！"
                                                幼时住处 幼时生父 记认特征))
                                (values nil "模样对不上当日那一点记认。"))))))
           (meth (make-instance 'standard-method
                                :lambda-list '(观者 所见)
                                :specializers specs
                                :function fn)))
      (add-method gf meth)
      (setf *门子识英莲方法* meth))))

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

;;; ---------- 黛玉答读书 ----------

(defgeneric 答读书 (人 问者)
  (:documentation "他人问及读书时，当事人当下如何作答。"))

(defmethod 答读书 ((人 世人) 问者)
  (declare (ignore 问者))
  (if (所读书目 人)
      (format nil "刚念了~{~A~^、~}。" (所读书目 人))
      "不过认几个字罢了。"))

(defmethod 答读书 ((人 (eql nil)) 问者)
  (declare (ignore 问者))
  "尚无人答。")

(defun 黛玉改口认字 (黛玉)
  "听见贾母说「不过认几个字罢了」之后，黛玉此后在荣府的口风便改了。"
  (let* ((gf #'答读书)
         (specs (list (sb-mop:intern-eql-specializer 黛玉)
                      (find-class '世人)))
         (旧 (find-method gf nil specs nil)))
    (when 旧
      (remove-method gf 旧))
    (let* ((fn (compile nil
                        (lambda (args next-methods)
                          (declare (ignore args next-methods))
                          "不曾读书，只上了一年学，些须认得几个字。")))
           (meth (make-instance 'standard-method
                                :lambda-list '(人 问者)
                                :specializers specs
                                :function fn)))
      (add-method gf meth)
      (setf *黛玉改口方法* meth))))

;;; ---------- 封存已出口之辞 ----------

(defun 封存诗笺 (题名 诗句 吟者 当时所念之人 来历说明)
  (let ((当时身份 (if (typep 吟者 '仙真)
                      (format nil "~A（~A）" (名号 吟者) (形貌 吟者))
                      (身份 吟者)))
        (当时所指 (if 当时所念之人
                      (if (and (slot-boundp 当时所念之人 '名讳)
                               (or (not (or (typep 当时所念之人 '婢女)
                                            (typep 当时所念之人 '正室夫人)))
                                   (member 吟者 (知晓者 当时所念之人))))
                          (名讳 当时所念之人)
                          "甄家那个尚不知姓名的看花丫鬟")
                      nil))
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

(defun 封存口信 (托付人 传话人 受话人 话语 来历说明)
  (let ((当时衣银 (list :银两 (银两 托付人) :衣物 (copy-list (衣物 托付人))))
        (当时去向 "已于十六日五鼓径自买舟北上"))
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
    (format t "~&【~A托~A带给~A的话】「~A」~%—— 来历：~S~%"
            (称呼字面 (托付人 物))
            (名号 (传话人 物))
            (称呼字面 (受话人 物))
            话 来历)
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

(defun 察看旧物 (对象)
  (cond
    ((typep 对象 '世人)
     (format t "~&=== ~S ===~%" 对象)
     (format t "住处：~A　现存白银：~D两　衣物：~S~%"
             (住处 对象) (银两 对象) (衣物 对象))
     (when (表字 对象)
       (format t "表字：~A~%" (表字 对象)))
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
     (format t "~&=== 午梦残记 ===~%犹记得：~%~{  - ~S~%~}已忘去：~%~{  - ~S~%~}"
             (犹记 对象) (已忘 对象)))
    ((typep 对象 '通灵玉)
     (format t "~&=== 通灵宝玉 ===~%正面：~A~%如今所在：~A~%经手人：~{~A~^ -> ~}~%背面：~S~%"
             (正面 对象) (如今所在 对象) (经手人 对象) (背面封存 对象)))
    ((or (typep 对象 '诗笺) (typep 对象 '口信))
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
  (format t "~%手边旧物：*通灵宝玉* *士隐梦记* *僧人四句偈* *好了歌* *好了歌注* *中秋五律* *五鼓留话* *案头荐书* *葫芦庙油锅* *护官符* *葫芦案卷*~%")
  (values))

;;; ---------- 世面初开 ----------

(defun 清理旧时特例 ()
  (when (and *雨村窗前特例方法*
             (member *雨村窗前特例方法* (sb-mop:generic-function-methods #'如何看取)))
    (remove-method #'如何看取 *雨村窗前特例方法*)
    (setf *雨村窗前特例方法* nil))
  (when (and *黛玉改口方法*
             (member *黛玉改口方法* (sb-mop:generic-function-methods #'答读书)))
    (remove-method #'答读书 *黛玉改口方法*)
    (setf *黛玉改口方法* nil))
  (when (and *门子识英莲方法*
             (member *门子识英莲方法* (sb-mop:generic-function-methods #'认得否)))
    (remove-method #'认得否 *门子识英莲方法*)
    (setf *门子识英莲方法* nil)))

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
                       :住处 "姑苏仁清巷葫芦庙")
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
        *通灵宝玉* (造通灵宝玉)
        *士隐梦记* (make-instance '梦中记 :所梦之人 *甄士隐*)
        *僧人四句偈* nil
        *好了歌* nil
        *好了歌注* nil
        *中秋五律* nil
        *玉钗联* nil
        *中秋绝句* nil
        *五鼓留话* nil
        *案头荐书* nil
        *葫芦庙油锅* (list :所在 "仁清巷葫芦庙灶下" :状态 :尚凉))

  (记住眉心一点痣 *门子* *英莲*)
  (玉转手至 *通灵宝玉* *茫茫大士* "青埂峰下茫茫大士")
  (push *通灵宝玉* (袖中物 *茫茫大士*)))
