package main

import (
	"embed"
	"fmt"
	"io/fs"
	"mime"
	"net"
	"net/http"
	"os"
	"os/exec"
	"path/filepath"
	"time"
)

//go:embed all:webdist
var embeddedFiles embed.FS

func findAppBrowser() string {
	candidates := []string{
		filepath.Join(os.Getenv("ProgramFiles(x86)"), "Microsoft", "Edge", "Application", "msedge.exe"),
		filepath.Join(os.Getenv("ProgramFiles"), "Microsoft", "Edge", "Application", "msedge.exe"),
		filepath.Join(os.Getenv("LocalAppData"), "Microsoft", "Edge", "Application", "msedge.exe"),
		filepath.Join(os.Getenv("ProgramFiles"), "Google", "Chrome", "Application", "chrome.exe"),
		filepath.Join(os.Getenv("ProgramFiles(x86)"), "Google", "Chrome", "Application", "chrome.exe"),
		filepath.Join(os.Getenv("LocalAppData"), "Google", "Chrome", "Application", "chrome.exe"),
	}
	for _, p := range candidates {
		if p != "" {
			if info, err := os.Stat(p); err == nil && !info.IsDir() {
				return p
			}
		}
	}
	return ""
}

func main() {
	_ = mime.AddExtensionType(".wasm", "application/wasm")
	_ = mime.AddExtensionType(".js", "application/javascript")
	_ = mime.AddExtensionType(".mjs", "application/javascript")
	_ = mime.AddExtensionType(".json", "application/json")

	sub, err := fs.Sub(embeddedFiles, "webdist")
	if err != nil {
		os.Exit(1)
	}

	// Prefer a fixed localhost port so localStorage persists across restarts
	listener, err := net.Listen("tcp", "127.0.0.1:48731")
	if err != nil {
		listener, err = net.Listen("tcp", "127.0.0.1:0")
		if err != nil {
			os.Exit(1)
		}
	}
	defer listener.Close()

	mux := http.NewServeMux()
	fileServer := http.FileServer(http.FS(sub))
	mux.Handle("/", http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Cache-Control", "no-cache")
		fileServer.ServeHTTP(w, r)
	}))

	server := &http.Server{Handler: mux}
	go func() {
		_ = server.Serve(listener)
	}()

	url := fmt.Sprintf("http://%s/", listener.Addr().String())
	browser := findAppBrowser()

	if browser != "" {
		profileDir := filepath.Join(os.TempDir(), "VitaAtlasDesktopProfile")
		_ = os.MkdirAll(profileDir, 0o755)
		cmd := exec.Command(
			browser,
			"--app="+url,
			"--user-data-dir="+profileDir,
			"--window-size=1360,860",
			"--no-first-run",
			"--no-default-browser-check",
		)
		if err := cmd.Start(); err == nil {
			_ = cmd.Wait()
			return
		}
	}

	// Fallback to Windows default browser
	_ = exec.Command("rundll32", "url.dll,FileProtocolHandler", url).Start()
	// Keep local server alive while user browses in fallback mode
	time.Sleep(12 * time.Hour)
}
