@import java.util.List
@import br.com.campeonatos.model.Jogo
@import br.com.campeonatos.service.CampeonatoService

@param List<Jogo> jogos
@param CampeonatoService service
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Jogos | Campeonatos de Jogos</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<header class="topbar">
    <a class="brand" href="/">🎮 <span>Campeonatos de Jogos</span></a>
    <nav class="nav">
        <a href="/">Início</a><a class="active" href="/jogos">Jogos</a><a href="/jogos/novo">Novo Jogo</a><a href="/partidas">Partidas</a><a href="/partidas/nova">Nova Partida</a>
    </nav>
</header>
<main class="container">
    <div class="page-heading heading-row">
        <div><span class="eyebrow">BIBLIOTECA DA TURMA</span><h1>Jogos cadastrados <span class="count-pill">${jogos.size()}</span></h1><p>Todos os jogos disponíveis para organizar partidas.</p></div>
        <a class="button button-primary" href="/jogos/novo">+ Novo jogo</a>
    </div>
    <section class="panel table-panel">
        @if (jogos.isEmpty())
            <div class="empty-state"><span>🎮</span><h2>Nenhum jogo cadastrado</h2><p>Cadastre o primeiro jogo para começar a organizar as partidas.</p><a class="button button-primary" href="/jogos/novo">Cadastrar jogo</a></div>
        @else
            <div class="table-scroll"><table>
                <thead><tr><th>#</th><th>Nome</th><th>Gênero</th><th>Jogadores</th><th>Qtd. partidas</th></tr></thead>
                <tbody>
                @for (var j : jogos)
                    <tr><td class="muted-cell">${j.getId()}</td><td class="strong-cell">${j.getNome()}</td><td>${j.getGenero().isBlank() ? "Não informado" : j.getGenero()}</td><td>${j.getJogadores()}</td><td><span class="number-pill">${service.contarPartidasDoJogo(j.getId())}</span></td></tr>
                @endfor
                </tbody>
            </table></div>
        @endif
    </section>
</main>
<footer class="footer">Campeonatos de Jogos <span>•</span> Sistema da turma</footer>
</body>
</html>
