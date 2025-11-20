<%-- 
    Document   : cadastro.jsp
    Created on : 19 de nov. de 2025, 07:39:45
    Author     : guilh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cadastrar Cliente</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            background: white;
            padding: 30px;
            width: 400px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        label {
            font-weight: bold;
        }

        input, textarea, select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 15px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #007bff;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.2s;
        }

        button:hover {
            background: #0056b3;
        }

        a {
            display: block;
            text-align: center;
            margin-top: 15px;
            text-decoration: none;
            color: #007bff;
        }
    </style>
</head>
<body>

    <div class="container">
        <h2>Novo Cliente</h2>

        <form action="cadastrar" method="post">

            <label>Nome</label>
            <input type="text" name="nome" required>

            <label>Telefone</label>
            <input type="text" name="telefone" required>

            <label>Endereço</label>
            <input type="text" name="endereco" required>

            <label>Tipo de Imóvel</label>
            <select name="tipo_imovel">
                <option value="Casa">Casa</option>
                <option value="Apartamento">Apartamento</option>
            </select>

            <label>Observações</label>
            <textarea name="observacoes" rows="3"></textarea>

            <button type="submit">Cadastrar</button>

        </form>

        <a href="index.jsp">Voltar</a>
    </div>

</body>
</html>

