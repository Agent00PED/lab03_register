# Lab L3 · answers.md (TH)

ชื่อ-สกุล: วงศธร อยู่แก้ว
รหัสนักศึกษา: 67111427
ลิงก์ repo: https://github.com/Agent00PED/lab03_register

## Q1 · Requirement → โค้ด
เลือก AC หนึ่งข้อจาก AC3–AC5 ชี้บรรทัดใน `validators.dart` ที่ทำให้ผ่าน และบอกว่า test ใด (ชื่อ test หรือแถวในตาราง) ตรวจ AC นั้น ถ้า requirement เปลี่ยนเป็น “รหัส 8 หลักพอดี” ต้องแก้ตรงไหน?

เลือก **AC3** (Student ID)
- **บรรทัดที่ทำให้ผ่าน** (ใน `validateStudentId()`)
    - บรรทัด 20: `if (!_digits.hasMatch(text)) return 'Digits only';` → “66a2345” มีตัวอักษร จึงได้ “Digits only”
    - บรรทัด 21: `if (text.length < 7 || text.length > 10) return 'Must be 7–10 digits';` → “661234” มี 6 หลัก จึงได้ “Must be 7–10 digits”
- **test ที่ตรวจ**
    - `validators_test.dart`: `AC3: student ID with a letter is Digits only` และ `AC3: 6 and 11 digits are rejected, 7 and 10 are OK`
    - `register_page_test.dart`: `AC3: student ID errors`
    - ตารางทดสอบ แถว AC3 ทั้ง 2 แถว
- **ถ้าเปลี่ยนเป็น 8 หลักพอดี**
    - แก้บรรทัด 21 เป็น `if (text.length != 8) return 'Must be 8 digits';`
    - แก้ test ให้ตรง: ข้อความ error ใหม่, 7 และ 9 หลักต้องไม่ผ่าน, 8 หลักต้องผ่าน, รหัส 6612345 ใน widget test ต้องเปลี่ยนเป็น 8 หลัก

## Q2 · Event flow
ไล่ตั้งแต่กด Register จนเห็น SnackBar มีอะไรทำงานตามลำดับ? ทำไม `_count++` ต้องอยู่ใน `setState` แต่การแสดง SnackBar ไม่ต้อง?

**ลำดับการทำงาน**
1. กด Register → เรียก `_register()` (main.dart บรรทัด 91 `onPressed: _register`)
2. `_formKey.currentState!.validate()` (บรรทัด 46) เรียก validator ทั้ง 4 ช่อง
3. ถ้ามีช่องผิด → ขึ้นข้อความสีแดงใต้ช่องนั้น แล้ว `return` จบเลย
4. ถ้าถูกทุกช่อง → อ่านชื่อและรหัสด้วย `.trim()`
5. `setState(() => _count++)` (บรรทัด 49) เพิ่มตัวนับ และสั่งให้ `build()` ใหม่
6. `showSnackBar(...)` (บรรทัด 50) แสดง “Registered: ชื่อ (รหัส)”
7. `clear()` ล้างทั้ง 4 ช่อง
8. `build()` ทำงานใหม่ → จอแสดง “Registered: 1” และ SnackBar เลื่อนขึ้นมา

**ทำไม `_count++` ต้องอยู่ใน `setState`**
- `_count` ถูกแสดงใน `build()` ถ้าเปลี่ยนค่านอก `setState` ค่าในตัวแปรเปลี่ยน แต่จอไม่ถูกวาดใหม่ ตัวเลขจึงไม่เปลี่ยน

**ทำไม SnackBar ไม่ต้อง**
- SnackBar ไม่ใช่ข้อมูลใน state ของหน้านี้ `ScaffoldMessenger` จัดการแสดงผลเอง จึงไม่ต้องให้หน้านี้ build ใหม่

## Q3 · ลำดับการตรวจและค่าขอบ
ทำไม `validateStudentId` ตรวจ ว่าง → ตัวเลข → ความยาว ตามลำดับนี้? เลือกค่าขอบ 2 ค่าของ Year และ 2 ค่าของ Student ID ที่คุณทดสอบ แล้วบอกว่าทำไมเลือกค่านั้น

**ทำไมเรียงลำดับนี้** — แต่ละขั้นถือว่าขั้นก่อนผ่านแล้ว ผู้ใช้จึงได้ข้อความที่ตรงปัญหาที่สุด
- **ว่างก่อน**: ไม่กรอกเลย ควรได้ “Required” ถ้าไม่ตรวจก่อน ช่องว่างจะได้ “Digits only” ซึ่งทำให้งง
- **ตัวเลขก่อนความยาว**: ถ้ากรอก “abc” ควรได้ “Digits only” ไม่ใช่ “Must be 7–10 digits” เพราะการนับหลักมีความหมายเมื่อเป็นตัวเลขล้วนแล้วเท่านั้น

**ค่าขอบที่ทดสอบ** — ค่าขอบคือจุดที่ผลเปลี่ยนจากผิดเป็นถูก จึงทดสอบทั้งสองฝั่ง ถ้าเขียน `<` กับ `<=` ผิดจะเห็นทันที

| ช่อง | ค่า | ผล | เหตุผลที่เลือก |
|---|---|---|---|
| Year | 0 | “Must be 1–8” | ต่ำกว่าขอบล่างไป 1 |
| Year | 1 | ผ่าน | ขอบล่างพอดี |
| Student ID | 661234 (6 หลัก) | “Must be 7–10 digits” | สั้นกว่าขอบล่างไป 1 หลัก |
| Student ID | 6612345 (7 หลัก) | ผ่าน | ขอบล่างพอดี |

(ทดสอบขอบบนด้วย: Year 8 ผ่าน / 9 ไม่ผ่าน, Student ID 10 หลักผ่าน / 11 หลักไม่ผ่าน)

## ตารางทดสอบ
ทดสอบบน Android emulator (Medium Phone API 37)

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| AC1 | ทุกช่องว่าง กด Register | “Required” 4 ช่อง ไม่มี SnackBar | “Required” ใต้ทั้ง 4 ช่อง ไม่มี SnackBar, “Registered: 0” |
| AC2 | Name “  Nok  ” ช่องอื่นถูก | SnackBar “Registered: Nok (6612345)” | SnackBar “Registered: Nok (6612345)” ชื่อไม่มีช่องว่างหน้า-หลัง |
| AC3 | Student ID “66a2345” | “Digits only” | “Digits only” ใต้ช่อง Student ID ไม่มี SnackBar |
| AC3 | Student ID “661234” (6 หลัก) | “Must be 7–10 digits” | “Must be 7–10 digits” ใต้ช่อง Student ID ไม่มี SnackBar |
| AC4 | Email “nok@mail” | “Invalid email” | “Invalid email” ใต้ช่อง Email ไม่มี SnackBar |
| AC5 | Year 0 แล้ว 9 | “Must be 1–8” ทั้งสองค่า | ทั้ง 0 และ 9 ขึ้น “Must be 1–8” ตัวนับยังเป็น 0 |
| AC5 | Year 1 แล้ว 8 | ผ่าน ไม่มี error | ทั้ง 1 และ 8 ไม่มี error ขึ้น SnackBar “Registered: Nok (6612345)” |
| AC6 | กรอกถูกทุกช่อง กด Register | SnackBar ช่องว่างหมด “Registered: 1” | SnackBar “Registered: Nok (6612345)” ทั้ง 4 ช่องว่าง ตัวนับจาก 0 เป็น “Registered: 1” |
| Automated | `flutter test` | “All tests passed!” | All tests passed! (13 ข้อ: unit 7 + widget 6) |

## การใช้ AI
- ใช้ Claude (Claude Code) ช่วยตั้งโปรเจกต์และ git, เขียน `validators.dart` และ `main.dart` ตามสไลด์, เอา `skip` ออกจาก test และรัน `flutter test`, ช่วยเรียบเรียงคำตอบ Q1–Q3
