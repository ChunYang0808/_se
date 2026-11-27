
# 🤖 HW12 — From LLM API to AI Agent

現代軟體工程｜第 12 週作業

## 專案介紹

本次作業透過與 AI 對話、程式實作、問題分析及學習筆記，
逐步理解大型語言模型（LLM）如何從基本的 API 呼叫，
發展成能夠自主選擇工具並完成多步驟任務的 AI Agent。

本專案使用 Python、Jupyter Notebook 與 Gemini API，
不依賴 LangChain 等 Agent 框架，自行實作核心運作流程。

## 學習路徑

| 階段 | 學習內容 | 實作檔案 |
| --- | --- | --- |
| 01 | LLM API、Prompt 與 Token | [LLM API]([01_LLM_API.ipynb](https://github.com/ChunYang0808/_se/blob/main/HW12/01_LLM_API.ipynb.ipynb)) |
| 02 | Conversation Memory、Sliding Window、System Prompt | [Memory]([02_Memory.ipynb](https://github.com/ChunYang0808/_se/blob/main/HW12/02_Memory.ipynb.ipynb)) |
| 03 | Function Calling 與工具結果回傳 | [Tool Calling]([03_Tool_Calling.ipynb](https://github.com/ChunYang0808/_se/blob/main/HW12/03_Tool_Calling.ipynb.ipynb)) |
| 04 | Agent Loop、多步驟任務及互動操作 | [Agent Loop]([04_Agent_Loop.ipynb](https://github.com/ChunYang0808/_se/blob/main/HW12/04_Agent_Loop.ipynb.ipynb)) |

## 系統架構

```mermaid
flowchart TD
    A[使用者輸入任務] --> B[LLM API]
    B --> C{是否需要工具}
    C -->|是| D[Python 執行工具]
    D --> E[回傳工具結果]
    E --> B
    C -->|否| F[輸出最終回答]
```

Agent 透過迴圈反覆呼叫 LLM，
由模型決定需要使用的工具及參數，
再由 Python 實際執行函式並回傳結果。

系統設定最多八輪 API 呼叫，
以避免無限迴圈。

## 支援工具

| 工具 | 功能 |
| --- | --- |
| get_current_time | 取得本機日期與時間 |
| multiply | 執行整數乘法 |
| add_todo | 新增待辦事項 |
| list_todos | 查詢所有待辦事項 |

## 實際測試結果

測試任務：

> 查詢目前時間，計算 256 × 128，
> 將時間及計算結果加入待辦事項，
> 最後查詢所有待辦事項。

| 輪次 | 執行內容 |
| --- | --- |
| Round 1 | 同時選擇時間查詢與乘法工具 |
| Round 2 | 根據工具結果新增待辦事項 |
| Round 3 | 查詢待辦事項 |
| Round 4 | 生成最終回答 |

- 測試日期：2026-11-27
- 計算結果：32768
- API 呼叫次數：4 次
- 工具執行次數：4 次
- 累計 Token：2671
- Python 資料驗證：成功

## 開發環境

- Python
- Jupyter Notebook
- Google Gemini API
- Google Gen AI SDK
- python-dotenv
- VS Code

## 安裝與執行

建立 Python 虛擬環境：

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

安裝所需套件：

```powershell
python -m pip install -r requirements.txt
```

複製環境變數範例：

```powershell
Copy-Item .env.example .env
```

於 `.env` 填入自己的 Gemini API Key。

API Key 可於 [Google AI Studio](https://aistudio.google.com/apikey) 取得。

啟動 Jupyter Notebook：

```powershell
python -m jupyter notebook
```

依照 01 至 04 的順序開啟 Notebook，
即可逐步學習並執行程式。

## 開發過程與問題解決

### 1. Python 虛擬環境

重新開啟終端機後，因未啟用虛擬環境，
導致 Python 無法找到 dotenv 套件。

透過重新啟用虛擬環境解決，
並理解 Python 套件隔離的概念。

### 2. LLM 的無狀態特性

獨立的 API 呼叫不會自動記住先前的對話，
因此使用 Python List 儲存歷史訊息，
並在每次呼叫時提供相關上下文。

### 3. Token 使用效率

實作記憶功能後，發現完整傳送歷史對話
會造成 Token 消耗隨對話長度增加。

因此加入 Sliding Window 機制，
限制最多保留最近五輪完整對話。

### 4. API 介面相容性

回傳工具執行結果時，
曾因使用 role="tool" 發生 400 INVALID_ARGUMENT。

根據錯誤訊息，改用 role="user" 搭配
function_response，成功完成工具結果回傳。

## 目前限制

- 待辦事項僅儲存在記憶體中。
- 不支援跨工作階段的長期記憶。
- 不同 Agent 任務之間不共享完整對話歷史。
- 滑動視窗僅限制訊息數量，而非精確 Token 數量。
- 模型可能選擇錯誤工具或產生不正確的回答。
- API 使用受模型權限及額度限制。

## 學習心得

原本認為 AI Agent 可能需要複雜的框架才能實作，
但透過此次作業，了解到 Agent 可以由 LLM API、
System Prompt、工具、上下文及控制迴圈逐步建構。

在實作對話記憶時，也發現 Token 使用效率的問題。
透過與 AI 討論，進一步學習上下文管理及滑動視窗機制。

開發過程中遇到虛擬環境、API 格式等問題，
透過閱讀錯誤訊息、與 AI 討論及重新測試完成除錯。

本次作業不只是完成一個 AI Agent，
也實際體驗了從理解原理、撰寫程式、
發現問題到修正與驗證的軟體工程開發流程。
