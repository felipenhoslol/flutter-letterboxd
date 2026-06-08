Atividade Prática: App de Filmes e Séries (estilo Letterboxd)
Flutter • Interface, Componentização e Navegação
Objetivo: Criar um aplicativo em Flutter para cinéfilos, no estilo Letterboxd, onde os usuários
acompanham, avaliam e descobrem filmes e séries. O app deve conter três telas — Feed,
Descobrir e Perfil — com navegação livre entre elas. O foco está na organização da interface, na
criação de componentes reutilizáveis e no gerenciamento de estado.
1. Estrutura Geral e Navegação
O aplicativo deve apresentar uma barra de navegação inferior fixa com três opções, permitindo
alternar entre as telas abaixo. A aba selecionada deve ser destacada visualmente, e o conteúdo
exibido deve mudar conforme a opção escolhida.
• Feed — tela inicial com as avaliações recentes da comunidade.
• Descobrir — tela de busca e exploração de filmes e séries.
• Perfil — tela com os dados do usuário e os filmes que ele avaliou.

2. Tela de Feed
2.1. Barra Superior (AppBar)
• Exibir o nome ou logotipo do aplicativo no topo da tela.
• Apresentar pelo menos um ícone de ação à direita (ex: notificações, adicionar avaliação).
2.2. Destaques da Semana
• Exibir uma faixa horizontal, rolável lateralmente, com os filmes em alta.
• Cada item deve conter o pôster do filme e o seu título abaixo dele.
2.3. Feed de Avaliações
• Exibir uma lista vertical rolável contendo várias avaliações de filmes.
• Cada avaliação deve conter: foto e nome do usuário, o pôster do filme, a nota (em estrelas),
os ícones de interação (curtir, comentar) e o comentário escrito.
• As avaliações devem ser geradas a partir de uma lista de dados, e não escritas manualmente
uma a uma na tela.
2.4. Interatividade (Estado)
• O ícone de curtir deve mudar de aparência ao ser tocado, alternando entre “curtido” e “não
curtido”.
• O contador de curtidas deve refletir essa alteração em tempo real.

3. Tela de Descobrir
• Apresentar um campo de busca de filmes no topo da tela.
• Exibir os pôsteres dos filmes organizados em formato de grade (várias colunas).
• Os filmes da grade devem ser gerados a partir de uma lista de dados.

4. Tela de Perfil
• Exibir, no topo, a foto de perfil, o nome de usuário e uma breve bio.

• Apresentar indicadores numéricos: filmes assistidos, seguidores e seguindo.
•
Incluir um botão de ação (ex: editar perfil).
• Exibir os filmes já avaliados pelo usuário em formato de grade de pôsteres.

Apoio Técnico
Os dados dos filmes, destaques e do perfil devem ser organizados como coleções (listas) dentro
do próprio aplicativo, sem necessidade de consumir uma API externa. As imagens dos pôsteres
podem ser obtidas a partir de URLs públicas da internet ou de arquivos locais adicionados ao
projeto.
Nota: A organização do código em componentes reutilizáveis (separando, por exemplo, o card de uma
avaliação, o item de destaque e o cabeçalho do perfil em estruturas próprias) será considerada na
avaliação, assim como a clareza e o funcionamento correto da navegação entre as telas.