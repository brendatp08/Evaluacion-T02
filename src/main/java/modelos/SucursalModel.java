package modelos;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import database.MySqlConexion;
import entidades.Sucursal;
import interfaces.SucursalInterface;

public class SucursalModel implements SucursalInterface {

	//REGISTRAR
    @Override
    public int registrar(Sucursal sucursal) {

        int value = 0;

        String sql = "INSERT INTO sucursales "
                + "(nombre, region, provincia, distrito, direccion, "
                + "fecha_registro, gerente, dni_gerente, estado) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection cn = MySqlConexion.getConexion();
             PreparedStatement psm = cn.prepareStatement(sql)) {

            psm.setString(1, sucursal.getNombre());
            psm.setString(2, sucursal.getRegion());
            psm.setString(3, sucursal.getProvincia());
            psm.setString(4, sucursal.getDistrito());
            psm.setString(5, sucursal.getDireccion());
            psm.setDate(6, new java.sql.Date(System.currentTimeMillis()));
            psm.setString(7, sucursal.getGerente());
            psm.setString(8, sucursal.getDni());
            psm.setBoolean(9,
                    Boolean.parseBoolean(sucursal.getEstado()));

            value = psm.executeUpdate();

        } catch (Exception e) {
            System.out.println("Error al registrar sucursal:");
            e.printStackTrace();
        }

        return value;
    }

    //LISTAR
    @Override
    public List<Sucursal> listar() {

        List<Sucursal> lista = new ArrayList<Sucursal>();

        String sql = "SELECT * FROM sucursales";

        try (Connection cn = MySqlConexion.getConexion();
             PreparedStatement psm = cn.prepareStatement(sql);
             ResultSet rs = psm.executeQuery()) {
        	
        	System.out.println("BASE DE DATOS: " + cn.getCatalog());

            while (rs.next()) {

                Sucursal sucursal = new Sucursal();

                sucursal.setId(rs.getString("id"));
                sucursal.setNombre(rs.getString("nombre"));
                sucursal.setRegion(rs.getString("region"));
                sucursal.setProvincia(rs.getString("provincia"));
                sucursal.setDistrito(rs.getString("distrito"));
                sucursal.setDireccion(rs.getString("direccion"));
                sucursal.setFecha(rs.getString("fecha_registro"));
                sucursal.setGerente(rs.getString("gerente"));
                sucursal.setDni(rs.getString("dni_gerente"));

                // Convertir Boolean a String
                sucursal.setEstado(
                    rs.getBoolean("estado") ? "true" : "false"
                );

                lista.add(sucursal);
            }

        } catch (Exception e) {
            System.out.println("Error al listar sucursales:");
            e.printStackTrace();
        }

        return lista;
    }

}

