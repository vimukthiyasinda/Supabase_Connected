import 'package:flutter/material.dart';
import 'sec.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


void main() async{
   WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://kujjxdzbsxngfkqzjgkr.supabase.co',
    anonKey: 'sb_publishable_TyOF4I5TVgr4of47iz7b_Q_KAmSwutg',
  );
  runApp(MaterialApp(
    home: MyWidget()
    ));
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("data")),
      body: appBody(),
    );
  }
}

class appBody extends StatefulWidget {
  const appBody({super.key});

  @override
  State<appBody> createState() => _appBodyState();
}

class _appBodyState extends State<appBody> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController subjectcontroller = TextEditingController();

  Future<void> insertData() async{
    if (namecontroller.text.isEmpty || subjectcontroller.text.isEmpty) return;

    await Supabase.instance.client
    .from("Test")
    .insert({
      'name' :namecontroller.text,
      'subject':subjectcontroller.text,
    });
    namecontroller.clear();
    subjectcontroller.clear();
  }

  Future<void> viewData() async{
  setState(() {
       Navigator.push(context, MaterialPageRoute(
        builder: (context)=>sec(name : namecontroller.text, subject : subjectcontroller.text)));
  });
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(20)),
        
              child: Column(
                children: [
                  TextField(controller: namecontroller,
                  decoration: InputDecoration(
                    labelText: "Enter Name",
                    border: OutlineInputBorder(),
                  ),
                  ),
                  SizedBox(height: 10,),
                  TextField(
                    controller: subjectcontroller,
                    decoration: InputDecoration(
                      labelText: "Enter Subject",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
          ),
        ),
        Row(
          children: [
            ElevatedButton(onPressed: insertData, child:  Text("Save")),
            ElevatedButton(onPressed: viewData, child:  Text("View")),
          ],
        )
      ],
    );
}
}

/*import 'package:flutter/material.dart';
import 'sec.dart';

void main() {
  runApp(MaterialApp(home: MyWidget()));
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("data")),
      body: appBody(),
    );
  }
}

class appBody extends StatefulWidget {
  const appBody({super.key});

  @override
  State<appBody> createState() => _appBodyState();
}

class _appBodyState extends State<appBody> {
  TextEditingController distancecontroller = TextEditingController();
  TextEditingController Ratecontroller = TextEditingController();
  TextEditingController Tipcontroller = TextEditingController();

  double basefare = 0;
  double commission = 0;

  void calculate(){
    double distance = double.tryParse(distancecontroller.text)??0;
    double rate = double.tryParse(Ratecontroller.text)??0;
    setState(() {
      basefare = distance * rate;
      commission = basefare *0.02; 
    });
    
  }

  void gotosecpage(){
    double tip = double.tryParse(Tipcontroller.text)??0;

    double finalEarning = (basefare - commission) + tip;
    setState(() {
      
    });
    Navigator.push(context, MaterialPageRoute(builder: (context)=>sec(finalEarning: finalEarning,)));
  }
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Image.asset("asset/ad.png"),

          Column(
            children: [
              Card(
                shadowColor: Colors.amber,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(20),
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: distancecontroller,
                      decoration: InputDecoration(
                        labelText: "Distance (km)",
                        border: OutlineInputBorder(),
                      ),
                    ),
SizedBox(height: 10,),
                    TextField(
                      controller: Ratecontroller,
                      decoration: InputDecoration(
                        labelText: "Rate per km",
                        border: OutlineInputBorder(),
                      ),
                    ),
SizedBox(height: 10,),
                    TextField(controller: Tipcontroller,
                    decoration: InputDecoration(
                      labelText: "Tip Amount",
                      border: OutlineInputBorder(),
                    ),
                    ),
                  ],
                ),
              ),

              Card(shadowColor: Colors.amber,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(20)),
              
                child: Column(
                  children: [
                    Text("Base Fare:                ${basefare}"),
                    Text("Platform Commission(2%)   ${commission}"),
                  ],
                ),
              ),
            ],
          ),

          Row(
            children: [
              ElevatedButton(onPressed: calculate, 
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber), child: Text("Calculate Earnings")),

              ElevatedButton(onPressed: gotosecpage, child: Text("View Final Earning")),
            ],
          )
        ],
      ),
    );
  }
}
*/
/*
import 'package:flutter/material.dart';
import 'sec.dart';

void main() {
  runApp(MaterialApp(
    home: MyApp(),
    ) );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        title: Text("Travel App",
        style: TextStyle(
          fontSize: 14,
          color: Colors.black,
        ),
        ),
      ),
      body: AppBody(),
    );
  }
}

class AppBody extends StatefulWidget {
  const AppBody({super.key});

  @override
  State<AppBody> createState() => _AppBodyState();
}

class _AppBodyState extends State<AppBody> {
  TextEditingController Distancecontroller =TextEditingController();
  TextEditingController Ratecontroller = TextEditingController();
  TextEditingController Tipcontroller = TextEditingController();

  double baseFare = 0;
  double commission = 0;

 void CalculateEarnings(){

  double distance = double.tryParse(Distancecontroller.text) ?? 0;
  double rate = double.tryParse(Ratecontroller.text) ?? 0;

  setState(() {
    baseFare = distance * rate;
    commission = baseFare * 0.02;
  });
 }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Center(
        child: Column(
              children: [
                Image.asset("assets/ad.png", width: 300,height: 200,),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Card(shadowColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(14),
                      ),
                      child: Column(
                        children: [
                          TextField(controller: Distancecontroller,
                          decoration: InputDecoration(
                            labelText: "Distance (km)",
                            border: OutlineInputBorder(),
                          ),
                          ),
                          SizedBox(height:10),
                          TextField(controller: Ratecontroller,
                          decoration: InputDecoration(
                            labelText: "Rate per km (Rs)",
                            border: OutlineInputBorder(),
                          ),  
                          ),
                          SizedBox(height: 10,),

                          TextField(
                            controller: Tipcontroller,
                            decoration: InputDecoration(
                              labelText: "Tip Amount(Optional)",
                              border: OutlineInputBorder(),
                            ),
                            ),
                        ],
                      ),
                      ),

                      SizedBox(height: 20,),

                      Card(
                        shadowColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(14)),
                          child: Column(
                            children: [
                              Text("Base Fare ${baseFare}",),
                              Text("Platform Commission(2%) ${commission}")
                            ],
                          ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(onPressed: CalculateEarnings, child: Text("Calculate earnings"),),
                          ElevatedButton(onPressed: (){
                            
                            double tip = double.tryParse(Tipcontroller.text) ?? 0;

                            Navigator.push(context, MaterialPageRoute(
                              builder: (context)=> second(baseFair: baseFare, commission: commission, tip: tip,)));}, child: Text("Viwe Final Earning")),
                        ],
                      )
                  ],
                )
              ],
            ),
        ),
      );
  }
}


import 'package:flutter/material.dart';
import 'sec.dart';

void main() {
  runApp(MaterialApp(
    home: MyApp(),
    ));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text("data",
        style: TextStyle(fontSize: 15,
        fontWeight: FontWeight.bold),
        ),
      ),
      body: appBody(),
    );
  }
}

class appBody extends StatefulWidget {
  const appBody({super.key});

  @override
  State<appBody> createState() => _appBodyState();
}

class _appBodyState extends State<appBody> {
  TextEditingController num1controller = TextEditingController();
  TextEditingController num2controller = TextEditingController();
  TextEditingController mulcontroller = TextEditingController();
  TextEditingController devcontroller = TextEditingController();

  double num1 =0;
  double num2 =0;
  double result = 0;

  
  void add(){
    double num1 = double.tryParse(num1controller.text)??0;
    double num2 = double.tryParse(num2controller.text)??0;

    setState(() {
      result = num1+num2;
    });
  }

  void min(){
    double num1 = double.tryParse(num1controller.text)??0;
    double num2 = double.tryParse(num2controller.text)??0;

    setState(() {
      result = num1-num2;
    });
  }

  void mul(){
    double num1 = double.tryParse(num1controller.text)??0;
    double num2 = double.tryParse(num2controller.text)??0;

    setState(() {
      result = num1*num2;
    });
  }

  void dev(){
    double num1 = double.tryParse(num1controller.text)??0;
    double num2 = double.tryParse(num2controller.text)??0;

    setState(() {
      result = num1/num2;
    });
  }

  void goSecpage(){
    double finalresult = result;
    num1controller.clear();
    num2controller.clear();
    setState(() {
      result=0;
    });

    Navigator.push(context, MaterialPageRoute(builder: (context)=>sec(result: finalresult,)));
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child:Column(
        children: [
          Image.asset("asset/ad.png", height: 200, width: 300,),

          Column(
            children: [
              TextField(
                controller: num1controller,
                decoration: InputDecoration(
                  labelText: "Number 1",
                  border: OutlineInputBorder(),
                ),
              ),
SizedBox(height: 5,),
              TextField(
                controller: num2controller,
                decoration: InputDecoration(
                  labelText: "Number 2",
                  border: OutlineInputBorder(),
                ),
                ),
            ],
          ),
          Row(
            children: [
              ElevatedButton(onPressed: add , child: Text("add")),

              ElevatedButton(onPressed: min, child: Text("min")),

              ElevatedButton(onPressed: mul, child: Text("mul")),

              ElevatedButton(onPressed: dev, child: Text("dev")),
            ],

          ),

           Text("Result is: $result"),

          Column(
            children: [

              ElevatedButton(onPressed: goSecpage, child: Text("Calculate"))
            ],
          )
        ],
      ),
    );
  }
}
*/
