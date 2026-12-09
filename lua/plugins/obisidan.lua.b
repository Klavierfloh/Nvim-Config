return {
  "epwalsh/obsidian.nvim",
  version = "*",
  lazy = true,
  ft = "markdown",

  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",
    "nvim-treesitter/nvim-treesitter",
    "hrsh7th/nvim-cmp",
  },

  opts = {
    workspaces = {
      {
        name = "schule",
        path = "~/Nextcloud/Obsidian/VaultSchule",
      },
      {
        name = "rezepte",
        path = "~/Nextcloud/Rezepte/",
      },
      {
        name = "studium",
        path = "~/Nextcloud/Obsidian/Studium/",
      },
    },

    completion = {
      nvim_cmp = false,
      min_chars = 2,
    },

    wiki_link_func = "prepend_note_id",

    notes_subdir = "notes",

    new_notes_location = "notes_subdir",

    preferred_link_style = "wiki",

    disable_frontmatter = true,

    picker = {
      name = "telescope.nvim",
    },

    attachments = {
      img_folder = "assets/imgs",
    },

    ui = {
      enable = true,
      checkboxes = {
        [" "] = { char = "󰄱" },
        ["x"] = { char = "" },
        [">"] = { char = "" },
        ["~"] = { char = "󰰱" },
      },
    },
  },

  keys = {
    { "gf", "<cmd>ObsidianFollowLink<cr>", desc = "Follow wiki link" },
    { "<leader>on", "<cmd>ObsidianNew<cr>", desc = "New note" },
    { "<leader>oq", "<cmd>ObsidianQuickSwitch<cr>", desc = "Find note" },
    { "<leader>os", "<cmd>ObsidianSearch<cr>", desc = "Search vault" },
    { "<leader>ob", "<cmd>ObsidianBacklinks<cr>", desc = "Backlinks" },
    { "<leader>ot", "<cmd>ObsidianTags<cr>", desc = "Tags" },
    { "<leader>ol", "<cmd>ObsidianLinks<cr>", desc = "Links in note" },
  },
}
