@param String erro
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Novo Jogo | Campeonatos de Jogos</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<header class="topbar">
    <a class="brand" href="/">🎮 <span>Campeonatos de Jogos</span></a>
    <nav class="nav">
        <a href="/">Início</a><a href="/jogos">Jogos</a><a class="active" href="/jogos/novo">Novo Jogo</a><a href="/partidas">Partidas</a><a href="/partidas/nova">Nova Partida</a>
    </nav>
</header>
<main class="container narrow-container">
    <div class="page-heading">
        <span class="eyebrow">ETAPA 01</span>
        <h1>Cadastrar novo jogo</h1>
        <p>Adicione um jogo para que ele possa ser escolhido nas partidas.</p>
    </div>
    <section class="panel form-panel">
        @if (erro != null && !erro.isBlank())
            <div class="alert alert-error">${erro}</div>
        @endif
        <form method="post" action="/jogos" class="form-grid">
            <div class="field field-full">
                <label for="nome">Nome <span class="required">*</span></label>
                <input id="nome" type="text" name="nome" maxlength="80" placeholder="Ex: Rocket League" required>
            </div>
            <div class="field field-full">
                <label for="genero">Gênero</label>
                <input id="genero" type="text" name="genero" maxlength="50" placeholder="Ex: Esporte">
            </div>
            <div class="field field-full">
                <label for="jogadores">Jogadores por partida <span class="required">*</span></label>
                <input id="jogadores" type="number" name="jogadores" min="1" max="100" placeholder="Ex: 6" required>
                <small>Informe um número entre 1 e 100.</small>
            </div>
            <div class="form-actions field-full">
                <button class="button button-primary" type="submit">Salvar jogo</button>
                <a class="button button-light" href="/jogos">Cancelar</a>
            </div>
        </form>
    </section>
</main>
<footer class="footer">Campeonatos de Jogos <span>•</span> Sistema da turma</footer>
</body>
</html>
