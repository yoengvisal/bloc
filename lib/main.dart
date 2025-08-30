
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/encrypt_cubit.dart';
import 'bloc/login_bloc.dart';
import 'bloc/login_event.dart';
import 'bloc/login_state.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<EncryptCubit>(create: (_) => EncryptCubit()),
        BlocProvider<LoginBloc>(create: (_) => LoginBloc()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
  home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state.isSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Login Success!')),
              );
            } else if (state.isFailure && state.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage!)),
              );
            }
          },
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  onChanged: (value) => context.read<LoginBloc>().add(LoginUsernameChanged(value)),
                  decoration: InputDecoration(
                    labelText: 'Username',
                    errorText: state.isUsernameValid ? null : 'Username required',
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  onChanged: (value) => context.read<LoginBloc>().add(LoginPasswordChanged(value)),
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    errorText: state.isPasswordValid ? null : 'Password min 6 chars',
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: state.isSubmitting
                        ? null
                        : () => context.read<LoginBloc>().add(LoginSubmitted()),
                    child: state.isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Text('Login'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controller = TextEditingController();
  String? _encrypted;
  String? _decrypted;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter text to encrypt',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    context.read<EncryptCubit>().encryptText(_controller.text);
                  },
                  child: const Text('Encrypt'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _encrypted == null
                      ? null
                      : () {
                          context.read<EncryptCubit>().decryptText(_encrypted!);
                        },
                  child: const Text('Decrypt'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            BlocConsumer<EncryptCubit, EncryptState>(
              listener: (context, state) {
                if (state is EncryptSuccess) {
                  setState(() {
                    _encrypted = state.encryptedText;
                  });
                } else if (state is DecryptSuccess) {
                  setState(() {
                    _decrypted = state.decryptedText;
                  });
                } else if (state is EncryptError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.message)),
                  );
                }
              },
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_encrypted != null) ...[
                      const Text('Encrypted:', style: TextStyle(fontWeight: FontWeight.bold)),
                      SelectableText(_encrypted!),
                      const SizedBox(height: 16),
                    ],
                    if (_decrypted != null) ...[
                      const Text('Decrypted:', style: TextStyle(fontWeight: FontWeight.bold)),
                      SelectableText(_decrypted!),
                    ],
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
