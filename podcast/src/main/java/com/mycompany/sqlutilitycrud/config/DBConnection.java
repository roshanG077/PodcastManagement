package com.mycompany.sqlutilitycrud.config;

import javax.sql.DataSource;
import java.io.InputStream;
import java.util.Properties;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.datasource.DriverManagerDataSource;

@Configuration
public class DBConnection {
    
    private String url;
    private String username;
    private String password;

    public DBConnection() {
        try (InputStream is = getClass().getClassLoader().getResourceAsStream("db.properties")) {
            Properties prop = new Properties();
            if (is != null) {
                prop.load(is);
                this.url = prop.getProperty("db.url");
                this.username = prop.getProperty("db.username");
                this.password = prop.getProperty("db.password");
            } else {
                // Fallback to local default credentials if property file is not found
                this.url = "jdbc:mysql://localhost:3306/user";
                this.username = "root";
                this.password = "";
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Bean
    public DataSource dataSource() {
        DriverManagerDataSource ds = new DriverManagerDataSource();
        ds.setDriverClassName("com.mysql.cj.jdbc.Driver");
        ds.setUrl(url);
        ds.setUsername(username);
        ds.setPassword(password);
        return ds;
    }
    
    public NamedParameterJdbcTemplate jdbcTemplate() {
        return new NamedParameterJdbcTemplate(dataSource());
    }
    
}
