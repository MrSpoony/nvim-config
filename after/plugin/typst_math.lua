local image_api = require("image")

-- TODO: fix rendering when one line spans across multiple lines

local query = vim.treesitter.query.parse( "typst", [[ (math) @mathy ]])

local ns_id = vim.api.nvim_create_namespace("math_render")
local images = {}
local rendered_ids = {}

local compile_image = function(node_text, fg_color_hex)
    local text = string.format([[
#set text(size: 10pt, fill: rgb("#%s"))
#set page(width: auto, height: auto, margin: 10pt, fill: none)
%s]], fg_color_hex, node_text)

    local hash = vim.fn.sha256(text)
    local tmpdir = vim.fn.stdpath("cache") .. "/typst"

    if vim.fn.isdirectory(tmpdir) == 0 then
        vim.fn.mkdir(tmpdir, "p")
    end

    local outfile = tmpdir .. "/" .. hash .. ".png"
    local infile = tmpdir .. "/" .. hash .. ".typ"

    if vim.uv.fs_stat(outfile) ~= nil then
        return outfile
    end

    vim.fn.writefile(vim.split(text, "\n"), infile)
    local has_err = false
    vim.system({ "typst", "compile", infile, outfile, "--ppi", "800" }, {}, function()
        has_err = true
    end):wait()

    if has_err then
        return nil
    end

    return outfile
end

local create_image = function(bufnr, winnr, row_start, col_start, node_text, fg_color_hex, with_padding)
    local image_file = compile_image(node_text, fg_color_hex)
    if image_file == nil then
        return nil
    end

    local hash = vim.fn.sha256(node_text)

    local id = string.format("%d:%d:%d:%d:%s:%s", bufnr, winnr, row_start, col_start, hash, tostring(with_padding))
    local image = image_api.from_file(image_file, {
        id = id,
        window = winnr,
        buffer = bufnr,
        with_virtual_padding = with_padding,
        inline = true,

        height = 5,
    })

    return {
        id = id,
        image = image,
    }
end

local update_math_display = function()
    local bufnr = vim.api.nvim_get_current_buf()
    local winnr = vim.api.nvim_get_current_win()
    local root = vim.treesitter.get_parser(bufnr, "typst"):parse()[1]:root()
    local cursor = vim.api.nvim_win_get_cursor(0)
    local cursor_row = cursor[1]

    local normal_hl = vim.api.nvim_get_hl(0, { name = "Normal" })
    local fg_color_hex = string.format("%06x", normal_hl.fg)

    -- local math_nodes = {}
    local ids_to_render = {}

    for id, node in query:iter_captures(root, bufnr, 0, -1) do
        local name = query.captures[id]
        if name ~= "mathy" then goto continue end
        local node_text = vim.treesitter.get_node_text(node, bufnr)

        if #vim.split(node_text, "\n") == 1 then goto continue end

        local start_row, start_col, end_row, end_col = node:range()
        local range = {
            start_row = start_row,
            start_col = start_col,
            end_row = end_row,
            end_col = end_col,
        }

        if cursor_row - 1 >= start_row and cursor_row - 1 <= end_row then
            local image = create_image(bufnr, winnr, start_row, start_col, node_text, fg_color_hex, true)
            if image == nil then goto continue end
            images[image.id] = {
                image = image.image,
                with_padding = true,
                range = range,
            }

            table.insert(ids_to_render, image.id)
        else
            local image = create_image(bufnr, winnr, start_row, start_col, node_text, fg_color_hex, false)
            if image == nil then goto continue end
            images[image.id] = {
                image = image.image,
                with_padding = false,
                range = range,
            }

            table.insert(ids_to_render, image.id)
        end

        ::continue::
    end

    for _, id in pairs(rendered_ids) do
        if not vim.tbl_contains(ids_to_render, id) and images[id] ~= nil then
            images[id].image:clear()
            images[id] = nil
        end
    end


    for _, id in pairs(ids_to_render) do
        local image = images[id]
        vim.api.nvim_buf_clear_namespace(bufnr, ns_id, image.range.start_row, image.range.end_row + 2)
        if image.with_padding then
            image.image:render({
                x = image.start_col,
                y = image.range.end_row + 1,
            })
        else
            vim.api.nvim_buf_clear_namespace(bufnr, ns_id, image.range.start_row, image.range.end_row + 2)
            vim.api.nvim_buf_set_extmark(bufnr, ns_id, image.range.start_row, image.range.start_col, {
                end_row = image.range.end_row + 1,
                end_col = image.range.end_col - 1,
                conceal = " ",
            })
            image.image:render({
                x = image.range.start_col,
                y = image.range.start_row - 1,
            })
        end

        rendered_ids = ids_to_render
    end
end

vim.api.nvim_create_autocmd({ "BufEnter", "CursorMoved", "InsertEnter", "InsertChange", "TextChanged", "InsertLeave" }, {
    pattern = { "*.typ" },
    callback = function()
        update_math_display()
    end,
})
