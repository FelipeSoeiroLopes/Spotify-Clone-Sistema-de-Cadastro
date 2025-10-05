/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Config;
import java.sql.*;

/** 
 * @author Felipe Soeiro Lopes
 * Data: 19/09/2025
 */
public class ConectaBanco {
    
    // =============================================
    // CONFIGURAÇÕES DO BANCO DE DADOS
    // =============================================
    
    // Configuração para desenvolvimento (MySQL local)
    private static final String URL = "jdbc:mysql://localhost:3306/sistema_cadastro?useTimezone=true&serverTimezone=UTC&useSSL=false&allowPublicKeyRetrieval=true";
    private static final String USUARIO = "root";          // Usuário padrão MySQL
    private static final String SENHA = "";                // Senha do MySQL (vazia se não tiver)
    
    // Configuração alternativa para produção (usuário dedicado)
    /*
    private static final String URL = "jdbc:mysql://localhost:3306/sistema_cadastro?useTimezone=true&serverTimezone=UTC&useSSL=true";
    private static final String USUARIO = "spotify_user";  // Usuário específico
    private static final String SENHA = "Spotify@2025";    // Senha forte
    */
    
    // =============================================
    // MÉTODO PRINCIPAL DE CONEXÃO
    // =============================================
    
    public static Connection conectar() {
        Connection conn = null; 
        try {
            // Registrar o driver JDBC
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Estabelecer conexão
            conn = DriverManager.getConnection(URL, USUARIO, SENHA);
            
            // Verificar se a conexão foi bem-sucedida
            if (conn != null && !conn.isClosed()) {
                System.out.println("✅ Conexão estabelecida com sucesso!");
                System.out.println("📊 Banco: sistema_cadastro");
                System.out.println("👤 Usuário: " + USUARIO);
            }
            
        } catch(ClassNotFoundException ex) {
            System.err.println("❌ Erro - Driver JDBC não encontrado!");
            System.err.println("💡 Verifique se o connector MySQL está no classpath");
            ex.printStackTrace();
            
        } catch(SQLException ex) {
            System.err.println("❌ Erro - Falha na conexão com o banco!");
            System.err.println("📋 Detalhes: " + ex.getMessage());
            System.err.println("💡 Verifique se:");
            System.err.println("   - MySQL está instalado e rodando");
            System.err.println("   - Banco 'sistema_cadastro' existe");
            System.err.println("   - Usuário e senha estão corretos");
            System.err.println("   - Porta 3306 está liberada");
        }
        return conn;
    }
    
    // =============================================
    // MÉTODOS AUXILIARES PARA FECHAR CONEXÕES
    // =============================================
    
    public static void fecharConexao(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
                System.out.println("✅ Conexão fechada com sucesso!");
            } catch(SQLException ex) {
                System.err.println("❌ Erro ao fechar conexão: " + ex.getMessage());
            }
        }
    }
    
    public static void fecharStatement(PreparedStatement stmt) {
        if (stmt != null) {
            try {
                stmt.close();
            } catch(SQLException ex) {
                System.err.println("❌ Erro ao fechar Statement: " + ex.getMessage());
            }
        }
    }
    
    public static void fecharResultSet(ResultSet rs) {
        if (rs != null) {
            try {
                rs.close();
            } catch(SQLException ex) {
                System.err.println("❌ Erro ao fechar ResultSet: " + ex.getMessage());
            }
        }
    }
    
    // =============================================
    // MÉTODO DE TESTE DE CONEXÃO
    // =============================================
    
    public static boolean testarConexao() {
        System.out.println("🧪 Testando conexão com o banco...");
        System.out.println("==================================");
        
        Connection conn = null;
        try {
            conn = conectar();
            if (conn != null && !conn.isClosed()) {
                
                // Testar consulta simples
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as total FROM cadastros");
                
                if (rs.next()) {
                    System.out.println("📊 Total de usuários cadastrados: " + rs.getInt("total"));
                }
                
                rs.close();
                stmt.close();
                
                return true;
            }
        } catch (SQLException ex) {
            System.err.println("❌ Falha no teste de conexão: " + ex.getMessage());
        } finally {
            fecharConexao(conn);
        }
        return false;
    }
    
    // =============================================
    // MÉTODO PARA VERIFICAR ESTRUTURA DO BANCO
    // =============================================
    
    public static void verificarEstrutura() {
        System.out.println("🔍 Verificando estrutura do banco...");
        
        Connection conn = null;
        try {
            conn = conectar();
            if (conn != null) {
                DatabaseMetaData meta = conn.getMetaData();
                
                // Verificar se tabela existe
                ResultSet tables = meta.getTables(null, null, "cadastros", null);
                if (tables.next()) {
                    System.out.println("✅ Tabela 'cadastros' encontrada");
                    
                    // Verificar colunas
                    ResultSet columns = meta.getColumns(null, null, "cadastros", null);
                    System.out.println("📋 Colunas da tabela:");
                    while (columns.next()) {
                        System.out.println("   - " + columns.getString("COLUMN_NAME") + 
                                         " (" + columns.getString("TYPE_NAME") + ")");
                    }
                    columns.close();
                    
                } else {
                    System.out.println("❌ Tabela 'cadastros' não encontrada!");
                    System.out.println("💡 Execute o script SQL para criar o banco");
                }
                tables.close();
            }
        } catch (SQLException ex) {
            System.err.println("❌ Erro ao verificar estrutura: " + ex.getMessage());
        } finally {
            fecharConexao(conn);
        }
    }
}