-- ============================================================================
-- LinguaCE — leçon 1, « Merci beaucoup » : доккха баркалла (décision auteur,
-- 2026-12-26 ; remplace « дукха баркалла », décision du 2026-11-20)
-- Appliquer avec :  supabase db push
--
-- La base en ligne est déjà à jour : la fiche du lexique a été corrigée et le
-- trigger `lexemes_propagate` a suivi. Cette migration sert aux bases
-- reconstruites depuis zéro. Latin issu de Dico3. Idempotent.
-- ============================================================================

update public.exercises
   set cyrillic = 'Доккха баркалла', translit = 'Dokqa barkalla'
 where lesson_id = '1' and sort_order = 6
   and cyrillic = 'Дукха баркалла';
