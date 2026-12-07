(* Ain't nobody got time for Gaussian ellimination in Ruby *)
toeq[e_String] := Block[{split = ToLowerCase@StringSplit[e, {" ", ","}]},
    ToExpression@StringJoin[split[[1]], "==",
        If[split[[3]] == "at",
            StringJoin[split[[4]], "+I (", split[[5]], ")"],
            If[split[[3]] == "between",
                StringJoin[split[[4]], "/2 + 0.5 ", split[[6]]],
                StringJoin[split[[3]], "+I (", split[[4]], ")+", split[[6]]]
            ]
        ]
    ]
];
system = And @@ (toeq /@ ReadList["i", String]);
Print@ReIm[{shovel, x} //. Solve[system, DeleteDuplicates@Cases[system, _Symbol, Infinity]]]
