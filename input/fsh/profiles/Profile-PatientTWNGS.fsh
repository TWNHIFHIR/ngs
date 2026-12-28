Profile:        PatientTWNGS
Parent:         PatientTWNHIBASE
Id:             Patient-twngs
Title:          "病人資訊-Patient TWNGS"
Description:    "此病人資訊-Patient TWNGS Profile說明本IG如何進一步定義健保署基礎-病人(Patient TWNHIBASE) Profile以呈現次世代基因定序檢測之病人基本資料"

* identifier 1..2 MS
* identifier[idCardNumber] 1..1
* identifier[residentNumber] 0..0
* identifier[passportNumber] 0..0

* name obeys pat-name
* name 1..1 MS
* name[official] 0..0
* name[temp] 0..0
* name[anonymous] 0..0
* name[usual] 1..1 MS
* name[usual].text 1..1 MS

* identifier[idCardNumber] ^short = "身分證號，被保險人國民身分證統一編號。"
* identifier[medicalRecord] ^short = "病歷號 (參與醫院必須註冊命名系統)，由醫院自行填寫。"

* birthDate ^short = "病人出生日期，YYYY-MM-DD，西元年月日。"
* gender ^short = "病人性別。male:男性 ｜ female:女性 ｜ other:其他 ｜ unknown:未知"


Invariant:   pat-name
Description: "病人姓名有誤 ，超過40字"
Expression:  "text.length() <= 40"
Severity:    #error
