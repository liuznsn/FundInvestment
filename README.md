# 台股基金申購平台

![Demo Screen](https://github.com/liuznsn/FundInvestment/blob/main/demo1.gif)


這份程式碼展示了一個基於 SwiftUI + SwiftData 架構

*  職責分離架構 (Separation of Concerns) 專案明確地將「資料處理」與「畫面呈現」分開：

**View 層 (FundContentView)：**

>>元件化 (Component-Based)：將 UI 拆解為 FundTopView、NAVTrendChartView 等多個獨立元件，提升可讀性。

>>單一選擇源：透過 @Binding 將 selection 傳遞給子視圖，確保所有元件看到的基金資料同步。

**Service 層 (FundService)：**

>>ModelActor (資料處理層)： 你使用了 @ModelActor，這是 SwiftData 的精髓。它確保所有的資料庫寫入、API 請求與重度計算（如 SHA256）都在背景執行緒進行，且受到 Actor 的隔離保護，避免多執行緒競爭（Data Race）。

* * *

**SwiftData (持久層)：** 

>透過 modelContext 直接管理 FundNAV 與 FundModel。

>資料流設計 (Data Flow)
>>程式碼體現了「單一來源（Single Source of Truth）」的設計理念：

>遠端同步 (Remote Fetch)： 透過 URLSession 從 Mock API 抓取 JSON。


>效能最佳化 (Optimization)： * Hash 比對： 使用 SHA256 計算資料指紋，只有當內容變動時才更新資料庫，這在移動裝置上能有效節省電力>與 I/O 負擔。

>快取管理： 利用 UserDefaults 儲存上次同步的狀態。

>本地持久化 (Persistence)： 解碼後存入 SwiftData，UI 層（View）則會透過 @Query 自動感應資料庫變更並刷新畫面。

