%{
  configs: [
    %{
      name: "default",
      files: %{
        included: ["lib/", "test/"],
        excluded: []
      },
      strict: true,
      checks: [
        # Too noisy in Phoenix codebases; fires on deeply nested module refs
        # in generated files like core_components.ex and data_case.ex
        {Credo.Check.Design.AliasUsage, false},
        {Credo.Check.Readability.MaxLineLength, max_length: 98}
      ]
    }
  ]
}
