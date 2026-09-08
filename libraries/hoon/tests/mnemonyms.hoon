/+  *test, *mnemonyms, ju=json-utils
/*  english  %txt  /fil/wordlists/english/txt
/*  test-vectors  %json  /fil/test-vectors/json
::
=>
|%
++  mock-hex   0xaa00.da3a.78a5.e2b7.ca84.5ad3.2c2f.339e
++  mock-ship  `@p`mock-hex
::
++  mock-tweaked-nym
  '.obstruct.adapts.galore.unite.despite.descale.behold.forego.remakes.devoid.refute.comprise'
++  mock-untweaked-nym
  '..obstruct.adapts.galore.unite.despite.descale.behold.forego.remakes.devoid.refute.comprise'
::
++  mock-four-word-nym-tweaked
  '.obstruct.adapts..refute.comprise'
++  mock-two-word-nym-tweaked
  '.obstruct...comprise'
++  mock-incomplete-nym-tweaked
  '.obstruct.adapts.galore.unite.despite.descale.behold.forego.remakes.devoid.refute.compr'
++  mock-partial-nym-tweaked
  '.obstruct.adapts.galore.unite.despite.descale.behold.forego.remakes.devoid.refute.comprise'
::
++  mock-four-word-nym-untweaked
  '..obstruct.adapts..refute.comprise'
++  mock-two-word-nym-untweaked
  '..obstruct...comprise'
++  mock-incomplete-nym-untweaked
  '..obstruct.adapts.galore.unite.despite.descale.behold.forego.remakes.devoid.refute.compr'
++  mock-partial-nym-untweaked
  '..obstruct.adapts.galore.unite.despite.descale.behold.forego.remakes.devoid.refute.comprise'
--
::
|%
++  test-bad-config-tweak-untweaked
  %-  expect-fail
  |.((~(vali me [.n 128 english]) mock-tweaked-nym))
::
++  test-bad-config-tweak-tweaked
  %-  expect-fail
  |.((~(vali me [.y 128 english]) mock-untweaked-nym))
::
++  test-bad-config-width-untweaked
  %-  expect-fail
  |.((~(vali me [.n 256 english]) mock-untweaked-nym))
::
++  test-bad-config-width-tweaked
  %-  expect-fail
  |.((~(vali me [.y 256 english]) mock-tweaked-nym))
::
++  test-cometize-fails-tweaked
  %-  expect-fail
  |.((~(come me [.y 128 english]) [*bowl:gall ~zod]))
::
++  test-cometize-fails-narrow-width
  %-  expect-fail
  |.((~(come me [.n 64 english]) [*bowl:gall ~zod]))
::
++  test-cometize-fails-wide-width
  %-  expect-fail
  |.((~(come me [.n 256 english]) [*bowl:gall ~zod]))
::
++  test-cometize-fails-comet-input
  %-  expect-fail
  |.((~(come me [.n 128 english]) [*bowl:gall mock-ship]))
::
++  test-generate-fails-tweaked
  %-  expect-fail
  |.((~(gene me [.y 128 english]) 0v123))
::
++  test-generate-untweaked
  =/  nymer  ~(. me [.n 128 english])
  =/  a=nym  (gene:nymer 0v123)
  =/  b=nym  (gene:nymer 0v456)
  ;:  weld
    (expect-eq !>(.y) !>((vali:nymer a)))
    (expect-eq !>(.y) !>((vali:nymer b)))
    (expect-eq !>(a) !>((de:hex:nymer (en:hex:nymer a))))
    (expect !>(!=(a b)))
  ==
::
++  test-ship-untweaked
  %+  expect-eq
    !>  mock-ship
    !>  (en:ship:~(. me [.n 128 english]) mock-untweaked-nym)
::
++  test-ship-tweaked
  %+  expect-eq
    !>  mock-ship
    !>  (en:ship:~(. me [.y 128 english]) mock-tweaked-nym)
::
++  test-name-untweaked
  %+  expect-eq
    !>  mock-untweaked-nym
    !>  (de:ship:~(. me [.n 128 english]) mock-ship)
::
++  test-name-tweaked
  %+  expect-eq
    !>  mock-tweaked-nym
    !>  (de:ship:~(. me [.y 128 english]) mock-ship)
::
++  test-four-word-untweaked
  %+  expect-eq
    !>  mock-four-word-nym-untweaked
    !>  (~(fore me [.n 128 english]) mock-untweaked-nym)
::
++  test-four-word-tweaked
  %+  expect-eq
    !>  mock-four-word-nym-tweaked
    !>  (~(fore me [.y 128 english]) mock-tweaked-nym)
::
++  test-two-word-untweaked
  %+  expect-eq
    !>  mock-two-word-nym-untweaked
    !>  (~(brig me [.n 128 english]) mock-untweaked-nym)
::
++  test-two-word-tweaked
  %+  expect-eq
    !>  mock-two-word-nym-tweaked
    !>  (~(brig me [.y 128 english]) mock-tweaked-nym)
::
++  test-decode-untweaked
  %+  expect-eq
    !>  mock-untweaked-nym
    !>  (de:hex:~(. me [.n 128 english]) mock-hex)
::
++  test-decode-tweaked
  %+  expect-eq
    !>  mock-tweaked-nym
    !>  (de:hex:~(. me [.y 128 english]) mock-hex)
::
++  test-encode-untweaked
  %+  expect-eq
    !>  mock-hex
    !>  (en:hex:~(. me [.n 128 english]) mock-untweaked-nym)
::
++  test-encode-tweaked
  %+  expect-eq
    !>  mock-hex
    !>  (en:hex:~(. me [.y 128 english]) mock-tweaked-nym)
::
++  test-complete-nym-untweaked
  %+  expect-eq
    !>  `mock-untweaked-nym
    !>  (~(fini me [.n 128 english]) mock-incomplete-nym-untweaked [mock-untweaked-nym]~)
::
++  test-complete-nym-tweaked
  %+  expect-eq
    !>  `mock-tweaked-nym
    !>  (~(fini me [.y 128 english]) mock-incomplete-nym-tweaked [mock-tweaked-nym]~)
::
++  test-grow-nym-untweaked
  %+  expect-eq
    !>  `mock-partial-nym-untweaked
    !>  (~(grow me [.n 128 english]) mock-incomplete-nym-untweaked)
::
++  test-grow-nym-tweaked
  %+  expect-eq
    !>  `mock-partial-nym-tweaked
    !>  (~(grow me [.y 128 english]) mock-incomplete-nym-tweaked)
::
++  test-validate-nym-untweaked
  %+  expect-eq
    !>  .y
    !>  (~(vali me [.n 128 english]) mock-untweaked-nym)
::
++  test-validate-nym-tweaked
  %+  expect-eq
    !>  .y
    !>  (~(vali me [.y 128 english]) mock-tweaked-nym)
::
++  test-vectors-round-trip-untweaked
  ^-  tang
  ?>  ?=([%o *] test-vectors)
  =/  lang-json=json
    (need (~(get by p.jon.test-vectors) 'english'))
  ?>  ?=([%a *] lang-json)
  %-  zing
  %+  turn  p.lang-json
  |=  pair=json
  ^-  tang
  ?>  ?=([%a *] pair)
  ?>  ?=(^ p.pair)
  ?>  ?=(^ t.p.pair)
  ?>  ?=([%s *] i.p.pair)
  ?>  ?=([%s *] i.t.p.pair)
  =/  hex-cord=@t    p.i.p.pair
  =/  nym-cord=@t    p.i.t.p.pair
  =/  width=@ud      (mul 4 (lent (trip hex-cord)))
  =/  hex-num=@ux
    =/  tep  (trip hex-cord)
    =|  acc=@ux
    |-  ^-  @ux
    ?~  tep  acc
    =/  d=@ux  ?.((gth i.tep '9') (sub i.tep '0') (sub i.tep 87))
    $(tep t.tep, acc (add (lsh [2 1] acc) d))
  =/  nymer          ~(. me [.n width english])
  =/  nym-from-hex=nym  (de:hex:nymer hex-num)
  =/  hex-from-nym=hex  (en:hex:nymer nym-cord)
  ;:  weld
    (expect-eq !>(nym-cord) !>(nym-from-hex))
    (expect-eq !>(hex-num) !>(hex-from-nym))
  ==
::
++  test-vectors-round-trip-tweaked
  ^-  tang
  ?>  ?=([%o *] test-vectors)
  =/  lang-json=json
    (need (~(get by p.jon.test-vectors) 'english'))
  ?>  ?=([%a *] lang-json)
  %-  zing
  %+  turn  p.lang-json
  |=  pair=json
  ^-  tang
  ?>  ?=([%a *] pair)
  ?>  ?=(^ p.pair)
  ?>  ?=(^ t.p.pair)
  ?>  ?=([%s *] i.p.pair)
  ?>  ?=([%s *] i.t.p.pair)
  =/  hex-cord=@t    p.i.p.pair
  =/  nym-cord=@t    p.i.t.p.pair
  =/  nym-tape=tape  (trip nym-cord)
  ?>  ?=(^ nym-tape)
  ?>  ?=(^ t.nym-tape)
  ?>  =('.' i.nym-tape)
  ?>  =('.' i.t.nym-tape)
  =/  tweaked-nym-cord=@t  (crip ['.' t.t.nym-tape])
  =/  width=@ud      (mul 4 (lent (trip hex-cord)))
  =/  hex-num=@ux
    =/  tep  (trip hex-cord)
    =|  acc=@ux
    |-  ^-  @ux
    ?~  tep  acc
    =/  d=@ux  ?.((gth i.tep '9') (sub i.tep '0') (sub i.tep 87))
    $(tep t.tep, acc (add (lsh [2 1] acc) d))
  =/  nymer          ~(. me [.y width english])
  =/  nym-from-hex=nym  (de:hex:nymer hex-num)
  =/  hex-from-nym=hex  (en:hex:nymer tweaked-nym-cord)
  ;:  weld
    (expect-eq !>(tweaked-nym-cord) !>(nym-from-hex))
    (expect-eq !>(hex-num) !>(hex-from-nym))
  ==
--
