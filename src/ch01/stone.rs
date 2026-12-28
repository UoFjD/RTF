use std::marker::PhantomData;

pub struct 靈根印<'id>(PhantomData<fn(&'id ()) -> &'id ()>);

impl<'id> 靈根印<'id> {
    fn 新鑄() -> Self {
        Self(PhantomData)
    }
}

pub struct 清風;
pub struct 山花樹果;
pub struct 澗泉;

pub struct 無名;
pub struct 金光潛息;

pub struct 目運金光 {
    pub 射沖次數: u8,
}

pub struct 金光之兆 {
    pub 處所: &'static str,
    pub 來歷: &'static str,
}

pub struct 五官 {
    _眼: (),
    _耳: (),
    _鼻: (),
    _舌: (),
    _意: (),
}

pub struct 四肢 {
    _左臂: (),
    _右臂: (),
    _左腿: (),
    _右腿: (),
}

pub struct 猿身<'身> {
    _同體: 靈根印<'身>,
    _五官: 五官,
    _四肢: 四肢,
}

impl<'身> 猿身<'身> {
    fn 鑄身(印: 靈根印<'身>) -> Self {
        Self {
            _同體: 印,
            _五官: 五官 {
                _眼: (),
                _耳: (),
                _鼻: (),
                _舌: (),
                _意: (),
            },
            _四肢: 四肢 {
                _左臂: (),
                _右臂: (),
                _左腿: (),
                _右腿: (),
            },
        }
    }

    pub fn 印記位址(&self) -> usize {
        self as *const Self as usize
    }
}

pub struct 仙石<const 周天: usize, const 節氣: usize, const 九宮: usize, const 八卦: usize> {
    pub 高寸: usize,
    pub 圍寸: usize,
}

impl<const 周天: usize, const 節氣: usize, const 九宮: usize, const 八卦: usize>
    仙石<周天, 節氣, 九宮, 八卦>
{
    pub const fn 立於山巔() -> Self {
        const {
            assert!(周天 == 365, "三丈六尺五寸高，按周天三百六十五度");
            assert!(節氣 == 24, "二丈四尺圍圓，按政曆二十四氣");
            assert!(九宮 == 9 && 八卦 == 8, "上有九竅八孔，按九宮八卦");
        }
        Self {
            高寸: 周天,
            圍寸: 節氣 * 10,
        }
    }

    pub fn 迸裂(self) -> 石卵 {
        石卵 {
            _高寸: self.高寸,
            _圍寸: self.圍寸,
        }
    }
}

pub struct 石卵 {
    _高寸: usize,
    _圍寸: usize,
}

impl 石卵 {
    pub fn 見風<R>(self, _風: 清風, 命運: impl for<'生> FnOnce(石猴<'生, 目運金光, 無名>) -> R) -> R {
        let 猴 = 石猴 {
            身: 猿身::鑄身(靈根印::新鑄()),
            光: 目運金光 { 射沖次數: 0 },
            _名: 無名,
        };
        命運(猴)
    }
}

pub struct 石猴<'生, 光, 名> {
    身: 猿身<'生>,
    光: 光,
    _名: 名,
}

pub struct 離身之蘊<'生, 光, 名> {
    _同體: 靈根印<'生>,
    光: 光,
    _名: 名,
}

impl<'生, 名> 石猴<'生, 目運金光, 名> {
    pub fn 學爬學走拜四方(&mut self) -> 金光之兆 {
        self.光.射沖次數 += 1;
        金光之兆 {
            處所: "東勝神洲海東傲來小國之界，有一座花果山",
            來歷: "山上有一仙石，石產一卵，見風化一石猴，在那裡拜四方，眼運金光，射沖斗府",
        }
    }

    pub fn 服餌水食(self, _草木: 山花樹果, _泉: 澗泉) -> 石猴<'生, 金光潛息, 名> {
        石猴 {
            身: self.身,
            光: 金光潛息,
            _名: self._名,
        }
    }
}

impl<'生, 光, 名> 石猴<'生, 光, 名> {
    pub fn 縱身離岸(self) -> (猿身<'生>, 離身之蘊<'生, 光, 名>) {
        (
            self.身,
            離身之蘊 {
                _同體: 靈根印::新鑄(),
                光: self.光,
                _名: self._名,
            },
        )
    }

    pub fn 收身歸位(身: 猿身<'生>, 蘊: 離身之蘊<'生, 光, 名>) -> Self {
        Self {
            身,
            光: 蘊.光,
            _名: 蘊._名,
        }
    }

    pub fn 借觀猿身(&self) -> &猿身<'生> {
        &self.身
    }
}

pub struct 群猴印;

impl 群猴印 {
    pub fn 召群<'群, R>(f: impl FnOnce(靈根印<'群>) -> R) -> R {
        f(靈根印::新鑄())
    }
}
