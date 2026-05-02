import 'dart:math';

import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart' as mobx;

class Produto {
  final String nome;
  final int desconto;
  final bool freteGratis;
  final String imagem;
  final Color corImagem;

  Produto({
    required this.nome,
    required this.desconto,
    required this.freteGratis,
    required this.imagem,
    required this.corImagem,
  });
}

class BannerPromo {
  final String titulo;
  final String subtitulo;
  final String textoDestaque;
  final Color cor1;
  final Color cor2;
  final IconData icone;
  final int estilo;

  BannerPromo({
    required this.titulo,
    required this.subtitulo,
    required this.textoDestaque,
    required this.cor1,
    required this.cor2,
    required this.icone,
    required this.estilo,
  });
}

class AtalhoHome {
  final String nome;
  final IconData icone;
  final Color cor;
  final Color corFundo;

  AtalhoHome({
    required this.nome,
    required this.icone,
    required this.cor,
    required this.corFundo,
  });
}

class LojaStore {
  mobx.ObservableList<double> precosProdutos = mobx.ObservableList<double>();
  late mobx.Action acaoRandomizarPrecos;

  LojaStore() {
    acaoRandomizarPrecos = mobx.Action(() {
      precosProdutos.clear();

      for (int i = 0; i < produtos.length; i++) {
        double preco = (100 + Random().nextInt(900)).toDouble();
        precosProdutos.add(preco);
      }
    });

    randomizarPrecos();
  }

  void randomizarPrecos() {
    acaoRandomizarPrecos();
  }
}

double calcularPreco(double precoOriginal, int desconto) {
  double valorDesconto = precoOriginal * desconto / 100;
  return precoOriginal - valorDesconto;
}

String formatarPreco(double valor) {
  String texto = valor.toStringAsFixed(2).replaceAll('.', ',');
  List<String> partes = texto.split(',');
  String inteiro = partes[0];
  String decimal = partes[1];
  String inteiroFormatado = '';
  int contador = 0;

  for (int i = inteiro.length - 1; i >= 0; i--) {
    inteiroFormatado = inteiro[i] + inteiroFormatado;
    contador++;
    if (contador == 3 && i != 0) {
      inteiroFormatado = '.$inteiroFormatado';
      contador = 0;
    }
  }

  return 'R\$ $inteiroFormatado,$decimal';
}

List<String> categorias = [
  'Tudo',
  'Moda',
  'Beleza',
  'Celulares',
  'Veiculos',
  'Lar',
  'Computacao',
];

List<BannerPromo> bannersPrincipais = [
  BannerPromo(
    titulo: '5.5 eletronicos',
    subtitulo: 'Celulares, audio e acessorios em destaque',
    textoDestaque: 'ate 55% OFF',
    cor1: const Color(0xFFFFD54F),
    cor2: const Color(0xFFFF8F00),
    icone: Icons.phone_android,
    estilo: 1,
  ),
  BannerPromo(
    titulo: 'mercado casa',
    subtitulo: 'Sofa, cadeira e decoracao para renovar',
    textoDestaque: 'cupom na primeira compra',
    cor1: const Color(0xFF1976D2),
    cor2: const Color(0xFF64B5F6),
    icone: Icons.home,
    estilo: 2,
  ),
  BannerPromo(
    titulo: 'moda e beleza',
    subtitulo: 'Looks, kits e autocuidado com desconto',
    textoDestaque: 'compra do mes',
    cor1: const Color(0xFF26A69A),
    cor2: const Color(0xFF80CBC4),
    icone: Icons.local_offer,
    estilo: 3,
  ),
  BannerPromo(
    titulo: 'ofertas relampago',
    subtitulo: 'Precos que mudam rapido no carrinho',
    textoDestaque: 'toque e atualize',
    cor1: const Color(0xFF5E35B1),
    cor2: const Color(0xFF9575CD),
    icone: Icons.shopping_cart,
    estilo: 1,
  ),
];

List<BannerPromo> bannersCarrossel = [
  bannersPrincipais[3],
  bannersPrincipais[0],
  bannersPrincipais[1],
  bannersPrincipais[2],
  bannersPrincipais[3],
  bannersPrincipais[0],
];

List<AtalhoHome> atalhosHome = [
  AtalhoHome(
    nome: 'Pix',
    icone: Icons.account_circle,
    cor: const Color(0xFF00A650),
    corFundo: const Color(0x1F00A650),
  ),
  AtalhoHome(
    nome: 'Ofertas',
    icone: Icons.local_offer,
    cor: const Color(0xFF3483FA),
    corFundo: const Color(0x1F3483FA),
  ),
  AtalhoHome(
    nome: 'Afiliados',
    icone: Icons.card_giftcard,
    cor: const Color(0xFF7B1FA2),
    corFundo: const Color(0x1F7B1FA2),
  ),
  AtalhoHome(
    nome: 'Mercado Play',
    icone: Icons.play_arrow,
    cor: const Color(0xFFE53935),
    corFundo: const Color(0x1FE53935),
  ),
  AtalhoHome(
    nome: 'Cupons',
    icone: Icons.confirmation_number,
    cor: const Color(0xFFFF6D00),
    corFundo: const Color(0x1FFF6D00),
  ),
  AtalhoHome(
    nome: 'Lojas',
    icone: Icons.store,
    cor: const Color(0xFF2E7D32),
    corFundo: const Color(0x1F2E7D32),
  ),
];

List<Produto> produtos = [
  Produto(
    nome: 'Fone bluetooth com caixa e microfone',
    desconto: 55,
    freteGratis: true,
    imagem:
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=900',
    corImagem: const Color(0xFFE3F2FD),
  ),
  Produto(
    nome: 'Smartwatch esportivo com tela grande',
    desconto: 38,
    freteGratis: true,
    imagem:
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=900',
    corImagem: const Color(0xFFF3E5F5),
  ),
  Produto(
    nome: 'Cafeteira eletrica compacta para cozinha',
    desconto: 32,
    freteGratis: false,
    imagem:
        'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=900',
    corImagem: const Color(0xFFFFF3E0),
  ),
  Produto(
    nome: 'Tenis casual confortavel para o dia a dia',
    desconto: 28,
    freteGratis: true,
    imagem:
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=900',
    corImagem: const Color(0xFFE8F5E9),
  ),
  Produto(
    nome: 'Notebook leve para estudo e trabalho',
    desconto: 18,
    freteGratis: true,
    imagem:
        'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=900',
    corImagem: const Color(0xFFEDE7F6),
  ),
  Produto(
    nome: 'Kit skincare com hidratante e limpeza facial',
    desconto: 35,
    freteGratis: false,
    imagem:
        'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=900',
    corImagem: const Color(0xFFFCE4EC),
  ),
];

class BannerPrincipal extends StatelessWidget {
  final BannerPromo banner;

  const BannerPrincipal({super.key, required this.banner});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [banner.cor1, banner.cor2],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: const Color.fromRGBO(255, 255, 255, 0.10),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 18,
            top: 18,
            child: Icon(
              banner.icone,
              size: 38,
              color: const Color.fromRGBO(255, 255, 255, 0.92),
            ),
          ),
          if (banner.estilo == 1)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(255, 255, 255, 0.92),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'PROMO 5.5',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    banner.titulo.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: 210,
                    child: Text(
                      banner.subtitulo,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    banner.textoDestaque.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          if (banner.estilo == 2)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE600),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      banner.titulo.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: 200,
                    child: Text(
                      banner.subtitulo,
                      style: const TextStyle(
                        fontSize: 19,
                        height: 1.05,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    banner.textoDestaque,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          if (banner.estilo == 3)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 76,
                    height: 112,
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(255, 255, 255, 0.16),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      banner.icone,
                      color: Colors.white,
                      size: 38,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'ESPECIAL DO DIA',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          banner.titulo.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          banner.subtitulo,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          banner.textoDestaque.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class ItemAtalho extends StatelessWidget {
  final AtalhoHome atalho;

  const ItemAtalho({super.key, required this.atalho});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 76,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: atalho.corFundo,
              shape: BoxShape.circle,
            ),
            child: Icon(atalho.icone, color: atalho.cor, size: 26),
          ),
          const SizedBox(height: 8),
          Text(
            atalho.nome,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

class CardProduto extends StatelessWidget {
  final Produto produto;
  final double precoOriginal;

  const CardProduto({
    super.key,
    required this.produto,
    required this.precoOriginal,
  });

  @override
  Widget build(BuildContext context) {
    double valorFinal = calcularPreco(precoOriginal, produto.desconto);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: produto.corImagem,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Image.network(
                  produto.imagem,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(
                        Icons.image,
                        size: 42,
                        color: Colors.black38,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  produto.nome,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  formatarPreco(precoOriginal),
                  style: const TextStyle(
                    color: Colors.black45,
                    fontSize: 12,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  formatarPreco(valorFinal),
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      '${produto.desconto}% OFF',
                      style: const TextStyle(
                        color: Color(0xFF00A650),
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 6),
                    if (produto.freteGratis)
                      const Expanded(
                        child: Text(
                          'Frete gratis',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Color(0xFF00A650),
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BotaoBarra extends StatelessWidget {
  final IconData icone;
  final String texto;
  final bool selecionado;
  final VoidCallback onTap;

  const BotaoBarra({
    super.key,
    required this.icone,
    required this.texto,
    required this.selecionado,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color cor = selecionado ? const Color(0xFF3483FA) : Colors.black54;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icone, color: cor, size: 23),
            const SizedBox(height: 4),
            Text(
              texto,
              style: TextStyle(
                fontSize: 11,
                color: cor,
                fontWeight: selecionado ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
