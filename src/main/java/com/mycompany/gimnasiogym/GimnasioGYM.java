package com.mycompany.gimnasiogym;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class GimnasioGYM {

    public static void main(String[] args) {
        String usuario="root";
        String password="";
        String url="jdbc:mysql://localhost:3306/gimnasiogym";
        Connection conexion;
        Statement statement;
        ResultSet rs;
        
        try {
            conexion= DriverManager.getConnection(url, usuario, password);
            statement= conexion.createStatement();
            rs= statement.executeQuery("SELECT * FROM socio ORDER BY id_socio ASC");
            while(rs.next()){
                System.out.println(rs.getString("nombre"));
            }
           //Restricción para evitar Registros de nombres duplicados
           //Try anidado para solucionar ALTER TABLE doble ejecutación
           try{
            statement.execute("ALTER TABLE socio ADD UNIQUE (NOMBRE)");
            System.out.println("Restricción UNIQUE agregada exitosamente");
           }catch(java.sql.SQLException ex){}
            //Inserción de datos
             statement.execute("INSERT IGNORE INTO `socio` (`id_socio`, `nombre`) VALUES (NULL, 'Stiven');");
             System.out.println("");
             rs= statement.executeQuery("SELECT * FROM socio ORDER BY id_socio ASC");
            while(rs.next()){
                System.out.println(rs.getString("nombre"));
            }
            //Actualización de datos
            statement.execute("UPDATE `socio` SET `nombre` = 'Luis' WHERE `socio`.`id_socio` = 6;");
            statement.execute("UPDATE `socio` SET `nombre` = 'Jeassy' WHERE `socio`.`id_socio` = 8;");
            System.out.println("");
            rs= statement.executeQuery("SELECT * FROM socio ORDER BY id_socio ASC");
            while(rs.next()){
                System.out.println(rs.getString("nombre"));
            }
            //Eliminación de datos
            statement.execute("DELETE FROM `socio` WHERE `usuarios`.`id_socio` = 9");
            System.out.println("");
            rs= statement.executeQuery("SELECT * FROM socio ORDER BY id_socio ASC");
            while(rs.next()){
                System.out.println(rs.getString("nombre"));
            }
        } catch (SQLException ex) {
            System.getLogger(GimnasioGYM.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }
}
