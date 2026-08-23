import 'package:flutter/material.dart';
import 'package:flutter_widgets_ui/commons/widgets/badges/badge_status.dart';
import 'package:flutter_widgets_ui/commons/widgets/buttons/button_default.dart';
import 'package:flutter_widgets_ui/commons/widgets/buttons/button_secondary.dart';
import 'package:flutter_widgets_ui/commons/widgets/cards/card_generico.dart';
import 'package:flutter_widgets_ui/commons/widgets/inputs/campo_data.dart';
import 'package:flutter_widgets_ui/commons/widgets/inputs/campo_selecao.dart';
import 'package:flutter_widgets_ui/commons/widgets/inputs/input_generico.dart';
import 'package:flutter_widgets_ui/commons/widgets/tabela/tabela_dados.dart';
import 'package:storybook_flutter/storybook_flutter.dart';

/// Entrada do catálogo visual dos componentes da biblioteca.
class CatalogoStorybook extends StatelessWidget {
  const CatalogoStorybook({super.key});

  @override
  Widget build(BuildContext context) => Storybook(stories: catalogoStories);
}

final List<Story> catalogoStories = [
  Story(
    name: 'Botões/Default',
    description: 'Estados padrão e carregando do botão principal.',
    builder: (context) => Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        ButtonDefault(
          textoBotao: context.knobs.text(label: 'Texto', initial: 'Continuar'),
          loading: context.knobs.boolean(label: 'Carregando', initial: false),
          funcaoBotao: () {},
        ),
        ButtonDefault(textoBotao: 'Desabilitado', loading: true, funcaoBotao: () {}),
      ],
    ),
  ),
  Story(
    name: 'Botões/Secondary',
    description: 'Variação secundária com borda e estado carregando.',
    builder: (context) => Wrap(
      spacing: 12,
      children: [
        ButtonSecondary(textoBotao: 'Voltar', funcaoBotao: () {}),
        ButtonSecondary(textoBotao: 'Salvando', loading: true, funcaoBotao: () {}),
      ],
    ),
  ),
  Story(
    name: 'Inputs/Genérico',
    description: 'Campo editável, obrigatório e desabilitado.',
    builder: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InputGenerico.texto(
          rotulo: 'Nome',
          valorInicial: context.knobs.text(label: 'Valor inicial', initial: 'Maria'),
          obrigatorio: context.knobs.boolean(label: 'Obrigatório', initial: true),
        ),
        const SizedBox(height: 12),
        const InputGenerico.texto(rotulo: 'Campo desabilitado', desabilitado: true),
      ],
    ),
  ),
  Story(
    name: 'Inputs/Data',
    description: 'Seleção de data completa e de competência.',
    builder: (context) => const Column(
      mainAxisSize: MainAxisSize.min,
      children: [CampoData(), SizedBox(height: 12), CampoData(ehCompetencia: true)],
    ),
  ),
  Story(
    name: 'Inputs/Seleção',
    description: 'Campo de seleção com opções e valor inicial.',
    builder: (_) => _CampoSelecaoStory(),
  ),
  Story(
    name: 'Tabela/Dados',
    description: 'Tabela preenchida e estados vazio e carregando.',
    builder: (context) => TabelaDados<String>(
      dados: context.knobs.boolean(label: 'Com dados', initial: true) ? const ['Ana', 'Bruno'] : const [],
      colunas: const [TabelaColuna(texto: 'Nome'), TabelaColuna(texto: 'Status')],
      linhaDados: (_, item) => [
        TabelaCelula(child: Text(item)),
        const TabelaCelula(child: BadgeStatus(status: 'Ativo')),
      ],
      ehCarregando: context.knobs.boolean(label: 'Carregando', initial: false),
    ),
  ),
  Story(
    name: 'Cards/Genérico',
    description: 'Card com conteúdo, borda e sombra.',
    builder: (_) => const CardGenerico(
      border: Border.fromBorderSide(BorderSide(color: Colors.blue)),
      boxShadow: [BoxShadow(blurRadius: 8, color: Colors.black12)],
      child: Text('Conteúdo do card'),
    ),
  ),
  Story(
    name: 'Badges/Status',
    description: 'Estados visuais para status.',
    builder: (_) => const Wrap(
      spacing: 8,
      children: [
        BadgeStatus(status: 'Ativo', color: Colors.green),
        BadgeStatus(status: 'Pendente', color: Colors.orange),
        BadgeStatus(status: 'Inativo', color: Colors.grey),
      ],
    ),
  ),
];

class _CampoSelecaoStory extends StatefulWidget {
  @override
  State<_CampoSelecaoStory> createState() => _CampoSelecaoStoryState();
}

class _CampoSelecaoStoryState extends State<_CampoSelecaoStory> {
  String valor = 'Todos';

  @override
  Widget build(BuildContext context) => CampoSelecao<String>(
        rotulo: 'Filtro',
        iconePrefixo: Icons.filter_alt,
        valor: valor,
        itens: const ['Todos', 'Ativos', 'Inativos'],
        descricao: (item) => item,
        aoMudar: (novoValor) {
          if (novoValor != null) setState(() => valor = novoValor);
        },
      );
}
