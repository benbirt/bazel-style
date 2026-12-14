"""gofmt, picked out of a Go SDK's tools."""

def _sdk_gofmt_impl(ctx):
    for file in ctx.files.tools:
        if file.basename in ["gofmt", "gofmt.exe"]:
            gofmt = ctx.actions.declare_file(ctx.label.name + "." + file.extension if file.extension else ctx.label.name)
            ctx.actions.symlink(output = gofmt, target_file = file, is_executable = True)
            return [DefaultInfo(executable = gofmt)]
    fail("no gofmt in {}".format(ctx.attr.tools.label))

sdk_gofmt = rule(
    implementation = _sdk_gofmt_impl,
    doc = "The gofmt binary of a Go SDK repository, which declares no target for it alone.",
    attrs = {
        "tools": attr.label(
            doc = "The SDK repository's `tools` filegroup.",
            mandatory = True,
        ),
    },
    executable = True,
)
