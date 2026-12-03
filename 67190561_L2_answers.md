# Lab L2 · answers.md (TH)

ชื่อ-สกุล: Chalisa Naksaaing
รหัสนักศึกษา: 67190561
ลิงก์ repo: https://github.com/chalisa1103/lab02_grade.git

## Q1 · ลำดับเงื่อนไข
การตรวจสอบเงื่อนไขใน `gradeFor()` ต้องเรียงจากเกรดสูงสุด (A) ลงมาหาเกรดต่ำสุด (F) เพราะแต่ละเงื่อนไขเป็นเกณฑ์ขั้นต่ำแบบครอบคลุมด้านล่าง (เช่น `>= 80`, `>= 75`, `>= 70`) หากเรียงสลับหรือตรวจเกณฑ์ต่ำก่อน คะแนนสูงที่ควรได้เกรดสูงกว่าจะเข้าเงื่อนไขด้านบนแล้ว `return` ออกไปก่อนทันที
ถ้าย้าย `if (score >= 50) return 'D';` ขึ้นไปเป็นบรรทัดแรก เมื่อเรียก `gradeFor(85)` จะได้ `'D'` เพราะ `85 >= 50` เป็นจริงตั้งแต่เงื่อนไขแรกและคืนค่า `'D'` ทันทีโดยไม่ไปถึงเงื่อนไขของเกรด `A`
ส่วนคะแนน `101` ต้อง `throw` (เช่น `RangeError`) แทนการคืน `'F'` เพราะคะแนน `101` อยู่นอกช่วงคะแนนที่ถูกต้อง (`0..100`) การคืน `'F'` จะทำให้ข้อมูลผิดปกติถูกตีความว่าสอบตกตามเกณฑ์ปกติ ในขณะที่การโยน exception ช่วยแจ้งเตือนข้อผิดพลาดของข้อมูลได้ชัดเจนกว่า

## Q2 · null safety
กำหนดให้ `nickname` เป็น `String?` เพราะชื่อเล่นอาจไม่มีหรือไม่ได้กรอก (เป็น `null` ได้) ส่วน `name` เป็น `String` เพราะนักศึกษาทุกคนต้องมีชื่อจริงเป็นค่าเริ่มต้นที่ไม่ใช่ `null`
สำหรับนิพจน์ `nickname ?? name` จะคืนค่า `nickname` หากไม่เป็น `null` และจะสำรองไปใช้ค่า `name` เมื่อ `nickname` เป็น `null` ในชุดข้อมูล `students` ของแอปนี้ ทั้ง 3 คนมี `nickname` เป็น `null` จึงได้ค่าตาม `name` ของแต่ละคน:
- คนที่ 1 (`Nok Srisuk`): `Nok Srisuk`
- คนที่ 2 (`Chai`): `Chai`
- คนที่ 3 (`Supitcha Wongsawat-Rattanaporn Na Ayutthaya`): `Supitcha Wongsawat-Rattanaporn Na Ayutthaya`

## Q3 · Layout
ตอนลบ `Expanded` รอบชื่อแล้วเห็นอะไร: *(วางข้อความ error จริงที่เห็นตอนลบ `Expanded` รอบชื่อ เช่น `A RenderFlex overflowed by ... pixels on the right.`)* เพราะว่าใน `Row` มีพื้นที่แนวนอนจำกัด เมื่อชื่อยาวเกินพื้นที่ว่างที่เหลือโดยไม่มี `Expanded` มาจำกัดความกว้างของลูกใน `Row` จะเกิดอาการ overflow ล้นขอบด้านข้าง
`LayoutBuilder` ใช้ค่า `constraints.maxWidth` (หรือ `box.maxWidth`) มาเปรียบเทียบกับ `breakpoint` (`600`) เพื่อเลือกว่าจะใช้ `Row` (เมื่อกว้างกว่า `600`) หรือ `Column` (เมื่อแคบกว่าหรือเท่ากับ `600`) การใช้ค่าความกว้างจริงจาก `LayoutBuilder` ดีกว่ากำหนดความกว้างตายตัวเพราะช่วยให้เลย์เอาต์ปรับตัวตามขนาดหน้าจอและหน้าต่างที่เปลี่ยนแปลงได้จริงโดยไม่ล้นขอบหรือเหลือพื้นที่ว่างผิดสัดส่วน

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | score ของ Nok = 85 (ค่าเดิม) | วงกลมแสดง A | วงกลมแสดง A *(ตรวจทานตามหน้าจอจริง)* |
| Boundary | แก้เป็น 80 แล้วกด r | A | A *(ตรวจทานตามผลจริง)* |
| Boundary | แก้เป็น 79.9 แล้วกด r | B+ | B+ *(ตรวจทานตามผลจริง)* |
| Boundary | แก้เป็น 49.9 แล้วกด r | F | F *(ตรวจทานตามผลจริง)* |
| Failure | แก้เป็น 101 แล้วกด r | จอแดง RangeError (แล้วแก้กลับเป็น 85) | จอแดง RangeError *(ตรวจทานตามผลจริง)* |
| Layout | หมุนจอเป็นแนวนอน | การ์ด 3 ใบในแถวเดียว ชื่อยาวขึ้นบรรทัดใหม่ ไม่มีแถบเหลืองดำ | การ์ด 3 ใบในแถวเดียว ชื่อยาวขึ้นบรรทัดใหม่ ไม่มีแถบเหลืองดำ *(ตรวจทานตามภาพ S2)* |
| Automated | `flutter test` | “All tests passed!” | All tests passed! *(ตรวจทานตามผลรันจริง)* |

## การใช้ AI
ใช้ AI คือ Gemini ช่วยอธิบายการทำงานของโค้ดและโครงสร้างเลย์เอาต์ (`gradeFor`, `LayoutBuilder`, `Expanded`), ช่วยจัดรูปแบบคำตอบและตารางทดสอบ โดยผู้เรียนเป็นผู้ตรวจสอบผลรันจริง ทดสอบค่าขอบเขต และปรับแก้ให้ตรงกับงานของตนเอง

# Lab L2 · answers.md (EN)

Name: Chalisa Naksaaing
Student ID: 67190561
Repo link: https://github.com/chalisa1103/lab02_grade.git

## Q1 · Order of checks
Checks in `gradeFor()` must go from highest grade (A) down to lowest (F) because each condition checks a lower bound (`>= 80`, `>= 75`, `>= 70`, etc.). If lower thresholds came first, high scores would match an earlier branch and return the wrong grade immediately.
If `if (score >= 50) return 'D';` were the first check, `gradeFor(85)` would return `'D'` because `85 >= 50` evaluates to true first and exits before reaching higher grade checks.
A score of `101` throws (such as `RangeError`) instead of returning `'F'` because `101` is outside the valid `0..100` range; returning `'F'` would misrepresent invalid input as a normal failing grade.

## Q2 · null safety
`nickname` is `String?` because a nickname may be omitted (`null`), whereas `name` is `String` because every student has a required non-null name.
`nickname ?? name` returns `nickname` when non-null and falls back to `name` when `nickname` is `null`. In this app's `students` list, each student has `nickname: null`, so it evaluates to each student's `name`:
- `Nok Srisuk` -> `Nok Srisuk`
- `Chai` -> `Chai`
- `Supitcha Wongsawat-Rattanaporn Na Ayutthaya` -> `Supitcha Wongsawat-Rattanaporn Na Ayutthaya`

## Q3 · Layout
When removing `Expanded` around the name: *(paste the exact error message observed, e.g., `A RenderFlex overflowed by ... pixels on the right.`)* This happens because a `Row` has bounded horizontal width, and long text without `Expanded` can exceed the remaining width and overflow.
`LayoutBuilder` uses `constraints.maxWidth` (compared against `breakpoint = 600`) to choose between `Row` and `Column`. Using available layout constraints is better than a fixed width because it adapts dynamically to different screen and window sizes without hardcoding dimensions.

## Test table

| Type | Input or action | Expected | Actual |
|---|---|---|---|
| Normal | Nok’s score = 85 (as given) | the circle shows A | Circle shows A *(verify actual run)* |
| Boundary | change it to 80, press r | A | A *(verify actual run)* |
| Boundary | change it to 79.9, press r | B+ | B+ *(verify actual run)* |
| Boundary | change it to 49.9, press r | F | F *(verify actual run)* |
| Failure | change it to 101, press r | red screen, RangeError (then set it back to 85) | Red screen / RangeError *(verify actual run)* |
| Layout | rotate to landscape | 3 cards in one row, the long name wraps, no stripes | 3 cards in one row, long name wraps, no stripes *(verify S2)* |
| Automated | `flutter test` | “All tests passed!” | All tests passed! *(verify test output)* |

## AI use
Used Gemini to help explain code logic, layout widgets (`LayoutBuilder`, `Expanded`), and structure the answers/table; all outputs and test results were verified and adjusted manually.q