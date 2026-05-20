ClearAll["Global`*"];

f[x_] := 1/x;

linearPlot =
  Plot[
    f[x],
    {x, 0.1, 10},
    PlotRange -> All,
    Frame -> True,
    Axes -> False,
    FrameLabel -> {"x (linear)", "y"},
    PlotLabel -> "y = 1/x on linear x axis",
    PlotStyle -> Blue,
    GridLines -> Automatic,
    ImageSize -> Large
  ];

logxPlot =
  LogLinearPlot[
    f[x],
    {x, 0.1, 10},
    PlotRange -> All,
    Frame -> True,
    Axes -> False,
    FrameLabel -> {"x (log scale)", "y"},
    PlotLabel -> "y = 1/x on log x axis",
    PlotStyle -> Red,
    GridLines -> Automatic,
    ImageSize -> Large
  ];

transformedPlot =
  Plot[
    Exp[-u],
    {u, Log[0.1], Log[10]},
    PlotRange -> All,
    Frame -> True,
    Axes -> False,
    FrameLabel -> {"u = log(x)", "y"},
    PlotLabel -> "Equivalent form after x -> log(x): y = e^(-u)",
    PlotStyle -> Darker[Green],
    GridLines -> Automatic,
    ImageSize -> Large
  ];

comparison = GraphicsRow[{linearPlot, logxPlot}, Spacings -> Scaled[0.4]];

Print[comparison];
Print[transformedPlot];
