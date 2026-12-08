with Ada.Text_IO, Ada.Integer_Text_IO, Ada.Float_Text_IO;
use Ada.Text_IO, Ada.Integer_Text_IO, Ada.Float_Text_IO;

package body Centre is

   -- Utilitaire local : copie une chaine courte (ex. "Sleep ") dans un T_Mot fixe
   function FormaterMot (S : in String) return T_Mot is
      Res   : T_Mot := (others => ' ');
      Borne : Natural;
   begin
      if S'Length <= TAILLE_NOM then
         Borne := S'Length;
      else
         Borne := TAILLE_NOM;
      end if;

      for I in 1 .. Borne loop
         Res (I) := S (S'First + I - 1);
      end loop;

      return Res;
   end FormaterMot;

   function ChercherMedecin
     (C : in T_Centre; Nom_Med : in T_Mot) return Natural is
   begin
      for I in 1 .. C.Nb_Medecins loop
         if MemeMedecin (C.Medecins (I), Nom_Med) then
            return I;
         end if;
      end loop;
      return 0;
   end ChercherMedecin;

   function ChercherPatient
     (C : in T_Centre; Prenom, Nom : in T_Mot) return Natural is
   begin
      for I in 1 .. C.Nb_Patients loop
         if MemePatient (C.Patients (I), Prenom, Nom) then
            return I;
         end if;
      end loop;
      return 0;
   end ChercherPatient;

   function ChiffreAffairesGlobal (C : in T_Centre) return Float is
      Total : Float := 0.0;
   begin
      for I in 1 .. C.Nb_Medecins loop
         Total := Total + GetChiffreAffaires (C.Medecins (I));
      end loop;
      return Total;
   end ChiffreAffairesGlobal;

   procedure addMedecin
     (C          : in out T_Centre;
      Nom_Med    : in T_Mot;
      Specialite : in T_Specialite;
      Tarif      : in Float)
   is
      Nouveau : T_Medecin;
   begin
      if C.Nb_Medecins >= N then
         Put_Line
           ("Maison de sante complete : impossible d'ajouter le praticien.");
      elsif ChercherMedecin (C, Nom_Med) > 0 then
         Put_Line ("Un praticien avec ce nom existe deja.");
      else
         Nouveau.Nom := Nom_Med;
         Nouveau.Specialite := Specialite;
         Nouveau.Tarif := Tarif;
         Nouveau.Chiffre_Affaires := 0.0;
         Nouveau.Nb_Patients := 0;
         Nouveau.Nb_Consults_Jour := 0;
         Nouveau.Nb_Rdv_Lendemain := 0;

         C.Nb_Medecins := C.Nb_Medecins + 1;
         C.Medecins (C.Nb_Medecins) := Nouveau;
      end if;
   end addMedecin;

   procedure addPatient
     (C         : in out T_Centre;
      Nom_Med   : in T_Mot;
      Prenom    : in T_Mot;
      Nom       : in T_Mot;
      Est_Femme : in Boolean)
   is
      Idx_Med : Natural;
      Idx_Pat : Natural;
      Ok      : Boolean;
      Pat_Tmp : T_Patient;
   begin
      Idx_Med := ChercherMedecin (C, Nom_Med);
      if Idx_Med = 0 then
         Put_Line ("Praticien introuvable pour l'ajout du patient.");
         return;
      end if;

      if (C.Medecins (Idx_Med).Specialite = gyneco) and (not Est_Femme) then
         Put_Line
           ("Erreur : seules les femmes peuvent consulter un gynecologue.");
         return;
      end if;

      if PlacesLibresClientele (C.Medecins (Idx_Med)) = 0 then
         Put_Line ("Clientele du praticien saturee.");
         return;
      end if;

      AjouterClient (C.Medecins (Idx_Med), Prenom, Nom, Ok);
      if not Ok then
         return;
      end if;

      Idx_Pat := ChercherPatient (C, Prenom, Nom);
      if Idx_Pat = 0 then
         if C.Nb_Patients < MAX_PATIENTS then
            Pat_Tmp.Identite.Prenom := Prenom;
            Pat_Tmp.Identite.Nom := Nom;
            Pat_Tmp.Est_Femme := Est_Femme;
            C.Nb_Patients := C.Nb_Patients + 1;
            C.Patients (C.Nb_Patients) := Pat_Tmp;
            Idx_Pat := C.Nb_Patients;
         end if;
      end if;

      if Idx_Pat > 0 then
         DefinirTraitant
           (C.Patients (Idx_Pat), C.Medecins (Idx_Med).Specialite, Nom_Med);
      end if;
   end addPatient;

   procedure addRdv
     (C          : in out T_Centre;
      Prenom     : in T_Mot;
      Nom        : in T_Mot;
      Specialite : in T_Specialite)
   is
      Idx_Pat      : Natural;
      Idx_Cible    : Natural := 0;
      Min_Patients : Natural := P + 1;
      Est_Femme    : Boolean := False;
      Ok           : Boolean;
   begin
      Idx_Pat := ChercherPatient (C, Prenom, Nom);
      if Idx_Pat > 0 then
         Est_Femme := C.Patients (Idx_Pat).Est_Femme;
      end if;

      if (Specialite = gyneco) and (not Est_Femme) then
         Put_Line
           ("Rendez-vous refuse : seules les femmes consultent un gynecologue.");
         return;
      end if;

      -- Si deja suivi dans cette specialite, on cherche son praticien traitant
      if Idx_Pat > 0 and then ATraitant (C.Patients (Idx_Pat), Specialite) then
         Idx_Cible :=
           ChercherMedecin (C, GetTraitant (C.Patients (Idx_Pat), Specialite));
         if Idx_Cible > 0
           and then PlacesLibresLendemain (C.Medecins (Idx_Cible)) > 0
         then
            AjouterRdvLendemain (C.Medecins (Idx_Cible), Prenom, Nom, Ok);
            if Ok then
               return;
            end if;
         end if;
      end if;

      -- Sinon, praticien de la specialite ayant le moins de patients et place disponible
      for I in 1 .. C.Nb_Medecins loop
         if (C.Medecins (I).Specialite = Specialite)
           and then (PlacesLibresClientele (C.Medecins (I)) > 0)
           and then (PlacesLibresLendemain (C.Medecins (I)) > 0)
         then
            if C.Medecins (I).Nb_Patients < Min_Patients then
               Min_Patients := C.Medecins (I).Nb_Patients;
               Idx_Cible := I;
            end if;
         end if;
      end loop;

      if Idx_Cible = 0 then
         Put_Line ("Aucun praticien disponible de cette specialite.");
         return;
      end if;

      if not EstDansClientele (C.Medecins (Idx_Cible), Prenom, Nom) then
         AjouterClient (C.Medecins (Idx_Cible), Prenom, Nom, Ok);
         if Idx_Pat > 0 then
            DefinirTraitant
              (C.Patients (Idx_Pat), Specialite, C.Medecins (Idx_Cible).Nom);
         end if;
      end if;

      AjouterRdvLendemain (C.Medecins (Idx_Cible), Prenom, Nom, Ok);
   end addRdv;

   procedure AfficherTousPatients (C : in T_Centre) is
   begin
      Put ("--- Liste des patients (");
      Put (C.Nb_Patients, 1);
      Put_Line (") ---");
      for I in 1 .. C.Nb_Patients loop
         AfficherFiche (C.Patients (I));
      end loop;
   end AfficherTousPatients;

   procedure AfficherPatientsSpecialite
     (C : in T_Centre; Spe : in T_Specialite) is
   begin
      for I in 1 .. C.Nb_Patients loop
         if ATraitant (C.Patients (I), Spe) then
            AfficherFiche (C.Patients (I));
         end if;
      end loop;
   end AfficherPatientsSpecialite;

   procedure VisualiserPatient (C : in T_Centre; Prenom, Nom : in T_Mot) is
      Idx : Natural := ChercherPatient (C, Prenom, Nom);
   begin
      if Idx = 0 then
         Put_Line ("Patient introuvable.");
      else
         AfficherFiche (C.Patients (Idx));
      end if;
   end VisualiserPatient;

   procedure DepartPatient (C : in out T_Centre; Prenom, Nom : in T_Mot) is
   begin
      null;
   end DepartPatient;

   procedure AfficherTousMedecins (C : in T_Centre) is
   begin
      Put ("--- Liste des praticiens (");
      Put (C.Nb_Medecins, 1);
      Put_Line (") ---");
      for I in 1 .. C.Nb_Medecins loop
         AfficherMedecin (C.Medecins (I));
      end loop;
   end AfficherTousMedecins;

   procedure VisualiserMedecin (C : in T_Centre; Nom_Med : in T_Mot) is
      Idx : Natural := ChercherMedecin (C, Nom_Med);
   begin
      if Idx = 0 then
         Put_Line ("Praticien introuvable.");
      else
         AfficherMedecin (C.Medecins (Idx));
      end if;
   end VisualiserMedecin;

   procedure AfficherMedecinsSpecialite
     (C : in T_Centre; Spe : in T_Specialite) is
   begin
      for I in 1 .. C.Nb_Medecins loop
         if C.Medecins (I).Specialite = Spe then
            AfficherMedecin (C.Medecins (I));
         end if;
      end loop;
   end AfficherMedecinsSpecialite;

   procedure RealiserConsultMedecin (C : in out T_Centre; Nom_Med : in T_Mot)
   is
   begin
      null;
   end RealiserConsultMedecin;

   procedure RealiserJourneeMedecin (C : in out T_Centre; Nom_Med : in T_Mot)
   is
   begin
      null;
   end RealiserJourneeMedecin;

   procedure SupprimerMedecin (C : in out T_Centre; Nom_Med : in T_Mot) is
   begin
      null;
   end SupprimerMedecin;

   procedure AfficherPatientsMaxConsults (C : in T_Centre) is
   begin
      null;
   end AfficherPatientsMaxConsults;

   procedure StatistiquesExamens (C : in T_Centre) is
   begin
      null;
   end StatistiquesExamens;

   procedure AfficherMedecinsMinConsults (C : in T_Centre) is
   begin
      null;
   end AfficherMedecinsMinConsults;

   procedure AfficherChiffreAffairesGlobal (C : in T_Centre) is
   begin
      Put ("Chiffre d'affaires global : ");
      Put (ChiffreAffairesGlobal (C), Fore => 1, Aft => 2, Exp => 0);
      New_Line;
   end AfficherChiffreAffairesGlobal;

   procedure PasserAuLendemain (C : in out T_Centre) is
   begin
      for I in 1 .. C.Nb_Medecins loop
         Put ("Praticien : ");
         Put (C.Medecins (I).Nom);
         New_Line;
         AfficherRdvNonHonores (C.Medecins (I));
         BasculerLendemain (C.Medecins (I));
      end loop;
      C.Date_Jour.Jour := C.Date_Jour.Jour + 1;
   end PasserAuLendemain;

end Centre;
