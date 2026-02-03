# Git 練習專案 🎮

專門給 Git 新手練習的專案，特別是 **解決 conflict（衝突）**！

---

## 💡 什麼是 Conflict？

當兩個人同時改了「同一個檔案的同一個地方」，Git 不知道要用誰的版本，就會產生 conflict。

這不是錯誤，這是 Git 在問你：「欸，這兩個版本我不知道怎麼合併，你來決定！」

---

## 🚀 練習 1：製造並解決你的第一個 Conflict

### Step 1：初始化練習環境

```bash
# 進入練習資料夾
cd git-practice

# 執行設置腳本（會幫你建立模擬環境）
./setup-conflict.sh
```

### Step 2：觀察發生了什麼

設置腳本會建立：
- `main-repo/` - 模擬遠端 repo（像 GitHub）
- `alice/` - Alice 的電腦（你扮演 Alice）
- `bob/` - Bob 的電腦（模擬另一個同事）

### Step 3：製造 Conflict！

```bash
# 1. Bob 先改了檔案並 push
cd bob
echo "Bob 覺得這個功能應該用藍色" >> feature.txt
git add .
git commit -m "Bob: 改成藍色"
git push origin main
cd ..

# 2. 現在你是 Alice，你也改了同一個檔案
cd alice
echo "Alice 覺得這個功能應該用紅色" >> feature.txt
git add .
git commit -m "Alice: 改成紅色"

# 3. Alice 試著 push... 會失敗！
git push origin main
# ❌ 會顯示 rejected，因為 Bob 已經 push 過了
```

### Step 4：Pull 然後遇到 Conflict

```bash
# Alice 執行 pull
git pull origin main

# 💥 這時候會出現 CONFLICT！
```

### Step 5：解決 Conflict

打開 `feature.txt`，你會看到類似這樣：

```
這是一個新功能
<<<<<<< HEAD
Alice 覺得這個功能應該用紅色
=======
Bob 覺得這個功能應該用藍色
>>>>>>> abc1234
```

**符號解釋：**
- `<<<<<<< HEAD` 到 `=======` 之間：你（Alice）的版本
- `=======` 到 `>>>>>>> abc1234` 之間：別人（Bob）的版本

**你要做的：**
1. 決定要保留哪個版本（或合併兩個）
2. 刪掉那些 `<<<<<<<`、`=======`、`>>>>>>>` 符號
3. 存檔

例如，改成：
```
這是一個新功能
Alice 和 Bob 討論後決定用紫色
```

### Step 6：完成合併

```bash
# 告訴 Git 你解決好了
git add feature.txt
git commit -m "解決顏色衝突：改用紫色"

# 現在可以 push 了
git push origin main
```

🎉 **恭喜！你解決了第一個 conflict！**

---

## 🔧 常用指令小抄

| 情境 | 指令 |
|------|------|
| 看目前狀態 | `git status` |
| 看有哪些 conflict | `git diff` |
| 放棄這次 merge，重來 | `git merge --abort` |
| 解決後標記完成 | `git add <檔案>` |
| 完成 merge | `git commit` |

---

## 🆘 Conflict 解決 SOP

1. `git pull` 遇到 conflict → 不要慌！
2. `git status` 看哪些檔案有衝突
3. 打開那些檔案，找 `<<<<<<<` 符號
4. 決定要怎麼改，刪掉符號
5. `git add .`
6. `git commit -m "解決衝突"`
7. `git push`

---

## 💪 進階練習

想要更多練習？執行：

```bash
./reset-practice.sh
```

會重置環境，讓你可以再練一次！

---

## ❓ FAQ

**Q: 我搞砸了怎麼辦？**
A: `git merge --abort` 可以放棄這次 merge，回到 pull 之前的狀態

**Q: 我不知道該選誰的版本？**
A: 實際工作中，這時候要跟同事討論！練習的話，你決定就好

**Q: VS Code 可以幫忙解決 conflict 嗎？**
A: 可以！VS Code 會顯示「Accept Current」「Accept Incoming」「Accept Both」的按鈕，很方便

---

有問題問 Stanley，Stanley 不會再問毛哥 🧝‍♀️💛
