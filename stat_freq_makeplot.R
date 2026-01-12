#for details please see: https://blogs.slat.org/node/910
#Grouped Data
Grouped_data <- read.csv("YOUR_FILE_NAME.csv") #get dataset, 請視個人需求更改路徑
attach(Grouped_data) #要用這個叫系統載入資料

#Method1
library(ggplot2)
library(dplyr)
library(ggstatsplot)


#Method2
library(sjPlot)
plot_frq(age) #ONLY BARCHART
#就我了解，sjPlot處理圓餅圖的並不成功（可能有，但是我還找不到語法）；建議趕時間的話可以拿到次數分配表後直接到Excel上製圖

#目前的重頭戲
require(gridExtra)
require(grid)
require(ggplot2)
p1=plot_frq(講者分享內容的實用性, vjust = "middle") #那個就是取每個欄位最上面的題幹，建議輸入關鍵字後，用鍵盤Tab紐叫出下拉式選單，這樣選比較快
p2=plot_frq(講者分享方式與技巧, vjust = "middle") #我試了各種語法組合，不過這應該是目前最大的公約數
p3=plot_frq(講者分享內容難易度適中, vjust = "middle")
p4=plot_frq(講者分享整體評價, vjust = "middle")
p5=plot_frq(本項課程有助於了解FLOSS, vjust = "middle")
grid.arrange(p1,p2,p3,p4,p5, nrow=2, top="YOUR_TITLE") #那個top的標題要手動加

#update for pie chart


example <- read.csv("YOUR_FILE_NAME.csv", header=TRUE)

#先讀入我們的檔案, 因為是初試啼聲，所以命名為example

table_age_freq=table(example$你的年齡約...)

#其實你看到變數名稱大概就知道我要做人口統計

#先做出次數分配表

age_freq2=as.data.frame(table_age_freq)

#把這個次數分配表轉換成frame，以便做下一步運用

age_freq2$prop=prop.table(age_freq2$Freq)

#叫系統依人數計算出比例。age_freq2$prop，的意思是叫系統在那個frame的最後生出一個叫作prop的欄位（即proportion的縮寫）。

age_freq2$prop2=round(prop.table(age_freq2$Freq),2)

#計算出比例後，取到小數點第二位。怕麻煩也可以直接做這個步驟。

age_freq2$prop3=round(prop.table(age_freq2$Freq)*100,2)

#算出小數點第二位之後*100，這樣才是我們真的要的%數。怕麻煩也可以直接做這個步驟。

#製造圓餅圖

pie.labels <- paste(rownames(table_age_freq), ", ", age_freq2[,5], "%", sep = "")

#這裡的工作，是叫系統去抓裡面的欄位。然後貼上變成「幾歲、幾%的形式」。至於[,5]則是取決你實際製作資料時，那個數值在你資料的第幾欄(column)。（列(row)則是[5,]）

pie.labels <- paste(rownames(table_age_freq), ", ", age_freq2[,2], "人", ", ", age_freq2[,5], "%", sep = "")

#這裡的工作，是叫系統去抓裡面的欄位。然後貼上變成「幾歲、幾人、幾%的形式」。

pie(table_age_freq, labels = pie.labels, main= "你的年齡約...") # 畫出圓餅圖，以及圖上的標題。標題手動打。

pie(table_age_freq, labels = pie.labels, main= colnames(example[55]))
