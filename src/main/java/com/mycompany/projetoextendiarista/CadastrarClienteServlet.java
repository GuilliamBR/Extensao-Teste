/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.projetoextendiarista;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/cadastrar")
public class CadastrarClienteServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Recebendo dados do formulário
        String nome = request.getParameter("nome");
        String telefone = request.getParameter("telefone");
        String endereco = request.getParameter("endereco");
        String tipoImovel = request.getParameter("tipo_imovel");
        String observacoes = request.getParameter("observacoes");

        // Criando objeto cliente
        Cliente c = new Cliente(nome, telefone, endereco, tipoImovel, observacoes);

        // Salvando no banco pelo DAO
        ClienteDAO dao = new ClienteDAO();
        dao.salvar(c);

        // Redireciona para página de sucesso ou volta ao index
        response.sendRedirect("index.jsp");
    }
}

