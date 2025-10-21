package com.mycompany.ferreteria.system.service;


import com.mycompany.ferreteria.system.dao.UsuarioDAO;
import com.mycompany.ferreteria.system.model.Usuario;
import java.sql.SQLException;
import java.util.List;

public class UsuarioService {
    private UsuarioDAO usuarioDAO = new UsuarioDAO();
    
    public Usuario autenticar(String username, String password) throws SQLException {
        return usuarioDAO.autenticar(username, password);
    }
    
    public List<Usuario> obtenerTodosUsuarios() throws SQLException {
        return usuarioDAO.obtenerTodos();
    }
    
    public void crearUsuario(Usuario usuario) throws SQLException {
        usuarioDAO.crear(usuario);
    }
}