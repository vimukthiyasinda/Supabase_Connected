import 'package:flutter/material.dart';
import 'package:macdonalds/sec.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UpdatePage extends StatelessWidget {
  final int id;
  final String name;
  final String subject;

  const UpdatePage({super.key,
    required this.id,
    required this.name, 
    required this.subject
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Update page."),
        backgroundColor: const Color.fromARGB(255, 220, 178, 28),
      ),
      body: UpdateBody(id: id, name: name, subject: subject,),
    );
  }
} 
class UpdateBody extends StatefulWidget {
  final int id;
  final String name;
  final String subject;
  const UpdateBody({super.key,
    required this.id,
    required this.name, 
    required this.subject
    });

  @override
  State<UpdateBody> createState() => _UpdateBodyState();
}

class _UpdateBodyState extends State<UpdateBody> {
  late TextEditingController newnameController = TextEditingController();
  late TextEditingController newsubjectController = TextEditingController();

  @override
  void initState(){
    super.initState();
    newnameController = TextEditingController(text: widget.name);
    newsubjectController = TextEditingController(text: widget.subject);
  }
  Future<void> updateData() async{
    if(newnameController.text.isEmpty) return;

  await Supabase.instance.client
    .from("Test")
    .update({
      'name': newnameController.text,
      'subject': newsubjectController.text
    })
    .eq('id', widget.id);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          TextField(controller: newnameController,
          decoration: InputDecoration(hintText: "Enter New Name.",
          border: OutlineInputBorder()),
          ),
          SizedBox(height: 10,),
      
          TextField(controller: newsubjectController,
          decoration: InputDecoration(hintText: "Enter New subject.",
          border: OutlineInputBorder()),
          ),
          Column(children: [
            ElevatedButton(onPressed: updateData, child: Text("Update"))
          ],)
        ],
      ),
    );
  }
}