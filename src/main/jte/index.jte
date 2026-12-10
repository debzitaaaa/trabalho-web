@param int totalJogos
@param int totalPartidas
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Início | Campeonatos de Jogos</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<header class="topbar">
    <a class="brand" href="/">🎮 <span>Campeonatos de Jogos</span></a>
    <nav class="nav">
        <a class="active" href="/">Início</a>
        <a href="/jogos">Jogos</a>
        <a href="/jogos/novo">Novo Jogo</a>
        <a href="/partidas">Partidas</a>
        <a href="/partidas/nova">Nova Partida</a>
    </nav>
</header>
<main class="container">
    <section class="hero">
        <div class="hero-copy">
            <span class="eyebrow">ORGANIZE A DIVERSÃO DA TURMA</span>
            <h1>Qual vai ser a próxima partida?</h1>
            <p>Escolha os jogos favoritos e combine as partidas da turma.</p>
            <div class="hero-actions">
                <a class="button button-primary" href="/jogos/novo">1º Cadastrar jogo</a>
                <a class="button button-outline" href="/partidas/nova">2º Marcar partida</a>
            </div>
        </div>
        <div class="hero-art" aria-hidden="true">🏆</div>
    </section>
    <section class="stats-grid">
        <article class="stat-card">
            <span class="stat-icon">🎮</span>
            <strong>${totalJogos}</strong>
            <span>jogos cadastrados</span>
        </article>
        <article class="stat-card">
            <span class="stat-icon">📅</span>
            <strong>${totalPartidas}</strong>
            <span>partidas marcadas</span>
        </article>
    </section>
    <section class="welcome-note">
        <strong>Comece por aqui!</strong>
        <p>Cadastre os jogos primeiro. Depois, escolha um deles ao criar cada partida.</p>
    </section>
</main>
<footer class="footer">Campeonatos de Jogos <span>•</span> Sistema da turma</footer>
</body>
</html>
