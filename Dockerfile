FROM golang:1.19

# install latest compatible versions of GopherJS and Templ.
RUN go install github.com/gopherjs/gopherjs@v1.19.0-beta2
RUN go install github.com/a-h/templ/cmd/templ@v0.2.202
