import 'package:flutter/material.dart';

void main() => runApp(const MarronyVirtualApp());

class MarronyVirtualApp extends StatelessWidget {
  const MarronyVirtualApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Marrony Virtual',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6D3B22)),
          scaffoldBackgroundColor: const Color(0xFFF8F5F1),
          useMaterial3: true,
        ),
        home: const HomePage(),
      );
}

class VirtualCountry {
  final String country;
  final String flag;
  final String dialCode;
  final String note;
  const VirtualCountry(this.country, this.flag, this.dialCode, this.note);
}

const countries = <VirtualCountry>[
  VirtualCountry('Estados Unidos', '🇺🇸', '+1', 'Disponibilidade mediante fornecedor'),
  VirtualCountry('Reino Unido', '🇬🇧', '+44', 'Disponibilidade mediante fornecedor'),
  VirtualCountry('Canadá', '🇨🇦', '+1', 'Disponibilidade mediante fornecedor'),
  VirtualCountry('Portugal', '🇵🇹', '+351', 'Disponibilidade mediante fornecedor'),
  VirtualCountry('Brasil', '🇧🇷', '+55', 'Disponibilidade mediante fornecedor'),
  VirtualCountry('França', '🇫🇷', '+33', 'Disponibilidade mediante fornecedor'),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const supportNumber = '+244946717354';
  static const serviceFee = 250;

  void contactSupport(BuildContext context, VirtualCountry country) {
    final message = Uri.encodeComponent(
      'Olá! Gostaria de consultar a disponibilidade de um número virtual para ${country.country} (${country.dialCode}).',
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Pedido preparado. Contacte o suporte: +244 946 717 354')),
    );
    // O envio externo deve ser integrado e confirmado pelo utilizador.
    debugPrint('https://wa.me/$supportNumber?text=$message');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Marrony Virtual', style: TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF452719), Color(0xFF8A5130)]),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Números virtuais internacionais', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Escolha um país e consulte a disponibilidade de números.', style: TextStyle(color: Colors.white70)),
              ]),
            ),
            const SizedBox(height: 20),
            const Text('Escolha o país', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            for (final item in countries)
              Card(
                child: ListTile(
                  leading: Text(item.flag, style: const TextStyle(fontSize: 29)),
                  title: Text(item.country, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text('${item.dialCode} • ${item.note}'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => contactSupport(context, item),
                ),
              ),
            const SizedBox(height: 14),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Taxa de serviço', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 5),
                  Text('250 Kz por cada número comprado com sucesso. A taxa é apresentada após a confirmação da compra.'),
                ]),
              ),
            ),
            const SizedBox(height: 8),
            const Center(child: Text('Suporte: +244 946 717 354', style: TextStyle(fontWeight: FontWeight.w600))),
            const SizedBox(height: 6),
            const Text('Nota: este projeto é uma base inicial. A venda e ativação de números reais exige integração com um fornecedor legítimo e confirmação de disponibilidade.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ),
      );
}
