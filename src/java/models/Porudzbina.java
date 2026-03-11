package models;

import java.util.Date;

public class Porudzbina {
    private int id;
    private int korisnikId;
    private Date datum;
    private double ukupnaCena;
    private String status;

    public Porudzbina() {}

    public Porudzbina(int id, int korisnikId, Date datum, double ukupnaCena, String status) {
        this.id = id;
        this.korisnikId = korisnikId;
        this.datum = datum;
        this.ukupnaCena = ukupnaCena;
        this.status = status;
    }

   
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getKorisnikId() {
        return korisnikId;
    }

    public void setKorisnikId(int korisnikId) {
        this.korisnikId = korisnikId;
    }

    public Date getDatum() {
        return datum;
    }

    public void setDatum(Date datum) {
        this.datum = datum;
    }

    public double getUkupnaCena() {
        return ukupnaCena;
    }

    public void setUkupnaCena(double ukupnaCena) {
        this.ukupnaCena = ukupnaCena;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
