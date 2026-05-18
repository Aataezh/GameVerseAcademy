package ma.ac.esi.gameverse.model;

/**
 * @author LENOVO
 **/
import java.sql.Timestamp;
public class Mod {
    private int id;
    private String title;
    private String category;
    private String author;
    private String description;
    private int downloads;
    private Timestamp createdAt;
    private String developer;
    private String publisher;
    private String platform;
    private String releaseDate;
    private int metacritic;

    public Mod() {
    }

    public Mod(int id, String title, String category, String author, String description, int downloads, Timestamp createdAt, String developer, String publisher, String platform, String releaseDate, int metacritic) {
        this.id = id;
        this.title = title;
        this.category = category;
        this.author = author;
        this.description = description;
        this.downloads = downloads;
        this.createdAt = createdAt;
        this.developer = developer;
        this.publisher = publisher;
        this.platform = platform;
        this.releaseDate = releaseDate;
        this.metacritic = metacritic;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public int getDownloads() {
        return downloads;
    }

    public void setDownloads(int downloads) {
        this.downloads = downloads;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public String getDeveloper() {
        return developer;
    }

    public void setDeveloper(String developer) {
        this.developer = developer;
    }

    public String getPublisher() {
        return publisher;
    }

    public void setPublisher(String publisher) {
        this.publisher = publisher;
    }

    public String getPlatform() {
        return platform;
    }

    public void setPlatform(String platform) {
        this.platform = platform;
    }

    public String getReleaseDate() {
        return releaseDate;
    }

    public void setReleaseDate(String releaseDate) {
        this.releaseDate = releaseDate;
    }

    public int getMetacritic() {
        return metacritic;
    }

    public void setMetacritic(int metacritic) {
        this.metacritic = metacritic;
    }

    @Override
    public String toString() {
        return "Mod{" +
                "id=" + id +
                ", title='" + title + '\'' +
                ", developer='" + developer + '\'' +
                '}';
    }
}