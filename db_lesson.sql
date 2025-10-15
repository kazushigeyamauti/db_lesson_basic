-- Q1
CREATE TABLE departments
  ->department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  ->name VARCHAR(20) NOT NULL,
  ->created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ->updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP

--Q2
ALTER TABLE people ADD department_id INT UNSIGNED AFTER email;

--Q3
INSERT INTO departments (name)
 -> VALUES
 -> ('営業'),
 -> ('開発'),
 -> ('経理'),
 -> ('人事'),
 -> ('情報システム');

 INSERT INTO people (name, email, age, gender)
  -> VALUES
  ->('佐藤ゆうた', 'sato@gizumo.jp', 27, 1),
  ->('山田たろう', 'yamada@gizumo.jp', 30, 1),
  ->('橋本かんな', 'hashimoto@gizumo.jp', 26, 2),
  ->('新垣ゆい', 'aragaki@gizumo.jp', 37, 2),
  ->('賀来けんと', 'kaku@gizumo.jp', 36, 1),
  ->('先崎けいすけ', 'senzaki@gizumo.jp', 26, 1),
  ->('平井もも', 'hirai@gizumo.jp', 28, 2),
  ->('五条さとる', 'gojou@gizumo.jp', 28, 1),
  ->('小栗しゅん', 'oguri@gizumo.jp', 42, 1),
  ->('山内かずしげ', 'yamauchi@gizumo.jp', 26, 1);

  UPDATE people SET department_id = 1 WHERE person_id = 1,
  UPDATE people SET department_id = 2 WHERE person_id = 15;

INSERT INTO reports (person_id, content)
    -> VALUES
    -> (8, '新商品の提案。現在使用中の他社製品との違いや導入事例を説明。'),
    -> (9, '社内ネットワーク遅延の調査'),
    -> (10, '画面遷移図とワイヤーフレーム作成完了。'),
    -> (11, '9月分の経費精算チェック、承認処理'),
    -> (12, 'オンライン商談、既存顧客の定期フォロー。導入後の効果確認とアップセルの提案。'),
    -> (13, '中途採用候補者2名の一次面接対応'),
    -> (14, 'APIレスポンスの形式不整合を修正、テスト済み。'),
    -> (15, 'Jiraのチケット整理完了。デモ用の環境構築中。'),
    -> (16, 'サービス内容の説明および導入フローの案内。'),
    -> (17, 'チーム内のPull Request 5件確認。命名規則や共通関数使用の指摘あり。');

--Q4
UPDATE people SET department_id = 1 WHERE person_id = 1;
UPDATE people SET department_id = 2 WHERE person_id = 2;
UPDATE people SET department_id = 3 WHERE person_id = 3;
UPDATE people SET department_id = 4 WHERE person_id = 4;
UPDATE people SET department_id = 6 WHERE person_id = 6;


--Q5
SELECT name, age FROM people WHERE gender = 1 ORDER BY age ASC;

--Q6
テーブルのpeopleからname email ageのカラムの値を取り出す。
その際、department_idが1の条件に合うレコードだけを対象にして、結果をcreated_atカラムの値の順に並べ替えている。


--Q7
SELECT name FROM people WHERE (gender = 1 AND age BETWEEN 40 AND 49) OR (gender = 2 AND age BETWEEN 20 AND 29);

--Q8
SELECT * FROM people WHERE department_id = 1 ORDER BY age DESC;
SELECT name, age FROM people WHERE department_id = 1 ORDER BY age DESC;

--Q9
SELECT AVG(age) AS average_age FROM people WHERE department_id = 2 GROUP BY gender = 2;

--Q10
SELECT p.name, d.name AS department_name, r.content FROM people p JOIN departments d USING (department_id) JOIN reports r USING (person_id);

--Q11
SELECT p.name FROM people p LEFT JOIN reports r USING (person_id) WHERE r.person_id IS NULL;
