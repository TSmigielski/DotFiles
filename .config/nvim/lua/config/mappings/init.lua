-- Helper function for setting descriptions
function Desc (desc)
   return { desc = desc }
end

function SDesc (desc)
   return { desc = desc, silent = true }
end

require("config.mappings.basic")
require("config.mappings.advanced")
require("config.mappings.unmap")
