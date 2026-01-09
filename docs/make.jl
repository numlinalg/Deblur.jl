using Deblur
using Documenter

DocMeta.setdocmeta!(Deblur, :DocTestSetup, :(using Deblur); recursive=true)

makedocs(;
    modules=[Deblur],
    authors="Adrian Maldonado <maldonadod@uchicago.edu, Vivak Patel <vp314@users.noreply.github.com>",
    sitename="Deblur.jl",
    format=Documenter.HTML(;
        canonical="https://numlinalg.github.io/Deblur.jl",
        edit_link="main",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
    ],
)

deploydocs(;
    repo="github.com/numlinalg/Deblur.jl",
    devbranch="main",
)
