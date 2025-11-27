package main

import (
	"bytes"
	"context"

	"github.com/a-h/templ"
	"github.com/gopherjs/gopherjs/js"
)

func main() {
	renderComponent(
		context.Background(),
		js.Global.Get("document"),
		index(),
	)
}

func renderComponent(ctx context.Context, dst *js.Object, src templ.Component) error {
	var buf bytes.Buffer

	err := src.Render(ctx, &buf)
	if err != nil {
		return err
	}

	dst.Call("write", buf.String())

	return nil
}
