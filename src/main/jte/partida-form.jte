@import java.util.List
@import br.com.campeonatos.model.Jogo

@param List<Jogo> jogos
@param String erro
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nova Partida | Campeonatos de Jogos</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<header class="topbar">
    <a class="brand" href="/">🎮 <span>Campeonatos de Jogos</span></a>
    <nav class="nav">
        <a href="/">Início</a><a href="/jogos">Jogos</a><a href="/jogos/novo">Novo Jogo</a><a href="/partidas">Partidas</a><a class="active" href="/partidas/nova">Nova Partida</a>
    </nav>
</header>
<main class="container narrow-container wide-form-container">
    <div class="page-heading"><span class="eyebrow">ETAPA 02</span><h1>Marcar nova partida</h1><p>Escolha um jogo cadastrado e combine os detalhes do encontro.</p></div>
    <section class="panel form-panel">
        @if (erro != null && !erro.isBlank())
            <div class="alert alert-error">${erro}</div>
        @endif
        @if (jogos.isEmpty())
            <div class="empty-state compact-empty"><span>⚠️</span><h2>Cadastre um jogo primeiro.</h2><p>Para marcar uma partida, você precisa ter pelo menos um jogo cadastrado.</p><a class="button button-primary" href="/jogos/novo">Cadastrar jogo</a></div>
        @else
            <form method="post" action="/partidas" class="form-grid two-columns">
                <div class="field field-full"><label for="nome">Nome da partida <span class="required">*</span></label><input id="nome" type="text" name="nome" maxlength="80" placeholder="Ex: Duelo da turma" required></div>
                <div class="field"><label for="participantes">Participantes <span class="required">*</span></label><input id="participantes" type="number" name="participantes" min="1" max="100" placeholder="Ex: 6" required></div>
                <div class="field"><label for="data">Data <span class="required">*</span></label><input id="data" type="date" name="data" required></div>
                <div class="field field-full"><label for="jogoId">Jogo <span class="required">*</span></label><select id="jogoId" name="jogoId" required><option value="" selected disabled>Selecione um jogo...</option>
                    @for (var j : jogos)
                        <option value="${j.getId()}">${j.getId()} · ${j.getNome()}</option>
                    @endfor
                </select></div>
                <fieldset class="field field-full radio-field"><legend>Modalidade</legend><label class="radio-option"><input type="radio" name="modalidade" value="Online" checked> <span>Online</span></label><label class="radio-option"><input type="radio" name="modalidade" value="Presencial"> <span>Presencial</span></label></fieldset>
                <div class="form-actions field-full"><button class="button button-primary" type="submit">Salvar partida</button><a class="button button-light" href="/partidas">Cancelar</a></div>
            </form>
        @endif
    </section>
</main>
<footer class="footer">Campeonatos de Jogos <span>•</span> Sistema da turma</footer>
</body>
</html>
