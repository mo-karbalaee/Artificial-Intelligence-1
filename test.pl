man(mohammad).
man(ali).
sexy(mohammad).
jagh(ali):- sexy(mohammad).
jagh(mamadreza):- jagh(ali).

jagh(hasan):- jagh(ali),
    jagh(mamadreza).

koon(mohammad):- sexy(mohammad);jagh(mohammad).