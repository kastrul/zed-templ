("<" @open "/>" @close)
("</" @open ">" @close)
("<" @open ">" @close)
("{{" @open "}}" @close)
("(" @open ")" @close)
("[" @open "]" @close)
("{" @open "}" @close)
(("\"" @open "\"" @close) (#set! rainbow.exclude))

; Enter between an open and a close tag puts the close tag on its own line.
((element
  (tag_start) @open
  (tag_end) @close)
  (#set! newline.only)
  (#set! rainbow.exclude))
