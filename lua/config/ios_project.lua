local M = {}

function M.is_ios_project()
    local cwd = vim.fn.getcwd()
    return vim.fn.glob(cwd .. "/*.xcodeproj") ~= ""
        or vim.fn.glob(cwd .. "/*.xcworkspace") ~= ""
end

return M
