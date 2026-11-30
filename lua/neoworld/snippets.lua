local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

ls.add_snippets("html", {
  s("html5", {
    t("<!DOCTYPE html>"),
    t({ "", "<html lang='en'>" }),
    t({ "", "<head>", "  <meta charset='UTF-8'>", "  <title>" }),
    i(1, "Title"),
    t({ "</title>", "</head>", "", "<body>", "" }),
    i(2),
    t({ "", "</body>", "</html>" }),
  }),
})

ls.add_snippets("php", {
  s("echo", {
    t("<?php echo "),
    i(1),
    t(" ?>"),
  }),
})

ls.add_snippets("php", {
  s("phpif", {
    t("<?php if ("),
    i(1, "condition"),
    t(") : ?>"),
    t({ "", "  " }),
    i(2, "// content"),
    t({ "", "<?php endif; ?>" }),
  }),
})

ls.add_snippets("php", {
  s("phpife", {
    t("<?php if ("),
    i(1),
    t(") : ?>"),
    t({ "", "  " }),
    i(2),
    t({ "", "<?php else : ?>" }),
    t({ "", "  " }),
    i(3),
    t({ "", "<?php endif; ?>" }),
  }),
})

ls.add_snippets("php", {
  s("wploop", {
    t("<?php if (have_posts()) : ?>"),
    t({ "", "  <?php while (have_posts()) : the_post(); ?>" }),
    t({ "", "    " }),
    i(1, "// content"),
    t({ "", "  <?php endwhile; ?>" }),
    t({ "", "<?php endif; ?>" }),
  }),
})

ls.add_snippets("sql", {
  s("sel", { t("SELECT "), i(1, "*"), t(" FROM "), i(2, "table"), t(" WHERE "), i(3, "1 = 1"), t(";") }),
  s("ins", { t("INSERT INTO "), i(1, "table"), t(" ("), i(2, "cols"), t(") VALUES ("), i(3), t(");") }),
  s("upd", { t("UPDATE "), i(1, "table"), t(" SET "), i(2, "col = val"), t(" WHERE "), i(3, "id = "), t(";") }),
  s("del", { t("DELETE FROM "), i(1, "table"), t(" WHERE "), i(2, "id = "), t(";") }),
  s("join", { t("JOIN "), i(1, "table"), t(" ON "), i(2, "a.id = b.a_id") }),
})
