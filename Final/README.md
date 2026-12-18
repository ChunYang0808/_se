<div align="center">

# 🚀 現代軟體工程｜期末專案成果彙整

**115 學年上學期・國立金門大學資訊工程系**

[![Course](https://img.shields.io/badge/Course-現代軟體工程-2563EB?style=for-the-badge)](https://github.com/ChunYang0808/_se)
[![Student](https://img.shields.io/badge/Student-胡鈞揚_111410565-0F766E?style=for-the-badge)](https://github.com/ChunYang0808/_se)
[![npm](https://img.shields.io/badge/npm-create--fastdrop--cloudflare-CB3837?style=for-the-badge&logo=npm&logoColor=white)](https://www.npmjs.com/package/create-fastdrop-cloudflare)
[![Live Demo](https://img.shields.io/badge/Live-drop.mamamiya.win-F38020?style=for-the-badge&logo=cloudflare&logoColor=white)](https://drop.mamamiya.win/)

> 從 **開源套件發布**、**跨裝置邊緣運算實作**，到 **從零建構 AI Agent** 與 **Lean 4 形式化數學證明**，完整記錄第 10 至 13 週的實作成果與工程驗證。

</div>

---

## 📋 基本資訊

| 欄位 | 內容 |
| :--- | :--- |
| **課程名稱** | 現代軟體工程 |
| **學期** | 115 學年上學期 |
| **授課教師** | [陳鍾誠](https://www.nqu.edu.tw/educsie/index.php?act=blog&code=list&ids=4) |
| **學校系所** | [國立金門大學資訊工程系](https://www.nqu.edu.tw/educsie/index.php) |
| **學生姓名** | 胡鈞揚 |
| **學號** | `111410565` |

---

## 📊 期末作業表格

| 第幾週 | 習題內容 | 有上課且準時繳交 | 補交 | 附上請假證明 | 作業連結 |
| :---: | :--- | :---: | :---: | :---: | :---: |
| 10 | 寫一個套件發在公開的套件庫上面 | 是 | | | [10](https://github.com/ChunYang0808/_se/tree/main/HW10) |
| 11 | 期末要繳交的作品 | 是 | | | [11](https://github.com/ChunYang0808/_se/tree/main/Week11) |
| 12 | LLM API 到 Agent 是怎麼建構出來的 | 是 | | | [12](https://github.com/ChunYang0808/_se/tree/main/HW12) |
| 13 | 用 AI 和 minilib ，學習 lean 數學證明 | 是 | | | [13](https://github.com/ChunYang0808/_se/tree/main/HW13) |
| 14 | 專案報告 | 是 | | | |
| 15 | 專案報告 | 是 | | | |

---

## 🗺️ 第 10–13 週專題脈絡總覽

```mermaid
flowchart LR
    W10["📦 Week 10<br/>FastDrop npm 套件發布<br/>(CLI 專案產生器)"] --> W11["⚡ Week 11<br/>FastDrop 期末專題<br/>(WebRTC + Cloudflare 全端)"]
    W11 --> W12["🤖 Week 12<br/>LLM API → AI Agent<br/>(零框架自主迴圈)"]
    W12 --> W13["📐 Week 13<br/>Lean 4 + minilib<br/>(AI 輔助形式化證明)"]
```

| 週次 | 專題主題 | 核心技術棧 | 關鍵成果 |
| :---: | :--- | :--- | :--- |
| **Week 10** | FastDrop 公開 npm 套件 | Node.js CLI, npm, React, TypeScript, Cloudflare | 發布 [`create-fastdrop-cloudflare@1.0.1`](https://www.npmjs.com/package/create-fastdrop-cloudflare) |
| **Week 11** | FastDrop 跨裝置快傳專題 | WebRTC DataChannel, Vite, Workers, D1, R2 | 正式上線 [drop.mamamiya.win](https://drop.mamamiya.win/) 與完整專題規劃 |
| **Week 12** | 從 LLM API 到 AI Agent | Python, Jupyter, Google Gemini API, Function Calling | 4 階段零框架實作、Sliding Window 記憶與多步工具呼叫 |
| **Week 13** | Lean 4 數學證明與驗證 | Lean 4.36.0, Lake, `ccc-lean/lean-minilib` | 完成 3 題命題邏輯 Tactic 改寫，通過核心檢查與零公理依賴稽核 |

---

## 📦 Week 10｜FastDrop 公開 npm 套件

> **作業連結：** [HW10](https://github.com/ChunYang0808/_se/tree/main/HW10) ｜ **公開套件：** [`create-fastdrop-cloudflare`](https://www.npmjs.com/package/create-fastdrop-cloudflare)（版本 `1.0.1`）

### 專案簡介
延續先前開發的跨裝置檔案傳輸應用 **FastDrop**，將其前端（React + TypeScript）、Cloudflare Worker、D1 資料庫 Migration 與 R2 設定完整封裝成 **Node.js 專案產生器（Scaffolding CLI）**，並正式發布至 **npm 公開套件庫**，讓其他開發者能以一行指令建立自己的 FastDrop 實例。

### 核心亮點
- **一鍵初始化範本**：透過 `npx` 直接產生含 `src/`、`worker/`、`migrations/` 與 `wrangler.jsonc` 的完整專案架構。
- **去識別化與安全設計**：將 D1 `database_id` 改為佔位值，排除原專案的登入憑證與建置產物，確保開源發布安全。
- **完整發布驗證流程**：透過 `npm publish --dry-run` 檢查封裝內容、本機安裝驗證 CLI 產出，完成 `1.0.0` 首發與 `1.0.1` 文件優化更新。

### 快速使用
```powershell
npx create-fastdrop-cloudflare my-fastdrop
cd my-fastdrop
npm install
npm run db:migrate:local
npm run dev
```

---

## ⚡ Week 11｜FastDrop 跨裝置快傳（期末專題作品）

> **作業連結：** [Week11](https://github.com/ChunYang0808/_se/tree/main/Week11) ｜ **線上體驗：** [https://drop.mamamiya.win/](https://drop.mamamiya.win/)

### 專案動機與核心理念
跨作業系統分享檔案時，常受限於帳號登入、安裝額外軟體或雲端上傳等待。**FastDrop** 主打 **「開啟瀏覽器 → 快速配對 → 優先 P2P 直傳」**，全繁體中文介面且免註冊；當接收方不在線或受限於嚴格網路環境時，則提供 **Cloudflare R2 限時暫存** 作為備援。

### 系統架構設計
```mermaid
flowchart TB
    ClientA["💻 傳送端瀏覽器<br/>React + Vite + TypeScript"]
    ClientB["📱 接收端瀏覽器<br/>OPFS / 分段下載"]
    Worker["☁️ Cloudflare Worker<br/>Signaling / API / Cron 清理"]
    D1[("🗄️ Cloudflare D1<br/>房間、訊號、Metadata、0.5 GB 容量池")]
    R2[("🪣 Cloudflare R2<br/>8 MiB Multipart 限時暫存檔")]

    ClientA <-->|"WebRTC DataChannel (16 KiB 分段直傳)"| ClientB
    ClientA <-->|"短輪詢 Signaling / API"| Worker
    ClientB <-->|"短輪詢 Signaling / API"| Worker
    Worker <--> D1
    Worker <--> R2
```

### 現行已完成功能 vs. 期末最終版規劃

| 類別 | 功能項目 | 技術與設計重點 |
| :--- | :--- | :--- |
| **已完成｜即時直傳** | 10 位配對碼、QR Code、WebRTC P2P | 支援文字與最高 1 GB 單檔分段傳輸（16 KiB 緩衝控制），接收端優先寫入瀏覽器 OPFS |
| **已完成｜限時暫存** | R2 雲端暫存與排隊機制 | 單檔上限 250 MB、總預留池 0.5 GB、8 MiB Multipart 上傳、FIFO 排隊、1–6 小時期限與下載後即刪 |
| **已完成｜自動清理** | D1 原子容量控制與 Cron 排程 | 透過 D1 Trigger 控管容量池，每 5 分鐘排程清除過期 R2 物件與未完成分段 |
| **規劃新增｜F1–F2** | 專用短網址與分享卡片 | 以 `go.mamamiya.win/r/` 與 `/s/` 提供短連結、QR Code 與到期倒數卡片 |
| **規劃新增｜F3–F4** | 多檔批次傳送與貼上截圖 | 依序傳送多檔避免記憶體爆量，並支援房間內直接 `Ctrl+V` 貼上圖片傳送 |
| **規劃新增｜F5–F7** | 我的暫存管理、連線健檢與新手引導 | 支援提前銷毀釋放空間、診斷連線失敗原因，以及三步驟初次使用引導 |

---

## 🤖 Week 12｜From LLM API to AI Agent

> **作業連結：** [HW12](https://github.com/ChunYang0808/_se/tree/main/HW12)

### 專案簡介
不依賴 LangChain 等高階框架，使用 **Python、Jupyter Notebook 與 Google Gemini API（Google Gen AI SDK）**，從最基礎的單次 API 呼叫開始，循序漸進親手打造具備記憶管理、工具呼叫與自主多輪推理能力的 **AI Agent**。

### 四階段實作路徑

| 階段 | 主題 | 核心實作內容 | Notebook |
| :---: | :--- | :--- | :---: |
| **01** | **LLM API 基礎** | 串接 Gemini API、理解 Prompt 結構與 Token 計算 | [`01_LLM_API.ipynb`](https://github.com/ChunYang0808/_se/blob/main/HW12/01_LLM_API.ipynb) |
| **02** | **對話記憶管理** | 解決 LLM 無狀態特性，設計 System Prompt 與 5 輪 **Sliding Window** 抑制 Token 成長 | [`02_Memory.ipynb`](https://github.com/ChunYang0808/_se/blob/main/HW12/02_Memory.ipynb) |
| **03** | **Function Calling** | 定義工具 Schema、解析模型呼叫指令並透過 `function_response` 回傳執行結果 | [`03_Tool_Calling.ipynb`](https://github.com/ChunYang0808/_se/blob/main/HW12/03_Tool_Calling.ipynb) |
| **04** | **Agent Loop** | 整合自主控制迴圈（最多 8 輪防呆機制），完成多步驟複合任務 | [`04_Agent_Loop.ipynb`](https://github.com/ChunYang0808/_se/blob/main/HW12/04_Agent_Loop.ipynb) |

### Agent 運作架構與實測表現
```mermaid
flowchart TD
    A["使用者輸入複合任務"] --> B["呼叫 Gemini LLM API"]
    B --> C{"模型是否需要呼叫工具？"}
    C -->|"是（最多 8 輪）"| D["Python 執行對應工具<br/>get_current_time / multiply / add_todo / list_todos"]
    D --> E["以 role='user' + function_response 回傳結果"]
    E --> B
    C -->|"否"| F["整合資訊並輸出最終回答"]
```

- **實測複合任務**：「查詢目前時間，計算 `256 × 128`，將時間及計算結果加入待辦事項，最後查詢所有待辦事項。」
- **驗證成果**：模型於 **4 輪 API 呼叫**內自動完成 **4 次工具執行**（Round 1 並行呼叫時間查詢與乘法 `32768` → Round 2 新增待辦 → Round 3 查詢待辦 → Round 4 彙整回覆），累計僅消耗 **2,671 Tokens**，並解決開發期間遇到的 `role="tool"` `400 INVALID_ARGUMENT` 相容性問題。

---

## 📐 Week 13｜用 AI 和 minilib 學習 Lean 4 數學證明

> **作業連結：** [HW13](https://github.com/ChunYang0808/_se/tree/main/HW13)

### 專案簡介
結合 AI 協作與 [`ccc-lean/lean-minilib`](https://github.com/ccc-lean/lean-minilib/)（鎖定特定 commit `39d265da` 與 **Lean `4.36.0`**），在不引入龐大 Mathlib 的前提下，深入理解 **Curry–Howard 同構（命題即型別、證明即程式）**，將上游定理以 Tactic 模式逐步展開並撰寫完整紙筆推理對照，最後透過 Lean 核心與自動化腳本嚴格驗證。

### 三題形式化證明與 Tactic 實作

| 題號 | 命題 | 本作業定理名稱 | 對應上游定理 | 使用 Tactic |
| :---: | :--- | :--- | :--- | :--- |
| **1** | $P \to P$ | `Week13.imp_self` | `Minilib.imp_refl` | `intro`, `exact` |
| **2** | $P \land Q \to Q \land P$ | `Week13.and_swap` | `Minilib.and_comm`（正向） | `intro`, `constructor`, `.right`, `.left`, `exact` |
| **3** | $(P \to Q) \to (Q \to R) \to (P \to R)$ | `Week13.imp_chain` | `Minilib.imp_trans` | `intro`, `have`, `exact` |

```lean
-- 以第三題（推論傳遞）為例：明確展現中間結論 hQ 的推導過程
theorem imp_chain (P Q R : Prop) (hPQ : P → Q) (hQR : Q → R) : P → R := by
  intro hP
  have hQ : Q := hPQ hP
  exact hQR hQ
```

### 嚴格驗證與零公理依賴稽核
本作業不以「AI 說正確」作為依據，而是透過 `Verify.ps1` 在本機實際執行 `lake build` 與 `lake env lean Week13.lean`，並針對 6 個定理（上游 3 題 + 改寫 3 題）執行 `#print axioms` 公理依賴檢查：
- ✅ **`lake build`**：建置成功（`Built Minilib.Logic`、`Built Week13`，退出碼 `0`）。
- ✅ **公理稽核結果**：全部 6 個定理皆回報 `does not depend on any axioms`，確認完全未使用 `sorry`、`admit` 或額外公理（如 `Minilib.em`）。

---

## 💡 學期總結與工程收穫

透過第 10 至 13 週的密集實作，完整體驗了現代軟體工程跨越多個領域的核心能力：
1. **從專案到產品的交付思維（Week 10–11）**：將本機可運行的工具，進一步做到 npm 套件化、自訂網域部署、邊緣資料庫容量防呆與自動清理排程，真正面對真實使用者的操作情境。
2. **拆解黑盒的底層理解（Week 12）**：擺脫框架黑盒，親手用迴圈、歷史視窗與函式呼叫介面建構出可運作的 AI Agent，並從錯誤訊息與 Token 成本分析中建立實務除錯能力。
3. **以機器驗證確保正確性（Week 13）**：在 AI 輔助開發的時代，透過 Lean 4 型別核心檢查與 `#print axioms` 公理稽核，體會「AI 協助探索、形式化工具保證正確」的嚴謹驗證流程。
