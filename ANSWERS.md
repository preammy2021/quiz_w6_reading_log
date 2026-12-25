# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: ปกรณ์ หนูสว่าง
รหัสนักศึกษา: 67113282
ค่าของฉัน (จาก lib/config.dart): minTitle = 5 · maxPages = 600

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- วางโค้ด validateTitle ของฉัน (`lib/validators.dart:5-14`):
```dart
String? validateTitle(String? v) {
  final trimmed = (v ?? '').trim();
  if (trimmed.isEmpty) {
    return 'กรุณากรอกชื่อหนังสือ';
  }
  if (trimmed.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}
```
- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ `"Dart"` (ยาว 4 ตัวอักษร) ข้อความ error ที่ขึ้น: `ชื่อต้องยาวอย่างน้อย 5 ตัวอักษร` → `screenshots/s2_error.png`
- input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ `"  Books  "` (หลัง trim เหลือ `"Books"` ยาว 5 ตัวอักษรพอดี ผ่านการตรวจคืนค่า `null`)
- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: เพราะใน `lib/validators.dart:6` เรียก `(v ?? '').trim()` ตัดช่องว่างด้านหน้าและด้านหลังออกก่อนตรวจสอบความว่าง (`trimmed.isEmpty`) และความยาว (`trimmed.length < minTitle`) และตอนสร้าง `Book` ใน `lib/screens/add_screen.dart:30` ก็ใช้ `_titleController.text.trim()` ด้วย จึงไม่นับช่องว่างหัวท้ายเป็นตัวอักษรของชื่อหนังสือ

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (`lib/screens/home_screen.dart:37-39`):
```dart
    setState(() {
      book.finished = true;
    });
```
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน `book.finished = true;` ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม:
  - สิ่งที่เห็นบนจอ: หลังกดปุ่ม "อ่านจบแล้ว" และกลับมาหน้า Home หน้าจอไม่เปลี่ยนแปลง ชื่อหนังสือยังไม่ถูกขีดฆ่า ไอคอนด้านขวายังเป็นรูปหนังสือเปิด (`Icons.menu_book`) และตัวนับด้านบนยังคงแสดง `อ่านจบ 0/3 เล่ม` เหมือนเดิม (จะเพิ่งเห็นการเปลี่ยนแปลงก็ต่อเมื่อมีเหตุการณ์อื่นมาทำให้หน้าจอ rebuild เช่น เพิ่มหนังสือเล่มใหม่)
  - ทำไม: การแก้ `book.finished = true;` ตรง ๆ เป็นเพียงการเปลี่ยนค่า property ของอ็อบเจกต์ในหน่วยความจำ ไม่ได้แจ้ง Flutter framework ว่า State ของ `_HomeScreenState` เปลี่ยนแปลง (`markNeedsBuild`) เมธอด `build()` จึงไม่ถูกเรียกซ้ำเพื่อวาด UI ใหม่
- (ใส่ setState กลับคืนก่อนส่ง — ใส่กลับคืนเรียบร้อยแล้ว)

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (`lib/screens/home_screen.dart:20-29`):
```dart
  Future<void> _openAddScreen() async {
    final addedBook = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || addedBook == null) return;
    setState(() {
      _books.add(addedBook);
    });
  }
```
- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ:
  - ค่าที่ได้จาก `await Navigator.push<Book>(...)` คือ `null` เพราะไม่ได้ส่งอ็อบเจกต์ `Book` กลับมาผ่าน `Navigator.pop`
  - บรรทัดที่จัดการคือ `lib/screens/home_screen.dart:25` (`if (!mounted || addedBook == null) return;`) ซึ่งจะจบฟังก์ชันทันทีโดยไม่เพิ่มรายการใหม่ลงใน `_books`
- ทำไมต้องตรวจ mounted หลัง await:
  - เพราะระหว่างที่ `await` รอผลลัพธ์จากหน้าอื่น `HomeScreen` อาจถูกถอดออกจาก widget tree (unmount/dispose) ไปก่อนที่ `Future` จะเสร็จสิ้น หากไม่ตรวจ `mounted` ก่อนเรียก `setState` จะเกิด error (`setState() called after dispose()`)

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งอะไรให้ DetailScreen และส่งทางไหน (`lib/screens/home_screen.dart:34` และ `lib/screens/detail_screen.dart:7-9`):
  - ส่งอ็อบเจกต์ `Book` ของแถวที่ผู้ใช้แตะ ผ่าน constructor named parameter `book` ด้วย `DetailScreen(book: book)` ใน `MaterialPageRoute`
- DetailScreen ส่งอะไรกลับ (`lib/screens/detail_screen.dart:34`):
  - ส่งค่า `bool` เป็น `true` กลับผ่าน `Navigator.pop(context, true)` เมื่อผู้ใช้กดปุ่ม "อ่านจบแล้ว" (ถ้ากด Back จะคืนค่า `null`)
- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen:
  - อยู่ที่ `_HomeScreenState` ในฟิลด์ `final List<Book> _books = [];` (`lib/screens/home_screen.dart:16`) ซึ่งเป็นเจ้าของ state เพียงจุดเดียว
  - ไม่เก็บใน `AddScreen` เพราะ `AddScreen` ถูกสร้างชั่วคราวเมื่อกดปุ่ม `+` และถูกทำลาย (`dispose`) ทันทีเมื่อปิดหน้ากลับไป Home หากเก็บ list ไว้ใน `AddScreen` ข้อมูลจะหายทั้งหมดเมื่อ pop ออก และ `HomeScreen` ไม่สามารถเข้าถึงรายการเพื่อนำมาแสดงผลและนับจำนวนได้
- controller ถูก dispose ที่ไหน (`lib/screens/add_screen.dart:19-24`):
  - อยู่ในเมธอด `dispose()` ของ `_AddScreenState` โดยสั่ง `_titleController.dispose();` ที่บรรทัด `21` และ `_pagesController.dispose();` ที่บรรทัด `22`

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
- ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน:
  - ใช้ AI (Antigravity) ช่วยวางโครงสร้างและเขียนโค้ดหน้า `HomeScreen`, `AddScreen`, `DetailScreen`, ฟังก์ชัน validation ใน `lib/validators.dart` และเขียน widget test
- ตรวจหรือแก้อะไรเองหลังได้คำตอบ:
  - ตรวจสอบรหัสนักศึกษา `67113282` และค่าขอบเขต `minTitle = 5`, `maxPages = 600` ใน `lib/config.dart`
  - ตรวจสอบว่าแต่ละแถวใน `HomeScreen` ใช้ `Row` ร่วมกับ `Expanded` (ไม่ใช้ `ListTile`) และรองรับชื่อหนังสือยาวเกิน 60 ตัวอักษรโดยไม่ overflow
  - รัน `flutter test` ทดสอบการทำงานจริงบนแอป พร้อมถ่ายภาพหน้าจอทั้ง 4 ภาพ (`s1_empty.png`–`s4_done.png`) และตรวจเลขบรรทัดที่อ้างอิงใน `ANSWERS.md` ให้ตรงกับโค้ดจริงทุกจุด
