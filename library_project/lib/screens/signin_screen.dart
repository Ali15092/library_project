import 'package:library_project/components/my_elevated_button.dart';
import 'package:material_ui/material_ui.dart';

class SigninScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 191, 199, 213),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 45,
            right: 20,
            left: 20,
            bottom: 16,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 32),
              Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.face),
                      label: Text("full name"),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.phone_android),
                      label: Text("Number"),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.password),
                      label: Text("Password"),
                    ),
                  ),
                  SizedBox(height: 64),
                ],
              ),

              SizedBox(height: 12),
              MyElevatedButton(text: "sign in", color: Colors.blue),
              SizedBox(height: 12),
              MyElevatedButton(
                text: "return to log in page",
                textColor: Colors.black,
                ontap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
        physics: ScrollPhysics.neverScrollable(),
      ),
    );
  }
}
