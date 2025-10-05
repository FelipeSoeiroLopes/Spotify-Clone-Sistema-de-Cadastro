<%-- 
    Document   : login
    Created on : 19 de set. de 2025
    Author     : Felipe Soeiro Lopes
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.DAO.CadastroDAO"%>
<%@page import="model.Cadastro"%>
<%
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login - Spotify</title>
        <style>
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
                max-width: 400px;
                color: white;
            }
            
            .logo {
                text-align: center;
                margin-bottom: 30px;
                font-size: 42px;
                font-weight: bold;
                color: #1ed760;
            }
            
            h2 {
                text-align: center;
                color: white;
                margin-bottom: 30px;
                font-size: 24px;
                font-weight: 600;
            }
            
            .form-group {
                display: flex;
                flex-direction: column;
                gap: 12px;
                margin-bottom: 20px;
            }
            
            label {
                font-weight: 600;
                color: #b3b3b3;
                font-size: 14px;
            }
            
            input[type="email"],
            input[type="password"] {
                padding: 16px;
                background: #121212;
                border: 1px solid #535353;
                border-radius: 6px;
                font-size: 16px;
                color: white;
                transition: all 0.3s ease;
                width: 100%;
            }
            
            input:focus {
                outline: none;
                border-color: #1ed760;
                box-shadow: 0 0 0 2px rgba(30, 215, 96, 0.2);
            }
            
            .btn-login {
                background: #1ed760;
                color: black;
                padding: 16px;
                border: none;
                border-radius: 30px;
                font-size: 16px;
                font-weight: 700;
                cursor: pointer;
                transition: all 0.3s ease;
                width: 100%;
                margin-top: 10px;
            }
            
            .btn-login:hover {
                background: #1fdf64;
                transform: scale(1.02);
            }
            
            .links {
                text-align: center;
                margin-top: 20px;
            }
            
            .link {
                color: #1ed760;
                text-decoration: none;
                font-size: 14px;
                display: block;
                margin: 8px 0;
            }
            
            .link:hover {
                text-decoration: underline;
            }
            
            .divider {
                text-align: center;
                margin: 25px 0;
                color: #535353;
                position: relative;
            }
            
            .divider::before {
                content: '';
                position: absolute;
                top: 50%;
                left: 0;
                right: 0;
                height: 1px;
                background: #535353;
                z-index: 1;
            }
            
            .divider span {
                background: #121212;
                padding: 0 15px;
                position: relative;
                z-index: 2;
            }
            
            .message {
                padding: 15px;
                border-radius: 6px;
                margin: 15px 0;
                text-align: center;
                font-weight: 600;
            }
            
            .success {
                background: #1ed760;
                color: black;
            }
            
            .error {
                background: #e22134;
                color: white;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="logo">Spotify</div>
            <h2>Entrar no Spotify</h2>
            
            <%
                // Verificar se há mensagem de sucesso de cadastro
                String successMessage = request.getParameter("success");
                if ("true".equals(successMessage)) {
            %>
                <div class="message success">
                    ✅ Cadastro realizado com sucesso! Faça login para continuar.
                </div>
            <%
                }
                
                // Processar o formulário de login
                if ("POST".equals(request.getMethod())) {
                    String email = request.getParameter("email");
                    String senha = request.getParameter("senha");
                    
                    if (email != null && senha != null && !email.isEmpty() && !senha.isEmpty()) {
                        try {
                            CadastroDAO cadastroDAO = new CadastroDAO();
                            Cadastro usuario = cadastroDAO.buscarPorEmail(email);
                            
                            if (usuario != null && usuario.getSenha().equals(senha)) {
                                // Login bem-sucedido
                                session.setAttribute("usuarioLogado", usuario);
            %>
                                <div class="message success">
                                    ✅ Login realizado com sucesso!<br>
                                    Bem-vindo ao Spotify, <%= usuario.getNome() %>! 🎵
                                </div>
                                <script>
                                    // Redirecionar após 3 segundos
                                    setTimeout(function() {
                                        window.location.href = "<%= contextPath %>/dashboard.jsp";
                                    }, 3000);
                                </script>
            <%
                            } else {
                                // Credenciais inválidas
            %>
                                <div class="message error">
                                    ❌ E-mail ou senha incorretos. Tente novamente.
                                </div>
            <%
                            }
                        } catch (Exception e) {
            %>
                            <div class="message error">
                                ❌ Erro ao processar login: <%= e.getMessage() %>
                            </div>
            <%
                        }
                    } else {
            %>
                        <div class="message error">
                            ❌ Por favor, preencha todos os campos.
                        </div>
            <%
                    }
                }
            %>
            
            <form method="post" action="<%= contextPath %>/login.jsp">
                <div class="form-group">
                    <label for="email">E-mail ou nome de usuário</label>
                    <input type="email" id="email" name="email" placeholder="seu@email.com" required>
                </div>
                
                <div class="form-group">
                    <label for="senha">Senha</label>
                    <input type="password" id="senha" name="senha" placeholder="Sua senha" required>
                </div>
                
                <button type="submit" class="btn-login">Entrar</button>
            </form>
            
            <div class="links">
                <a href="esqueci_senha.jsp" class="link">Esqueceu sua senha?</a>
                <div class="divider"><span>ou</span></div>
                
                <!-- LINK CORRIGIDO COM CONTEXTPATH -->
                <a href="<%= contextPath %>/index.html" class="link">Não tem uma conta? Inscreva-se</a>
            </div>
        </div>
        
        <script>
            // Debug: mostrar o context path no console
            console.log("Context Path: <%= contextPath %>");
            console.log("Full URL: " + window.location.href);
        </script>
    </body>
</html>