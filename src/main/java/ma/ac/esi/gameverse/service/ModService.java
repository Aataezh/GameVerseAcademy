package ma.ac.esi.gameverse.service;

import ma.ac.esi.gameverse.model.Mod;
import ma.ac.esi.gameverse.repositroy.ModRepository;

import java.util.List;

/**
 * @author LENOVO
 **/
public class ModService {

    private ModRepository modRepository = new ModRepository();



    public boolean submitMod(Mod mod) {
        // Validation minimale : le titre est obligatoire
        if (mod.getTitle() == null || mod.getTitle().trim().isEmpty()) {
            return false;
        }
        return modRepository.insertMod(mod);
    }


    public List<Mod> getAllMods() {
        return modRepository.getAllMods();
    }

    public Mod getModById(int id) {
        return modRepository.getModById(id);
    }

    public List<Mod> getModsByCategory(String category) {
        List<Mod> all = modRepository.getAllMods();
        List<Mod> filtered = new java.util.ArrayList<>();
        for (Mod mod : all) {
            if (mod.getCategory() != null && mod.getCategory().equalsIgnoreCase(category)) {
                filtered.add(mod);
            }
        }
        return filtered;
    }
}
