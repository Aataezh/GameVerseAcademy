package ma.ac.esi.gameverse;


import ma.ac.esi.gameverse.controller.LoginController;
import org.apache.catalina.Context;
import org.apache.catalina.startup.Tomcat;
import java.io.File;
import ma.ac.esi.gameverse.controller.ModController;
import ma.ac.esi.gameverse.controller.ModSubmitController;
import ma.ac.esi.gameverse.controller.LogoutController;

public class Main {

    public static void main(String[] args) throws Exception {

        Tomcat tomcat = new Tomcat();
        tomcat.setPort(6061);
        tomcat.setBaseDir("tomcat");
        tomcat.getConnector();

        String webappDir = "src/main/webapp"; 
        File webDir = new File(webappDir);

        // Si le dossier n'est pas trouvé (cas fréquent en copie), on affiche une alerte
        if (!webDir.exists()) {
            System.err.println("Dossier webapp introuvable à : " + webDir.getAbsolutePath());
            // Solution de secours : essayer le dossier courant
            webappDir = "."; 
        }

        Context ctx = tomcat.addWebapp("/gameverseacademy", new File(webappDir).getAbsolutePath());
        ctx.setParentClassLoader(Main.class.getClassLoader());

        // Enregistrement des servlets
        Tomcat.addServlet(ctx, "LoginController", new LoginController()).setLoadOnStartup(1);
        ctx.addServletMappingDecoded("/LoginController", "LoginController");

        Tomcat.addServlet(ctx, "ModController", new ModController()).setLoadOnStartup(1);
        ctx.addServletMappingDecoded("/mods", "ModController");

        // Submit Mod
        Tomcat.addServlet(ctx, "ModSubmitController", new ModSubmitController()).setLoadOnStartup(1);
        ctx.addServletMappingDecoded("/ModSubmitController", "ModSubmitController");

        // Logout
        Tomcat.addServlet(ctx, "LogoutController", new LogoutController()).setLoadOnStartup(1);
        ctx.addServletMappingDecoded("/LogoutController", "LogoutController");

        tomcat.start();
        System.out.println(">>> http://localhost:6061/gameverseacademy/");

        Runtime.getRuntime().addShutdownHook(new Thread(() -> {
            try { tomcat.stop(); tomcat.destroy(); }
            catch (Exception e) { e.printStackTrace(); }
        }));

        tomcat.getServer().await();
    }
}