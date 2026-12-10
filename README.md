# Campeonatos de Jogos

Projeto acadêmico desenvolvido com Java 21, Spring Boot, JTE e armazenamento em memória, seguindo os cinco wireframes do enunciado.

## Requisitos

- JDK 21 instalado e configurado no IntelliJ IDEA.
- IntelliJ IDEA com suporte a projetos Maven.
- Acesso à internet na primeira importação para baixar as dependências Maven.

## Como abrir no IntelliJ

1. Extraia o arquivo ZIP.
2. No IntelliJ, selecione **File > Open** e escolha a pasta `campeonatos-jogos` (a pasta que contém `pom.xml`).
3. Aguarde o IntelliJ importar as dependências Maven.
4. Em **File > Project Structure > Project**, selecione o SDK **21**.
5. Abra `src/main/java/br/com/campeonatos/CampeonatosApplication.java`.
6. Clique no ícone verde ao lado do método `main` e escolha **Run**.
7. Acesse `http://localhost:8080` no navegador.

Também é possível executar pelo terminal, dentro da pasta do projeto, com `mvn spring-boot:run`.

## Funcionalidades

- Página inicial com menu, atalhos e contadores.
- Cadastro de jogos com ID automático.
- Listagem de jogos com gênero, quantidade de jogadores e total de partidas vinculadas.
- Cadastro de partidas com select preenchido dinamicamente a partir dos jogos cadastrados.
- Relacionamento entre cada partida e o objeto `Jogo` selecionado.
- Listagem de partidas com nome do jogo, data formatada e modalidade.
- Exclusão de partidas por formulário POST.
- Validação dos campos e aviso quando ainda não existem jogos.
- Layout responsivo em verde e branco inspirado no wireframe.

## Rotas

| Método | Rota | Função |
|---|---|---|
| GET | `/` | Página inicial |
| GET | `/jogos` | Lista de jogos |
| GET | `/jogos/novo` | Formulário de jogo |
| POST | `/jogos` | Salva jogo |
| GET | `/partidas` | Lista de partidas |
| GET | `/partidas/nova` | Formulário de partida |
| POST | `/partidas` | Salva partida vinculada a um jogo |
| POST | `/partidas/{id}/excluir` | Exclui partida |

## Observação

Os dados ficam em `ArrayList` dentro do serviço `CampeonatoService`. Portanto, são mantidos enquanto a aplicação está em execução e são apagados quando ela é reiniciada, conforme solicitado no enunciado. Não há banco de dados.
