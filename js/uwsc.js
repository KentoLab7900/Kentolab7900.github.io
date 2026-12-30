
(function (hljs) {
    hljs.registerLanguage("uwsc", function (hljs) {
        return {
            name: "UWSC",
            case_insensitive: true,

            keywords: {
                meta:
                    "CONST DIM",

                keyword:
                    "IF THEN ELSEIF ELSE ENDIF " +
                    "WHILE WEND REPEAT UNTIL SELECT CASE DEFAULT " +
                    "BREAK CONTINUE EXIT RETURN",

                built_in:
                    "INPUT GETDIR GETDIR_FILES GET_CUR_DIR " +
                    "DOSCMD KBD CEIL FLOOR ROUND ABS " +
                    "SLEEP MSGBOX",

                literal:
                    "TRUE FALSE NULL"
            },

            contains: [
                // コメント
                hljs.C_LINE_COMMENT_MODE,

                // 文字列（バックスラッシュをエスケープ扱いしない）
                {
                    className: "string",
                    begin: /"/,
                    end: /"/,
                    relevance: 0
                },

                // FOR・NEXT
                {
                    className: "keyword",
                    match: /\b(FOR|NEXT)\b/
                },

                // TO
                {
                    className: "operator",
                    match: /\bTO\b/
                },

                // 丸括弧
                {
                    className: "punctuation",
                    match: /[()]/
                },

                // 角括弧
                {
                    className: "attr",
                    match: /[\[\]]/
                },

                // 数値
                hljs.C_NUMBER_MODE
            ]
        };
    });
})(hljs);
