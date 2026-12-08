with Outils, Patients, Medecin; use Outils, Patients, Medecin;

package Centre is

   type T_Centre is record
      Nb_Medecins : Natural := 0;
      Medecins    : T_Tab_Medecins;
      Nb_Patients : Natural := 0;
      Patients    : T_Tab_Patients;
      Date_Jour   : T_Date;
   end record;

   --Fonctions

   -- Retourne l'indice du praticien de nom Nom_Med
   function ChercherMedecin (C : T_Centre; Nom_Med : T_Mot) return Natural;

   -- Retourne l'indice du patient (Prenom, Nom) dans C.Patients (0 si absent)
   function ChercherPatient (C : T_Centre; Prenom, Nom : T_Mot) return Natural;

   -- Calcule le chiffre d'affaires global de la maison de santé
   function ChiffreAffairesGlobal (C : T_Centre) return Float;

   -- ========================================
   -- PROCÉDURES D'INITIALISATION (Énoncé p.3)
   -- ========================================

   -- Intègre un nouveau praticien dans le centre (si place disponible et nom unique)
   procedure addMedecin
     (C          : in out T_Centre;
      Nom_Med    : in T_Mot;
      Specialite : in T_Specialite;
      Tarif      : in Float);

   -- Ajoute un patient rattaché à un praticien donné et met à jour ses données
   procedure addPatient
     (C         : in out T_Centre;
      Nom_Med   : in T_Mot;
      Prenom    : in T_Mot;
      Nom       : in T_Mot;
      Est_Femme : in Boolean);

   -- Gère une demande de rendez-vous (pour le lendemain) selon les règles du centre
   procedure addRdv
     (C          : in out T_Centre;
      Prenom     : in T_Mot;
      Nom        : in T_Mot;
      Specialite : in T_Specialite);

   -- ========================================
   -- PROCÉDURES PATIENTS & PRATICIENS
   -- ========================================

   -- Affiche la liste de tous les patients du centre
   procedure AfficherTousPatients (C : in T_Centre);

   -- Affiche la liste des patients suivis dans une spécialité donnée
   procedure AfficherPatientsSpecialite
     (C : in T_Centre; Spe : in T_Specialite);

   -- Affiche la fiche d'un patient donné ainsi que ses praticiens traitants
   procedure VisualiserPatient (C : in T_Centre; Prenom, Nom : in T_Mot);

   -- Gère le départ d'un patient : annule ses RDV et le retire des patientèles et de C
   procedure DepartPatient (C : in out T_Centre; Prenom, Nom : in T_Mot);

   -- Affiche la liste de tous les praticiens du centre
   procedure AfficherTousMedecins (C : in T_Centre);

   -- Visualise les informations d'un praticien donné par son nom
   procedure VisualiserMedecin (C : in T_Centre; Nom_Med : in T_Mot);

   -- Affiche les praticiens d'une spécialité donnée
   procedure AfficherMedecinsSpecialite
     (C : in T_Centre; Spe : in T_Specialite);

   -- Réalise une consultation d'un praticien, met à jour médecin & patient, et affiche
   procedure RealiserConsultMedecin (C : in out T_Centre; Nom_Med : in T_Mot);

   -- Réalise toutes les consultations du jour d'un praticien et affiche les statistiques
   procedure RealiserJourneeMedecin (C : in out T_Centre; Nom_Med : in T_Mot);

   -- Supprime un praticien et réaffecte sa clientèle selon les règles de l'énoncé
   procedure SupprimerMedecin (C : in out T_Centre; Nom_Med : in T_Mot);

   -- ========================================
   -- PROCÉDURES D'ANALYSES & CHANGEMENT DE JOUR
   -- ========================================

   -- Affiche le ou les patients ayant eu le plus grand nombre de consultations
   procedure AfficherPatientsMaxConsults (C : in T_Centre);

   -- Calcule et affiche les taux de prescription pour chaque examen
   procedure StatistiquesExamens (C : in T_Centre);

   -- Affiche le ou les praticiens avec le plus petit nombre de consultations
   procedure AfficherMedecinsMinConsults (C : in T_Centre);

   -- Affiche le chiffre d'affaires global de la maison de santé
   procedure AfficherChiffreAffairesGlobal (C : in T_Centre);

   -- Passe au lendemain : affiche RDV non honorés, change la date, bascule les RDV
   procedure PasserAuLendemain (C : in out T_Centre);

end Centre;
