package br.com.campeonatos.controller;

import br.com.campeonatos.model.Jogo;
import br.com.campeonatos.service.CampeonatoService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;
import java.util.Set;

@Controller
public class CampeonatoController {
    private static final Set<String> MODALIDADES = Set.of("Online", "Presencial");
    private final CampeonatoService service;

    public CampeonatoController(CampeonatoService service) {
        this.service = service;
    }

    @GetMapping("/")
    public String inicio(Model model) {
        model.addAttribute("totalJogos", service.listarJogos().size());
        model.addAttribute("totalPartidas", service.listarPartidas().size());
        return "index";
    }

    @GetMapping("/jogos")
    public String listarJogos(Model model) {
        model.addAttribute("jogos", service.listarJogos());
        model.addAttribute("service", service);
        return "jogos";
    }

    @GetMapping("/jogos/novo")
    public String novoJogo(@RequestParam(defaultValue = "") String erro, Model model) {
        model.addAttribute("erro", erro);
        return "jogo-form";
    }

    @PostMapping("/jogos")
    public String salvarJogo(@RequestParam String nome,
                             @RequestParam(defaultValue = "") String genero,
                             @RequestParam int jogadores,
                             RedirectAttributes redirectAttributes) {
        if (nome == null || nome.isBlank() || nome.trim().length() > 80) {
            redirectAttributes.addAttribute("erro", "Informe um nome com até 80 caracteres.");
            return "redirect:/jogos/novo";
        }
        if (jogadores < 1 || jogadores > 100) {
            redirectAttributes.addAttribute("erro", "A quantidade de jogadores deve estar entre 1 e 100.");
            return "redirect:/jogos/novo";
        }
        service.cadastrarJogo(nome, genero, jogadores);
        return "redirect:/jogos";
    }

    @GetMapping("/partidas/nova")
    public String novaPartida(@RequestParam(defaultValue = "") String erro, Model model) {
        model.addAttribute("jogos", service.listarJogos());
        model.addAttribute("erro", erro);
        return "partida-form";
    }

    @PostMapping("/partidas")
    public String salvarPartida(@RequestParam String nome,
                                @RequestParam int participantes,
                                @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate data,
                                @RequestParam String modalidade,
                                @RequestParam int jogoId,
                                RedirectAttributes redirectAttributes) {
        if (nome == null || nome.isBlank() || nome.trim().length() > 80) {
            redirectAttributes.addAttribute("erro", "Informe um nome para a partida com até 80 caracteres.");
            return "redirect:/partidas/nova";
        }
        if (participantes < 1 || participantes > 100) {
            redirectAttributes.addAttribute("erro", "A quantidade de participantes deve estar entre 1 e 100.");
            return "redirect:/partidas/nova";
        }
        if (data == null || data.isBefore(LocalDate.now())) {
            redirectAttributes.addAttribute("erro", "Escolha uma data válida, a partir de hoje.");
            return "redirect:/partidas/nova";
        }
        if (!MODALIDADES.contains(modalidade)) {
            redirectAttributes.addAttribute("erro", "Selecione uma modalidade válida.");
            return "redirect:/partidas/nova";
        }
        Jogo jogo = service.buscarJogo(jogoId).orElse(null);
        if (jogo == null) {
            redirectAttributes.addAttribute("erro", "Selecione um jogo cadastrado.");
            return "redirect:/partidas/nova";
        }
        service.cadastrarPartida(nome, participantes, data, modalidade, jogo);
        return "redirect:/partidas";
    }

    @GetMapping("/partidas")
    public String listarPartidas(Model model) {
        model.addAttribute("partidas", service.listarPartidas());
        return "partidas";
    }

    @PostMapping("/partidas/{id}/excluir")
    public String excluirPartida(@PathVariable int id) {
        service.excluirPartida(id);
        return "redirect:/partidas";
    }
}
