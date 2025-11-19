package ru.almanov.configs;

import lombok.AllArgsConstructor;
import ru.almanov.util.CustomDataSource;

import javax.sql.DataSource;
import java.util.Properties;

@AllArgsConstructor
public class DBConfig {
    private Properties properties;

    static {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }
    }

    public DataSource getDataSource(){
        CustomDataSource customDataSource = new CustomDataSource();
        customDataSource.setUrl(properties.getProperty("db.url"));
        customDataSource.setUsername(properties.getProperty("db.username"));
        customDataSource.setPassword(properties.getProperty("db.password"));

        return customDataSource;
    }
}
