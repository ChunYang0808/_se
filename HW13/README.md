# 第 13 週作業：用 AI 和 minilib 學習 Lean 數學證明

| 項目 | 內容 |
| --- | --- |
| 課程 | 現代軟體工程 |
| 學生 | 胡鈞揚 |
| 學號 | 111410565 |

這份作業整理三個邏輯證明：`P → P`、`P ∧ Q → Q ∧ P`，以及推論的傳遞。重點是說明每一步使用什麼假設、還剩什麼目標，以及為什麼最後得到的是命題的證明。

## 1. 先確認現行專案

查核日期：2026-12-04（Asia/Taipei）。本次從 [ccc-lean/lean-minilib](https://github.com/ccc-lean/lean-minilib/) 的 `main` 下載原始碼，固定在 commit **`39d265da42973d435c6cb89d2f57a7241102cbc5`**，避免日後上游更新造成範例不同。

| 查核項目 | 實際內容 |
| --- | --- |
| [上游 lean-toolchain](https://github.com/ccc-lean/lean-minilib/blob/39d265da42973d435c6cb89d2f57a7241102cbc5/lean-toolchain) | `leanprover/lean4:v4.36.0` |
| [上游 lakefile.toml](https://github.com/ccc-lean/lean-minilib/blob/39d265da42973d435c6cb89d2f57a7241102cbc5/lakefile.toml) | 套件名 `minilib`，版本 `1.165.0`；預設目標為 `minilib` 和 `Examples` |
| [上游 lake-manifest.json](https://github.com/ccc-lean/lean-minilib/blob/39d265da42973d435c6cb89d2f57a7241102cbc5/lake-manifest.json) | `packages: []`，沒有外部套件相依 |
| [上游 Minilib/Logic.lean](https://github.com/ccc-lean/lean-minilib/blob/39d265da42973d435c6cb89d2f57a7241102cbc5/Minilib/Logic.lean) | 本次三題的定理來源；命名空間為 `Minilib` |
| [上游 Examples/Logic.lean](https://github.com/ccc-lean/lean-minilib/blob/39d265da42973d435c6cb89d2f57a7241102cbc5/Examples/Logic.lean) | 匯入 `Minilib`，示範排中律、德摩根律、逆否命題等；這三題是選自函式庫的具名定理，並非逐字取自該範例檔 |
| 上游執行方式 | `lake build` 建置預設目標；`lake env lean scripts/AxiomAudit.lean` 執行上游公理稽核 |
| 本作業設定 | 使用同一 Lean 版本，以固定 commit 相依 minilib；只 `import Minilib.Logic`，沒有匯入或安裝 Mathlib |

老師提供的 [舊 Logic 書頁](https://ccc-lean.github.io/lean-minilib-books/book/html/Logic.html) 在本次 HTTP 存取回傳 **404**，未作為語法依據。[《用 Lean 學 AI 數學證明》](https://cccbook.github.io/cccbook2026/電腦/數學/用Lean學AI數學證明/) 和 [《用 Lean 學數學》](https://cccbook.github.io/cccbook2026/電腦/數學/用Lean學數學/) 首頁均可讀取；後者以 Mathlib 為主，概念可參考，程式仍以本次 minilib 原始碼和實際檢查為準。安裝資訊參考 [Lean 官方安裝頁](https://lean-lang.org/install/) 及其手動安裝說明。

## 2. 檔案與驗證方式

```text
README.md                 本文：命題、逐行說明、紙筆推理與學習整理
Week13.lean               三個改寫證明、上游名稱檢查與六個公理依賴檢查
lean-toolchain            固定 Lean 4.36.0
lakefile.toml             minilib 固定 commit；預設建置 Week13
lake-manifest.json        Lake 產生的相依鎖定檔
Verify.ps1                依序執行版本、建置與指定檔案驗證，記錄結束碼
verification/verify.log   真實執行輸出
verification/toolchain-source.txt  官方工具鏈來源與 SHA-256 比對
LICENSE.minilib           上游程式片段的 MIT 授權
.gitignore                排除下載工具、建置快取及查閱用上游副本
```

本作業提交原始碼、設定與驗證紀錄；工具鏈、下載暫存檔與建置快取不納入提交內容。Lake 會依固定 commit 取得 minilib 相依。

已安裝 Lean、Lake 與 Git 時，在**這份作業根目錄**執行：

```powershell
lean --version
lake --version
lake build
lake env lean Week13.lean
```

首次建置需連網下載 minilib 和指定 Lean 工具鏈。Windows 也可在作業根目錄開啟 PowerShell，使用附帶的腳本執行相同檢查並記錄輸出：

```powershell
.\Verify.ps1
```

執行前須依官方指引安裝 Lean，並確認 `lean`、`lake`、`git` 可在終端使用。`Verify.ps1` 是 Windows 用腳本；其他平台可使用前面的標準命令。

`lakefile.toml` 的 `defaultTargets = ["Week13"]` 與 `[[lean_lib]] name = "Week13"` 讓 `lake build` **確實包含新增的 `Week13.lean`**。另外執行 `lake env lean Week13.lean`，直接重查指定檔案，避免只建置相依函式庫卻漏掉作業。`lake env` 讓 Lean 找到 Lake 管理的 minilib 模組。

**本次實際驗證結果：通過。**驗證日期為 2026-12-04，環境為 Windows、PowerShell `7.6.9`，執行腳本為 `.\Verify.ps1`；完整時間與輸出見 [verification/verify.log](verification/verify.log)。

| 實際命令 | 實際結果 | 結束碼 |
| --- | --- | --- |
| `lean --version` | Lean `4.36.0`，`x86_64-w64-windows-gnu`，commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`，Release | 0 |
| `lake --version` | Lake `5.0.0-src+611c117`（Lean `4.36.0`） | 0 |
| `lake build` | 明確顯示 `Built Minilib.Logic`、`Built Week13`，最後為 `Build completed successfully (7 jobs).` | 0 |
| `lake env lean Week13.lean` | 指定作業檔成功檢查；三個上游定理名稱可解析，六個公理依賴檢查皆為空 | 0 |

Lake 產生的 `lake-manifest.json` 與實際下載的相依工作目錄，也都核對為上述 minilib commit。這次成功結果適用於本次檔案；修改證明或設定後應重新執行檢查。

## 3. 閱讀 Lean 的基本觀念

`P Q R : Prop` 表示三個任意命題。`hP : P` 表示「`hP` 是命題 `P` 的證明」，不是把 `P` 當作程式中的布林變數。`P → Q` 的證明可看成一個函數：給它 `P` 的證明，它就能產生 `Q` 的證明。

| 語法 | 本次如何理解 |
| --- | --- |
| `theorem 名稱 ... : 命題 := by` | 宣告要建構此命題的證明，進入 tactic 模式 |
| `intro h` | 證明蘊含時，暫時接受前件的證明，命名為 `h`，目標改成後件 |
| `exact t` | 提供型別剛好符合當前目標的證明 `t`，解決該目標 |
| `constructor` | 本次用來把 `Q ∧ P` 拆成「證明 `Q`」與「證明 `P`」兩個目標 |
| `h.left`、`h.right` | 從合取的證明取出左、右命題的證明 |
| `have hQ : Q := t` | 先以 `t` 證明中間結論 `Q`，保存為 `hQ` |
| `·` | 聚焦一個子目標；兩個分支都必須完成 |

下列每題程式片段都在 [Week13.lean](Week13.lean) 的 `namespace Week13` 內，檔案開頭是 `import Minilib.Logic` 與 `set_option autoImplicit false`。後者避免沒有明確宣告的變數被自動當作參數。

## 4. 第一題：如果 P 成立，那麼 P 成立

### 來源與改寫

來源：[Minilib/Logic.lean 第 39 行，`Minilib.imp_refl`](https://github.com/ccc-lean/lean-minilib/blob/39d265da42973d435c6cb89d2f57a7241102cbc5/Minilib/Logic.lean#L39)。上游原始程式為：

```lean
theorem imp_refl (p : Prop) : p → p := id
```

`id` 把收到的東西原樣傳回。本作業改名為 `Week13.imp_self`，用 `intro`、`exact` 展開同一推理；以下不是上游原文。

### 白話、條件與目標

白話：假如已經有 `P` 的證明，就能提供 `P` 的證明。起初只知道 `P` 是任意命題，目標是 `P → P`；**沒有宣稱不需條件就能證明 `P`**。

```lean
theorem imp_self (P : Prop) : P → P := by
  intro hP
  exact hP
```

### 逐行讀法與紙筆推理

| 行 | 假設與目標如何變化 | 紙筆對應 |
| --- | --- | --- |
| `theorem ... := by` | 參數是 `P : Prop`，待證 `P → P` | 要證明一個條件句 |
| `intro hP` | 加入 `hP : P`；待證由 `P → P` 改成 `P` | 假設 `P` 成立 |
| `exact hP` | 已有的 `hP` 型別就是 `P`，解決最後目標 | 由假設，直接得到 `P` |

紙筆完整說法：任取命題 `P`。假設 `P` 成立，則由同一假設可得 `P`；因此 `P → P`。

### 為什麼完成

這不是循環論證：原目標是條件句，所以允許在子證明裡暫時假設前件。最後得到的證明項可理解為 `fun hP => hP`，它接收 `P` 的證明並回傳 `P` 的證明，型別為 `P → P`。所有待證目標都已解決，Lean 核心檢查 tactic 產生的證明項與命題型別相符。結論在採用的定義、假設與公理下成立；此定理的實際公理依賴見第 7 節。

## 5. 第二題：P、Q 都成立，就能交換排列

### 來源與改寫

來源：[Minilib/Logic.lean 第 46–47 行，`Minilib.and_comm`](https://github.com/ccc-lean/lean-minilib/blob/39d265da42973d435c6cb89d2f57a7241102cbc5/Minilib/Logic.lean#L46)。上游原始程式為：

```lean
theorem and_comm {p q : Prop} : p ∧ q ↔ q ∧ p :=
  ⟨fun h => ⟨h.right, h.left⟩, fun h => ⟨h.right, h.left⟩⟩
```

上游的 `↔` 要同時證明兩個方向。外層的兩個函數分別處理正向和反向。本作業只選其**正向** `P ∧ Q → Q ∧ P`，改名為 `Week13.and_swap`，用 tactic 展開，沒有把單向證明誤稱為完整的雙向等價。

### 白話、條件與目標

白話：已知「`P` 而且 `Q`」，所以也能得到「`Q` 而且 `P`」。起初 `P`、`Q` 是任意命題，待證 `P ∧ Q → Q ∧ P`；接受前件後，條件為 `hPQ : P ∧ Q`，目標為 `Q ∧ P`。

```lean
theorem and_swap (P Q : Prop) : P ∧ Q → Q ∧ P := by
  intro hPQ
  constructor
  · exact hPQ.right
  · exact hPQ.left
```

### 逐行讀法與紙筆推理

| 行 | 假設與目標如何變化 | 紙筆對應 |
| --- | --- | --- |
| `theorem ... := by` | 待證 `P ∧ Q → Q ∧ P` | 要證明交換後仍成立 |
| `intro hPQ` | 加入 `hPQ : P ∧ Q`，待證 `Q ∧ P` | 假設 `P`、`Q` 都成立 |
| `constructor` | 分成目標一 `Q`、目標二 `P`，兩者皆保留 `hPQ` | 要證明「而且」，必須分別證明兩側 |
| `· exact hPQ.right` | 原合取的右側是 `Q`，解決目標一；仍剩目標二 | 從 `P ∧ Q` 取出 `Q` |
| `· exact hPQ.left` | 原合取的左側是 `P`，解決目標二；已無目標 | 從 `P ∧ Q` 取出 `P` |

紙筆完整說法：假設 `P ∧ Q`。由合取消去可得 `Q`，也可得 `P`；再由合取引入得到 `Q ∧ P`。因此 `P ∧ Q → Q ∧ P`。

### 為什麼完成

目標的左右順序是 `Q`、`P`，所以分別交出 `hPQ.right`、`hPQ.left`。兩個子目標都完成後，Lean 可把它們組成合取的證明。證明項可理解為 `fun hPQ => And.intro hPQ.right hPQ.left`，型別為 `P ∧ Q → Q ∧ P`。所有待證目標已解決，核心檢查 tactic 產生的證明項型別符合這個命題；結論是在採用的定義、假設與公理下成立。沒有僅憑「交換看起來合理」就省略兩側的證明。

## 6. 第三題：推論可以接起來

### 來源與改寫

來源：[Minilib/Logic.lean 第 41–42 行，`Minilib.imp_trans`](https://github.com/ccc-lean/lean-minilib/blob/39d265da42973d435c6cb89d2f57a7241102cbc5/Minilib/Logic.lean#L41)。上游原始程式為：

```lean
theorem imp_trans {p q r : Prop} (h1 : p → q) (h2 : q → r) : p → r :=
  fun hp => h2 (h1 hp)
```

本作業改名為 `Week13.imp_chain`，把命題參數寫成顯式參數，將 `h1`、`h2` 改成較易讀的 `hPQ`、`hQR`，並用 `have` 顯示中間結論；沒有增加數學假設。

### 白話、條件與目標

白話：如果 `P` 能推出 `Q`，而 `Q` 能推出 `R`，那麼 `P` 能推出 `R`。

已知 `P Q R : Prop`、`hPQ : P → Q`、`hQR : Q → R`，待證 `P → R`。這兩條推論本身不表示已經有 `P`、`Q` 或 `R` 的證明。

```lean
theorem imp_chain (P Q R : Prop) (hPQ : P → Q) (hQR : Q → R) : P → R := by
  intro hP
  have hQ : Q := hPQ hP
  exact hQR hQ
```

### 逐行讀法與紙筆推理

| 行 | 假設與目標如何變化 | 紙筆對應 |
| --- | --- | --- |
| `theorem ... := by` | 已有兩條推論，待證 `P → R` | 準備將推論串接 |
| `intro hP` | 加入 `hP : P`，待證改成 `R` | 假設 `P` 成立 |
| `have hQ : Q := hPQ hP` | 把 `hP` 交給 `hPQ`，得到並保存 `hQ : Q`；主要目標仍為 `R` | 由 `P → Q` 和 `P` 得到 `Q` |
| `exact hQR hQ` | 把 `hQ` 交給 `hQR`，得到型別為 `R` 的證明，解決最後目標 | 由 `Q → R` 和 `Q` 得到 `R` |

紙筆完整說法：已知 `P → Q` 與 `Q → R`。假設 `P` 成立，先用第一條推論得到 `Q`，再用第二條得到 `R`；因此 `P → R`。

### 為什麼完成

`have` 只是用已有證明推得中間結果，並未憑空新增假設。最後的證明項可理解為 `fun hP => hQR (hPQ hP)`，型別是 `P → R`。每一次函數應用的輸入與輸出型別都接得上：`P`、`Q`、`R`。所有待證目標已解決，核心檢查 tactic 產生的證明項型別符合命題。結論是在採用的定義、兩個推論假設與公理下成立，不代表不需條件就能斷言 `R`。

## 7. 「證明完畢」與公理依賴

Lean 把命題表示為型別，把證明表示為具有該型別的項。Tactic 是協助建構證明項的工具；本作業不以「AI 說正確」或「編輯器沒有紅線」作為理由。三題完成的意思是：所有待證目標都已解決，而且 tactic 產生的證明項交由 **Lean 核心**檢查，確認型別符合宣告的命題。這個機制可對照 [Lean 官方 Tactic Proofs 說明](https://lean-lang.org/doc/reference/latest/Tactic-Proofs/)。

結論仍須理解為「在所採用的定義、假設與公理下成立」。核心會接受已宣告的公理，因此單是編譯成功不能排除證明依賴了不適當的公理。本作業沒有使用 `sorry`、`admit` 或新增公理；也要實際檢查定理的依賴，而不是只搜尋文字。

在 `Week13.lean` 末尾執行：

```lean
#print axioms Minilib.imp_refl
#print axioms Minilib.and_comm
#print axioms Minilib.imp_trans
#print axioms Week13.imp_self
#print axioms Week13.and_swap
#print axioms Week13.imp_chain
```

`#print axioms` 會追蹤具名宣告直接和間接使用的公理；例如藉其他定理間接使用也會列出，詳見 [官方公理依賴說明](https://lean-lang.org/doc/reference/latest/Axioms/)。實際輸出與結束碼保存在 [verification/verify.log](verification/verify.log)。

本次直接執行 `lake env lean Week13.lean` 得到以下六行，皆無公理依賴：

```text
'Minilib.imp_refl' does not depend on any axioms
'Minilib.and_comm' does not depend on any axioms
'Minilib.imp_trans' does not depend on any axioms
'Week13.imp_self' does not depend on any axioms
'Week13.and_swap' does not depend on any axioms
'Week13.imp_chain' does not depend on any axioms
```

因此，本次六個定理均未列出 `Minilib.em`、`sorryAx` 或其他額外公理的依賴；不是用未完成證明或新增公理代替推理。

需要區分：上游 `Minilib.Logic` 第 21 行確實宣告了排中律 `Minilib.em`；本作業未改動或新增這條公理。**模組中存在一個公理，與某個定理實際依賴那個公理，是不同的事。**本次三題只需函數與合取的引入、消去規則；是否出現公理依賴，應以六個具名定理的實際輸出為準。空的公理清單也不表示「沒有基礎邏輯或核心規則」，而是沒有列出的額外公理常數依賴。

本次驗證範圍為 `Minilib.Logic` 及本作業 `Week13.lean`；沒有聲稱已對 minilib 全部模組重新執行完整建置或全庫公理稽核。

## 8. 學習整理與 AI 協作

本次使用 AI 協助核對現行 minilib 原始碼、展開證明步驟、整理說明，並透過本機終端執行驗證。程式與結論以固定版本的原始碼、Lean 核心檢查及公理依賴輸出為依據。

三題的共同重點是把「已知什麼」與「還要證明什麼」分開，逐步使用已有的證明完成目標：

- 證明蘊含時，可以先接受前件的證明，再推到後件；得到的是條件句，不能省略條件宣稱後件本來就成立。
- 證明合取時，兩邊都要交出證明。`constructor` 只是把工作拆開，並沒有自動證明任何一邊。
- 推論傳遞是證明函數的合成。AI 可以建議寫法與解釋，但可信的檢查需要命題型別、完整證明項與公理依賴一起看。

### 自我檢核：三個應能回答的問題

1. 在 `P → P` 裡，為什麼可以先寫 `intro hP`？這和直接宣稱 `P` 為真有什麼不同？
2. 在 `P ∧ Q → Q ∧ P` 裡，`constructor` 之後有哪兩個目標？為什麼先用 `hPQ.right`，再用 `hPQ.left`？
3. 在推論傳遞裡，`hPQ hP` 的型別為什麼是 `Q`？所有目標解決後，核心還檢查什麼，而 `#print axioms` 又能補充確認什麼？

## 9. 引用與授權

三個原始證明片段出自 ccc-lean 的 minilib，採 MIT License，已保留於 [LICENSE.minilib](LICENSE.minilib)。本作業的逐行解說與 tactic 改寫已在各題明確區分。參考來源固定連結在第 1 節及各題來源中，可回到相同 commit 核對。
