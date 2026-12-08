With outils, patient, medecin; Use outils, patient, medecin;

package centre is

   type T_Centre is record
      Nb_Medecins : Natural := 0;
      Medecins    : T_Tab_Medecins;
      Nb_Patients : Natural := 0;
      Patients    : T_Tab_Patients;
      Date_Jour   : T_Date;
   end record;

   --Fonctions

   -- Retourne l'indice du praticien
   function ChercherMedecin (C : T_Centre; Nom_Med : T_Mot) return Natural;

   -- Retourne l'indice du patient (Prenom, Nom) dans C.Patients
   function ChercherPatient (C : T_Centre; Prenom, Nom : T_Mot) return Natural;

   -- Calcule le chiffre d'affaires global de la maison
   function ChiffreAffairesGlobal (C : T_Centre) return Float;

   --Procédures

   -- Ajoute un nouveau praticien dans le centre
   procedure addMedecin
     (C          : in out T_Centre;
      Nom_Med    : in T_Mot;
      Specialite : in T_Specialite;
      Tarif      : in Float);

   -- Ajoute un patient
   procedure addPatient
     (C         : in out T_Centre;
      Nom_Med   : in T_Mot;
      Prenom    : in T_Mot;
      Nom       : in T_Mot;
      Est_Femme : in Boolean);

   -- Ajoute une demande de rendez-vous
   procedure addRdv
     (C          : in out T_Centre;
      Prenom     : in T_Mot;
      Nom        : in T_Mot;
      Specialite : in T_Specialite);

   -- Affiche la liste de tous les patients du centre
   procedure AfficherTousPatients (C : in T_Centre);

   -- Affiche la liste des patients suivis dans une spécialité
   procedure AfficherPatientsSpecialite
     (C : in T_Centre; Spe : in T_Specialite);

   -- Affiche la fiche d'un patient et ses praticiens
   procedure VisualiserPatient (C : in T_Centre; Prenom, Nom : in T_Mot);

   -- Gère le départ d'un patient
   procedure DepartPatient (C : in out T_Centre; Prenom, Nom : in T_Mot);

   -- Affiche la liste de tous les praticiens du centre
   procedure AfficherTousMedecins (C : in T_Centre);

   -- Visualise les informations d'un praticie
   procedure VisualiserMedecin (C : in T_Centre; Nom_Med : in T_Mot);

   -- Affiche les praticiens d'une spécialité
   procedure AfficherMedecinsSpecialite
     (C : in T_Centre; Spe : in T_Specialite);

   -- Réalise une consultation d'un praticien
   procedure RealiserConsultMedecin (C : in out T_Centre; Nom_Med : in T_Mot);

   -- Réalise toutes les consultations du jour
   procedure RealiserJourneeMedecin (C : in out T_Centre; Nom_Med : in T_Mot);

   -- Supprime un praticien
   procedure SupprimerMedecin (C : in out T_Centre; Nom_Med : in T_Mot);

   -- Affiche  patients ayant eu le plus grand nombre de consultations
   procedure AfficherPatientsMaxConsults (C : in T_Centre);

   -- Affiche les praticiens avec le plus petit nombre de consultations
   procedure AfficherMedecinsMinConsults (C : in T_Centre);

   -- Calcule et affiche les taux de prescription
   procedure StatistiquesExamens (C : in T_Centre);

   -- Affiche le chiffre d'affaires global de la maison
   procedure AfficherChiffreAffairesGlobal (C : in T_Centre);

   -- Passe au lendemain
   procedure PasserAuLendemain (C : in out T_Centre);

end centre;
