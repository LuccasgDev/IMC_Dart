import 'dart:io';

import 'package:imc_dart/models/imc.dart';

void main() {
  try {
    print('=== Cálculo de IMC ===');

    stdout.write('Digite seu nome: ');
    String nome = stdin.readLineSync()!;

    stdout.write('Digite seu peso (kg): ');
    double peso = double.parse(stdin.readLineSync()!);

    stdout.write('Digite sua altura (m): ');
    double altura = double.parse(stdin.readLineSync()!);

    if (peso <= 0 || altura <= 0) {
      throw Exception('Peso e altura devem ser maiores que zero.');
    }

    Pessoa pessoa = Pessoa(nome: nome, peso: peso, altura: altura);

    double imc = pessoa.calcularIMC();
    String classificacao = pessoa.classificacaoIMC(imc);

    print('\nResultado:');
    print('Nome: ${pessoa.nome}');
    print('IMC: ${imc.toStringAsFixed(2)}');
    print('Classificação: $classificacao');
  } on FormatException {
    print('❌ Erro: Digite apenas números válidos para peso e altura.');
  } catch (e) {
    print('❌ Erro: ${e.toString()}');
  }
}
