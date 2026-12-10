@import java.util.List
@import java.time.format.DateTimeFormatter
@import br.com.campeonatos.model.Partida

@param List<Partida> partidas
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Partidas | Campeonatos de Jogos</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<header class="topbar">
    <a class="brand" href="/">🎮 <span>Campeonatos de Jogos</span></a>
    <nav class="nav">
        <a href="/">Início</a><a href="/jogos">Jogos</a><a href="/jogos/novo">Novo Jogo</a><a class="active" href="/partidas">Partidas</a><a href="/partidas/nova">Nova Partida</a>
    </nav>
</header>
<main class="container">
    <div class="page-heading heading-row">
        <div><span class="eyebrow">AGENDA DA TURMA</span><h1>Partidas marcadas <span class="count-pill">${partidas.size()}</span></h1><p>Confira os encontros e os jogos escolhidos.</p></div>
        <a class="button button-primary" href="/partidas/nova">+ Nova partida</a>
    </div>
    <section class="panel table-panel">
        @if (partidas.isEmpty())
            <div class="empty-state"><span>📅</span><h2>Nenhuma partida marcada</h2><p>Quando uma partida for cadastrada, ela aparecerá aqui.</p><a class="button button-primary" href="/partidas/nova">Marcar partida</a></div>
        @else
            <div class="table-scroll"><table>
                <thead><tr><th>Nome</th><th>Jogo</th><th>Participantes</th><th>Data</th><th>Modalidade</th><th>Ação</th></tr></thead>
                <tbody>
                @for (var p : partidas)
                    <tr>
                        <td class="strong-cell">${p.getNome()}</td><td>${p.getJogo().getNome()}</td><td>${p.getParticipantes()}</td><td>${p.getData().format(DateTimeFormatter.ofPattern("dd/MM/yyyy"))}</td><td><span class="tag ${p.getModalidade().equals("Online") ? "tag-online" : "tag-presencial"}">${p.getModalidade()}</span></td>
                        <td><form method="post" action="/partidas/${p.getId()}/excluir" onsubmit="return confirm('Deseja excluir esta partida?')"><button class="button-delete" type="submit">Excluir</button></form></td>
                    </tr>
                @endfor
                </tbody>
            </table></div>
        @endif
    </section>
</main>
<footer class="footer">Campeonatos de Jogos <span>•</span> Sistema da turma</footer>
</body>
</html>
