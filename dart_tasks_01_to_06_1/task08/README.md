# التاسك 8 – اكتشف مفاهيم OOP في الكود

في كل مثال، المطلوب تحديد مفاهيم OOP الموجودة، وذكر أرقام السطور وسبب الاختيار. الأكواد أدناه من ملف التاسكات الأصلي كما هي، والتعديل هنا في الشرح فقط.


## مثال 1 اللمبة 14 سطر · صغير

**المطلوب:** اقرأ الكود وحدد مفاهيم OOP المطبقة، وأرقام السطور، وسبب وجود كل مفهوم.

```dart
class Lamp {
  bool _isOn = false;
 
  bool get isOn => _isOn;
 
  void turnOn() => _isOn = true;
  void turnOff() => _isOn = false;
}
 
void main() {
  var kitchenLamp = Lamp();
  kitchenLamp.turnOn();
  print(kitchenLamp.isOn); // true
}
```

### الإجابة والشرح

- Class / Object — السطور 1–8 و 11: Lamp هو القالب، و kitchenLamp نسخة حقيقية اتعملت منه. ونقدر نعمل لمبة الصالة ولمبة الأوضة من نفس القالب.
- الحالة والسلوك — السطور 2 و 6–7 : _isOn هي حالة اللمبة، و turnOn و turnOff هما السلوك اللي بيغيّر الحالة دي. بالظبط زي ما الكتاب بيعرّف الـ Object: داتا وسلوك مع بعض.
- Encapsulation — السطور 1–8 : الداتا والـ methods اللي بتشتغل عليها متجمعين في كيان واحد اسمه Lamp .
- Data hiding — السطور 2 و 4: الـ _ خلّت الحالة private ، والـ getter بيسمح لأي حد يعرف اللمبة منورة ولا لأ، من غير ما يقدر يكتب فيها مباشرة. التغيير بيعدّي على الـ methods بس.
- Messages — السطر 12: main بعتت رسالة للـ Object: "اتفتحي"، والـ Object هو اللي نفّذ.


## مثال 2 العربية 40 سطر · متوسط

**المطلوب:** اقرأ الكود وحدد مفاهيم OOP المطبقة، وأرقام السطور، وسبب وجود كل مفهوم.

```dart
class Engine {
  final String fuelType;
  Engine(this.fuelType);
 
  void injectPower() {
    // complex internal details nobody outside needs
  }
}
 
class Car {
  final String color;
  final String model;
  final bool isAutomatic;
  final Engine _engine;
  int _speed = 0;
 
  Car(this.color, this.model, this.isAutomatic, String fuelType)
      : _engine = Engine(fuelType);
 
  int get speed => _speed;
 
  void accelerate() {
    _engine.injectPower();
    _speed += 10;
  }
 
  void brake() {
    if (_speed >= 10) _speed -= 10;
  }
}
 
void main() {
  var myCar = Car('red', 'Tucson', true, 'petrol');
  var taxi = Car('black', 'Elantra', false, 'electric');
  myCar.accelerate();
  myCar.accelerate();
  myCar.brake();
  print(myCar.speed); // 10
  print(taxi.speed);  // 0
}
```

### الإجابة والشرح

- Blueprint و Constructor — السطور 17–18 و 33–34 : زي المصنع بالظبط. القالب واحد، وكل مرة بنصنع عربية بندّيها مواصفاتها: اللون، والموديل، والفتيس، ونوع الوقود. وطلعلنا عربيتين مختلفتين من نفس القالب. والـ Constructor بيضمن إن مفيش عربية تتولد ناقصة.
- Composition (has-a) — السطور 14 و 18: العربية مش نوع من الموتورات، فما ورثتش من Engine . العربية عندها موتور، فاتعمل لوحده واتركّب جواها. ولو غيّرنا الموتور بعدين، العربية مش هتتهد.
- Abstraction — السطور 22–24 : السواق بيقول accelerate() بس. مايعرفش إن فيه موتور بيتحقن جوه، ولا محتاج يعرف. والتعقيد كله متخبي في injectPower . ده الـ interface البسيط اللي الكتاب بيتكلم عنه، والـ implementation مستخبي وراه.
- Data hiding — السطور 15 و 20: السرعة ليها getter بس، زي العداد. مفيش حد يكتب speed = 200 . السرعة بتتغير بس عن طريق البنزين والفرامل.
- Methods بتغيّر الـ State بقواعد — السطر 28: الفرامل مش هتخلي السرعة سالب. والقاعدة دي مكتوبة في مكان واحد، جوه العربية نفسها.
- Minimal interface: اللي ظاهر للي برا: المواصفات، والسرعة، والبنزين، والفرامل. والموتور نفسه private ، لأن محدش برا محتاجه.


## مثال 3 الكاشير 51 سطر · متوسط لكبير

**المطلوب:** اقرأ الكود وحدد مفاهيم OOP المطبقة، وأرقام السطور، وسبب وجود كل مفهوم.

```dart
abstract class Item {
  final String barcode;
  final String name;
  Item(this.barcode, this.name);
 
  double scan(); // every item MUST know its price
}
 
class PackagedItem extends Item {
  final double price;
  PackagedItem(super.barcode, super.name, this.price);
 
  @override
  double scan() => price;
}
 
class WeighedItem extends Item {
  final double pricePerKg;
  final double weightKg;
  WeighedItem(super.barcode, super.name, this.pricePerKg, this.weightKg);
 
  @override
  double scan() => pricePerKg * weightKg;
}
 
class DiscountedItem extends PackagedItem {
  final double discount;
  DiscountedItem(super.barcode, super.name, super.price, this.discount);
 
  @override
  double scan() => price - (price * discount);
}
  var myCar = Car('red', 'Tucson', true, 'petrol');
  var taxi = Car('black', 'Elantra', false, 'electric');
  double payment(List<Item> cart) {
    double total = 0;
    for (var item in cart) {
      total += item.scan(); // no "what type are you?"
    }
    return total;
  }
}
 
void main() {
  var cart = <Item>[
    PackagedItem('111', 'Milk', 40),
    WeighedItem('222', 'Tomatoes', 20, 1.5),
    DiscountedItem('333', 'Charger', 200, 0.25),
  ];
  print(Cashier().payment(cart)); // 220.0
}
```

### الإجابة والشرح

- Abstraction (Abstract class) — السطور 1–6 : Item فيه الجوهر بس: باركود، واسم، وسكان. وده العقد اللي الكتاب بيتكلم عنه: أي صنف عايز يدخل الكاشير لازم يلتزم بيه. وما ينفعش تكتب Item() لوحده، لأن مفيش حاجة في الدنيا اسمها "صنف" وخلاص.
- Inheritance (is-a) — السطور 9 و 17 و 26: اللبن is-a Item، والطماطم is-a Item. فكل واحد ورث الباركود والاسم من غير ما يكتبهم تاني، وزوّد اللي يخصه: سعر ثابت، أو سعر بالكيلو، أو خصم. ولاحظ إن DiscountedItem ورث من PackagedItem : صنف عليه عرض is-a صنف متغلّف.
- Polymorphism — السطور 37–38 : الكاشير بيبعت لكل صنف نفس الرسالة scan() ، وكل واحد بيرد بطريقته. والكاشير عمره ما سأل "انت لبن ولا طماطم؟".
- Substitution — السطور 35 و 45–48 : الـ payment مستنية Item ، وإحنا ادّيناها لبن وطماطم وشاحن. ينفع؟ أيوه، لأن كل واحد فيهم is-a Item. ولو السوبر ماركت ضاف نوع صنف جديد بكرة، الكاشير مش هيتغير ولا سطر.
- Encapsulation: كل صنف هو اللي عارف يحسب سعره. منطق الوزن جوه WeighedItem ، ومنطق الخصم جوه DiscountedItem ، مش متجمعين في if كبيرة عند الكاشير.


## مثال 4 سيستم البنك 87 سطر · كبير

**المطلوب:** اقرأ الكود وحدد مفاهيم OOP المطبقة، وأرقام السطور، وسبب وجود كل مفهوم.

```dart
class Transaction {
  final String type;
  final double amount;
  final DateTime date = DateTime.now();
  Transaction(this.type, this.amount);
}
 
class Account {
  final String number;
  String _ownerName;
  double _balance = 0;
  String _pin;
  final double _feeRate = 0.01;
  final List<Transaction> _history = [];
 
  Account(this.number, this._ownerName, this._pin);
 
  double get balance => _balance;          // read only
  String get ownerName => _ownerName;
 
  set ownerName(String newName) {
    if (newName.trim().isEmpty) return;    // validation
    _ownerName = newName;
  }
 
  void changePin(String oldPin, String newPin) {   // write only
    if (oldPin != _pin || newPin.length != 4) return;
    _pin = newPin;
  }
 
  void deposit(double amount) {
    if (amount <= 0) return;
  var myCar = Car('red', 'Tucson', true, 'petrol');
  var taxi = Car('black', 'Elantra', false, 'electric');
  }
 
  bool transfer(Account to, double amount) {
    double total = amount + (amount * _feeRate);
    if (total > _balance) return false;
    _balance -= total;
    to.deposit(amount);
    _history.add(Transaction(class="s">'transfer'
    return true;
  }
}
    PackagedItem('111', 'Milk', 40),
    WeighedItem('222', 'Tomatoes', 20, 1.5),
    DiscountedItem('333', 'Charger', 200, 0.25),
  final Account account;
  User(this.name, this.account);
 
  void showMenu();
}
 
class Customer extends User {
  Customer(super.name, super.account);
  @override
  void showMenu() => print('Deposit | Transfer | History');
}
 
abstract class Employee extends User {
  final String department;
  Employee(super.name, super.account, this.department);
}
 
class Teller extends Employee {
  Teller(super.name, super.account, super.department);
  @override
  void showMenu() => print('Serve customer | My account');
}
 
class HR extends Employee {
  HR(super.name, super.account, super.department);
  @override
  void showMenu() => print('Hire | Fire | Update employee | My account');
}
 
void main() {
  var users = <User>[
    Customer('Mona', Account('1001', 'Mona', '1234')),
    Teller('Ahmed', Account('2001', 'Ahmed', '0000'), 'Branch'),
    HR('Sara', Account('3001', 'Sara', '4321'), 'HR'),
  ];
  for (var u in users) {
    u.showMenu();
  }
}
```

### الإجابة والشرح

- Data hiding بـ getters و setters — السطور 10–14 و 18–28 : نفس سيناريو البنك اللي في الشرح بالظبط: الرصيد: getter بس (سطر 18). بيتغير عن طريق deposit و transfer بس. الـ PIN: مفيش getter خالص، وبيتغير بـ changePin بشروط (السطور 26–28 ). الاسم: getter و setter ، والـ setter بيرفض الاسم الفاضي (السطور 21–23 ). نسبة الرسوم وكشف العمليات: private ومالهمش ولا واحد.
- الرصيد: getter بس (سطر 18). بيتغير عن طريق deposit و transfer بس.
- الـ PIN: مفيش getter خالص، وبيتغير بـ changePin بشروط (السطور 26–28 ).
- الاسم: getter و setter ، والـ setter بيرفض الاسم الفاضي (السطور 21–23 ).
- نسبة الرسوم وكشف العمليات: private ومالهمش ولا واحد.
- Composition (has-a) — السطور 14 و 49: الحساب عنده كشف عمليات، واليوزر عنده حساب. واليوزر ما ورثش من الحساب، لأن العميل مش نوع من الحسابات.
- Inheritance (is-a) على مستويين — السطور 55 و 61 و 66 و 72: العميل is-a User، والموظف is-a User، وموظف الشباك والـ HR is-a Employee. والقسم موجود في Employee بس، لأن العميل مالوش قسم.
- Abstraction — السطور 47–52 : User و Employee مجردين. مفيش حد في البنك اسمه "يوزر" وخلاص. والعقد بيقول: أي يوزر لازم يعرف يعرض المنيو بتاعته.
- Polymorphism — السطور 84–85 : رسالة واحدة showMenu() ، وكل يوزر شاف المنيو بتاعته، من غير ولا if بتسأل "انت مين؟". وده بالظبط سؤال الـ Polymorphism اللي في تاسك 7-ج.
- Abstract interface — السطور 37–43 : اللي بيحوّل بيقول "حوّل المبلغ ده للحساب ده" وبس. حساب الرسوم، والتأكد من الرصيد، وتسجيل العملية، كل ده جوه. "وديني المطار" بالظبط.
- Messages بين Objects — السطر 41: حساب بيكلم حساب تاني: بيبعتله رسالة deposit ، والحساب التاني هو اللي بيقرر يقبلها إزاي.
