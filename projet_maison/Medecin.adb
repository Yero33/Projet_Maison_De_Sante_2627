with Ada.Text_IO, Ada.Integer_Text_IO, Ada.Float_Text_IO;
use Ada.Text_IO, Ada.Integer_Text_IO, Ada.Float_Text_IO;

package body Medecin is

   -- Helper local : compare deux identites (Prenom, Nom)
   function MemeIdentite (A, B : in T_Identite) return Boolean is
   begin
      return (A.Prenom = B.Prenom) and (A.Nom = B.Nom);
   end MemeIdentite;

   function MemeMedecin (M : T_Medecin; Nom_Med : T_Mot) return Boolean is
   begin
      return M.Nom = Nom_Med;
   end MemeMedecin;

   function PlacesLibresClientele (M : T_Medecin) return Natural is
   begin
      return P - M.Nb_Patients;
   end PlacesLibresClientele;

   function PlacesLibresLendemain (M : T_Medecin) return Natural is
   begin
      return K - M.Nb_Rdv_Lendemain;
   end PlacesLibresLendemain;

   function EstDansClientele
     (M : T_Medecin; Prenom, Nom : T_Mot) return Boolean
   is
      Cible : T_Identite;
   begin
      Cible.Prenom := Prenom;
      Cible.Nom := Nom;

      for I in 1 .. M.Nb_Patients loop
         if MemeIdentite (M.Clientele (I), Cible) then
            return True;
         end if;
      end loop;

      return False;
   end EstDansClientele;

   function GetChiffreAffaires (M : T_Medecin) return Float is
   begin
      return M.Chiffre_Affaires;
   end GetChiffreAffaires;

   function GetNbConsultsJour (M : T_Medecin) return Natural is
   begin
      return M.Nb_Consults_Jour;
   end GetNbConsultsJour;

   procedure AfficherMedecin (M : in T_Medecin) is
   begin
      Put ("Praticien : ");
      Put (M.Nom);
      Put (" | Specialite : ");
      Put (T_Specialite'Image (M.Specialite));
      New_Line;

      Put ("Tarif : ");
      Put (M.Tarif, Fore => 1, Aft => 2, Exp => 0);
      Put (" | CA : ");
      Put (M.Chiffre_Affaires, Fore => 1, Aft => 2, Exp => 0);
      New_Line;

      Put ("Nb patients : ");
      Put (M.Nb_Patients, 1);
      Put (" / ");
      Put (P, 1);
      Put (" | Consults jour : ");
      Put (M.Nb_Consults_Jour, 1);
      Put (" | RDV lendemain : ");
      Put (M.Nb_Rdv_Lendemain, 1);
      New_Line;
   end AfficherMedecin;

   procedure AjouterClient
     (M      : in out T_Medecin;
      Prenom : in T_Mot;
      Nom    : in T_Mot;
      Ok     : out Boolean) is
   begin
      if M.Nb_Patients >= P then
         Ok := False;
      elsif EstDansClientele (M, Prenom, Nom) then
         Ok := True;
      else
         M.Nb_Patients := M.Nb_Patients + 1;
         M.Clientele (M.Nb_Patients).Prenom := Prenom;
         M.Clientele (M.Nb_Patients).Nom := Nom;
         Ok := True;
      end if;
   end AjouterClient;

   procedure RetirerClient
     (M : in out T_Medecin; Prenom : in T_Mot; Nom : in T_Mot)
   is
      Cible  : T_Identite;
      Trouve : Boolean := False;
      Pos    : Positive := 1;
   begin
      Cible.Prenom := Prenom;
      Cible.Nom := Nom;

      for I in 1 .. M.Nb_Patients loop
         if not Trouve and then MemeIdentite (M.Clientele (I), Cible) then
            Trouve := True;
            Pos := I;
         end if;
      end loop;

      if Trouve then
         for I in Pos .. M.Nb_Patients - 1 loop
            M.Clientele (I) := M.Clientele (I + 1);
         end loop;
         M.Nb_Patients := M.Nb_Patients - 1;
      end if;
   end RetirerClient;

   procedure AjouterRdvLendemain
     (M      : in out T_Medecin;
      Prenom : in T_Mot;
      Nom    : in T_Mot;
      Ok     : out Boolean) is
   begin
      if M.Nb_Rdv_Lendemain >= K then
         Ok := False;
      else
         M.Nb_Rdv_Lendemain := M.Nb_Rdv_Lendemain + 1;
         M.Rdv_Lendemain (M.Nb_Rdv_Lendemain).Prenom := Prenom;
         M.Rdv_Lendemain (M.Nb_Rdv_Lendemain).Nom := Nom;
         Ok := True;
      end if;
   end AjouterRdvLendemain;

   procedure AnnulerRdvPatient
     (M : in out T_Medecin; Prenom : in T_Mot; Nom : in T_Mot)
   is
      Cible : T_Identite;
      I     : Positive;
   begin
      Cible.Prenom := Prenom;
      Cible.Nom := Nom;

      -- Compactage dans Consults_Jour
      I := 1;
      while I <= M.Nb_Consults_Jour loop
         if MemeIdentite (M.Consults_Jour (I), Cible) then
            for J in I .. M.Nb_Consults_Jour - 1 loop
               M.Consults_Jour (J) := M.Consults_Jour (J + 1);
            end loop;
            M.Nb_Consults_Jour := M.Nb_Consults_Jour - 1;
         else
            I := I + 1;
         end if;
      end loop;

      -- Compactage dans Rdv_Lendemain
      I := 1;
      while I <= M.Nb_Rdv_Lendemain loop
         if MemeIdentite (M.Rdv_Lendemain (I), Cible) then
            for J in I .. M.Nb_Rdv_Lendemain - 1 loop
               M.Rdv_Lendemain (J) := M.Rdv_Lendemain (J + 1);
            end loop;
            M.Nb_Rdv_Lendemain := M.Nb_Rdv_Lendemain - 1;
         else
            I := I + 1;
         end if;
      end loop;
   end AnnulerRdvPatient;

   procedure RealiserUneConsult (M : in out T_Medecin) is
      Pat_Courant : T_Identite;
   begin
      if M.Nb_Consults_Jour = 0 then
         Put_Line ("Aucune consultation restante aujourd'hui.");
      else
         Pat_Courant := M.Consults_Jour (1);

         for I in 1 .. M.Nb_Consults_Jour - 1 loop
            M.Consults_Jour (I) := M.Consults_Jour (I + 1);
         end loop;
         M.Nb_Consults_Jour := M.Nb_Consults_Jour - 1;
         M.Chiffre_Affaires := M.Chiffre_Affaires + M.Tarif;

         Put ("Consultation realisee pour : ");
         Put (Pat_Courant.Prenom);
         Put (" ");
         Put (Pat_Courant.Nom);
         Put (" | Nouveau CA : ");
         Put (M.Chiffre_Affaires, Fore => 1, Aft => 2, Exp => 0);
         New_Line;
      end if;
   end RealiserUneConsult;

   procedure RealiserToutesConsults (M : in out T_Medecin) is
      Nb_Traitees : Natural := 0;
   begin
      while M.Nb_Consults_Jour > 0 loop
         RealiserUneConsult (M);
         Nb_Traitees := Nb_Traitees + 1;
      end loop;

      Put ("Total consultations realisees dans la journee : ");
      Put (Nb_Traitees, 1);
      Put (" | CA actuel : ");
      Put (M.Chiffre_Affaires, Fore => 1, Aft => 2, Exp => 0);
      New_Line;
   end RealiserToutesConsults;

   procedure AfficherRdvNonHonores (M : in T_Medecin) is
   begin
      if M.Nb_Consults_Jour = 0 then
         Put_Line ("Aucun rendez-vous non honore.");
      else
         Put_Line ("Rendez-vous non honores :");
         for I in 1 .. M.Nb_Consults_Jour loop
            Put ("  - ");
            Put (M.Consults_Jour (I).Prenom);
            Put (" ");
            Put (M.Consults_Jour (I).Nom);
            New_Line;
         end loop;
      end if;
   end AfficherRdvNonHonores;

   procedure BasculerLendemain (M : in out T_Medecin) is
   begin
      M.Consults_Jour := M.Rdv_Lendemain;
      M.Nb_Consults_Jour := M.Nb_Rdv_Lendemain;
      M.Nb_Rdv_Lendemain := 0;
   end BasculerLendemain;

end Medecin;
