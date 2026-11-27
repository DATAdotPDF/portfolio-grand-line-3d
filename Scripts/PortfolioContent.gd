extends RefCounted

## Textos do portfólio (Config/portfolio_content.json).
## Na web o arquivo NÃO vai dentro do .pck: o Web/build.ps1 escreve o JSON na própria página
## (<script id="portfolio-content">). Assim mudar um texto não muda o pacote do jogo e ninguém
## precisa baixar os ~270 MB de novo. Fora da web (editor, testes) lê o arquivo do projeto.

const PATH := "res://Config/portfolio_content.json"

static func load_content() -> Dictionary:
	if OS.has_feature("web"):
		var raw := str(JavaScriptBridge.eval("(function () { var e = document.getElementById('portfolio-content'); return e ? e.textContent : ''; })()", true))
		if not raw.strip_edges().is_empty():
			var parsed: Variant = JSON.parse_string(raw)
			if parsed is Dictionary:
				return parsed
	if FileAccess.file_exists(PATH):
		var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(PATH))
		if parsed is Dictionary:
			return parsed
	return {}
