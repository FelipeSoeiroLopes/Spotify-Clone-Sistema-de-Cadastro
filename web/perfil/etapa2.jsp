<%-- 
    Document   : etapa2
    Created on : 19 de set. de 2025
    Author     : Felipe Soeiro Lopes
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cadastro - Etapa 2</title>
        <style>
            /* (Manter o mesmo estilo da etapa 1) */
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
            
            .form-group {
                display: flex;
                flex-direction: column;
                gap: 8px;
            }
            
            label {
                font-weight: 600;
                color: #b3b3b3;
                font-size: 14px;
            }
            
            input, select {
                padding: 16px;
                background: #121212;
                border: 1px solid #535353;
                border-radius: 6px;
                font-size: 16px;
                color: white;
                transition: all 0.3s ease;
            }
            
            input:focus, select:focus {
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
                margin-top: 10px;
            }
            
            .btn-primary:hover {
                background: #1fdf64;
                transform: scale(1.02);
            }
            
            .radio-group {
                display: flex;
                flex-direction: column;
                gap: 12px;
                margin: 10px 0;
            }
            
            .radio-option {
                display: flex;
                align-items: center;
                gap: 10px;
            }
            
            .radio-option input[type="radio"] {
                margin: 0;
            }
            
            .info {
                background: #282828;
                padding: 15px;
                border-radius: 6px;
                margin: 15px 0;
                font-size: 14px;
                line-height: 1.5;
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
            <div class="progress">Etapa 2 de 3</div>
            
            <h2>Fale de você</h2>
            
            <form id="etapa2Form" method="post" action="etapa3.jsp">
                <input type="hidden" name="email" value="<%= request.getParameter("email") %>">
                <input type="hidden" name="senha" value="<%= request.getParameter("senha") %>">
                
                <div class="form-group">
                    <label for="nome">Nome</label>
                    <input type="text" id="nome" name="nome" placeholder="Seu nome completo" required>
                    <div class="info">Este nome aparecerá no seu perfil</div>
                </div>
                
                <div class="form-group">
                    <label for="dataNascimento">Data de nascimento</label>
                    <input type="date" id="dataNascimento" name="dataNascimento" required>
                    <div class="info">
                        <span>Por que precisamos da sua data de nascimento?</span>
                        <a href="#" class="link">Saiba mais.</a>
                    </div>
                </div>
                
                <div class="form-group">
                    <label>Gênero</label>
                    <div class="info">
                        Usamos seu gênero para ajudar a personalizar nossas recomendações de conteúdo e anúncios pra você.
                    </div>
                    <div class="radio-group">
                        <div class="radio-option">
                            <input type="radio" id="homem" name="genero" value="Homem" required>
                            <label for="homem">Homem</label>
                        </div>
                        <div class="radio-option">
                            <input type="radio" id="mulher" name="genero" value="Mulher">
                            <label for="mulher">Mulher</label>
                        </div>
                        <div class="radio-option">
                            <input type="radio" id="nao-binario" name="genero" value="Não binário">
                            <label for="nao-binario">Não binário</label>
                        </div>
                        <div class="radio-option">
                            <input type="radio" id="outro" name="genero" value="Outro">
                            <label for="outro">Outro</label>
                        </div>
                        <div class="radio-option">
                            <input type="radio" id="prefiro-nao-dizer" name="genero" value="Prefiro não dizer">
                            <label for="prefiro-nao-dizer">Prefiro não dizer</label>
                        </div>
                    </div>
                </div>
                
                <button type="submit" class="btn-primary">Avançar</button>
            </form>
        </div>
    </body>
</html>
<script>
    document.getElementById('etapa2Form').addEventListener('submit', function(e) {
        const dataNascimento = new Date(document.getElementById('dataNascimento').value);
        const hoje = new Date();
        
        // Calcular idade
        let idade = hoje.getFullYear() - dataNascimento.getFullYear();
        const mes = hoje.getMonth() - dataNascimento.getMonth();
        
        if (mes < 0 || (mes === 0 && hoje.getDate() < dataNascimento.getDate())) {
            idade--;
        }
        
        // Validar se tem pelo menos 15 anos
        if (idade < 15) {
            e.preventDefault();
            alert('❌ Você deve ter pelo menos 15 anos para se cadastrar no Spotify.');
            return false;
        }
        
        // Validar data futura
        if (dataNascimento > hoje) {
            e.preventDefault();
            alert('❌ Data de nascimento não pode ser futura.');
            return false;
        }
        
        // Validar data mínima (ex: 1900)
        const dataMinima = new Date('1900-01-01');
        if (dataNascimento < dataMinima) {
            e.preventDefault();
            alert('❌ Data de nascimento inválida.');
            return false;
        }
        
        return true;
    });
    
    // Limitar seleção de data no input
    document.getElementById('dataNascimento').max = new Date().toISOString().split('T')[0];
    
    // Calcular data mínima (15 anos atrás)
    const dataMinima = new Date();
    dataMinima.setFullYear(dataMinima.getFullYear() - 15);
    document.getElementById('dataNascimento').max = dataMinima.toISOString().split('T')[0];
</script>