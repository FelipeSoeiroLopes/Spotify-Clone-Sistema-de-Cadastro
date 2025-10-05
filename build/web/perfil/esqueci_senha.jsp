<%-- 
    Document   : esqueci_senha
    Created on : 19 de set. de 2025
    Author     : Felipe Soeiro Lopes
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Recuperar Senha - Spotify</title>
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
                max-width: 450px;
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
                margin-bottom: 20px;
                font-size: 24px;
                font-weight: 600;
            }
            
            .subtitle {
                text-align: center;
                color: #b3b3b3;
                margin-bottom: 30px;
                font-size: 16px;
                line-height: 1.5;
            }
            
            .form-group {
                display: flex;
                flex-direction: column;
                gap: 12px;
                margin-bottom: 25px;
            }
            
            label {
                font-weight: 600;
                color: #b3b3b3;
                font-size: 14px;
            }
            
            input[type="email"] {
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
                width: 100%;
            }
            
            .btn-primary:hover {
                background: #1fdf64;
                transform: scale(1.02);
            }
            
            .btn-secondary {
                background: transparent;
                color: #b3b3b3;
                padding: 16px;
                border: 1px solid #535353;
                border-radius: 30px;
                font-size: 16px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                width: 100%;
                margin-top: 10px;
            }
            
            .btn-secondary:hover {
                background: #282828;
                border-color: #1ed760;
            }
            
            .message {
                padding: 15px;
                border-radius: 6px;
                margin: 20px 0;
                text-align: center;
                font-weight: 600;
                display: none;
            }
            
            .success {
                background: #1ed760;
                color: black;
                display: block;
            }
            
            .error {
                background: #e22134;
                color: white;
                display: block;
            }
            
            .info {
                background: #282828;
                padding: 15px;
                border-radius: 6px;
                margin: 20px 0;
                font-size: 14px;
                line-height: 1.5;
                color: #b3b3b3;
            }
            
            .links {
                text-align: center;
                margin-top: 25px;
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
            
            .loading {
                text-align: center;
                color: #b3b3b3;
                margin: 10px 0;
                display: none;
            }
            
            .step-indicator {
                text-align: center;
                margin-bottom: 25px;
                font-size: 14px;
                color: #b3b3b3;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="logo">Spotify</div>
            <div class="step-indicator">Etapa 1 de 2</div>
            
            <h2>Recuperar sua senha</h2>
            <p class="subtitle">Digite seu email para receber instruções de redefinição de senha.</p>
            
            <%
                // Processar o formulário
                if ("POST".equals(request.getMethod())) {
                    String email = request.getParameter("email");
                    
                    if (email != null && !email.trim().isEmpty()) {
                        // Simular envio de email (em produção, integrar com serviço de email)
            %>
                        <div class="message success" id="successMessage">
                            ✅ Email enviado com sucesso!<br>
                            Verifique sua caixa de entrada em: <strong><%= email %></strong>
                        </div>
                        
                        <div class="info">
                            📧 <strong>Instruções enviadas:</strong><br>
                            • Link para redefinir senha<br>
                            • Válido por 24 horas<br>
                            • Verifique a pasta de spam
                        </div>
                        
                        <div class="links">
                            <a href="<%= contextPath %>/perfil/login.jsp" class="link">← Voltar para o login</a>
                        </div>
            <%
                    } else {
            %>
                        <div class="message error" id="errorMessage">
                            ❌ Por favor, digite um email válido.
                        </div>
            <%
                    }
                }
            %>
            
            <div id="formContainer">
                <form method="post" action="<%= contextPath %>/perfil/esqueci_senha.jsp">
                    <div class="form-group">
                        <label for="email">Endereço de email</label>
                        <input type="email" id="email" name="email" placeholder="seu@email.com" required>
                    </div>
                    
                    <button type="submit" class="btn-primary">Enviar instruções</button>
                </form>
                
                <div class="loading" id="loadingIndicator">
                    ⏳ Enviando email...
                </div>
                
                <button class="btn-secondary" onclick="window.location.href='<%= contextPath %>/perfil/login.jsp'">
                    ← Voltar para o login
                </button>
                
                <div class="info">
                    🔒 <strong>Dica de segurança:</strong><br>
                    • Use senhas fortes e únicas<br>
                    • Ative a verificação em duas etapas<br>
                    • Mantenha seu email de recuperação atualizado
                </div>
            </div>
        </div>

        <script>
            // Mostrar loading durante o envio
            document.querySelector('form').addEventListener('submit', function() {
                document.getElementById('loadingIndicator').style.display = 'block';
                document.querySelector('.btn-primary').disabled = true;
            });
            
            // Validar email em tempo real
            document.getElementById('email').addEventListener('blur', function() {
                const email = this.value.trim();
                const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                
                if (email && !emailRegex.test(email)) {
                    this.style.borderColor = '#e22134';
                } else {
                    this.style.borderColor = '#535353';
                }
            });
            
            // Auto-focus no campo email
            document.getElementById('email').focus();
        </script>
    </body>
</html>