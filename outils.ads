package outils is

   N            : constant Positive := 20;      -- Nb max de praticiens
   P            : constant Positive :=
     30;      -- Nb max de patients par praticien
   K            : constant Positive :=
     12;      -- Nb max de consultations par jour
   MAX_PATIENTS : constant Positive := N * P;   -- Nb max de patients au centre
   MAX_EXAMENS  : constant Positive :=
     5;       -- Les 5 derniers examens prescrits
   TAILLE_NOM   : constant Positive := 25;      -- Longueur max d'un nom/prénom

   subtype T_Mot is String (1 .. TAILLE_NOM);

   type T_Specialite is (general, dentiste, kine, gyneco, dermato, ophtalmo);
   type T_Examen is
     (sanguin, radiographie, echographie, scanner, grossesse, ECG, aucun);

   subtype T_Jour is Integer range 1 .. 31;
   subtype T_Mois is Integer range 1 .. 12;

   type T_Date is record
      Jour  : T_Jour := 1;
      Mois  : T_Mois := 1;
      Annee : Positive := 2026;
   end record;

   -- Couple (nom, prénom) pour identifier un patient/RDV
   type T_Identite is record
      Nom    : T_Mot := (others => ' ');
      Prenom : T_Mot := (others => ' ');
   end record;

end outils;
