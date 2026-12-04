import 'package:library_project/components/my_elevated_button.dart';
import 'package:library_project/constants/myWidgets.dart';
import 'package:library_project/screens/signin_screen.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 191, 199, 213),
      body: SingleChildScrollView(
        child: Padding(
          padding: MyWidgets.edges(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image(
                    width: 150,
                    image: AssetImage("assets/library_logo.png"),
                  ),
                  Text(
                    "welcome",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 40,
                      fontWeight: FontWeight(1000),
                    ),
                  ),
                  Text(
                    "discover a world of book with us ",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight(500),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32),
              Column(
                children: [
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

              MyElevatedButton(text: "login", color: Colors.blue),
              SizedBox(height: 12),
              MyElevatedButton(
                text: "login",
                color: Colors.red,
                ontap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SigninScreen();
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
