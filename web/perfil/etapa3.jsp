<%-- 
    Document   : etapa3
    Created on : 19 de set. de 2025
    Author     : Felipe Soeiro Lopes
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cadastro - Etapa 3</title>
        <style>
            /* (Manter o mesmo estilo das etapas anteriores) */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }
            
            body {
                background: linear-gradient(135deg, #1ed760 0%, #1db954 100%);
                min-height: 100vh;
                display: flex;
                justify-content: center;
                align-items: center;
                padding: 20px;
            }
            
            .container {
                background: #121212;
                border-radius: 12px;
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.5);
                padding: 40px;
                width: 100%;
                max-width: 450px;
                color: white;
            }
            
            .logo {
                text-align: center;
                margin-bottom: 30px;
                font-size: 32px;
                font-weight: bold;
                color: #1ed760;
            }
            
            .progress {
                text-align: center;
                margin-bottom: 25px;
                font-size: 14px;
                color: #b3b3b3;
            }
            
            h2 {
                text-align: center;
                color: white;
                margin-bottom: 30px;
                font-size: 28px;
                font-weight: 700;
            }
            
            form {
                display: flex;
                flex-direction: column;
                gap: 20px;
            }
            
            .checkbox-group {
                display: flex;
                align-items: flex-start;
                gap: 12px;
                margin-bottom: 15px;
            }
            
            .checkbox-group input[type="checkbox"] {
                margin-top: 3px;
            }
            
            .checkbox-group label {
                font-weight: normal;
                font-size: 14px;
                line-height: 1.4;
                color: #b3b3b3;
            }
            
            .info {
                background: #282828;
                padding: 15px;
                border-radius: 6px;
                margin: 15px 0;
                font-size: 14px;
                line-height: 1.5;
            }
            
            .btn-primary {
                background: #1ed760;
                color: black;
                padding: 16px;
                border: none;
                border-radius: 30px;
                font-size: 16px;
                font-weight: 700;
                cursor: pointer;
                transition: all 0.3s ease;
                margin-top: 10px;
            }
            
            .btn-primary:hover {
                background: #1fdf64;
                transform: scale(1.02);
            }
            
            .link {
                color: #1ed760;
                text-decoration: none;
            }
            
            .link:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="logo">Spotify</div>
            <div class="progress">Etapa 3 de 3</div>
            
            <h2>Termos e Condições</h2>
            
            <form id="etapa3Form" method="post" action="cadastro_sucesso.jsp">
                <input type="hidden" name="email" value="<%= request.getParameter("email") %>">
                <input type="hidden" name="senha" value="<%= request.getParameter("senha") %>">
                <input type="hidden" name="nome" value="<%= request.getParameter("nome") %>">
                <input type="hidden" name="dataNascimento" value="<%= request.getParameter("dataNascimento") %>">
                <input type="hidden" name="genero" value="<%= request.getParameter("genero") %>">
                
                <div class="checkbox-group">
                    <input type="checkbox" id="marketing" name="marketing">
                    <label for="marketing">Não quero receber mensagens de marketing do Spotify</label>
                </div>
                
                <div class="checkbox-group">
                    <input type="checkbox" id="compartilharDados" name="compartilharDados">
                    <label for="compartilharDados">Compartilhar meus dados cadastrais com os provedores de conteúdo do Spotify para fins de marketing.</label>
                </div>
                
                <div class="checkbox-group">
                    <input type="checkbox" id="termos" name="termos" required>
                    <label for="termos">Eu concordo com os Termos e Condições de Uso do Spotify.</label>
                </div>
                
                <div class="info">
                    Para saber mais sobre como o Spotify coleta, utiliza, compartilha e protege seus dados pessoais, leia a <a href="#" class="link">Política de Privacidade do Spotify</a>.
                </div>
                
                <button type="submit" class="btn-primary">Inscrever-se</button>
            </form>
        </div>
    </body>
</html>