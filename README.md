# Templ + GopherJS

![reason for this chaos](reason.jpg)

This repo demonstrates gluing Templ templates (basically JSX for Go) and GopherJS (compiling Go for the browser).

There is no reason for this chaos, other than wondering if it could be done.

Yes, but at no point did I ask _should_ this be done.

**Note:** this requires an old version of Templ, as the latest version of Go supported by GopherJS is 1.19.

Please don't build a frontend framework with this. We don't need any more, and certainly not like this.

## Building

The [Dockerfile](Dockerfile) sets up a Go 1.19 container with the correct versions of Templ and GopherJS.

To build, run in `/src':

```sh
make
```

then visit `index.html`.
