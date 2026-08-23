# Planejamento da demanda

Demanda: Revisar e validar catálogo Storybook
Objetivo: Revise a entrega acumulada das demandas 19 e 20 no mesmo worktree. Confira o diff real, a integracao de ButtonSecondary, CardGenerico, BadgeStatus e catalogo_storybook.dart, a dependencia e o pubspec.yaml, a documentacao e a compatibilidade estrutural. Corrija inconsistencias de codigo encontradas dentro de lib, test, pubspec.yaml e README.md. Nao execute Flutter no worktree; registre claramente a validacao manual posterior e qualquer divergencia entre pedido, plano e diff.

## Arquivos para leitura autorizados
- /home/stanier/workspaces/projeto_teste | Contexto prioritario para a demanda e para o plano aprovado.
- /home/stanier/workspaces/projeto_teste/README.md | Contexto prioritario para a demanda e para o plano aprovado.
- /home/stanier/workspaces/projeto_teste/.codex | Contexto prioritario para a demanda e para o plano aprovado.

## Arquivos para edicao autorizados
- /home/stanier/workspaces/projeto_teste/README.md | Arquivo de orientacao ou entrada do fluxo que pode precisar de ajuste apos revisao do usuario.
- /home/stanier/workspaces/projeto_teste/lib | Diretório de código/testes autorizado pela demanda Flutter.
- /home/stanier/workspaces/projeto_teste/test | Diretório de código/testes autorizado pela demanda Flutter.

## Comandos de validacao autorizados
- flutter analyze
- flutter test

## Comandos de bootstrap autorizados
- flutter pub get

## Contexto do projeto
- Arquivos de orientacao: /home/stanier/workspaces/projeto_teste/README.md
- Ferramentas detectadas: nenhuma
- Observacoes: nenhuma

## Contexto de memoria
- bootstrap_projeto: Bootstrap do projeto: flutter pub get
- grafo_service_tech_brain: Consulta ao structural-index: 24 itens relevantes; somente o recorte foi enviado ao planejamento.

## Riscos conhecidos
- O workspace pode exigir bootstrap com make ou docker compose antes dos testes.
- Arquivos sensiveis continuam bloqueados por regra.
- A lista de arquivos para edicao deve ser revisada pelo usuario antes do executor alterar codigo.

## Recorte do grafo consultado
{"consultado": true, "artefato": "/var/lib/orquestrador/brain/knowledge/structural-index.json", "termos": ["projeto_teste", "flutter/dart", "/home/stanier/workspaces/projeto_teste"], "total_resultados": 24, "resultados": [{"id": "sym:projeto_teste:class:lib/commons/cores_padrao_ui::CoresPadraoUi", "tipo": "class", "nome": "CoresPadraoUi", "caminho": "lib/commons/cores_padrao_ui.dart"}, {"id": "sym:projeto_teste:class:lib/commons/models/mensagem_erro_request::MensagemErroRequest", "tipo": "class", "nome": "MensagemErroRequest", "caminho": "lib/commons/models/mensagem_erro_request.dart"}, {"id": "sym:projeto_teste:class:lib/commons/models/model::Model", "tipo": "class", "nome": "Model", "caminho": "lib/commons/models/model.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/Base::_BaseState", "tipo": "class", "nome": "_BaseState", "caminho": "lib/commons/widgets/Base.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/Base::Base", "tipo": "class", "nome": "Base", "caminho": "lib/commons/widgets/Base.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/buttons/button_default::ButtonDefault", "tipo": "class", "nome": "ButtonDefault", "caminho": "lib/commons/widgets/buttons/button_default.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/formulario/formulario_generico::_FormularioGenericoState", "tipo": "class", "nome": "_FormularioGenericoState", "caminho": "lib/commons/widgets/formulario/formulario_generico.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/formulario/formulario_generico::_Mensagem", "tipo": "class", "nome": "_Mensagem", "caminho": "lib/commons/widgets/formulario/formulario_generico.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/formulario/formulario_generico::FormularioGenerico", "tipo": "class", "nome": "FormularioGenerico", "caminho": "lib/commons/widgets/formulario/formulario_generico.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/inputs/campo_data::_CampoDataState", "tipo": "class", "nome": "_CampoDataState", "caminho": "lib/commons/widgets/inputs/campo_data.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/inputs/campo_data::CampoData", "tipo": "class", "nome": "CampoData", "caminho": "lib/commons/widgets/inputs/campo_data.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/inputs/campo_selecao::CampoSelecao", "tipo": "class", "nome": "CampoSelecao", "caminho": "lib/commons/widgets/inputs/campo_selecao.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/inputs/input_generico::_InputGenericoState", "tipo": "class", "nome": "_InputGenericoState", "caminho": "lib/commons/widgets/inputs/input_generico.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/inputs/input_generico::InputGenerico", "tipo": "class", "nome": "InputGenerico", "caminho": "lib/commons/widgets/inputs/input_generico.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/inputs/input_generico::InputTipo", "tipo": "enum", "nome": "InputTipo", "caminho": "lib/commons/widgets/inputs/input_generico.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/tabela/tabela_dados::Colunas", "tipo": "class", "nome": "Colunas", "caminho": "lib/commons/widgets/tabela/tabela_dados.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/tabela/tabela_dados::TabelaCelula", "tipo": "class", "nome": "TabelaCelula", "caminho": "lib/commons/widgets/tabela/tabela_dados.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/tabela/tabela_dados::TabelaColuna", "tipo": "class", "nome": "TabelaColuna", "caminho": "lib/commons/widgets/tabela/tabela_dados.dart"}, {"id": "sym:projeto_teste:class:lib/commons/widgets/tabela/tabela_dados::TabelaDados", "tipo": "class", "nome": "TabelaDados", "caminho": "lib/commons/widgets/tabela/tabela_dados.dart"}, {"id": "sym:projeto_teste:class:lib/service/servico_padrao::SevicePadrao", "tipo": "class", "nome": "SevicePadrao", "caminho": "lib/service/servico_padrao.dart"}, {"id": "sym:projeto_teste:function:lib/commons/cores_padrao_ui::copyWith", "tipo": "function", "nome": "cores_padrao_ui.copyWith", "caminho": "lib/commons/cores_padrao_ui.dart"}, {"id": "sym:projeto_teste:function:lib/commons/cores_padrao_ui::overrideColors", "tipo": "function", "nome": "cores_padrao_ui.overrideColors", "caminho": "lib/commons/cores_padrao_ui.dart"}, {"id": "sym:projeto_teste:function:lib/commons/models/mensagem_erro_request::toString", "tipo": "function", "nome": "mensagem_erro_request.toString", "caminho": "lib/commons/models/mensagem_erro_request.dart"}, {"id": "sym:projeto_teste:function:lib/commons/widgets/Base::build", "tipo": "function", "nome": "Base.build", "caminho": "lib/commons/widgets/Base.dart"}]}