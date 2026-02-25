import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';
import 'course_list_screen.dart';


class RegisterScreen extends StatefulWidget {
@override
_RegisterScreenState createState() => _RegisterScreenState();
}


class _RegisterScreenState extends State<RegisterScreen> {
final _emailController = TextEditingController();
final _passwordController = TextEditingController();
bool _loading = false;
String? _error;


@override
Widget build(BuildContext context) {
final auth = Provider.of<AuthService>(context);
return Scaffold(
appBar: AppBar(title: Text('Register')),
body: Padding(
padding: const EdgeInsets.all(16.0),
child: Column(
children: [
TextField(controller: _emailController, decoration: InputDecoration(labelText: 'Email')),
TextField(controller: _passwordController, decoration: InputDecoration(labelText: 'Password'), obscureText: true),
SizedBox(height: 12),
if (_error != null) Text(_error!, style: TextStyle(color: Colors.red)),
ElevatedButton(
onPressed: _loading ? null : () async {
setState(() { _loading = true; _error = null; });
try {
await auth.register(_emailController.text.trim(), _passwordController.text.trim());
Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => CourseListScreen()));
} catch (e) {
setState(() { _error = e.toString(); });
} finally { setState(() { _loading = false; }); }
},
child: _loading ? CircularProgressIndicator(color: Colors.white) : Text('Register'),
),
],
),
),
);
}
}