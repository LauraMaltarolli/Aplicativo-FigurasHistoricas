import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  // 1. Chave para identificar e controlar nosso formulário
  final _formKey = GlobalKey<FormState>();
  
  // 2. Controladores para ler o texto dos campos
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  // 3. Foco para melhorar a navegação entre os campos com o teclado
  final _emailFocusNode = FocusNode();
  final _messageFocusNode = FocusNode();
  
  void _submitForm() {
    // Acessa o estado do formulário através da GlobalKey e dispara a validação.
    final isValid = _formKey.currentState?.validate() ?? false;

    if (isValid) {
      // Se o formulário for válido, esconde o teclado
      FocusScope.of(context).unfocus();

      // Mostra uma mensagem de sucesso
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Formulário enviado com sucesso!'),
          backgroundColor: Colors.green,
        ),
      );
      
      // Limpa os campos após o envio
      _formKey.currentState?.reset();
      _nameController.clear();
      _emailController.clear();
      _messageController.clear();
    }
  }

  @override
  void dispose() {
    // É importante limpar os controladores e focus nodes para evitar vazamento de memória
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    _emailFocusNode.dispose();
    _messageFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Fale Conosco',
          style: GoogleFonts.poppins(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey, // Associando a chave ao nosso formulário
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Envie sua mensagem',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              
              // CAMPO DE NOME (TextFormField)
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nome',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) {
                  // Pula para o próximo campo ao pressionar "next" no teclado
                  FocusScope.of(context).requestFocus(_emailFocusNode);
                },
                // VALIDAÇÃO do campo de nome
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor, digite seu nome.';
                  }
                  if (value.trim().length < 2) {
                    return 'O nome deve ter pelo menos 2 caracteres.';
                  }
                  return null; // Retornar null significa que a validação passou
                },
              ),
              const SizedBox(height: 16),

              // CAMPO DE EMAIL (TextFormField)
              TextFormField(
                controller: _emailController,
                focusNode: _emailFocusNode,
                decoration: const InputDecoration(
                  labelText: 'E-mail',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_messageFocusNode);
                },
                // VALIDAÇÃO do campo de email
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor, digite seu e-mail.';
                  }
                  // Regex simples para verificar o formato do email
                  if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                    return 'Por favor, digite um e-mail válido.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // CAMPO DE MENSAGEM (Opcional, sem validação)
              TextFormField(
                controller: _messageController,
                focusNode: _messageFocusNode,
                decoration: const InputDecoration(
                  labelText: 'Sua Mensagem (opcional)',
                  prefixIcon: Icon(Icons.message_outlined),
                  border: OutlineInputBorder(),
                ),
                maxLines: 4, // Permite que o campo tenha várias linhas
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 32),
              
              // BOTÃO DE ENVIO
              ElevatedButton.icon(
                onPressed: _submitForm,
                icon: const Icon(Icons.send),
                label: const Text('Enviar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}