package br.unb.bd.pihole.persistencia;

import java.util.List;
import java.util.Optional;

/**
 * Contrato do CRUD de uma tabela.
 *
 * @param <T> classe do modelo (ex.: Usuario)
 * @param <K> tipo da chave primária (Integer, ou String para o MAC)
 */
public interface DAO<T, K> {

    /** Insere e devolve o objeto com a chave gerada pelo banco preenchida. */
    T inserir(T obj);

    Optional<T> buscarPorId(K id);

    List<T> listarTodos();

    /**
     * Pesquisa no banco: devolve só os registros em que algum dos campos de
     * texto contém o termo, sem diferenciar maiúsculas de minúsculas (ILIKE).
     */
    List<T> pesquisar(String termo);

    void atualizar(T obj);

    void excluir(K id);

    /**
     * Monta o padrão do ILIKE para "contém o termo": %termo%. Os caracteres
     * especiais do LIKE (% e _) digitados pelo usuário são tratados como texto.
     */
    static String padraoContem(String termo) {
        String escapado = termo.trim()
                .replace("\\", "\\\\")
                .replace("%", "\\%")
                .replace("_", "\\_");
        return "%" + escapado + "%";
    }
}
