import 'package:attendence_management_system/pages/attendencepages/attendencedropdownpage2.dart';
import 'package:attendence_management_system/widgets/dropDownWidget.dart';
import 'package:attendence_management_system/utils/names.dart';
import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';

class AttendenceDropdownPage1 extends StatefulWidget {
  const AttendenceDropdownPage1({ Key? key }) : super(key: key);

  @override
  _AttendenceDropdownPage1State createState() => _AttendenceDropdownPage1State();
}

class _AttendenceDropdownPage1State extends State<AttendenceDropdownPage1> {
  @override
  Widget build(BuildContext context) {
        // String programdropdownValue = Program[0];
        // String branchdropdownValue = Branch[0];
        // String schooldropdownValue = School[0];
        // String semdropdownValue = Semester[0];
        // String yeardropdownValue = CollegeYear[0];
           
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: new ListView(
          physics: BouncingScrollPhysics(),
          children: [
            Center(
                  child: Image.asset('assets/Logo_Login_Page.png'),
                ),
                const SizedBox(
                height: 30,
              ),
              Center(child: Text("Attendence Management System",style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500,color: Colors.grey),)),
              const SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [SizedBox(height: 30,),
                          dropdown(DropdownValue: programdropdownValue, Hint: "Program", sTring: Program ,),SizedBox(height: 20,),
                          dropdown(DropdownValue: schooldropdownValue,Hint: "School",sTring: School),SizedBox(height: 20,),
                          dropdown(DropdownValue: branchdropdownValue,sTring: Branch,Hint: "Branch"),SizedBox(height: 20,),
                          dropdown(DropdownValue: yeardropdownValue,sTring: CollegeYear,Hint:"Year"),SizedBox(height: 20,),
                          // dropdownButton(batchdropdownValue,Batch,"Batch"),
                          SizedBox(height: 35,),
                          ElevatedButton(
                            onPressed: (){
                              Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => AttendenceDropdownpage2()),);
                            }, child: Text("Next"),
                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(300,60),
                            backgroundColor: Colors.grey[100],
                            foregroundColor: Colors.black,
                            elevation: 10,
                            textStyle: TextStyle(fontSize: 20)
                          ),
                          ElevatedButton(
                            onPressed: () async {
                              await generateAndDownloadPDF();
                            },
                            child: Text('Generate Report'),
                          )
                        ],
                      ),
                      // DropdownButton<String>(     
                      //   isExpanded: true,
                      //   value: dropdownValue,
                      //   icon: const Icon(Icons.keyboard_arrow_down_outlined),
                      //   elevation: 16,
                      //   style: const TextStyle(color: Colors.black),
                      //   // underline: Container(
                      //   //     height: 2,
                      //   // color: Colors.black),
                      //   onChanged: (String? newValue) {
                      //     setState(() {
                      //       dropdownValue = newValue!;
                      //     });
                      //   },
                      //   items: <String>['One', 'Two', 'Free', 'Four']
                      //       .map<DropdownMenuItem<String>>((String value) {
                      //     return DropdownMenuItem<String>(
                      //       value: value,
                      //       child: Text(value),
                      //     );
                      //   }).toList(),
                      // ),
              ),
                ]
            ),
        ),
      
    );
  }

  Future<void> generateAndDownloadPDF() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) => pw.Center(
          child: pw.Text('Attendance Report', style: pw.TextStyle(fontSize: 24)),
        ),
      ),
    );

    try {
      // Get temporary directory to save the PDF
      final directory = await getTemporaryDirectory();
      final file = File("${directory.path}/AttendanceReport.pdf");
      await file.writeAsBytes(await pdf.save());
      print("PDF saved at: ${file.path}");
      
      // Share the PDF file
      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'Attendance Report',
      );
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('PDF generated and ready to share!')),
        );
      }
    } catch (e) {
      print("Error saving PDF: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error generating PDF: $e')),
        );
      }
    }
  }
}