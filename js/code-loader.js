document.querySelectorAll("code[data-src]").forEach(code => {
    fetch(code.dataset.src)
        .then(response => {
            if (!response.ok) {
                throw new Error("ファイルの読み込みに失敗しました");
            }
            return response.text();
        })
        .then(source => {
            code.textContent = source;
            hljs.highlightElement(code);
        })
        .catch(error => {
            code.textContent = error.message;
            console.error(error);
        });
});