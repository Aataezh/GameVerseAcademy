package ma.ac.esi.gameverse.repositroy;

/**
 * @author LENOVO
 **/
import ma.ac.esi.gameverse.model.User;
import ma.ac.esi.gameverse.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserRepository {

    public User findUserByCredentials(String login, String password) {

        try {

            Connection conn = DBUtil.getConnection();

            String sql = "SELECT * FROM user WHERE Login=? AND Pass=?";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, login);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return new User(
                        rs.getInt("iDUser"),
                        rs.getString("Login"),
                        rs.getString("Pass")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }
}
