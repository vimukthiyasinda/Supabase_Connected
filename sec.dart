import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'update.dart';
class sec extends StatefulWidget {
  final String name;
  final String subject;

  const sec({super.key, required this.name, required this.subject});

  @override
  State<sec> createState() => _secState();
}

class _secState extends State<sec> {  
  List Data = [];
  bool isloading = true;

  @override
  void initState(){
     super.initState();
     fetchData();
  }

//view Data function
  Future<void> fetchData() async{
    final response = await Supabase.instance.client
    .from("Test")
    .select()
    .order('id', ascending: false);
   
    setState(() {
      Data = response;
      isloading = false;
    });
  }

//Delete function
  Future<void> deleteData(int id) async{
    await Supabase.instance.client
    .from('Test')
    .delete()
    .eq('id', id);

    fetchData();
  }
 
  @override
  Widget build(BuildContext context) {
    if(isloading){
      return const Center(child: CircularProgressIndicator(),);
    }
    if(Data.isEmpty){
      return const Center(child: Text("Data Not Found.."),);
    }
    return ListView.builder(
      itemCount: Data.length,
      itemBuilder: (context, index){
        return Card(
          child: ListTile(
            leading: Icon(Icons.person),
            title: Text(Data[index]['name']),
            subtitle: Text(Data[index]['subject']),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context)=>UpdatePage( 
                      id:Data[index]['id'],
                      name: Data[index]['name'],
                      subject: Data[index]['subject'],
                    ) 
                    ));
                }, icon: Icon(Icons.edit)),

                IconButton(onPressed: (){
                  deleteData(Data[index]['id']);
                }, icon: Icon(Icons.delete)),
              ],
            ),
          ),
        );
      }
      );
  }
}
/*import 'package:flutter/material.dart';

class second extends StatelessWidget {
  final double baseFair;
  final double commission;
  final double tip;

  const second({super.key, 
  required this.baseFair,
  required this.commission,
  required this.tip
  });

  @override
  Widget build(BuildContext context) {
    double finalEarning = (baseFair + commission + tip);
    return Center(
      child: Column(
          children: [
            Card(
              shadowColor: Colors.black,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(14)),
                child: Column(
                  children: [
                    Text("Earnings: ${finalEarning}"),
                  ],
                ),
            )
          ],
      ),
    );
  }
}


import 'package:flutter/material.dart';

class sec extends StatelessWidget {
  final double result;

  const sec({super.key,required this.result});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text("Result: ${result}")
        ],
      ),
    );
  }
}
*/