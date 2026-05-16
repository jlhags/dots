return {
	{
		"nvim-java/nvim-java",
		enabled = false, -- Disable nvim-java in favor of nvim-jdtls
	},
	{
		"mfussenegger/nvim-jdtls",
		ft = "java",
		dependencies = {
			"williamboman/mason.nvim",
		},
		config = function()
			-- Setup jdtls configuration function
			local function setup_jdtls()
				local jdtls = require("jdtls")
				local jdtls_path = vim.fn.stdpath("data") .. "/mason/packages/jdtls"
				local lombok_jar = vim.fn.stdpath("data") .. "/nvim-java/packages/lombok/1.18.42/lombok-1.18.42.jar"
				local java_home = "/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home"

				-- Verify critical paths exist
				if vim.fn.isdirectory(jdtls_path) == 0 then
					vim.notify("JDTLS not found at: " .. jdtls_path, vim.log.levels.ERROR)
					return
				end

				-- Find the launcher jar
				local launcher_jar = vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar")
				if launcher_jar == "" then
					vim.notify("JDTLS launcher jar not found in: " .. jdtls_path .. "/plugins/", vim.log.levels.ERROR)
					return
				end

				-- Determine workspace directory based on project root
				local root_dir = require("jdtls.setup").find_root({ ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" })
				
				-- Fallback to current directory if no root found
				if not root_dir then
					root_dir = vim.fn.getcwd()
					vim.notify("No project root found, using: " .. root_dir, vim.log.levels.WARN)
				end

				local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
				local workspace_dir = vim.fn.stdpath("cache") .. "/jdtls/" .. project_name

				-- Get OS-specific config
				local os_config = "config_mac_arm"
				if vim.fn.has("mac") == 1 then
					if vim.fn.system("uname -m"):match("arm64") then
						os_config = "config_mac_arm"
					else
						os_config = "config_mac"
					end
				elseif vim.fn.has("unix") == 1 then
					os_config = "config_linux"
				elseif vim.fn.has("win32") == 1 then
					os_config = "config_win"
				end

				-- Verify config directory exists
				local config_path = jdtls_path .. "/" .. os_config
				if vim.fn.isdirectory(config_path) == 0 then
					vim.notify("JDTLS config not found: " .. config_path, vim.log.levels.ERROR)
					return
				end

				local config = {
					cmd = {
						java_home .. "/bin/java",
						"-Declipse.application=org.eclipse.jdt.ls.core.id1",
						"-Dosgi.bundles.defaultStartLevel=4",
						"-Declipse.product=org.eclipse.jdt.ls.core.product",
						"-Dlog.protocol=true",
						"-Dlog.level=ALL",
						"-javaagent:" .. lombok_jar,
						"-Xms1g",
						"-Xmx2G",
						"--add-modules=ALL-SYSTEM",
						"--add-opens",
						"java.base/java.util=ALL-UNNAMED",
						"--add-opens",
						"java.base/java.lang=ALL-UNNAMED",
						"-jar",
						launcher_jar,
						"-configuration",
						config_path,
						"-data",
						workspace_dir,
					},
					root_dir = root_dir,
					capabilities = require("blink.cmp").get_lsp_capabilities(),
					settings = {
						java = {
							eclipse = {
								downloadSources = true,
							},
							configuration = {
								updateBuildConfiguration = "interactive",
							},
							maven = {
								downloadSources = true,
							},
							implementationsCodeLens = {
								enabled = true,
							},
							referencesCodeLens = {
								enabled = true,
							},
							references = {
								includeDecompiledSources = true,
							},
							signatureHelp = { enabled = true },
							format = {
								enabled = true,
							},
							contentProvider = { preferred = "fernflower" },
							completion = {
								favoriteStaticMembers = {
									"org.hamcrest.MatcherAssert.assertThat",
									"org.hamcrest.Matchers.*",
									"org.hamcrest.CoreMatchers.*",
									"org.junit.jupiter.api.Assertions.*",
									"java.util.Objects.requireNonNull",
									"java.util.Objects.requireNonNullElse",
									"org.mockito.Mockito.*",
								},
								importOrder = {
									"java",
									"javax",
									"com",
									"org",
								},
							},
							sources = {
								organizeImports = {
									starThreshold = 9999,
									staticStarThreshold = 9999,
								},
							},
							codeGeneration = {
								toString = {
									template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}",
								},
								useBlocks = true,
							},
						},
					},
					flags = {
						allow_incremental_sync = true,
					},
					init_options = {
						bundles = {},
					},
					on_attach = function(client, bufnr)
						-- Optional: Add buffer-local keymaps or settings here
						vim.notify("JDTLS attached to buffer " .. bufnr, vim.log.levels.INFO)
					end,
				}

				-- Start jdtls
				jdtls.start_or_attach(config)
			end

			-- Create autocmd to setup jdtls for Java files
			vim.api.nvim_create_autocmd("FileType", {
				pattern = "java",
				callback = function()
					-- Ensure we only setup once per buffer
					if vim.b.jdtls_setup_done then
						return
					end
					vim.b.jdtls_setup_done = true

					-- Small delay to ensure buffer is fully loaded
					vim.schedule(function()
						local ok, err = pcall(setup_jdtls)
						if not ok then
							vim.notify("JDTLS setup failed: " .. tostring(err), vim.log.levels.ERROR)
						end
					end)
				end,
			})
		end,
	},
}
