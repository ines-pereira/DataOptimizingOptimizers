using CSV
using DataFrames

int2float(x, min, step=0.01) =
    min + step * x

csv_file_dir = joinpath(@__DIR__, "dataset.csv")
data = CSV.read(csv_file_dir, DataFrame)

rename!(data, :var1 => :material)
rename!(data, :var2 => :bar_radius)
transform!(data, :bar_radius => ByRow(x -> int2float(x, 0.035, 0.005)) => :bar_radius)
rename!(data, :var3 => :n_vertical)
rename!(data, :var4 => :max_pyramid_height)
transform!(data, :max_pyramid_height => ByRow(x -> int2float(x, 0.5, 0.05)) => :max_pyramid_height)
rename!(data, :obj1 => :displacement)
rename!(data, :obj2 => :cost)