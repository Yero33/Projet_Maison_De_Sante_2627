with Ada.Text_IO, Ada.Integer_Text_IO, Outils, Patients, Medecin, Centre;
use Ada.Text_IO, Ada.Integer_Text_IO, Outils, Patients, Medecin, Centre;

procedure Main is
   Pat       : T_Patient;
   Med_Nom   : T_Mot := (others => ' ');
   Date_Test : T_Date;

   --! ======= TEST MEDECIN ==================
   Med    : T_Medecin;
   Ok     : Boolean;
   P1_Pre : T_Mot := (others => ' ');
   P1_Nom : T_Mot := (others => ' ');
   P2_Pre : T_Mot := (others => ' ');
   P2_Nom : T_Mot := (others => ' ');

   --! ======= TEST MEDECIN ==================
   C : T_Centre;

   function M (S : String) return T_Mot is
      Res : T_Mot := (others => ' ');
   begin
      for I in 1 .. S'Length loop
         if I <= TAILLE_NOM then
            Res (I) := S (S'First + I - 1);
         end if;
      end loop;
      return Res;
   end M;
begin
   Med_Nom (1 .. 5) := "Sleep";
   Date_Test.Jour := 21;
   Date_Test.Annee := 2026;

   SaisiePatient (Pat);
   DefinirTraitant (Pat, dentiste, Med_Nom);
   MajApresConsult (Pat, Date_Test, 28.0, sanguin);
   AfficherFiche (Pat);

   if MemePatient (Pat, Pat.Identite.Prenom, Pat.Identite.Nom) then
      Put_Line ("Test MemePatient : OK");
   end if;

   --! ======= TEST MEDECIN ==================
   Med.Nom (1 .. 5) := "Sleep";
   Med.Specialite := dentiste;
   Med.Tarif := 28.0;

   P1_Pre (1 .. 8) := "Michelle";
   P1_Nom (1 .. 3) := "Ine";
   P2_Pre (1 .. 5) := "Harry";
   P2_Nom (1 .. 6) := "Potter";

   AjouterClient (Med, P1_Pre, P1_Nom, Ok);
   AjouterClient (Med, P2_Pre, P2_Nom, Ok);

   AjouterRdvLendemain (Med, P1_Pre, P1_Nom, Ok);
   AjouterRdvLendemain (Med, P2_Pre, P2_Nom, Ok);

   Put_Line ("--- Passage au lendemain ---");
   AfficherRdvNonHonores (Med);
   BasculerLendemain (Med);

   Put_Line ("--- Annulation RDV Harry Potter ---");
   AnnulerRdvPatient (Med, P2_Pre, P2_Nom);

   Put_Line ("--- Realisation d'une consultation ---");
   RealiserUneConsult (Med);

   Put_Line ("--- Etat final du praticien ---");
   AfficherMedecin (Med);

   --! ======= TEST CENTRE ==================
   C.Nb_Medecins := 0;
   C.Date_Jour.Jour := 20;
   C.Date_Jour.Mois := 11;
   C.Date_Jour.Annee := 2026;

   addMedecin (C, M ("Sleep "), dentiste, 28.0);
   addMedecin (C, M ("Greene "), general, 25.0);
   addMedecin (C, M ("Ross "), general, 25.0);
   addMedecin (C, M ("White "), gyneco, 25.0);

   addPatient (C, M ("Sleep "), M ("Michelle "), M ("Ine "), True);
   addPatient (C, M ("Ross "), M ("Hermione "), M ("Granger "), True);
   addPatient
     (C,
      M ("House "),
      M ("Oussama "),
      M ("Lerbon "),
      False); -- non ajouté car House absent ici

   addRdv (C, M ("Hermione"), M ("Granger "), general);
   addRdv (C, M ("Oussama "), M ("Lerbon"), gyneco); -- erreur attendue

   AfficherTousMedecins (C);
   PasserAuLendemain (C);
end Main;
