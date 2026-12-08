with Outils; use Outils;

package Medecin is

   -- Clientèle d'un praticien (au plus P patients, identifiés par nom/prénom)
   type T_Clientele is array (1 .. P) of T_Identite;

   -- Liste des consultations du jour ou des rendez-vous du lendemain (au plus K)
   type T_Liste_Consults is array (1 .. K) of T_Identite;

   type T_Medecin is record
      Nom              : T_Mot := (others => ' ');
      Specialite       : T_Specialite := general;
      Tarif            : Float := 0.0;
      Chiffre_Affaires : Float := 0.0;
      Nb_Patients      : Natural := 0;
      Clientele        : T_Clientele;
      Nb_Consults_Jour : Natural := 0;
      Consults_Jour    : T_Liste_Consults;
      Nb_Rdv_Lendemain : Natural := 0;
      Rdv_Lendemain    : T_Liste_Consults;
   end record;

   -- Tableau des praticiens de la maison de santé (au plus N)
   type T_Tab_Medecins is array (1 .. N) of T_Medecin;

   -- ============================
   -- FONCTIONS (calcul / test pur)
   -- ============================

   -- Vérifie si le praticien porte le nom donné
   function MemeMedecin (M : T_Medecin; Nom_Med : T_Mot) return Boolean;

   -- Retourne le nombre de places libres dans la clientèle du praticien (P - Nb_Patients)
   function PlacesLibresClientele (M : T_Medecin) return Natural;

   -- Retourne le nombre de places libres pour les rendez-vous du lendemain (K - Nb_Rdv_Lendemain)
   function PlacesLibresLendemain (M : T_Medecin) return Natural;

   -- Indique si le patient (Prenom, Nom) figure dans la clientèle du praticien
   function EstDansClientele
     (M : T_Medecin; Prenom, Nom : T_Mot) return Boolean;

   -- Retourne le chiffre d'affaires cumulé du praticien
   function GetChiffreAffaires (M : T_Medecin) return Float;

   -- Retourne le nombre de consultations effectuées / prévues du praticien
   function GetNbConsultsJour (M : T_Medecin) return Natural;

   -- ========================================
   -- PROCÉDURES (affichage / mise à jour)
   -- ========================================

   -- Affiche les informations d'un praticien donné
   procedure AfficherMedecin (M : in T_Medecin);

   -- Ajoute un patient (Prenom, Nom) à la clientèle si place disponible
   procedure AjouterClient
     (M      : in out T_Medecin;
      Prenom : in T_Mot;
      Nom    : in T_Mot;
      Ok     : out Boolean);

   -- Retire un patient (Prenom, Nom) de la clientèle si présent
   procedure RetirerClient
     (M : in out T_Medecin; Prenom : in T_Mot; Nom : in T_Mot);

   -- Ajoute un rendez-vous pour le lendemain si place disponible
   procedure AjouterRdvLendemain
     (M      : in out T_Medecin;
      Prenom : in T_Mot;
      Nom    : in T_Mot;
      Ok     : out Boolean);

   -- Annule tous les rendez-vous (jour et lendemain) d'un patient donné
   procedure AnnulerRdvPatient
     (M : in out T_Medecin; Prenom : in T_Mot; Nom : in T_Mot);

   -- Réalise une consultation du jour, met à jour les données et affiche les infos associées
   procedure RealiserUneConsult (M : in out T_Medecin);

   -- Réalise toutes les consultations du jour et affiche les statistiques de la journée
   procedure RealiserToutesConsults (M : in out T_Medecin);

   -- Affiche les rendez-vous du jour non honorés avant passage au lendemain
   procedure AfficherRdvNonHonores (M : in T_Medecin);

   -- Fait basculer les rendez-vous du lendemain vers les consultations du jour
   procedure BasculerLendemain (M : in out T_Medecin);

end Medecin;
