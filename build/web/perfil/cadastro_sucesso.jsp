<%-- 
    Document   : cadastro_sucesso
    Created on : 19 de set. de 2025
    Author     : Felipe Soeiro Lopes
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Cadastro"%>
<%@page import="model.DAO.CadastroDAO"%>
<%@page import="java.text.SimpleDateFormat"%>
<%
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cadastro Concluído - Spotify</title>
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
                max-width: 500px;
                color: white;
                text-align: center;
            }
            
            .logo {
                font-size: 48px;
                font-weight: bold;
                color: #1ed760;
                margin-bottom: 20px;
            }
            
            .success-icon {
                font-size: 80px;
                color: #1ed760;
                margin-bottom: 20px;
            }
            
            h1 {
                color: white;
                margin-bottom: 20px;
                font-size: 32px;
            }
            
            .message {
                color: #b3b3b3;
                margin-bottom: 30px;
                line-height: 1.6;
                padding: 15px;
                border-radius: 8px;
            }
            
            .success {
                background: #1ed760;
                color: black;
                font-weight: 600;
            }
            
            .error {
                background: #e22134;
                color: white;
                font-weight: 600;
            }
            
            .user-info {
                background: #282828;
                padding: 20px;
                border-radius: 8px;
                margin: 20px 0;
                text-align: left;
            }
            
            .info-item {
                margin-bottom: 10px;
                display: flex;
                justify-content: space-between;
            }
            
            .info-label {
                color: #b3b3b3;
                font-weight: 600;
            }
            
            .info-value {
                color: white;
            }
            
            .btn-primary {
                background: #1ed760;
                color: black;
                padding: 16px 32px;
                border: none;
                border-radius: 30px;
                font-size: 16px;
                font-weight: 700;
                cursor: pointer;
                transition: all 0.3s ease;
                text-decoration: none;
                display: inline-block;
                margin: 10px 5px;
            }
            
            .btn-primary:hover {
                background: #1fdf64;
                transform: scale(1.05);
            }
            
            .link {
                color: #1ed760;
                text-decoration: none;
            }
            
            .link:hover {
                text-decoration: underline;
            }
            
            .btn-container {
                margin-top: 25px;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="logo">Spotify</div>
            
            <%
                // Processar o cadastro
                try {
                    Cadastro cadastro = new Cadastro();
                    CadastroDAO cadastroDAO = new CadastroDAO();
                    
                    // VERIFICAR SE EMAIL JÁ EXISTE
                    String email = request.getParameter("email");
                    Cadastro usuarioExistente = cadastroDAO.buscarPorEmail(email);
                    
                    if (usuarioExistente != null) {
                        // Email já cadastrado
            %>
                        <div class="success-icon">❌</div>
                        <h1>Email já cadastrado!</h1>
                        <div class="message error">
                            O email <strong><%= email %></strong> já está em uso.<br>
                            Por favor, use outro email.
                        </div>
                        
                        <div class="btn-container">
                            <a href="<%= contextPath %>/index.html" class="btn-primary">
                                ↻ Voltar ao Cadastro
                            </a>
                            <a href="login.jsp" class="btn-primary">
                                → Fazer Login
                            </a>
                        </div>
            <%
                    } else {
                        // Converter data
                        String dataStr = request.getParameter("dataNascimento");
                        java.util.Date dataUtil = new SimpleDateFormat("yyyy-MM-dd").parse(dataStr);
                        java.sql.Date dataSql = new java.sql.Date(dataUtil.getTime());
                        
                        // Validar idade no backend também
                        java.util.Date hoje = new java.util.Date();
                        long diff = hoje.getTime() - dataUtil.getTime();
                        long anos = diff / (1000L * 60 * 60 * 24 * 365);
                        
                        if (anos < 15) {
            %>
                            <div class="success-icon">❌</div>
                            <h1>Idade insuficiente!</h1>
                            <div class="message error">
                                Você deve ter pelo menos 15 anos para se cadastrar.<br>
                                Idade calculada: <strong><%= anos %> anos</strong>.
                            </div>
                            <a href="<%= contextPath %>/index.html" class="btn-primary">
                                ↻ Voltar ao Cadastro
                            </a>
            <%
                        } else {
                            // Preencher objeto
                            cadastro.setEmail(email);
                            cadastro.setSenha(request.getParameter("senha"));
                            cadastro.setNome(request.getParameter("nome"));
                            cadastro.setDataNascimento(dataSql);
                            cadastro.setGenero(request.getParameter("genero"));
                            cadastro.setTermos(request.getParameter("termos") != null);
                            
                            // Salvar no banco
                            boolean sucesso = cadastroDAO.salvar(cadastro);
                            
                            if (sucesso) {
            %>
                                <div class="success-icon">✅</div>
                                <h1>Cadastro Concluído com Sucesso!</h1>
                                <div class="message success">
                                    Parabéns! Sua conta Spotify foi criada. 
                                </div>
                                
                                <div class="user-info">
                                    <div class="info-item">
                                        <span class="info-label">Nome:</span>
                                        <span class="info-value"><%= cadastro.getNome() %></span>
                                    </div>
                                    <div class="info-item">
                                        <span class="info-label">E-mail:</span>
                                        <span class="info-value"><%= cadastro.getEmail() %></span>
                                    </div>
                                    <div class="info-item">
                                        <span class="info-label">ID:</span>
                                        <span class="info-value">#<%= cadastro.getId() %></span>
                                    </div>
                                </div>
                                
                                <div class="btn-container">
                                    <a href="login.jsp?success=true" class="btn-primary">
                                        🎵 Fazer Login
                                    </a>
                                    <a href="<%= contextPath %>/index.html" class="btn-primary">
                                        ＋ Nova Conta
                                    </a>
                                </div>
            <%
                            } else {
            %>
                                <div class="success-icon">❌</div>
                                <h1>Erro no Cadastro</h1>
                                <div class="message error">
                                    Ocorreu um erro ao salvar seus dados.<br>
                                    Por favor, tente novamente.
                                </div>
                                <a href="<%= contextPath %>/index.html" class="btn-primary">
                                    ↻ Tentar Novamente
                                </a>
            <%
                            }
                        }
                    }
                    
                } catch (Exception e) {
            %>
                    <div class="success-icon">⚠️</div>
                    <h1>Erro no Processamento</h1>
                    <div class="message error">
                        Ocorreu um erro: <%= e.getMessage() %>
                    </div>
                    <div class="btn-container">
                        <a href="<%= contextPath %>/index.html" class="btn-primary">
                            ↻ Voltar ao Cadastro
                        </a>
                        <a href="login.jsp" class="btn-primary">
                            → Fazer Login
                        </a>
                    </div>
            <%
                }
            %>
        </div>
        
        <script>
            // Debug: mostrar context path
            console.log("Context Path: <%= contextPath %>");
        </script>
    </body>
</html>