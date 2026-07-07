# Hotel Management (Access) - ملفات البناء والتعليمات (عربي)

هذا المستودع يحتوي على ملفات مساعدة لبناء ملف Microsoft Access لإدارة الفنادق (قواعد بيانات، بيانات تجريبية، وكود VBA لنموذج تسجيل الدخول).

الهدف
- تزويدك بالملفات اللازمة لبناء ملف .accdb جاهز على جهازك (Access 2016/2019/365).
- يحتوي على: SQL لإنشاء الجداول، ملفات CSV لبيانات تجريبية (بما فيها مستخدم تجريبي: الاسم تيسير وكلمة المرور 123)، وكود VBA لنموذج تسجيل الدخول.

محتويات المجلد
- sql/create_tables.sql  --> CREATE TABLE statements لإنشاء الجداول في Access
- data/*.csv            --> ملفات بيانات تجريبية: Users, RoomTypes, Rooms, Guests, Services
- vba/frmLogin_LoginCode.bas --> كود VBA جاهز لنموذج تسجيل الدخول (paste داخل حدث زر الدخول)

تعليمات سريعة لبناء الملف (.accdb)
1. افتحي Microsoft Access وأنشئي قاعدة بيانات جديدة (File -> New -> Blank database). احفظي باسم hotel_management.accdb.
2. File -> Options -> Trust Center -> Trust Center Settings -> Trusted Locations -> اضيفي المجلد الذي حفظتِ فيه القاعدة لتفعيل تشغيل VBA.
3. إنشاء الجداول:
   - افتحي Create -> Query Design -> Close -> View -> SQL View.
   - الصقي محتوى sql/create_tables.sql ونفذيها (Run). إذا واجهتك أخطاء يمكنك إنشاء الجداول يدوياً عبر Design View حسب أسماء الحقول في السكريبت.
4. استيراد البيانات التجريبية (CSV):
   - External Data -> Text File -> Browse -> اختر الملف (مثلاً data/RoomTypes.csv) -> Import the source data into a new table.
   - بعد الاستيراد كرري لكل ملف CSV في مجلد data. استوردي RoomTypes أولا ثم Rooms ثم Users ثم Guests ثم Services.
5. إنشاء العلاقات:
   - Database Tools -> Relationships -> أضيفي جميع الجداول ثم اربطي الحقول التالية بتفعيل Enforce Referential Integrity:
     * RoomTypes.RoomTypeID -> Rooms.RoomTypeID
     * Guests.GuestID -> Reservations.GuestID
     * Rooms.RoomID -> Reservations.RoomID
     * Reservations.ReservationID -> ReservationServices.ReservationID
     * Services.ServiceID -> ReservationServices.ServiceID
     * Reservations.ReservationID -> Payments.ReservationID
6. إنشاء نماذج بسيطة:
   - Create -> Form for each table (Users, Guests, Rooms, RoomTypes, Services).
   - أنشئي نموذج frmLogin يدوياً: ضعي TextBox باسم txtUsername و TextBox باسم txtPassword (Property: PasswordChar = "*") وزر باسم cmdLogin.
   - الصقي كود vba/frmLogin_LoginCode.bas في حدث Click للزر cmdLogin.
7. ضبط النموذج عند فتح القاعدة:
   - File -> Options -> Current Database -> Display Form -> اختاري frmLogin.
8. تسجيل الدخول لاختبار:
   - Username: تيسير
   - Password: 123

ملاحظات أمنية
- هذه النسخة للتجربة: كلمات المرور مخزنة كنصٍ واضح؛ من الأفضل قبل النشر استخدام تجزئة (hash + salt).
- إذا رغبتِ، أقدر أجهز لك ملف .accdb جاهز وارفعه إلى هذا الريبو لكن يتطلب ذلك رفع ثنائي كملف (سأحتاج إذنك لعمل commit ورفع الملف). حالياً أرفعت الملفات النصية والمساعدة على فرع feature/access-db.

إذا تريدين، أستطيع:
- إنشاء ملف .accdb فعلي محلياً ورفعه كملف إلى هذا المستودع (أحتاج موافقتك فقط لأضيف ملف ثنائي). أو
- أقدّم لك ملف ZIP جاهز لتحميل من هنا.

أخبريني أي خيار تفضلين (أريد ملف .accdb وأرفعه للريبو الآن) أو (أبني الملف بنفسي باتباع التعليمات).