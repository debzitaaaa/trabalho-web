package br.com.campeonatos.model;

public class Jogo {
    private final int id;
    private String nome;
    private String genero;
    private int jogadores;

    public Jogo(int id, String nome, String genero, int jogadores) {
        this.id = id;
        this.nome = nome;
        this.genero = genero;
        this.jogadores = jogadores;
    }

    public int getId() { return id; }
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    public String getGenero() { return genero; }
    public void setGenero(String genero) { this.genero = genero; }
    public int getJogadores() { return jogadores; }
    public void setJogadores(int jogadores) { this.jogadores = jogadores; }
}
