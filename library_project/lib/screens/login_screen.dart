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
          padding: const EdgeInsets.only(
            top: 45,
            right: 20,
            left: 20,
            bottom: 16,
          ),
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

              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: const Color.fromARGB(255, 43, 102, 203),
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("log in"),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SigninScreen();
                      },
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: const Color.fromARGB(255, 205, 44, 44),
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("sign in"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
