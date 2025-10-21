package com.mycompany.ferreteria.system.service;


import com.mycompany.ferreteria.system.dao.ClienteDAO;
import com.mycompany.ferreteria.system.model.Cliente;
import java.sql.SQLException;
import java.util.List;

public class ClienteService {
    private ClienteDAO clienteDAO = new ClienteDAO();
    
    public List<Cliente> obtenerTodosClientes() throws SQLException {
        return clienteDAO.obtenerTodos();
    }
    
    public void agregarCliente(Cliente cliente) throws SQLException {
        clienteDAO.agregar(cliente);
    }
    
    public Cliente obtenerClientePorId(int idCliente) throws SQLException {
        return clienteDAO.obtenerPorId(idCliente);
    }
}