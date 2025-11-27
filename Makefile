GO_BIN_PATH = /go/bin

default: templ go

TEMPL_FILES = main.templ
templ: $(TEMPL_FILES)
	$(GO_BIN_PATH)/templ generate .

GO_FILES = main.go main_templ.go
go: $(GO_FILES)
	$(GO_BIN_PATH)/gopherjs build $(GO_FILES) -o app.js -m
