package br.com.campeonatos.service;

import br.com.campeonatos.model.Jogo;
import br.com.campeonatos.model.Partida;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicInteger;

@Service
public class CampeonatoService {
    private final List<Jogo> jogos = new ArrayList<>();
    private final List<Partida> partidas = new ArrayList<>();
    private final AtomicInteger proximoIdJogo = new AtomicInteger(1);
    private final AtomicInteger proximoIdPartida = new AtomicInteger(1);

    public synchronized List<Jogo> listarJogos() {
        return new ArrayList<>(jogos);
    }

    public synchronized List<Partida> listarPartidas() {
        return new ArrayList<>(partidas);
    }

    public synchronized Jogo cadastrarJogo(String nome, String genero, int jogadores) {
        Jogo jogo = new Jogo(proximoIdJogo.getAndIncrement(), nome.trim(), genero == null ? "" : genero.trim(), jogadores);
        jogos.add(jogo);
        return jogo;
    }

    public synchronized Optional<Jogo> buscarJogo(int id) {
        return jogos.stream().filter(jogo -> jogo.getId() == id).findFirst();
    }

    public synchronized Partida cadastrarPartida(String nome, int participantes, LocalDate data, String modalidade, Jogo jogo) {
        Partida partida = new Partida(proximoIdPartida.getAndIncrement(), nome.trim(), participantes, data, modalidade, jogo);
        partidas.add(partida);
        return partida;
    }

    public synchronized void excluirPartida(int id) {
        partidas.removeIf(partida -> partida.getId() == id);
    }

    public synchronized long contarPartidasDoJogo(int jogoId) {
        return partidas.stream().filter(partida -> partida.getJogo().getId() == jogoId).count();
    }
}
