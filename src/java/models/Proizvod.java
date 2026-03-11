package models;

import java.io.Serializable;

public class Proizvod implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private int id, poeni;
    private String naziv;
    private String tip; 
    private double cena;
    
  
    public Proizvod() {
    }
    
    
    public Proizvod(int id, String naziv, String tip, double cena, int poeni) {
        this.id = id;
        this.naziv = naziv;
        this.tip = tip;
        this.cena = cena;
        this.poeni = poeni;
    }

    public int getPoeni() {
        return poeni;
    }

    public void setPoeni(int poeni) {
        this.poeni = poeni;
    }
    
  
    public Proizvod(String naziv, String tip, double cena) {
        this.naziv = naziv;
        this.tip = tip;
        this.cena = cena;
    }
    
   
    public int getId() {
        return id;
    }
    
    public String getNaziv() {
        return naziv;
    }
    
    public String getTip() {
        return tip;
    }
    
    public double getCena() {
        return cena;
    }
    
    // Setteri
    public void setId(int id) {
        this.id = id;
    }
    
    public void setNaziv(String naziv) {
        this.naziv = naziv;
    }
    
    public void setTip(String tip) {
        this.tip = tip;
    }
    
    public void setCena(double cena) {
        this.cena = cena;
    }
    
    
    @Override
    public String toString() {
        return "Proizvod{" +
                "id=" + id +
                ", naziv='" + naziv + '\'' +
                ", tip='" + tip + '\'' +
                ", cena=" + cena +
                '}';
    }
    
   
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        
        Proizvod proizvod = (Proizvod) obj;
        return id == proizvod.id;
    }
    
    @Override
    public int hashCode() {
        return Integer.hashCode(id);
    }
    
   
    public boolean isSlatko() {
        return "slatko".equalsIgnoreCase(tip);
    }
    
    public boolean isSlano() {
        return "slano".equalsIgnoreCase(tip);
    }
    
   
    public String getFormattedCena() {
        return String.format("%.2f RSD", cena);
    }
}
