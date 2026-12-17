require("telescope").setup({
    defaults = require("telescope.themes").get_ivy({
        layout_config = {
            height = 0.45,
            preview_width = 0.6,
        },
        preview = {
            hide_on_startup = false,
        }
    })
})

