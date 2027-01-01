-- DropForeignKey
ALTER TABLE "posts_content" DROP CONSTRAINT "posts_content_post_id_fkey";

-- DropForeignKey
ALTER TABLE "posts_tags" DROP CONSTRAINT "posts_tags_post_id_fkey";

-- DropForeignKey
ALTER TABLE "posts_user_history" DROP CONSTRAINT "posts_user_history_post_id_fkey";

-- AddForeignKey
ALTER TABLE "posts_content" ADD CONSTRAINT "posts_content_post_id_fkey" FOREIGN KEY ("post_id") REFERENCES "posts"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "posts_tags" ADD CONSTRAINT "posts_tags_post_id_fkey" FOREIGN KEY ("post_id") REFERENCES "posts"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "posts_user_history" ADD CONSTRAINT "posts_user_history_post_id_fkey" FOREIGN KEY ("post_id") REFERENCES "posts"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
