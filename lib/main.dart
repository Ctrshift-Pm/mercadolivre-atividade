import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import 'modulos.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mercado Livre',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  LojaStore lojaStore = LojaStore();
  PageController pageController = PageController(
    initialPage: 1,
    viewportFraction: 0.95,
  );
  int indiceSelecionado = 0;
  int indiceAba = 0;
  int indiceBannerAtual = 0;
  bool estaNoUltimoBanner = false;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            indiceSelecionado = 2;
          });
          lojaStore.randomizarPrecos();
        },
        backgroundColor: indiceSelecionado == 2
            ? const Color(0xFF3483FA)
            : const Color(0xFF2968C8),
        elevation: 5,
        shape: const CircleBorder(),
        child: const Icon(Icons.shopping_cart, color: Colors.white),
      ),
      bottomNavigationBar: BottomAppBar(
        height: 68,
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          children: [
            Expanded(
              child: BotaoBarra(
                icone: Icons.home,
                texto: 'Inicio',
                selecionado: indiceSelecionado == 0,
                onTap: () {
                  setState(() {
                    indiceSelecionado = 0;
                  });
                },
              ),
            ),
            Expanded(
              child: BotaoBarra(
                icone: Icons.category,
                texto: 'Categorias',
                selecionado: indiceSelecionado == 1,
                onTap: () {
                  setState(() {
                    indiceSelecionado = 1;
                  });
                },
              ),
            ),
            const SizedBox(width: 50),
            Expanded(
              child: BotaoBarra(
                icone: Icons.play_arrow,
                texto: 'Videos',
                selecionado: indiceSelecionado == 3,
                onTap: () {
                  setState(() {
                    indiceSelecionado = 3;
                  });
                },
              ),
            ),
            Expanded(
              child: BotaoBarra(
                icone: Icons.more_horiz,
                texto: 'Mais',
                selecionado: indiceSelecionado == 4,
                onTap: () {
                  setState(() {
                    indiceSelecionado = 4;
                  });
                },
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                color: const Color(0xFFFFE600),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 42,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(24),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x14000000),
                                    blurRadius: 8,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Row(
                                children: [
                                  Icon(
                                    Icons.search,
                                    color: Colors.black54,
                                    size: 22,
                                  ),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Buscar no Mercado Livre',
                                      style: TextStyle(
                                        color: Colors.black45,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.menu,
                                    color: Colors.black45,
                                    size: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Icon(Icons.notifications, size: 26),
                          const SizedBox(width: 10),
                          const Icon(Icons.shopping_cart, size: 24),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Row(
                        children: [
                          Icon(Icons.location_on, size: 18),
                          SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'Enviar para Rua CL-010 0',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          Icon(Icons.chevron_right, size: 20),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 48,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        itemCount: categorias.length,
                        itemBuilder: (context, index) {
                          bool selecionada = indiceAba == index;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                indiceAba = index;
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.only(right: 18),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    categorias[index],
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: selecionada
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    width: 28,
                                    height: 3,
                                    decoration: BoxDecoration(
                                      color: selecionada
                                          ? const Color(0xFF3483FA)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 190,
                child: PageView.builder(
                  controller: pageController,
                  itemCount: bannersCarrossel.length,
                  onPageChanged: (index) {
                    setState(() {
                      indiceBannerAtual = index;
                      estaNoUltimoBanner = index == 4;
                    });

                    if (index == 0) {
                      Future.delayed(const Duration(milliseconds: 200), () {
                        if (mounted && pageController.hasClients) {
                          pageController.jumpToPage(4);
                        }
                      });
                    }

                    if (index == 5) {
                      Future.delayed(const Duration(milliseconds: 200), () {
                        if (mounted && pageController.hasClients) {
                          pageController.jumpToPage(1);
                        }
                      });
                    }
                  },
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: BannerPrincipal(
                        banner: bannersCarrossel[index],
                      ),
                    );
                  },
                ),
              ),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 12),
                padding: const EdgeInsets.symmetric(vertical: 14),
                color: Colors.white,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: atalhosHome.map((atalho) {
                      return ItemAtalho(atalho: atalho);
                    }).toList(),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 18, 14, 10),
                child: Row(
                  children: [
                    const Text(
                      'Ofertas Relampago',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF0F0),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Termina em 23:59:59',
                        style: TextStyle(
                          color: Color(0xFFE53935),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 90),
                itemCount: produtos.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.60,
                ),
                itemBuilder: (context, index) {
                  return Observer(
                    builder: (context) {
                      return CardProduto(
                        produto: produtos[index],
                        precoOriginal: lojaStore.precosProdutos[index],
                      );
                    },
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
