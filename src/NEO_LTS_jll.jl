# Use baremodule to shave off a few KB from the serialized `.ji` file
baremodule NEO_LTS_jll
using Base
using Base: UUID
using LazyArtifacts
Base.include(@__MODULE__, joinpath("..", ".pkg", "platform_augmentation.jl"))
import JLLWrappers

JLLWrappers.@generate_main_file_header("NEO_LTS")
JLLWrappers.@generate_main_file("NEO_LTS", Base.UUID("a724f90f-ce79-56dd-a1bd-b9de5a61085f"))
end  # module NEO_LTS_jll
