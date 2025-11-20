<%-- 
    Document   : listar
    Created on : 19 de nov. de 2025, 08:06:08
    Author     : guilh
--%>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Listagem de Clientes</title>
</head>
<body>

<h2>Clientes Cadastrados</h2>

<table border="1" cellpadding="8">
    <tr>
        <th>ID</th>
        <th>Nome</th>
        <th>Telefone</th>
        <th>Endereço</th>
        <th>Observações</th>
    </tr>

    <% 
        java.util.List<com.mycompany.projetoextendiarista.Cliente> lista =
                (java.util.List<com.mycompany.projetoextendiarista.Cliente>) request.getAttribute("listaClientes");

        if (lista != null) {
            for (com.mycompany.projetoextendiarista.Cliente c : lista) {
    %>

    <tr>
        <td><%= c.getId() %></td>
        <td><%= c.getNome() %></td>
        <td><%= c.getTelefone() %></td>
        <td><%= c.getEndereco() %></td>
        <td><%= c.getObservacoes() %></td>
    </tr>

    <% 
            }
        }
    %>

</table>

<br>

<a href="index.jsp">Voltar</a>

</body>
</html>

