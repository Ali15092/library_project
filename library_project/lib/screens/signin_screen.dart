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
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: const Color.fromARGB(255, 43, 102, 203),
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("sign in"),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("return to log in page"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
