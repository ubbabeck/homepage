# Keep posts.json to the fields js/ reads, and fail the build on incomplete
# frontmatter instead of shipping a broken post list.
if (.title and .excerpt and .category and (.date // "" | test("^[0-9]{4}-[0-9]{2}-[0-9]{2}$")))
then {$id, title, date, category, excerpt, content: "posts/\($id).html"}
else error("posts/\($id).md: frontmatter needs title, excerpt, category and date (YYYY-MM-DD)")
end
