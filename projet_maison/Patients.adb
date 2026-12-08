with Ada.Text_IO, Ada.Integer_Text_IO, Ada.Float_Text_IO;
use Ada.Text_IO, Ada.Integer_Text_IO, Ada.Float_Text_IO;

package body Patients is

   function MemePatient
     (P : in T_Patient; Prenom, Nom : in T_Mot) return Boolean is
   begin
      return (P.Identite.Prenom = Prenom) and (P.Identite.Nom = Nom);
   end MemePatient;

   function ATraitant (P : in T_Patient; Spe : in T_Specialite) return Boolean
   is
   begin
      return P.Traitants (Spe) /= NOM_VIDE;
   end ATraitant;

   function GetTraitant (P : in T_Patient; Spe : in T_Specialite) return T_Mot
   is
   begin
      return P.Traitants (Spe);
   end GetTraitant;

   function GetNbConsults (P : in T_Patient) return Natural is
   begin
      return P.Nb_Consults;
   end GetNbConsults;

   function GetMontantTotal (P : in T_Patient) return Float is
   begin
      return P.Montant_Total;
   end GetMontantTotal;

   procedure SaisiePatient (P : out T_Patient) is
      Choix_Sexe : Integer;
   begin
      P.Identite.Prenom := (others => ' ');
      P.Identite.Nom := (others => ' ');
      P.Identite.Prenom (1 .. 8) := "Michelle";
      P.Identite.Nom (1 .. 3) := "Ine";

      loop
         begin
            Put_Line ("La patiente est-elle une femme ? (1 = oui, 0 = non)");
            Get (Choix_Sexe);
            Skip_Line;
            exit when Choix_Sexe = 0 or Choix_Sexe = 1;
            Put_Line ("Valeur invalide, saisissez 0 ou 1.");
         exception
            when others =>
               Skip_Line;
               Put_Line ("Erreur de saisie.");
         end;
      end loop;

      P.Est_Femme := (Choix_Sexe = 1);
      P.Traitants := (others => NOM_VIDE);
      P.Nb_Consults := 0;
      P.Examens := (others => aucun);
      P.Montant_Total := 0.0;
   end SaisiePatient;

   procedure AfficherFiche (P : in T_Patient) is
   begin
      Put ("Patient : ");
      Put (P.Identite.Prenom);
      Put (" ");
      Put (P.Identite.Nom);
      New_Line;

      Put ("Nb consultations : ");
      Put (P.Nb_Consults, 1);
      New_Line;

      Put ("Montant total : ");
      Put (P.Montant_Total, Fore => 1, Aft => 2, Exp => 0);
      New_Line;

      for S in T_Specialite loop
         if ATraitant (P, S) then
            Put ("  Traitant ");
            Put (T_Specialite'Image (S));
            Put (" : ");
            Put (P.Traitants (S));
            New_Line;
         end if;
      end loop;
   end AfficherFiche;

   procedure DefinirTraitant
     (P : in out T_Patient; Spe : in T_Specialite; Nom_Med : in T_Mot) is
   begin
      P.Traitants (Spe) := Nom_Med;
   end DefinirTraitant;

   procedure EffacerTraitant (P : in out T_Patient; Spe : in T_Specialite) is
   begin
      P.Traitants (Spe) := NOM_VIDE;
   end EffacerTraitant;

   procedure AjouterExamen (P : in out T_Patient; Ex : in T_Examen) is
   begin
      for I in reverse 2 .. P.Examens'Last loop
         P.Examens (I) := P.Examens (I - 1);
      end loop;
      P.Examens (1) := Ex;
   end AjouterExamen;

   procedure MajApresConsult
     (P        : in out T_Patient;
      Date_C   : in T_Date;
      Montant  : in Float;
      Examen_P : in T_Examen) is
   begin
      P.Nb_Consults := P.Nb_Consults + 1;
      P.Derniere_Consult := Date_C;
      P.Montant_Total := P.Montant_Total + Montant;
      AjouterExamen (P, Examen_P);
   end MajApresConsult;

end Patients;
