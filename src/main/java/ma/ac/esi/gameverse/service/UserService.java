package ma.ac.esi.gameverse.service;

import ma.ac.esi.gameverse.model.User;
import ma.ac.esi.gameverse.repositroy.UserRepository;

/**
 * @author LENOVO
 **/
public class UserService {

    private UserRepository repository = new UserRepository();

    public boolean authenticate(String login, String password) {

        User user = repository.findUserByCredentials(login, password);

        return user != null;
    }
}
