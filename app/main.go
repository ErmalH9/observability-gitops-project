package main

import (
	"fmt"
	"net/http"
	"os"
)

func main() {
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		hostname, _ := os.Hostname()
		fmt.Fprintf(w, "podinfo-lite\nhostname: %s\n", hostname)
	})

	if err := http.ListenAndServe(":9898", nil); err != nil {
		panic(err)
	}
}
