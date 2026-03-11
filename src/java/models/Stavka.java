/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package models;




public class Stavka {
    private int id;
    private int porudzbinaId;
    private int proizvodId;
    private int kolicina;

    public Stavka() {}

    public Stavka(int id, int porudzbinaId, int proizvodId, int kolicina) {
        this.id = id;
        this.porudzbinaId = porudzbinaId;
        this.proizvodId = proizvodId;
        this.kolicina = kolicina;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getPorudzbinaId() {
        return porudzbinaId;
    }

    public void setPorudzbinaId(int porudzbinaId) {
        this.porudzbinaId = porudzbinaId;
    }

    public int getProizvodId() {
        return proizvodId;
    }

    public void setProizvodId(int proizvodId) {
        this.proizvodId = proizvodId;
    }

    public int getKolicina() {
        return kolicina;
    }

    public void setKolicina(int kolicina) {
        this.kolicina = kolicina;
    }
}

