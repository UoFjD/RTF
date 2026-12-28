use std::io::{self, Write};

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub enum 觀層 {
    正文,
    眉批,
    機微,
    原生,
}

pub struct 觀象台 {
    層: 觀層,
    起回: u32,
    止回: u32,
    當前可顯: bool,
    out: io::BufWriter<io::StdoutLock<'static>>,
    err: io::BufWriter<io::StderrLock<'static>>,
}

impl 觀象台 {
    pub fn 開台(層: 觀層, 起回: u32, 止回: u32) -> Self {
        let out = io::BufWriter::new(io::stdout().lock());
        let err = io::BufWriter::new(io::stderr().lock());
        Self {
            層,
            起回,
            止回,
            當前可顯: false,
            out,
            err,
        }
    }

    pub fn 入回(&mut self, 回: u32) {
        self.當前可顯 = (self.起回..=self.止回).contains(&回);
    }

    pub fn 可顯微(&self) -> bool {
        self.當前可顯 && self.層 >= 觀層::機微
    }

    pub fn 可顯原(&self) -> bool {
        self.當前可顯 && self.層 >= 觀層::原生
    }

    pub fn 題目(&mut self, line: &str) {
        if self.當前可顯 {
            let _ = writeln!(self.out, "{line}\n");
        }
    }

    pub fn 正文(&mut self, para: &str) {
        if self.當前可顯 {
            let _ = writeln!(self.out, "{para}\n");
        }
    }

    pub fn 詩(&mut self, lines: &[&str]) {
        if self.當前可顯 {
            for l in lines {
                let _ = writeln!(self.out, "    {l}");
            }
            let _ = writeln!(self.out);
        }
    }

    pub fn 批(&mut self, msg: &str) {
        if self.當前可顯 && self.層 >= 觀層::眉批 {
            let _ = self.out.flush();
            let _ = writeln!(self.err, "  [-v] {msg}");
            let _ = self.err.flush();
        }
    }

    pub fn 微(&mut self, msg: &str) {
        if self.當前可顯 && self.層 >= 觀層::機微 {
            let _ = self.out.flush();
            let _ = writeln!(self.err, "  [-vv] {msg}");
            let _ = self.err.flush();
        }
    }

    pub fn 原(&mut self, msg: &str) {
        if self.當前可顯 && self.層 >= 觀層::原生 {
            let _ = self.out.flush();
            let _ = writeln!(self.err, "  [--raw] {msg}");
            let _ = self.err.flush();
        }
    }
}

impl Drop for 觀象台 {
    fn drop(&mut self) {
        let _ = self.out.flush();
        let _ = self.err.flush();
    }
}
