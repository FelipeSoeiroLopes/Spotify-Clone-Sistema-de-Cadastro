/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;

import Config.ConectaBanco;
import model.Cadastro;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/** 
 * @author Felipe Soeiro Lopes
 * Data: 19/09/2025
 */
public class CadastroDAO {
    
    // SALVAR CADASTRO (sem telefone)
    public boolean salvar(Cadastro cadastro) {
        Connection conn = null;
        PreparedStatement stmt = null;
        
        try {
            conn = ConectaBanco.conectar();
            if (conn == null) return false;
            
            String sql = "INSERT INTO cadastros (nome, data_nascimento, genero, email, termos, senha) VALUES (?, ?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            
            stmt.setString(1, cadastro.getNome());
            stmt.setDate(2, new java.sql.Date(cadastro.getDataNascimento().getTime()));
            stmt.setString(3, cadastro.getGenero());
            stmt.setString(4, cadastro.getEmail());
            stmt.setBoolean(5, cadastro.isTermos());
            stmt.setString(6, cadastro.getSenha());
            
            int rowsAffected = stmt.executeUpdate();
            
            if (rowsAffected > 0) {
                ResultSet rs = stmt.getGeneratedKeys();
                if (rs.next()) {
                    cadastro.setId(rs.getInt(1));
                }
            }
            
            return rowsAffected > 0;
            
        } catch (SQLException ex) {
            System.out.println("Erro SQL ao salvar: " + ex.getMessage());
            return false;
        } finally {
            try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
    }
    
    // BUSCAR POR EMAIL (sem telefone)
    public Cadastro buscarPorEmail(String email) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        Cadastro cadastro = null;
        
        try {
            conn = ConectaBanco.conectar();
            if (conn == null) return null;
            
            String sql = "SELECT id, nome, data_nascimento, genero, email, termos, senha FROM cadastros WHERE email = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, email);
            rs = stmt.executeQuery();
            
            if (rs.next()) {
                cadastro = new Cadastro();
                cadastro.setId(rs.getInt("id"));
                cadastro.setNome(rs.getString("nome"));
                cadastro.setDataNascimento(rs.getDate("data_nascimento"));
                cadastro.setGenero(rs.getString("genero"));
                cadastro.setEmail(rs.getString("email"));
                cadastro.setTermos(rs.getBoolean("termos"));
                cadastro.setSenha(rs.getString("senha"));
            }
            
        } catch (SQLException ex) {
            System.out.println("Erro SQL ao buscar por email: " + ex.getMessage());
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
        
        return cadastro;
    }
    
    // OUTROS MÉTODOS (também atualizados sem telefone)
    public Cadastro buscar(int id) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        Cadastro cadastro = null;
        
        try {
            conn = ConectaBanco.conectar();
            if (conn == null) return null;
            
            String sql = "SELECT id, nome, data_nascimento, genero, email, termos, senha FROM cadastros WHERE id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            rs = stmt.executeQuery();
            
            if (rs.next()) {
                cadastro = new Cadastro();
                cadastro.setId(rs.getInt("id"));
                cadastro.setNome(rs.getString("nome"));
                cadastro.setDataNascimento(rs.getDate("data_nascimento"));
                cadastro.setGenero(rs.getString("genero"));
                cadastro.setEmail(rs.getString("email"));
                cadastro.setTermos(rs.getBoolean("termos"));
                cadastro.setSenha(rs.getString("senha"));
            }
            
        } catch (SQLException ex) {
            System.out.println("Erro SQL ao buscar: " + ex.getMessage());
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
        
        return cadastro;
    }
}