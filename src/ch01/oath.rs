use std::marker::PhantomData;

use crate::ch01::stone::{靈根印, 猿身};
use crate::ch01::waterfall::{口述見聞, 源頭之證};

pub struct 猴眾成員 {
    pub 類屬: &'static str,
    pub 齒歲: u16,
    pub 壽盡之歲: Option<u16>,
    pub 膽氣: &'static str,
    pub 精力: usize,
    pub 職司: &'static str,
}

pub struct 被擄子姪<'群> {
    _群: PhantomData<fn(&'群 ()) -> &'群 ()>,
    pub 成員: 猴眾成員,
}

pub struct 花果山群猴<'群> {
    pub 群印: 靈根印<'群>,
    pub 成員: Vec<猴眾成員>,
    pub 已故名單: Vec<(&'static str, u16)>,
}

impl<'群> 花果山群猴<'群> {
    pub fn 聚群(群印: 靈根印<'群>) -> Self {
        Self {
            群印,
            成員: vec![
                猴眾成員 { 類屬: "老猿猴", 齒歲: 68, 壽盡之歲: Some(90), 膽氣: "膽大", 精力: 4, 職司: "未分派" },
                猴眾成員 { 類屬: "赤尻馬猴", 齒歲: 54, 壽盡之歲: Some(88), 膽氣: "膽大", 精力: 5, 職司: "未分派" },
                猴眾成員 { 類屬: "赤尻馬猴", 齒歲: 52, 壽盡之歲: Some(86), 膽氣: "膽大", 精力: 4, 職司: "未分派" },
                猴眾成員 { 類屬: "通背猿猴", 齒歲: 49, 壽盡之歲: Some(86), 膽氣: "膽大", 精力: 5, 職司: "未分派" },
                猴眾成員 { 類屬: "通背猿猴", 齒歲: 47, 壽盡之歲: Some(84), 膽氣: "膽大", 精力: 4, 職司: "未分派" },
                猴眾成員 { 類屬: "山中獼猴", 齒歲: 23, 壽盡之歲: Some(70), 膽氣: "膽小", 精力: 3, 職司: "未分派" },
                猴眾成員 { 類屬: "跳澗小猴", 齒歲: 9, 壽盡之歲: Some(62), 膽氣: "膽小", 精力: 3, 職司: "未分派" },
            ],
            已故名單: Vec::new(),
        }
    }

    pub fn 名號一覽(&self) -> Vec<&'static str> {
        self.成員.iter().map(|m| m.類屬).collect()
    }

    pub fn 膽氣一覽(&self) -> Vec<&'static str> {
        self.成員.iter().map(|m| m.膽氣).collect()
    }

    pub fn 取精力表(&self) -> Vec<usize> {
        self.成員.iter().map(|m| m.精力).collect()
    }

    pub fn 寫回精力(&mut self, 新精力: &[usize]) {
        for (m, &e) in self.成員.iter_mut().zip(新精力.iter()) {
            m.精力 = e;
        }
    }

    pub fn 經年(&mut self, 年數: u16) -> Vec<(&'static str, u16)> {
        let mut 留存 = Vec::new();
        let mut 新故 = Vec::new();
        for mut m in self.成員.drain(..) {
            m.齒歲 = m.齒歲.saturating_add(年數);
            if let Some(限) = m.壽盡之歲
                && m.齒歲 >= 限
            {
                新故.push((m.類屬, m.齒歲));
                self.已故名單.push((m.類屬, m.齒歲));
            } else {
                留存.push(m);
            }
        }
        self.成員 = 留存;
        新故
    }

    pub fn 按陰司銷名免死(&mut self, 已勾銷之名: &[&'static str]) {
        for m in &mut self.成員 {
            if 已勾銷之名.contains(&m.類屬) {
                m.壽盡之歲 = None;
            }
        }
    }

    pub fn 通背猿猴在列(&self) -> Option<&猴眾成員> {
        self.成員.iter().find(|m| m.類屬 == "通背猿猴")
    }

    pub fn 四老猴在列(&self) -> Vec<&猴眾成員> {
        self.成員
            .iter()
            .filter(|m| matches!(m.類屬, "赤尻馬猴" | "通背猿猴"))
            .collect()
    }

    pub fn 封為四健將(&mut self) {
        let mut 馬流 = ["馬元帥", "流元帥"].into_iter();
        let mut 崩芭 = ["崩將軍", "芭將軍"].into_iter();
        for m in &mut self.成員 {
            if m.類屬 == "赤尻馬猴"
                && let Some(名) = 馬流.next()
            {
                m.職司 = 名;
            } else if m.類屬 == "通背猿猴"
                && let Some(名) = 崩芭.next()
            {
                m.職司 = 名;
            }
        }
    }

    pub fn 被魔王攝去子姪(&mut self) -> Vec<被擄子姪<'群>> {
        let mut 被攝 = Vec::new();
        let mut 留守 = Vec::new();
        for m in self.成員.drain(..) {
            if m.齒歲 < 30 {
                被攝.push(被擄子姪 {
                    _群: PhantomData,
                    成員: m,
                });
            } else {
                留守.push(m);
            }
        }
        self.成員 = 留守;
        被攝
    }

    pub fn 救回子姪(&mut self, 歸來: Vec<被擄子姪<'群>>) {
        for z in 歸來 {
            self.成員.push(z.成員);
        }
        self.成員.sort_by_key(|a| std::cmp::Reverse(a.齒歲));
    }

    pub fn 連呼立約<'約>(&self) -> 待應之約<'約, '群> {
        待應之約 {
            _約: PhantomData,
            _群: PhantomData,
            呼聲次數: 3,
        }
    }
}

pub struct 待應之約<'約, '群> {
    _約: PhantomData<fn(&'約 ()) -> &'約 ()>,
    _群: PhantomData<fn(&'群 ()) -> &'群 ()>,
    pub 呼聲次數: u8,
}

impl<'約, '群> 待應之約<'約, '群> {
    pub fn 應聲承約<'身>(self, _身: &猿身<'身>) -> 已許之約<'約, '群, '身> {
        assert_eq!(self.呼聲次數, 3, "須連呼三聲以定公約");
        已許之約 {
            _約: self._約,
            _群: self._群,
            _身: PhantomData,
            已履約: false,
        }
    }
}

#[must_use = "眾猴立約既成，不可失信棄約"]
pub struct 已許之約<'約, '群, '身> {
    _約: PhantomData<fn(&'約 ()) -> &'約 ()>,
    _群: PhantomData<fn(&'群 ()) -> &'群 ()>,
    _身: PhantomData<fn(&'身 ()) -> &'身 ()>,
    已履約: bool,
}

impl<'約, '群, '身> Drop for 已許之約<'約, '群, '身> {
    fn drop(&mut self) {
        if !self.已履約 {
            panic!("人而無信，不知其可！");
        }
    }
}

impl<'約, '群, '身> 已許之約<'約, '群, '身> {
    pub fn 眾猴推託(&self, _口信: &口述見聞) -> &'static str {
        "你還先走，帶我們進去！進去！"
    }

    pub fn 履約拜王<'洞>(
        mut self,
        _身: &猿身<'身>,
        _證: &源頭之證<'洞, '身>,
        群: &mut 花果山群猴<'群>,
    ) -> 眾猴拱伏<'身> {
        // 序齒排班：年長者居前
        群.成員.sort_by_key(|a| std::cmp::Reverse(a.齒歲));
        self.已履約 = true;

        眾猴拱伏 {
            _身: PhantomData,
            禮拜班次: 群.成員.iter().map(|m| (m.類屬, m.齒歲)).collect(),
        }
    }
}

pub struct 眾猴拱伏<'身> {
    _身: PhantomData<fn(&'身 ()) -> &'身 ()>,
    pub 禮拜班次: Vec<(&'static str, u16)>,
}
