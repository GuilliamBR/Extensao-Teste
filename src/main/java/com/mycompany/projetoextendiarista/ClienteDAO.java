package com.mycompany.projetoextendiarista;

import java.sql.*;
import java.util.ArrayList;
import java.util.*;

public class ClienteDAO {

    private Connection conexao;

public ClienteDAO() {
    try {
        System.out.println(">> Iniciando conexão com o MySQL...");

        Class.forName("com.mysql.cj.jdbc.Driver");
        conexao = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/new_schema?useSSL=false&serverTimezone=UTC",
                "root",
                "Maiza328."
        );

        System.out.println(">> Conexão OK!");

    } catch (Exception e) {
        System.out.println(">> ERRO NA CONEXÃO:");
        e.printStackTrace();
    }
}

    public void salvar(Cliente c) {
        String sql = "INSERT INTO clientes (nome, telefone, endereco, observacoes) VALUES (?, ?, ?, ?)";

        try {
            PreparedStatement stmt = conexao.prepareStatement(sql);
            stmt.setString(1, c.getNome());
            stmt.setString(2, c.getTelefone());
            stmt.setString(3, c.getEndereco());
            stmt.setString(4, c.getObservacoes());
            stmt.executeUpdate();
            stmt.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Cliente> listarTodos() {
        List<Cliente> lista = new ArrayList<>();

        String sql = "SELECT * FROM clientes";

        try {
            PreparedStatement stmt = conexao.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Cliente c = new Cliente();
                c.setId(rs.getInt("id"));
                c.setNome(rs.getString("nome"));
                c.setTelefone(rs.getString("telefone"));
                c.setEndereco(rs.getString("endereco"));
                c.setObservacoes(rs.getString("observacoes"));
                lista.add(c);
            }

            rs.close();
            stmt.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }
}
