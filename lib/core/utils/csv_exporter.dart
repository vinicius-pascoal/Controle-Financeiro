import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class CsvExporter {
  static Future<void> exportTransactionsToCsv(
    List<Map<String, dynamic>> transactions,
  ) async {
    if (transactions.isEmpty) {
      throw Exception('Nenhuma transação para exportar');
    }

    // Criar cabeçalho CSV
    List<List<dynamic>> csvData = [
      ['Título', 'Valor', 'Tipo', 'Categoria', 'Data']
    ];

    // Adicionar dados das transações
    for (var transaction in transactions) {
      csvData.add([
        transaction['title'],
        transaction['amount'],
        transaction['type'] == 'income' ? 'Entrada' : 'Saída',
        transaction['category'],
        transaction['date'],
      ]);
    }

    // Converter para formato CSV
    String csv = const ListToCsvConverter().convert(csvData);

    // Obter diretório temporário
    final directory = await getTemporaryDirectory();
    final path =
        '${directory.path}/transacoes_${DateTime.now().millisecondsSinceEpoch}.csv';

    // Salvar arquivo
    final file = File(path);
    await file.writeAsString(csv);

    // Compartilhar arquivo
    await Share.shareXFiles(
      [XFile(path)],
      text: 'Exportação de Transações Financeiras',
    );
  }
}
