With Outils; use Outils;

package Patients is

   -- Constante représentant l'absence de praticien traitant pour une spécialité
   NOM_VIDE : T_Mot := (others => ' ');

   -- Tableau des praticiens traitants : au plus un par spécialité (nom du praticien)
   type T_Traitants is array (T_Specialite) of T_Mot;

   -- Historique des 5 derniers examens prescrits (initialisé à aucun)
   type T_Derniers_Examens is array (1 .. MAX_EXAMENS) of T_Examen;

   type T_Patient is record
      Identite         : T_Identite;
      Est_Femme        : Boolean := False;
      Traitants        : T_Traitants := (others => NOM_VIDE);
      Nb_Consults      : Natural := 0;
      Derniere_Consult : T_Date;
      Examens          : T_Derniers_Examens := (others => aucun);
      Montant_Total    : Float := 0.0;
   end record;

   -- Liste bornée des patients du centre
   type T_Tab_Patients is array (1 .. MAX_PATIENTS) of T_Patient;

   -- ============================
   -- FONCTIONS (calcul / test pur)
   -- ============================

   -- Vérifie si le patient correspond au couple (Prenom, Nom) donné
   function MemePatient (P : T_Patient; Prenom, Nom : T_Mot) return Boolean;

   -- Indique si le patient a déjà un praticien traitant pour la spécialité donnée
   function ATraitant (P : T_Patient; Spe : T_Specialite) return Boolean;

   -- Retourne le nom du praticien traitant du patient pour la spécialité donnée
   function GetTraitant (P : T_Patient; Spe : T_Specialite) return T_Mot;

   -- Retourne le nombre total de consultations effectuées par le patient
   function GetNbConsults (P : T_Patient) return Natural;

   -- Retourne le montant total cumulé des consultations du patient
   function GetMontantTotal (P : T_Patient) return Float;

   -- ========================================
   -- PROCÉDURES (affichage / mise à jour)
   -- ========================================

   -- Saisit ou initialise une fiche patient
   procedure SaisiePatient (P : out T_Patient);

   -- Affiche la fiche d'un patient ainsi que les praticiens qui le suivent
   procedure AfficherFiche (P : in T_Patient);

   -- Définit ou met à jour le nom du praticien traitant pour une spécialité
   procedure DefinirTraitant
     (P : in out T_Patient; Spe : in T_Specialite; Nom_Med : in T_Mot);

   -- Supprime le praticien traitant associé à une spécialité (remise à NOM_VIDE)
   procedure EffacerTraitant (P : in out T_Patient; Spe : in T_Specialite);

   -- Enregistre un nouvel examen prescrit dans la liste des 5 derniers examens
   procedure AjouterExamen (P : in out T_Patient; Ex : in T_Examen);

   -- Met à jour la fiche du patient après une consultation (nb consultations, date, montant, examen)
   procedure MajApresConsult
     (P        : in out T_Patient;
      Date_C   : in T_Date;
      Montant  : in Float;
      Examen_P : in T_Examen);

end Patients;
