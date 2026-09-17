*==========================================================
* 广东省商品房销售额影响因素分析
* 分析流程: 描述统计 -> OLS -> VIF -> 剔除高共线性变量
*          -> 异方差检验 -> 自相关检验 -> Newey-West修正
*==========================================================

clear all
set more off

* ----- 导入数据 -----
import excel using "广东省各市商品房影响因素汇总.xlsx", sheet("Sheet1") firstrow clear

* ----- 声明时间序列 -----
tsset year

* ===== 1. 描述性统计 =====
sum sales income population urbanization real_estate_inv housing_loan

* ===== 2. OLS基准回归(5变量) =====
reg sales income population urbanization real_estate_inv housing_loan

* ===== 3. 多重共线性检验(VIF) =====
estat vif

* ===== 4. 剔除housing_loan(VIF=19.76)后重新回归 =====
reg sales income population urbanization real_estate_inv
estat vif

* ===== 5. 异方差检验 =====
estat hettest            /* BP检验 */
estat imtest, white      /* White检验 */

* ===== 6. 自相关检验 =====
estat dwatson            /* DW检验 */
estat bgodfrey           /* BG检验 */

* ===== 7. Newey-West修正(情况1: 异方差+自相关) =====
newey sales income population urbanization real_estate_inv, lag(1)

* ===== 结束 =====
