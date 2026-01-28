class Infos{
  String nom;
  String prenom;
  String classe;
  double notefinale;

 
  Infos(this.nom, this.prenom, this.classe, this.notefinale);
  bool get isPassed => notefinale >= 10.0;
}

  