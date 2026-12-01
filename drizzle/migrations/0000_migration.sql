DROP POLICY IF EXISTS "Anyone can view forum posts" ON public.forum_posts;
CREATE POLICY "Signed-in users can view forum posts" ON public.forum_posts FOR SELECT TO authenticated USING (auth.uid() IS NOT NULL);
DROP POLICY IF EXISTS "Anyone can view comments" ON public.forum_comments;
CREATE POLICY "Signed-in users can view comments" ON public.forum_comments FOR SELECT TO authenticated USING (auth.uid() IS NOT NULL);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.forum_posts, public.forum_comments TO authenticated;
GRANT ALL ON public.forum_posts, public.forum_comments TO service_role;