import RectangleExtend
import RectangleStrip

/-! A generated slicing layout. The leaves carry tile indices. A run places
consecutive indices along one axis. The kernel checks the full layout. -/

namespace RectangleExtend

private def block0 : Plan :=
  (.x (.y (.leaf 606) (.x (.x (run .x 45604 35) (run .x 45642 29)) (.x (.leaf 45675) (.x (.leaf 45676) (run .x 45678 6))))) (.y (.leaf 607) (.x (run .x 40599 56) (.x (run .x 40657 8) (.leaf 48956)))))

private def block1 : Plan :=
  (.x (.x (run .x 600 3) (.y (.leaf 604) (.x (.x (run .x 60812 25) (run .x 60891 28)) (.x (run .x 60944 39) (run .x 60985 4))))) (.x (.y (.leaf 605) (.x (run .x 52322 56) (.x (run .x 52380 10) (run .x 52395 17)))) block0))

private def block2 : Plan :=
  (.x (.y (.leaf 608) (.x (.x (run .x 36646 4) (run .x 36701 5)) (.x (run .x 36733 2) (.x (run .x 36737 37) (run .x 36778 7))))) (.x (.y (.leaf 609) (.x (run .x 33326 53) (.leaf 49204))) (.y (.leaf 610) (.x (.x (run .x 30599 11) (.leaf 30620)) (.x (run .x 30622 34) (.x (.leaf 30658) (.leaf 30659)))))))

private def block3 : Plan :=
  (.x (.y (.leaf 611) (.x (.leaf 28291) (.x (.leaf 28340) (run .x 28343 43)))) (.x (.y (.leaf 612) (.x (run .x 26339 21) (run .x 26376 20))) (.y (.leaf 613) (.x (run .x 24626 22) (.x (run .x 24653 13) (run .x 24668 2))))))

private def block4 : Plan :=
  (.x (.y (.leaf 615) (.x (run .x 21821 33) (.x (.leaf 21856) (.y (.leaf 48213) (.leaf 48214))))) (.y (.leaf 616) (.x (.x (run .x 20599 25) (run .x 20626 4)) (.x (.leaf 20632) (.x (.leaf 20633) (.y (.leaf 49830) (.leaf 49831)))))))

private def block5 : Plan :=
  (.x (.y (.leaf 617) (.x (run .x 19556 26) (.x (run .x 19584 3) (.y (.leaf 29207) (.x (.leaf 59094) (.leaf 59095)))))) (.x (.y (.leaf 618) (.x (run .x 18624 6) (run .x 18632 22))) (.y (.leaf 619) (.x (run .x 17741 19) (.x (run .x 17762 7) (.y (.leaf 27814) (.x (.leaf 48994) (.leaf 64342))))))))

private def block6 : Plan :=
  (.x (.y (.leaf 620) (.x (.x (.leaf 16995) (.leaf 16996)) (.x (run .x 16998 18) (.x (run .x 17021 5) (.y (.leaf 43327) (.leaf 43328)))))) (.x (.y (.leaf 621) (run .x 16251 25)) (.y (.leaf 622) (run .x 15598 24))))

private def block7 : Plan :=
  (.x (.y (.leaf 623) (run .x 15017 23)) (.x (.y (.leaf 625) (.x (run .x 13947 21) (run .y 46853 2))) (.y (.leaf 1135) (.x (.leaf 1269) (.y (run .y 10736 7) (.x (.leaf 23592) (.leaf 23593)))))))

private def block8 : Plan :=
  (.x (.x (.x (.y (.leaf 614) (.x (.x (run .x 23098 3) (run .x 23103 10)) (.x (run .x 23118 21) (.y (.leaf 38928) (.leaf 56807))))) block4) block5) (.x block6 block7))

private def block9 : Plan :=
  (.x (.y (.leaf 319) (.x (run .x 11127 33) (.y (.leaf 13483) (run .x 63665 3)))) (.y (.leaf 326) (.x (.x (.leaf 6395) (run .x 6397 5)) (.x (run .x 6404 11) (.y (.leaf 10823) (.x (.leaf 15631) (.y (.leaf 35175) (.leaf 35176))))))))

private def block10 : Plan :=
  (.x (.y (.leaf 318) (.x (.x (.x (run .x 12478 2) (run .x 12483 4)) (.x (run .x 12497 4) (.leaf 12528))) (.x (.x (.leaf 12529) (run .x 12555 12)) (.x (run .x 12569 10) (run .y 40451 2))))) block9)

private def block11 : Plan :=
  (.x (.y (.leaf 327) (.x (.x (run .x 6037 2) (run .x 6042 7)) (.x (run .x 6051 6) (.y (.leaf 13724) (.y (.leaf 13725) (run .x 50222 2)))))) (.y (.leaf 329) (.x (run .x 5438 15) (.y (.leaf 10795) (.leaf 10944)))))

private def block12 : Plan :=
  (.x (.y (.leaf 330) (.x (run .x 5178 14) (.y (.leaf 7767) (.x (.leaf 15535) (.leaf 15536))))) (.y (.leaf 332) (.x (.x (run .x 4737 4) (.x (.leaf 4749) (run .x 4751 5))) (.x (.leaf 4759) (.x (.leaf 4760) (.y (run .y 18005 2) (.leaf 22458)))))))

private def block13 : Plan :=
  (.x (.y (.leaf 333) (.x (run .x 4544 8) (.x (run .x 4557 3) (.y (.leaf 7232) (.x (.leaf 12221) (.y (.leaf 17716) (.x (.leaf 39403) (.leaf 39404)))))))) (.x (.y (.leaf 334) (run .x 4366 12)) (.y (.leaf 335) (.x (run .x 4204 11) (.y (.leaf 7925) (.leaf 8958))))))

private def block14 : Plan :=
  (.x (.y (.leaf 336) (.x (run .x 4061 11) (run .y 58336 13))) (.y (.leaf 337) (.x (run .x 3925 3) (.x (run .x 3931 6) (.y (.leaf 6202) (.x (.leaf 10627) (.y (.leaf 14898) (.x (.leaf 37069) (.leaf 37070)))))))))

private def block15 : Plan :=
  (.x block13 (.x block14 (.x (.y (.leaf 338) (.x (run .x 3787 10) (run .y 20091 4))) (.y (run .y 1340 3) (.x (run .x 4388 2) (.y (run .y 15521 2) (.x (.leaf 28918) (.leaf 33505))))))))

private def block16 : Plan :=
  (.x (.y (.leaf 217) (.x (.x (run .x 15767 69) (.leaf 15838)) (.x (.leaf 15839) (.y (.leaf 32047) (.leaf 32048))))) (.y (.leaf 226) (.x (run .x 4104 5) (.x (run .x 4111 11) (run .y 33165 7)))))

private def block17 : Plan :=
  (.x (.x (.y (.leaf 215) (.x (.x (run .x 47313 6) (run .x 47424 105)) (.x (run .x 47552 35) (run .x 47604 70)))) (.y (.leaf 216) (.x (run .x 23654 41) (.x (run .x 23697 34) (run .x 23733 31))))) block16)

private def block18 : Plan :=
  (.x (.y (.leaf 227) (.x (run .x 3836 15) (.y (.leaf 4460) (.x (run .x 25837 4) (.leaf 32604))))) (.y (.leaf 228) (.x (run .x 3547 11) (.x (run .x 3561 2) (.y (.leaf 6762) (.leaf 7463))))))

private def block19 : Plan :=
  (.x (.y (.leaf 230) (.x (run .x 3137 12) (.y (.leaf 5150) (.x (.leaf 7987) (.y (.leaf 14503) (.leaf 17778)))))) (.y (.leaf 356) (.x (.leaf 543) (.y (.leaf 1039) (.x (.leaf 1140) (run .y 11510 9))))))

private def block20 : Plan :=
  (.x block18 (.x (.y (.leaf 229) (.x (.x (.leaf 3325) (.x (.leaf 3326) (run .x 3328 6))) (.x (run .x 3337 3) (.x (.leaf 3342) (.y (.leaf 6718) (.leaf 6719)))))) block19))

private def block21 : Plan :=
  (.x (.x (.x (.leaf 4761) (.leaf 4762)) (.x (run .x 4803 17) (run .x 4824 4))) (.x (.x (run .x 4964 38) (.leaf 5004)) (.x (.leaf 5005) (.x (run .x 5016 21) (.y (.leaf 5038) (run .x 65518 12))))))

private def block22 : Plan :=
  (.x (.x (.x (.y (.leaf 5039) (run .x 65350 11)) (.y (.leaf 5040) (run .x 65182 11))) (.x (.y (.leaf 5041) (run .x 65022 11)) (.y (.leaf 5042) (run .x 64858 11)))) (.x (.x (.y (.leaf 5043) (run .x 64696 11)) (.y (.leaf 5044) (run .x 64521 11))) (.x (.y (.leaf 5045) (run .x 64358 11)) (.x (.y (.leaf 5046) (run .x 64196 11)) (run .y 37652 7)))))

private def block23 : Plan :=
  (.y (.y (.y (.leaf 39846) (.leaf 39847)) (.y (run .y 39849 13) (.y (run .y 39872 6) (run .y 39881 20)))) (.y (.y (run .y 39906 10) (run .y 39918 16)) (.y (run .y 39936 11) (.y (run .y 39952 7) (run .y 39961 30)))))

private def block24 : Plan :=
  (.y (.leaf 320) (.y (.x (.leaf 321) (.y (.y (run .y 65220 10) (.y (run .y 65233 47) (run .y 65455 12))) (.y (run .y 65469 43) (.y (.leaf 65517) (run .y 65531 3))))) (.x (.leaf 322) block23)))

private def block25 : Plan :=
  (.y (.x (.leaf 323) (.y (.y (run .y 28902 15) (run .y 28919 13)) (.y (run .y 28946 34) (run .y 28987 23)))) (.x (.leaf 324) (.y (.y (run .y 22639 21) (run .y 22662 4)) (.y (run .y 22669 41) (.x (.leaf 40422) (.leaf 51458))))))

private def block26 : Plan :=
  (.y block25 (.y (.x (.leaf 325) (.y (run .y 18655 7) (.y (run .y 18665 38) (run .y 18706 9)))) (.x (run .x 1047 2) (.y (run .y 3828 2) (.x (.leaf 5851) (.y (.leaf 11068) (.leaf 12417)))))))

private def block27 : Plan :=
  (.x (.y (.leaf 23) (.x (.x block1 (.x block2 block3)) block8)) (.y (.leaf 24) (.x (.x block10 (.x block11 block12)) block15)))

private def block28 : Plan :=
  (.x block27 (.x (.y (.leaf 25) (.x block17 block20)) (.y (.leaf 43) (.x (.y (.leaf 50) (.x block21 block22)) (.y block24 block26)))))

private def block29 : Plan :=
  (.x (.x (.leaf 1901) (.leaf 1902)) (.x (.leaf 1906) (.x (.leaf 1907) (.y (.leaf 3288) (.x (.leaf 4504) (.y (.leaf 12175) (.y (.leaf 12176) (.x (.leaf 17328) (.y (.leaf 40945) (.leaf 40946))))))))))

private def block30 : Plan :=
  (.x (.leaf 931) (.y (.leaf 1273) (.x (.leaf 3473) (.x (.leaf 3474) (.y (.leaf 4770) (.x (.leaf 12777) (.x (.leaf 12778) (.y (.leaf 18828) (.x (.leaf 39762) (.leaf 39763))))))))))

private def block31 : Plan :=
  (.x (.y (.leaf 399) (.x (run .x 2325 4) (.y (.leaf 2839) (.x (run .x 12783 3) (.y (.leaf 25394) (.leaf 25741)))))) (.y (.leaf 400) (.x (.leaf 2293) (.x (run .x 2295 3) (.y (.leaf 3156) (.x (.leaf 8349) (.x (.leaf 8350) (.y (.leaf 12933) (.x (.leaf 23556) (.leaf 28681))))))))))

private def block32 : Plan :=
  (.x (.x (.y (.leaf 396) (.x (run .x 2429 5) (.y (.y (run .y 19123 4) (.leaf 19130)) (.y (.leaf 19131) (.leaf 21991))))) (.y (.leaf 397) (run .x 2393 5))) (.x (.y (.leaf 398) (.x (run .x 2357 4) (.y (.leaf 2579) (.x (run .x 27373 9) (.leaf 44701))))) block31))

private def block33 : Plan :=
  (.x (.y (.leaf 402) (.x (run .x 2230 4) (.y (.leaf 4127) (.x (.leaf 4840) (.y (run .y 28027 4) (.leaf 35503)))))) (.y (.leaf 403) (.x (run .x 2200 4) (.y (.leaf 4863) (.y (.leaf 4864) (.x (run .x 22838 3) (.leaf 32801)))))))

private def block34 : Plan :=
  (.x (.y (.leaf 409) (.x (run .x 2036 2) (.x (.leaf 2040) (.leaf 2096)))) (.y (.leaf 410) (.x (.leaf 2015) (.x (run .x 2017 2) (.y (.leaf 2216) (.x (run .x 21768 8) (.leaf 26442)))))))

private def block35 : Plan :=
  (.x (.x (.y (.leaf 401) (.x (run .x 2258 4) (.y (.leaf 3621) (.x (.leaf 6002) (.y (.leaf 9126) (.x (.leaf 17536) (.leaf 19031))))))) block33) (.x (.y (.leaf 404) (.x (run .x 2168 4) (.y (.leaf 6022) (.y (.leaf 6023) (.x (.leaf 7754) (.y (run .y 26954 2) (.x (.leaf 56635) (.leaf 56636)))))))) block34))

private def block36 : Plan :=
  (.x (.y (.leaf 412) (.x (run .x 1965 3) (.y (.leaf 2575) (.x (run .x 8299 2) (run .y 37220 3))))) (.y (.leaf 413) (.x (run .x 1943 3) (.y (.leaf 2782) (.x (.leaf 6444) (.x (.leaf 6445) (run .y 20351 2)))))))

private def block37 : Plan :=
  (.x (.y (.leaf 414) (.x (run .x 1921 3) (.y (.leaf 3029) (.x (.leaf 5256) (.y (.leaf 7149) (.x (.leaf 19853) (.x (.leaf 19854) (.leaf 25549)))))))) (.x (.y (.leaf 415) block29) (.y (.leaf 416) (.x (run .x 1880 3) (.y (.leaf 3659) (.leaf 3867))))))

private def block38 : Plan :=
  (.x (.x (.y (.leaf 411) (.x (.x (.leaf 1988) (.leaf 1989)) (.x (.leaf 1991) (.x (.leaf 1992) (.y (.leaf 2391) (.x (run .x 11793 3) (.leaf 12653))))))) block36) block37)

private def block39 : Plan :=
  (.x (.y (.leaf 418) (.x (run .x 1840 3) (.y (.leaf 4636) (.y (.leaf 4637) (.x (.leaf 8939) (.leaf 9632)))))) (.y (.leaf 419) (.x (run .x 1821 3) (.y (.leaf 5337) (.y (.leaf 5338) (.leaf 5742))))))

private def block40 : Plan :=
  (.x (.y (.leaf 420) (.x (run .x 1805 3) (.y (run .y 6161 2) (.x (.leaf 14789) (.x (.leaf 14790) (.y (.leaf 36937) (.leaf 36938))))))) (.x (.y (.leaf 421) (.x (run .x 1785 3) (.y (run .y 7581 3) (run .x 30750 3)))) (.y (.leaf 538) block30)))

private def block41 : Plan :=
  (.x (.x block32 block35) (.x block38 (.x (.x (.y (.leaf 417) (.x (run .x 1860 3) (.y (.leaf 4086) (.y (.leaf 4087) (run .x 20761 4))))) block39) block40)))

private def block42 : Plan :=
  (.y (.leaf 1246) (.y (.x (.leaf 1247) (.y (.y (run .y 63648 16) (run .y 63669 30)) (.y (.leaf 63701) (.y (.leaf 63702) (.leaf 64808))))) (.x (.leaf 1248) (.y (run .y 61156 47) (.leaf 64727)))))

private def block43 : Plan :=
  (.y (.x (.leaf 1249) (.y (run .y 58846 9) (.y (run .y 58871 2) (run .y 58889 33)))) (.y (.x (.leaf 1250) (.y (run .y 56741 11) (.y (run .y 56754 26) (run .y 56782 5)))) (.x (.leaf 1251) (.y (run .y 54730 33) (run .y 54772 8)))))

private def block44 : Plan :=
  (.y (.y (.x (.leaf 1255) (run .y 48059 37)) (.x (.leaf 1256) (run .y 46627 36))) (.y (.x (.leaf 1257) (.y (run .y 45288 20) (.y (run .y 45312 13) (.leaf 45883)))) (.x (run .x 7380 2) (run .x 7384 2))))

private def block45 : Plan :=
  (.y (.y block42 block43) (.y (.y (.x (.leaf 1252) (run .y 52885 41)) (.y (.x (.leaf 1253) (.y (run .y 51198 21) (.y (run .y 51221 17) (.leaf 63022)))) (.x (.leaf 1254) (run .y 49552 38)))) block44))

private def block46 : Plan :=
  (.y (.y (.leaf 1104) (.leaf 1110)) (.y (.leaf 1112) (.y (.leaf 1113) (.x (.leaf 1114) (.y (.y (run .y 65307 9) (.y (run .y 65337 9) (.leaf 65348))) (.y (.leaf 65349) (.y (run .y 65362 8) (run .y 65372 26))))))))

private def block47 : Plan :=
  (.y (.y (.x (.leaf 1115) (run .y 62035 54)) (.y (.x (.leaf 1116) (.y (run .y 59097 4) (.y (run .y 59117 3) (run .y 59122 42)))) (.x (.leaf 1117) (.y (run .y 56424 13) (run .y 56439 35))))) (.y (.x (.leaf 1118) (run .y 54024 47)) (.y (.x (.leaf 1119) (run .y 51787 45)) (.x (.leaf 1530) (.y (.leaf 3860) (.y (.leaf 3861) (.x (.leaf 7391) (.leaf 8082))))))))

private def block48 : Plan :=
  (.y (.y (.x (.leaf 928) (.y (.y (run .y 48414 21) (run .y 48437 9)) (.y (run .y 48448 6) (run .y 48456 12)))) (.x (.leaf 929) (.y (run .y 45794 8) (run .y 45807 39)))) (.y (.x (.leaf 930) (.y (run .y 43495 45) (.leaf 62640))) (.x (.leaf 932) (.y (run .y 39534 29) (run .y 39566 11)))))

private def block49 : Plan :=
  (.y (.x (.leaf 935) (run .y 34807 36)) (.y (.x (.leaf 936) (.y (run .y 33478 26) (.y (run .y 33506 7) (.leaf 47090)))) (.x (.leaf 1148) (.y (run .y 4411 2) (.x (.leaf 5260) (run .y 27243 4))))))

private def block50 : Plan :=
  (.y (.y (.x (.leaf 933) (.y (.y (run .y 37819 10) (.leaf 37831)) (.y (.leaf 37832) (.y (run .y 37849 9) (run .y 37860 16))))) (.x (.leaf 934) (.y (run .y 36249 37) (.leaf 48393)))) block49)

private def block51 : Plan :=
  (.x (.leaf 139) (.y (.leaf 287) (.y (.x (.leaf 288) (.y (.y (run .y 56024 48) (.y (run .y 56087 66) (run .y 56177 6))) (.y (run .y 56185 32) (.y (run .y 56239 15) (run .y 56257 20))))) (run .x 5454 18))))

private def block52 : Plan :=
  (.y (.x (.leaf 100) (.y (.leaf 1389) (.y (run .y 1396 11) (.x (.leaf 1868) (.y (.leaf 5408) (.y (.leaf 5409) (.x (.leaf 6050) (.y (run .y 50976 4) (run .y 50982 2))))))))) (.x (.leaf 101) block45))

private def block53 : Plan :=
  (.y (.y (.x (.leaf 99) (.y (run .y 1610 15) (.x (run .x 46908 10) (run .x 46921 17)))) block52) (.y (.x (.leaf 102) (.y block46 block47)) (.y (.x (.leaf 104) (.y block48 block50)) block51)))

private def block54 : Plan :=
  (.x (.y (.leaf 257) (.x (run .x 2135 7) (.y (run .y 7311 2) (.x (.leaf 17291) (.x (.leaf 17292) (.y (.leaf 47356) (.y (.leaf 47357) (.leaf 64113)))))))) (.y (.leaf 258) (run .x 2070 7)))

private def block55 : Plan :=
  (.x (.y (.leaf 260) (.x (run .x 1953 6) (.y (.leaf 3929) (.leaf 3930)))) (.y (.leaf 261) (.x (run .x 1908 6) (.y (run .y 6422 2) (.x (.leaf 16722) (.x (.leaf 16723) (.y (.leaf 27693) (.leaf 42212))))))))

private def block56 : Plan :=
  (.x (.y (.leaf 262) (.x (run .x 1852 6) (.y (run .y 32546 16) (.leaf 52774)))) (.y (.leaf 263) (.x (run .x 1799 5) (.y (.leaf 2177) (.x (run .x 10362 3) (.y (.leaf 13655) (run .x 42971 2)))))))

private def block57 : Plan :=
  (.x (.y (.leaf 265) (.x (run .x 1712 5) (.y (.leaf 3818) (.y (.leaf 3819) (.x (run .x 16611 3) (.y (.leaf 47383) (.y (.leaf 47384) (.leaf 55593)))))))) (.y (.leaf 267) (.x (run .x 1634 5) (run .y 14877 8))))

private def block58 : Plan :=
  (.x (.y (.leaf 264) (.x (run .x 1754 5) (.y (.leaf 2780) (.x (.leaf 4757) (.y (.leaf 6690) (.x (.leaf 16468) (.x (.leaf 16469) (.y (.leaf 35672) (.leaf 35673))))))))) block57)

private def block59 : Plan :=
  (.x (.x block54 (.x (.y (.leaf 259) (.x (run .x 2008 6) (.y (.leaf 2724) (.x (.leaf 7647) (.x (.leaf 7648) (.y (.leaf 9476) (run .x 39616 3))))))) block55)) (.x block56 block58))

private def block60 : Plan :=
  (.x (.y (.leaf 271) (.x (run .x 1501 4) (.y (.leaf 2840) (.x (.leaf 3182) (run .y 26433 7))))) (.y (.leaf 272) (.x (run .x 1470 4) (.y (.leaf 3725) (.y (.leaf 3726) (.x (.leaf 7000) (.y (.leaf 7953) (run .x 58445 6))))))))

private def block61 : Plan :=
  (.x (.x (.y (.leaf 268) (.x (run .x 1599 4) (.y (.leaf 1676) (.x (run .x 34066 16) (run .x 34086 2))))) (.y (.leaf 269) (.x (run .x 1564 4) (.y (.leaf 1949) (run .x 7909 3))))) (.x (.y (.leaf 270) (.x (run .x 1531 3) (.x (.leaf 1536) (.y (.leaf 2320) (.x (.leaf 4506) (.leaf 4781)))))) block60))

private def block62 : Plan :=
  (.x (.y (.leaf 274) (.x (run .x 1415 4) (.y (run .y 9068 5) (.x (.leaf 22482) (.x (.leaf 22483) (.y (.leaf 46919) (.leaf 46920))))))) (.y (.leaf 275) (.x (run .x 1390 4) (run .y 29577 20))))

private def block63 : Plan :=
  (.x (.y (.leaf 277) (.x (run .x 1344 3) (.y (.leaf 1596) (.x (run .x 8402 4) (.y (run .y 31674 2) (.leaf 41173)))))) (.y (.leaf 440) (.x (.leaf 482) (.y (run .y 5006 9) (.x (.leaf 13975) (.x (.leaf 13976) (.leaf 17650)))))))

private def block64 : Plan :=
  (.x (.x (.y (.leaf 273) (.x (run .x 1445 4) (.y (run .y 5086 2) (.x (.leaf 9695) (.leaf 10700))))) block62) (.x (.y (.leaf 276) (.x (run .x 1365 3) (.y (.leaf 1459) (.x (run .x 21087 13) (.y (.leaf 46771) (.leaf 46772)))))) block63))

private def block65 : Plan :=
  (.y (.x (.leaf 222) (.y (.y (run .y 13600 9) (run .y 13618 17)) (.y (run .y 13637 16) (.y (run .y 13656 14) (.leaf 15338))))) (.x (.leaf 223) (.y (.y (run .y 10624 2) (run .y 10628 9)) (.y (run .y 10657 4) (.y (run .y 10663 28) (.x (.leaf 26882) (.x (.leaf 26883) (.y (.leaf 50700) (.leaf 57224)))))))))

private def block66 : Plan :=
  (.y block65 (.y (.x (.leaf 224) (.y (run .y 8812 13) (run .y 8841 24))) (.y (.x (.leaf 225) (run .y 7489 32)) (.x (.x (.leaf 2256) (.leaf 2257)) (.x (run .x 2263 7) (run .y 6927 2))))))

private def block67 : Plan :=
  (.y (.leaf 756) (.x (.leaf 1074) (.y (.leaf 2542) (.y (.leaf 2543) (.x (.leaf 6960) (.x (.leaf 6961) (.y (.leaf 9420) (.x (.leaf 26653) (.x (.leaf 26654) (.leaf 32138))))))))))

private def block68 : Plan :=
  (.y (.x (.leaf 206) (.y (.y (run .y 15654 4) (.y (run .y 15660 33) (run .y 15695 13))) (.y (run .y 15711 5) (.y (run .y 15718 15) (.x (.leaf 34299) (.leaf 34300)))))) (.x (.leaf 207) (.y (.y (run .y 11489 12) (run .y 11541 17)) (.y (run .y 11560 8) (.y (run .y 11577 14) (.x (run .x 43647 2) (.leaf 53526)))))))

private def block69 : Plan :=
  (.x (.leaf 54) (.y block68 (.y (.x (.leaf 211) (.y (run .y 5630 10) (.y (run .y 5642 14) (.x (.leaf 11229) (.leaf 11230))))) (.x (.leaf 279) (.y (.leaf 755) block67)))))

private def block70 : Plan :=
  (.y (.y (run .y 6390 4) (.y (run .y 6416 3) (.leaf 6421))) (.y (.y (run .y 6425 16) (.leaf 6443)) (.y (run .y 6446 5) (.x (.leaf 16750) (.x (.leaf 16751) (.y (.leaf 26790) (.leaf 44702)))))))

private def block71 : Plan :=
  (.y (.x (.leaf 183) (.y (.y (run .y 10191 28) (.y (run .y 10251 3) (.leaf 10276))) (.y (.leaf 10279) (.y (run .y 10287 19) (.x (.leaf 26629) (.x (.leaf 26630) (.leaf 43142))))))) (.x (.leaf 184) (.y (run .y 7833 30) (.y (run .y 7865 10) (run .x 33403 3)))))

private def block72 : Plan :=
  (.x (.x (.x (run .x 30374 21) (.x (run .x 30404 11) (.leaf 30501))) (.x (.x (.leaf 30502) (run .x 30510 11)) (.x (run .x 30584 14) (run .x 30690 2)))) (.x (.x (run .x 30694 10) (.x (run .x 30706 7) (run .x 30716 3))) (.x (.x (run .x 30727 22) (run .x 30754 20)) (.x (run .x 30782 8) (run .x 30792 26)))))

private def block73 : Plan :=
  (.x (.x (.x (.leaf 15766) (run .x 15840 8)) (.x (run .x 15850 2) (run .x 15855 37))) (.x (.x (run .x 15918 15) (run .x 15941 2)) (.x (run .x 15945 6) (.x (run .x 15958 9) (.y (.leaf 45583) (.y (.leaf 45584) (.leaf 50687)))))))

private def block74 : Plan :=
  (.x (.x (.y (.leaf 180) block72) (.y (.leaf 181) block73)) (.x (.y (.leaf 182) (.x (.x (run .x 10758 7) (.x (run .x 10773 2) (run .x 10777 17))) (.x (run .x 10878 2) (.x (run .x 10888 26) (run .y 46216 3))))) (.y (run .y 1321 6) (run .x 4014 2))))

private def block75 : Plan :=
  (.y (.y (.y (run .y 46550 13) (.y (run .y 46599 12) (.leaf 46664))) (.y (run .y 46683 23) (.y (run .y 46708 16) (run .y 46891 16)))) (.y (.y (run .y 46939 14) (.y (run .y 46956 37) (run .y 46995 27))) (.y (run .y 47112 6) (.y (run .y 47120 29) (run .y 47169 66)))))

private def block76 : Plan :=
  (.x (.y (.leaf 190) (.x (.x (.x (run .x 36912 24) (run .x 36939 13)) (.x (run .x 36958 104) (run .x 37065 3))) (.x (.x (run .x 37071 15) (run .x 37125 10)) (.x (run .x 37137 17) (.leaf 44645))))) (.y (run .y 1669 6) (.y (.leaf 1677) (.x (.leaf 2181) (.y (run .y 7059 2) (run .x 29878 3))))))

private def block77 : Plan :=
  (.y (.y (.x (.leaf 171) block75) (.x (.leaf 172) (.y (.y (run .y 18234 25) (run .y 18262 47)) (.y (run .y 18331 22) (run .y 18356 7))))) (.y (.x (.leaf 173) (.y (run .y 11310 39) (.y (run .y 11351 23) (.x (.leaf 13799) (run .y 62681 3))))) block76))

private def block78 : Plan :=
  (.y (.x (.leaf 56) (.y block71 (.y (.x (.leaf 185) block70) (.x (run .x 898 3) (.y (.leaf 916) (run .x 44029 47)))))) (.x (.y (.leaf 57) block74) block77))

private def block79 : Plan :=
  (.x (.leaf 385) (.y (run .y 2604 5) (.x (.leaf 3522) (.y (.leaf 9835) (.y (.leaf 9836) (.x (.leaf 12421) (.y (.y (.leaf 47246) (.leaf 47248)) (.y (.leaf 47249) (.leaf 58789)))))))))

private def block80 : Plan :=
  (.y (.x (.leaf 339) (.y (.y (run .y 28560 14) (run .y 28581 22)) (.y (run .y 28615 34) (.y (run .y 28656 9) (.leaf 31316))))) (.x (.leaf 340) (.y (.leaf 22915) (.y (run .y 22917 14) (run .y 22933 50)))))

private def block81 : Plan :=
  (.y (.x (.leaf 367) (.y (run .y 3878 9) (.x (.leaf 7368) (.leaf 8123)))) (.x (.leaf 368) (.y (.y (.leaf 3757) (.leaf 3758)) (.y (run .y 3763 7) (.x (run .x 20895 4) (.y (.leaf 37166) (.leaf 47729)))))))

private def block82 : Plan :=
  (.y (.x (.leaf 370) (.y (run .y 3564 8) (.x (.leaf 5981) (.y (.leaf 8802) (.x (.leaf 18663) (.leaf 18664)))))) (.x (.leaf 371) (.y (.leaf 3472) (.y (run .y 3475 7) (run .x 10570 2)))))

private def block83 : Plan :=
  (.y (.x (.leaf 373) (.y (.y (run .y 3306 5) (.leaf 3313)) (.y (.leaf 3314) (.x (.leaf 3982) (.y (run .y 19483 3) (.leaf 21855)))))) (.x (.leaf 374) (.y (run .y 3230 7) (.x (.leaf 5346) (.y (.leaf 8163) (.x (.leaf 15495) (.leaf 17250)))))))

private def block84 : Plan :=
  (.y (.y (.x (.leaf 369) (.y (.y (run .y 3656 2) (.leaf 3660)) (.y (.leaf 3661) (.y (run .y 3663 3) (.x (.leaf 4192) (.y (run .y 28575 5) (.leaf 35028))))))) block82) (.y (.x (.leaf 372) (.y (run .y 3387 5) (.y (run .y 3394 2) (.x (run .x 46434 6) (.x (run .x 46443 5) (.leaf 65334)))))) block83))

private def block85 : Plan :=
  (.y (.x (.leaf 375) (.y (run .y 3158 7) (.x (.leaf 8084) (.x (.leaf 8085) (.y (.leaf 14438) (.leaf 18373)))))) (.x (.leaf 376) (.y (run .y 3095 7) (.x (run .x 15319 3) (.leaf 15974)))))

private def block86 : Plan :=
  (.y (.x (.leaf 378) (.y (.leaf 2962) (.y (run .y 2964 5) (.x (.leaf 3662) (run .y 15463 3))))) (.x (.leaf 379) (.y (run .y 2905 6) (.x (.leaf 4561) (.y (.leaf 7973) (.x (.leaf 10662) (.y (.leaf 31618) (.y (.leaf 31619) (.leaf 32753)))))))))

private def block87 : Plan :=
  (.y (.x (.leaf 383) (.y (run .y 2687 5) (.leaf 2715))) (.y (.x (.leaf 384) (.y (run .y 2639 5) (.x (.leaf 3114) (.y (run .y 17312 4) (.x (.leaf 31050) (.leaf 39130)))))) block79))

private def block88 : Plan :=
  (.y (.x (.leaf 387) (.y (run .y 2511 2) (.y (run .y 2515 2) (.x (.leaf 5376) (.x (.leaf 5377) (.y (run .y 37104 5) (.leaf 41207))))))) (.x (.leaf 405) (.y (.leaf 1948) (.y (run .y 1950 2) (.x (.leaf 2423) (run .y 9941 3))))))

private def block89 : Plan :=
  (.y block87 (.y (.x (.leaf 386) (.y (run .y 2549 5) (.x (.leaf 4392) (.y (.leaf 6076) (.x (.leaf 15853) (.x (.leaf 15854) (.y (.leaf 26021) (.leaf 40571)))))))) block88))

private def block90 : Plan :=
  (.y (.y (.y block80 (.y (.x (.leaf 341) (.y (run .y 19172 37) (.y (run .y 19211 16) (.leaf 19583)))) block81)) block84) (.y (.y block85 (.y (.x (.leaf 377) (.y (.y (run .y 3024 4) (.leaf 3030)) (.y (.leaf 3031) (.leaf 3050)))) block86)) block89))

private def block91 : Plan :=
  (.x (.y (.leaf 278) (.x (run .x 9526 22) (.x (run .x 9551 10) (.y (run .y 45803 3) (.leaf 56438))))) (.y (.leaf 280) (.x (.x (run .x 7673 19) (run .x 7694 2)) (.x (.leaf 7698) (.x (run .x 7700 2) (.y (.leaf 21492) (.y (.leaf 21493) (.leaf 26791))))))))

private def block92 : Plan :=
  (.x (.y (.leaf 284) (.x (.x (run .x 5562 2) (run .x 5566 10)) (.x (run .x 5578 4) (.y (.leaf 10046) (.x (.leaf 12429) (run .y 52391 3)))))) (.y (.leaf 285) (.x (run .x 5203 17) (.y (run .y 23114 3) (.x (.leaf 52297) (.leaf 52298))))))

private def block93 : Plan :=
  (.x (.y (.leaf 283) (.x (.x (.leaf 5982) (.x (run .x 5985 5) (run .x 5993 5))) (.x (.x (.leaf 6001) (run .x 6003 3)) (.x (run .x 6009 2) (.y (run .y 50684 2) (run .y 50688 4)))))) block92)

private def block94 : Plan :=
  (.x (.y (.leaf 286) (.x (run .x 4903 11) (.x (run .x 4916 4) (.y (run .y 42351 7) (.leaf 65038))))) (.y (.leaf 289) (.x (run .x 4164 7) (.x (run .x 4173 5) (.y (.leaf 10809) (.y (.leaf 10810) (.x (.leaf 18162) (.y (.leaf 26700) (.x (.leaf 56798) (.leaf 56799))))))))))

private def block95 : Plan :=
  (.x (.y (.leaf 291) (.x (.leaf 3798) (.x (.leaf 3799) (run .x 3803 10)))) (.y (.leaf 292) (.x (run .x 3633 7) (.x (run .x 3644 3) (.y (.leaf 8568) (.y (.leaf 8569) (.x (.leaf 23950) (.x (.leaf 23951) (.leaf 30110)))))))))

private def block96 : Plan :=
  (.x (.x block91 block93) (.x block94 (.x (.y (.leaf 290) (.x (run .x 3970 11) (.x (.leaf 3983) (.y (.leaf 5963) (.x (.leaf 11879) (.leaf 11973)))))) block95)))

private def block97 : Plan :=
  (.x (.y (.leaf 302) (.x (run .x 2590 7) (.y (.leaf 4610) (.x (.leaf 5875) (.y (run .y 21414 2) (.x (.leaf 33226) (.leaf 60233))))))) (.y (.leaf 303) (.x (run .x 2518 3) (.x (run .x 2523 3) (.y (run .y 8428 2) (.x (.leaf 23836) (.x (.leaf 23837) (.leaf 28785))))))))

private def block98 : Plan :=
  (.x (.x (.y (.leaf 293) (.x (run .x 3487 10) (.y (.leaf 3965) (run .x 28939 6)))) (.y (.leaf 300) (.x (run .x 2739 8) (.y (run .y 23600 7) (.x (.leaf 38009) (.leaf 62251)))))) (.x (.y (.leaf 301) (.x (run .x 2657 7) (.y (.leaf 3274) (.x (run .x 14105 3) (run .y 45672 2))))) block97))

private def block99 : Plan :=
  (.x (.y (.leaf 305) (.x (run .x 2385 5) (.x (.leaf 2392) (.y (.leaf 2958) (run .x 12298 3))))) (.y (.leaf 306) (.x (run .x 2330 6) (.y (.leaf 3873) (.x (.leaf 5824) (.y (.leaf 11559) (.leaf 11742)))))))

private def block100 : Plan :=
  (.x (.y (.leaf 308) (.x (run .x 2218 6) (.y (run .y 11637 4) (run .x 47285 3)))) (.y (run .y 1036 2) (.x (.leaf 1266) (.y (run .y 5619 3) (.x (.leaf 12877) (.x (.leaf 12878) (run .y 44163 2)))))))

private def block101 : Plan :=
  (.x block99 (.x (.y (.leaf 307) (.x (run .x 2271 6) (.y (.leaf 5888) (.y (.leaf 5889) (.x (.leaf 9929) (.y (.leaf 14466) (.x (.leaf 31667) (.leaf 31668)))))))) block100))

private def block102 : Plan :=
  (.y (.y (.x (.leaf 1359) (.y (run .y 17136 11) (.x (.leaf 28751) (.leaf 42415)))) (.x (.leaf 1360) (.y (run .y 16983 11) (.x (.leaf 35793) (.leaf 35794))))) (.y (.x (.leaf 1362) (run .y 16673 11)) (.x (.leaf 1383) (run .y 14063 9))))

private def block103 : Plan :=
  (.y (.x (.leaf 1386) (.y (run .y 13760 8) (.leaf 14996))) (.y (.x (.leaf 1388) (.y (run .y 13566 7) (.y (.leaf 13575) (.x (.leaf 17761) (run .y 57443 2))))) (.x (.leaf 1408) (.y (run .y 11915 7) (.x (.leaf 26240) (.leaf 26241))))))

private def block104 : Plan :=
  (.y block102 (.y (.y (.x (.leaf 1384) (.y (.y (run .y 13969 2) (.leaf 13973)) (.y (.leaf 13974) (run .y 13977 4)))) (.x (.leaf 1385) (.y (run .y 13859 8) (.leaf 13914)))) block103))

private def block105 : Plan :=
  (.y (.x (.leaf 1409) (.y (run .y 11844 7) (.x (.leaf 29775) (.x (.leaf 29776) (.y (.leaf 57924) (.leaf 61274)))))) (.x (.leaf 1410) (.y (run .y 11773 4) (.y (run .y 11779 2) (.x (.leaf 34442) (.x (.leaf 34443) (.leaf 37219)))))))

private def block106 : Plan :=
  (.y (.x (.leaf 1411) (.y (run .y 11704 7) (run .x 40802 2))) (.y (.x (.leaf 1412) (.y (.leaf 11636) (.y (run .y 11642 6) (run .x 49320 3)))) (.x (.leaf 1413) (.y (run .y 11569 7) (run .x 64352 4)))))

private def block107 : Plan :=
  (.y (.x (.leaf 1422) (.y (run .y 10999 6) (.x (.leaf 15124) (.y (.leaf 40331) (.y (.leaf 40332) (.leaf 60501)))))) (.x (.leaf 1423) (.y (run .y 10940 3) (.y (run .y 10945 2) (.x (.leaf 16071) (.y (.leaf 34265) (.leaf 34266)))))))

private def block108 : Plan :=
  (.y (.y (.x (.leaf 1414) (run .y 11502 7)) (.x (.leaf 1420) (.y (run .y 11120 6) (.x (.leaf 13508) (run .y 62907 3))))) (.y (.x (.leaf 1421) (.y (run .y 11060 6) (.x (.leaf 14261) (run .y 49262 2)))) block107))

private def block109 : Plan :=
  (.y (.x (.leaf 1424) (.y (run .y 10881 6) (.x (.leaf 17170) (.y (.leaf 29710) (.leaf 40685))))) (.x (.leaf 1425) (.y (run .y 10824 6) (.x (.leaf 18395) (.y (.leaf 26295) (.x (.leaf 61231) (.leaf 61232)))))))

private def block110 : Plan :=
  (.y (.x (.leaf 1426) (.y (run .y 10766 6) (.x (.leaf 19845) (.leaf 23533)))) (.y (.x (.leaf 1427) (.y (run .y 10710 6) (.x (.leaf 21504) (.leaf 21505)))) (.x (.leaf 1430) (.y (run .y 10544 6) (.x (.leaf 28772) (.x (.leaf 28773) (.leaf 39478)))))))

private def block111 : Plan :=
  (.y (.y (.x (.leaf 1431) (.y (run .y 10490 6) (run .x 32412 2))) (.x (.leaf 1432) (.y (.y (run .y 10440 4) (.leaf 10446)) (.y (.leaf 10447) (run .x 36775 2))))) (.y (.x (.leaf 1433) (.y (run .y 10384 6) (run .x 43338 3))) (.y (.x (.leaf 1434) (.y (run .y 10334 6) (run .x 51730 4))) (.x (.leaf 1435) (.y (run .y 10280 6) (run .x 65399 5))))))

private def block112 : Plan :=
  (.y (.y (.x (.leaf 1436) (run .y 10229 6)) (.x (.leaf 1437) (run .y 10184 6))) (.y (.x (.leaf 1438) (run .y 10129 6)) (.y (.x (.leaf 1439) (.y (run .y 10079 5) (.leaf 10107))) (.x (.leaf 1440) (.y (run .y 10031 5) (.leaf 10458))))))

private def block113 : Plan :=
  (.y (.x (.leaf 1443) (.y (.y (.leaf 9888) (.leaf 9889)) (.y (run .y 9891 3) (.x (.leaf 11686) (run .y 64247 4))))) (.y (.x (.leaf 1444) (.y (.leaf 9841) (.y (run .y 9843 4) (.x (.leaf 12164) (run .y 51529 3))))) (.x (run .x 4340 2) (.y (.leaf 9734) (.y (.leaf 9735) (run .x 39948 3))))))

private def block114 : Plan :=
  (.y (.y (.y block109 block110) block111) (.y block112 (.y (.y (.x (.leaf 1441) (.y (run .y 9983 5) (.leaf 10839))) (.x (.leaf 1442) (.y (run .y 9935 5) (.leaf 11251)))) block113)))

private def block115 : Plan :=
  (.y (.y (.x (.leaf 659) (.y (.y (run .y 34234 29) (run .y 34267 2)) (.y (run .y 34281 17) (.leaf 40801)))) (.x (.leaf 660) (.y (run .y 31735 6) (.y (run .y 31749 39) (.leaf 32254))))) (.y (.x (.leaf 661) (.y (.y (run .y 29561 15) (.leaf 29598)) (.y (run .y 29600 11) (.y (run .y 29613 14) (.leaf 45978))))) (.x (.leaf 662) (.y (run .y 27705 40) (.leaf 36601)))))

private def block116 : Plan :=
  (.y (.x (.leaf 670) (.y (run .y 18511 26) (.x (.leaf 32589) (.leaf 42727)))) (.x (.leaf 671) (.y (.y (run .y 17770 7) (run .y 17779 4)) (.y (run .y 17785 12) (.x (.leaf 41605) (.leaf 41606))))))

private def block117 : Plan :=
  (.y (.y (.x (.leaf 667) (.y (run .y 21142 30) (.x (.leaf 33702) (.leaf 56418)))) (.x (.leaf 668) (run .y 20147 29))) (.y (.x (.leaf 669) (.y (.y (run .y 19281 2) (run .y 19285 22)) (.y (.leaf 19309) (.y (.leaf 19310) (.leaf 25415))))) block116))

private def block118 : Plan :=
  (.y (.x (.leaf 674) (.y (.y (run .y 15893 17) (run .y 15912 2)) (.y (.leaf 15916) (.y (.leaf 15917) (.x (.leaf 30009) (.leaf 33786)))))) (.x (.leaf 675) (.y (.y (run .y 15358 7) (run .y 15367 10)) (.y (run .y 15379 2) (.x (.leaf 21802) (.y (.leaf 51957) (.leaf 51958)))))))

private def block119 : Plan :=
  (.y (.y (.x (.leaf 672) (.y (run .y 17088 24) (.x (.leaf 45740) (.leaf 45741)))) (.x (.leaf 673) (.y (run .y 16486 15) (.y (run .y 16505 7) (.x (.leaf 37063) (.leaf 37064)))))) block118)

private def block120 : Plan :=
  (.y (.x (.leaf 678) (.y (run .y 13982 3) (.y (run .y 13987 15) (.x (.leaf 24133) (.leaf 33099))))) (.y (.x (.leaf 679) (.y (run .y 13547 18) (.leaf 14915))) (.x (.leaf 982) (.y (.leaf 1897) (.x (.leaf 2033) (.y (run .y 28196 12) (.leaf 32609)))))))

private def block121 : Plan :=
  (.y (.y (.x (.leaf 676) (.y (.y (.leaf 14864) (run .y 14866 10)) (.y (run .y 14886 8) (.leaf 15694)))) (.x (.leaf 677) (.y (run .y 14393 6) (.y (run .y 14405 13) (run .x 65513 3))))) block120)

private def block122 : Plan :=
  (.x (.x (run .x 3262 8) (.x (.leaf 3272) (.leaf 3273))) (.x (.x (run .x 3275 12) (run .x 3289 3)) (.x (.y (.leaf 3293) (.x (run .x 65317 16) (.x (.leaf 65335) (.leaf 65336)))) (.y (.leaf 3524) (run .x 28414 7)))))

private def block123 : Plan :=
  (.y (.x (.leaf 191) (.y (.y (run .y 9391 23) (run .y 9416 3)) (.y (run .y 9421 12) (.y (run .y 9435 6) (.x (.leaf 11836) (.y (run .y 43858 2) (.leaf 62202))))))) (.x (.leaf 192) (.y (run .y 7450 12) (.y (run .y 7464 24) (.x (.leaf 14618) (.leaf 15182))))))

private def block124 : Plan :=
  (.y (.x (.leaf 195) (.y (run .y 4714 22) (.leaf 4750))) (.x (.leaf 394) (.x (.leaf 395) (.y (.y (.leaf 3866) (.leaf 3868)) (.y (run .y 3870 2) (.y (run .y 3874 3) (.x (.leaf 4788) (run .y 20038 3))))))))

private def block125 : Plan :=
  (.x (.y (.leaf 42) (.x (.x (.x (run .x 3150 5) (.x (.leaf 3157) (run .x 3166 7))) (.x (.x (run .x 3175 6) (run .x 3183 5)) (.x (run .x 3190 4) (run .x 3208 11)))) block122)) (.y block123 (.y (.x (.leaf 194) (.y (run .y 5355 20) (.y (run .y 5378 5) (.x (.leaf 13419) (.x (.leaf 13420) (.y (.leaf 26052) (.leaf 27676))))))) block124)))

private def block126 : Plan :=
  (.y (.y (.leaf 34) (.x (.leaf 35) (.y (.y block104 (.y (.y block105 block106) block108)) block114))) (.y (.x (.leaf 36) (.y (.y block115 block117) (.y block119 block121))) block125))

private def block127 : Plan :=
  (.x (.y (.leaf 1606) (.x (.x (.leaf 52269) (.x (.leaf 52270) (.leaf 52272))) (.x (.leaf 52273) (.x (run .x 52292 4) (run .x 52299 22))))) (.y (.leaf 1607) (.x (run .x 51239 30) (.leaf 58577))))

private def block128 : Plan :=
  (.x (.x (.y (.leaf 1605) (.x (run .x 53363 24) (run .x 53389 7))) block127) (.x (.y (.leaf 1608) (run .x 50250 30)) (.x (.y (.leaf 1609) (run .x 49276 29)) (.y (.leaf 1626) (.x (run .x 37376 5) (.x (run .x 37394 15) (.leaf 37974)))))))

private def block129 : Plan :=
  (.x (.x (.y (.leaf 1628) (run .x 36332 21)) (.x (.y (.leaf 1629) (.x (run .x 35835 20) (.leaf 36156))) (.y (.leaf 1630) (.x (run .x 35359 3) (.x (run .x 35366 16) (.leaf 51445)))))) (.x (.y (.leaf 1631) (.x (run .x 34895 2) (run .x 34909 17))) (.x (.y (.leaf 1632) (run .x 34459 20)) (.y (.leaf 1633) (.x (run .x 34007 19) (.leaf 41558))))))

private def block130 : Plan :=
  (.x (.y (.leaf 1994) (.x (run .x 7140 2) (.y (.leaf 12314) (.x (.leaf 16997) (.y (.leaf 44698) (.leaf 44699)))))) (.y (.leaf 1995) (.x (run .x 7127 2) (.y (.leaf 12471) (.x (.leaf 16637) (.y (.leaf 49795) (.y (.leaf 49796) (.leaf 50152))))))))

private def block131 : Plan :=
  (.x (.y (.leaf 1996) (.x (run .x 7115 2) (.y (.leaf 12622) (.x (.leaf 16309) (run .y 55825 2))))) (.x (.y (.leaf 1997) (.x (run .x 7102 2) (.y (.leaf 12787) (.x (.leaf 15977) (run .y 64032 3))))) (.y (.leaf 1998) (.x (run .x 7089 2) (.y (.leaf 12956) (.leaf 15659))))))

private def block132 : Plan :=
  (.x (.y (.leaf 1999) (.x (run .x 7077 2) (.y (.leaf 13121) (.leaf 15366)))) (.x (.y (.leaf 2000) (.x (run .x 7064 2) (.y (.leaf 13301) (.leaf 15069)))) (.y (.leaf 2001) (.x (run .x 7052 2) (.y (.leaf 13475) (.leaf 14797))))))

private def block133 : Plan :=
  (.x (.x (.y (.leaf 2002) (.x (run .x 7040 2) (.y (.leaf 13654) (.leaf 14534)))) (.y (.leaf 2003) (.x (run .x 7027 2) (.y (.leaf 13850) (.leaf 14268))))) (.x (.y (.leaf 2004) (.x (run .x 7015 2) (.y (.leaf 14041) (.leaf 14042)))) (.y (.leaf 2005) (.x (run .x 7003 2) (.y (.leaf 14237) (.leaf 14238))))))

private def block134 : Plan :=
  (.x (.x (.x (.y (.leaf 1993) (.x (run .x 7153 2) (.y (.leaf 12162) (.x (.leaf 17371) (.y (.leaf 40562) (.leaf 40563)))))) block130) block131) (.x block132 block133))

private def block135 : Plan :=
  (.x (.y (.leaf 2007) (.x (run .x 6979 2) (.y (.leaf 14647) (.leaf 14648)))) (.y (.leaf 2020) (.x (run .x 6826 2) (.y (.leaf 18038) (.y (.leaf 18039) (.x (.leaf 28085) (.y (.leaf 50422) (.leaf 63401))))))))

private def block136 : Plan :=
  (.x (.y (.leaf 2022) (.x (run .x 6803 2) (.y (.leaf 18704) (.y (.leaf 18705) (.leaf 24974))))) (.y (.leaf 2023) (.x (run .x 6792 2) (.y (.leaf 19045) (.y (.leaf 19046) (.leaf 23696))))))

private def block137 : Plan :=
  (.x (.x (.y (.leaf 2006) (.x (run .x 6991 2) (.y (.leaf 14439) (.leaf 14440)))) block135) (.x (.y (.leaf 2021) (.x (run .x 6815 2) (.y (.leaf 18354) (.y (.leaf 18355) (.x (.leaf 26484) (.y (.leaf 59785) (.leaf 59786))))))) block136))

private def block138 : Plan :=
  (.x (.y (.leaf 2078) (run .x 6238 2)) (.x (.y (.leaf 2079) (.x (.leaf 6230) (.x (.leaf 6231) (.leaf 6257)))) (.y (.leaf 2080) (.x (.leaf 6221) (.x (.leaf 6222) (.leaf 6284))))))

private def block139 : Plan :=
  (.x (.y (.leaf 2081) (.x (.leaf 6212) (.x (.leaf 6213) (.leaf 6312)))) (.x (.y (.leaf 2082) (.x (.leaf 6203) (.x (.leaf 6204) (.leaf 6339)))) (.y (.leaf 2083) (.x (.leaf 6194) (.x (.leaf 6195) (.leaf 6368))))))

private def block140 : Plan :=
  (.x (.y (.leaf 2095) (.x (.leaf 6090) (.x (.leaf 6091) (.y (.leaf 6721) (run .x 64888 8))))) (.y (.leaf 2097) (.x (.leaf 6074) (.x (.leaf 6075) (.y (.leaf 6781) (run .x 58203 7))))))

private def block141 : Plan :=
  (.x (.y (.leaf 2101) (.x (.leaf 6040) (.x (.leaf 6041) (.y (.leaf 6911) (.x (run .x 47944 5) (.leaf 51132)))))) (.y (.leaf 2102) (.x (.leaf 6032) (.x (.leaf 6033) (.y (.leaf 6943) (run .x 45972 5))))))

private def block142 : Plan :=
  (.x (.x (.y (.leaf 2084) (.x (.leaf 6185) (.x (.leaf 6186) (.leaf 6396)))) block140) (.x (.y (.leaf 2098) (.x (.leaf 6065) (.x (.leaf 6066) (.y (.leaf 6814) (run .x 55181 7))))) block141))

private def block143 : Plan :=
  (.x (.y (.leaf 2104) (.x (.leaf 6016) (.x (.leaf 6017) (.y (.leaf 7007) (run .x 42519 5))))) (.y (.leaf 2105) (.x (.leaf 6007) (.x (.leaf 6008) (.y (.leaf 7043) (.x (run .x 40861 4) (.leaf 50981)))))))

private def block144 : Plan :=
  (.x (.y (.leaf 2106) (.x (.leaf 5999) (.x (.leaf 6000) (.y (.leaf 7076) (run .x 39431 4))))) (.y (.leaf 2107) (.x (.leaf 5991) (.x (.leaf 5992) (.y (.leaf 7110) (run .x 38079 4))))))

private def block145 : Plan :=
  (.x (.y (.leaf 2108) (.x (.leaf 5983) (.x (.leaf 5984) (.y (.leaf 7144) (run .x 36826 4))))) (.y (run .y 5766 2) (.x (.leaf 8263) (.y (.leaf 19082) (.y (.leaf 19083) (run .x 61697 2))))))

private def block146 : Plan :=
  (.x block142 (.x (.x (.y (.leaf 2103) (.x (.leaf 6024) (.x (.leaf 6025) (.y (.leaf 6975) (.x (run .x 44172 4) (.leaf 44178)))))) block143) (.x block144 block145)))

private def block147 : Plan :=
  (.x (.y (.leaf 817) (run .x 33578 40)) (.x (.y (.leaf 818) (.x (.leaf 31986) (.x (run .x 31988 33) (run .x 32025 3)))) (.y (.leaf 819) (.x (.x (run .x 30539 17) (run .x 30564 16)) (.x (.leaf 30582) (.leaf 30583))))))

private def block148 : Plan :=
  (.x (.x (.y (.leaf 814) (.x (.x (run .x 39587 4) (run .x 39593 22)) (.x (run .x 39620 19) (.leaf 65347)))) (.y (.leaf 816) (.x (run .x 35349 9) (.x (run .x 35383 19) (run .x 35405 12))))) block147)

private def block149 : Plan :=
  (.x (.y (.leaf 820) (.x (.x (run .x 29208 14) (.x (.leaf 29229) (.leaf 29230))) (.x (run .x 29233 2) (.x (run .x 29240 14) (.leaf 48273))))) (.y (.leaf 821) (.x (run .x 27998 20) (.x (run .x 28020 6) (run .x 28032 5)))))

private def block150 : Plan :=
  (.x block149 (.x (.y (.leaf 822) (.x (run .x 26888 31) (.leaf 38949))) (.x (.y (.leaf 823) (.x (run .x 25865 30) (.y (.leaf 63282) (.leaf 63283)))) (.y (.leaf 824) (run .x 24919 29)))))

private def block151 : Plan :=
  (.x (.y (.leaf 827) (.x (run .x 22489 3) (run .x 22494 22))) (.x (.y (.leaf 828) (.x (run .x 21755 12) (run .x 21777 12))) (.y (.leaf 829) (.x (.x (run .x 21101 2) (run .x 21119 11)) (.x (run .x 21132 9) (.y (.leaf 46441) (.leaf 46442)))))))

private def block152 : Plan :=
  (.x (.y (.leaf 830) (.x (run .x 20466 8) (.x (run .x 20476 14) (.y (.leaf 31802) (.leaf 57417))))) (.x (.y (.leaf 832) (run .x 19326 22)) (.y (.leaf 833) (.x (run .x 18804 13) (.x (run .x 18819 7) (.y (.leaf 33540) (.leaf 42800)))))))

private def block153 : Plan :=
  (.x (.y (.leaf 835) (.x (.x (run .x 17843 9) (.leaf 17854)) (.x (.leaf 17855) (.x (run .x 17857 8) (.y (.leaf 49930) (.y (.leaf 49931) (.leaf 62559))))))) (.y (.leaf 1289) (.x (.leaf 2099) (.y (.leaf 3343) (.x (.leaf 5641) (.y (.leaf 8204) (.x (.leaf 18058) (.leaf 18059))))))))

private def block154 : Plan :=
  (.x (.x (.x (.y (.leaf 825) (run .x 24053 28)) (.y (.leaf 826) (run .x 23226 27))) block151) (.x block152 (.x (.y (.leaf 834) (.x (run .x 18310 20) (.leaf 19463))) block153)))

private def block155 : Plan :=
  (.x (.y (.leaf 562) (.x (.x (run .x 17113 6) (run .x 17129 6)) (.x (run .x 17148 15) (.y (.leaf 38329) (.leaf 38330))))) (.y (.leaf 564) (.x (run .x 15450 12) (.x (run .x 15467 13) (.y (.leaf 41400) (.y (.leaf 41401) (.leaf 60933)))))))

private def block156 : Plan :=
  (.x (.y (.leaf 567) (.x (.x (.leaf 13506) (.leaf 13507)) (.x (run .x 13509 9) (.x (run .x 13522 10) (.leaf 16828))))) (.y (.leaf 575) (.x (run .x 10167 16) (.y (.leaf 15264) (.x (.leaf 30399) (.leaf 30657))))))

private def block157 : Plan :=
  (.x (.x (.y (.leaf 565) (.x (.leaf 14749) (run .x 14751 24))) (.y (.leaf 566) (.x (.x (run .x 14095 6) (.leaf 14103)) (.x (.leaf 14104) (.x (run .x 14109 14) (.leaf 15915)))))) block156)

private def block158 : Plan :=
  (.x (.y (.leaf 576) (.x (run .x 9861 7) (run .x 9871 8))) (.x (.y (.leaf 578) (run .x 9313 15)) (.y (.leaf 579) (.x (run .x 9064 3) (.x (run .x 9074 10) (.y (.leaf 13986) (.x (.leaf 25744) (.leaf 30621))))))))

private def block159 : Plan :=
  (.x (.y (.leaf 582) (.x (run .x 8396 5) (.x (run .x 8409 7) (.y (.leaf 19966) (.y (.leaf 19967) (.x (.leaf 52588) (.leaf 52589))))))) (.y (.leaf 588) (.x (run .x 7320 11) (.y (.leaf 16460) (.leaf 16461)))))

private def block160 : Plan :=
  (.x (.x (.y (.leaf 580) (.x (run .x 8826 14) (.y (run .y 43131 3) (.leaf 48647)))) (.y (.leaf 581) (.x (run .x 8602 13) (.y (.leaf 10857) (.x (run .x 41412 2) (.leaf 50857)))))) block159)

private def block161 : Plan :=
  (.x (.leaf 474) (.y (.y (run .y 8417 3) (.leaf 8426)) (.y (.leaf 8427) (.y (run .y 8431 10) (.x (.leaf 11778) (.y (.leaf 29231) (.y (.leaf 29232) (.x (.leaf 60687) (.leaf 60688)))))))))

private def block162 : Plan :=
  (.y (.x (.leaf 456) (.y (.y (run .y 27643 32) (run .y 27677 15)) (.y (run .y 27694 10) (.x (.leaf 64959) (.leaf 64960))))) (.y (.x (.leaf 465) (.y (run .y 12748 26) (run .x 38703 2))) (.x (.leaf 466) (.y (run .y 12042 21) (.y (run .y 12066 2) (.x (.leaf 15837) (run .y 50244 2)))))))

private def block163 : Plan :=
  (.y (.x (.leaf 468) (.y (run .y 10854 2) (run .y 10858 19))) (.x (.leaf 469) (.y (.y (.leaf 10341) (.y (run .y 10348 13) (.leaf 10366))) (.y (.leaf 10367) (.y (run .y 10369 3) (.leaf 10402))))))

private def block164 : Plan :=
  (.y (.x (.leaf 470) (.y (run .y 9880 7) (.y (run .y 9895 11) (.leaf 10248)))) (.y (.x (.leaf 471) (.y (run .y 9458 16) (run .y 9478 2))) (.x (.leaf 472) (.y (run .y 9117 8) (.y (run .y 9127 9) (.x (run .x 35314 2) (.leaf 39592)))))))

private def block165 : Plan :=
  (.y (.x (.leaf 475) (.y (run .y 8107 2) (.y (run .y 8112 10) (run .y 8125 2)))) (.x (run .x 6602 13) (.y (.leaf 9415) (.x (.leaf 22075) (.x (.leaf 22076) (.y (.leaf 64055) (.leaf 64056)))))))

private def block166 : Plan :=
  (.y (.y block162 (.y (.x (.leaf 467) (.y (.y (run .y 11416 9) (run .y 11427 2)) (.y (run .y 11431 10) (.x (.leaf 30714) (.x (.leaf 30715) (.leaf 44437)))))) block163)) (.y block164 (.y (.y (.x (.leaf 473) (.y (run .y 8728 17) (.x (.leaf 22019) (.x (.leaf 22020) (.y (.leaf 41945) (.leaf 46353)))))) block161) block165)))

private def block167 : Plan :=
  (.x (.y (.leaf 39) (.x (.x block148 block150) block154)) (.x (.y (.leaf 40) (.x (.x (.x (.y (.leaf 561) (.x (run .x 18093 25) (run .x 18121 5))) block155) block157) (.x block158 block160))) block166))

private def block168 : Plan :=
  (.x (.x (.leaf 37) (.y (.leaf 38) (.x (.x (.x block128 block129) block134) (.x (.x block137 (.x block138 block139)) block146)))) block167)

private def block169 : Plan :=
  (.y (.x (.leaf 296) (.y (.y (run .y 29189 3) (run .y 29194 12)) (.y (run .y 29255 16) (.y (run .y 29279 41) (run .y 29329 21))))) (.x (.leaf 297) (.y (.y (run .y 22063 11) (run .y 22077 18)) (.y (run .y 22097 41) (.leaf 23924)))))

private def block170 : Plan :=
  (.y (.x (.leaf 298) (.y (run .y 17634 15) (.y (run .y 17651 41) (.leaf 19981)))) (.y (.x (.leaf 299) (.y (run .y 14700 23) (.y (run .y 14725 23) (.leaf 15944)))) (.x (.leaf 304) (.y (run .y 8157 5) (.y (run .y 8164 19) (.x (.leaf 10445) (run .y 37117 2)))))))

private def block171 : Plan :=
  (.x (.leaf 219) (.y (.y (.y (run .y 30162 21) (.leaf 30191)) (.y (run .y 30193 43) (run .y 30244 22))) (.y (.y (run .y 30319 15) (run .y 30336 6)) (.y (run .y 30350 21) (.y (.leaf 30373) (.leaf 32685))))))

private def block172 : Plan :=
  (.y (.x (.leaf 221) (.y (.y (run .y 13484 21) (run .y 13533 13)) (.y (run .y 13576 23) (.x (.leaf 18407) (.y (.leaf 50186) (.leaf 50187)))))) (.x (run .x 1235 4) (.y (.leaf 1851) (.x (.leaf 3714) (.leaf 3715)))))

private def block173 : Plan :=
  (.x (.leaf 51) (.y (.y (.leaf 218) block171) (.y (.x (.leaf 220) (.y (.y (run .y 18716 15) (run .y 18733 20)) (.y (run .y 18755 46) (.x (.leaf 36911) (.leaf 37346))))) block172)))

private def block174 : Plan :=
  (.x (.y (.leaf 3890) (run .x 62761 15)) (.x (.y (.leaf 3891) (run .x 62510 15)) (.y (.leaf 3892) (.x (.x (run .x 62246 4) (.leaf 62252)) (.x (.leaf 62253) (.x (run .x 62255 7) (.leaf 62784)))))))

private def block175 : Plan :=
  (.x (.x (.x (.leaf 3756) (run .x 3771 15)) (.x (run .x 3852 7) (.x (.leaf 3862) (.leaf 3863)))) (.x (.x (.y (.leaf 3888) (run .x 63286 15)) (.y (.leaf 3889) (run .x 63029 15))) block174))

private def block176 : Plan :=
  (.x (.x (.y (.leaf 3893) (run .x 61991 14)) (.y (.leaf 3894) (.x (run .x 61739 12) (.x (.leaf 61753) (.leaf 61754))))) (.x (.y (.leaf 3895) (run .x 61489 14)) (.x (.y (.leaf 3896) (run .x 61241 14)) (.y (.leaf 3897) (.x (.leaf 60995) (.x (.leaf 60996) (run .x 60998 12)))))))

private def block177 : Plan :=
  (.x (.x (.y (.leaf 3898) (run .x 60752 14)) (.x (.y (.leaf 3899) (run .x 60510 14)) (.y (.leaf 3900) (run .x 60272 14)))) (.x (.y (.leaf 3901) (run .x 60042 14)) (.x (.y (.leaf 3902) (run .x 59797 14)) (.y (.leaf 3903) (run .x 59564 14)))))

private def block178 : Plan :=
  (.x (.x (.y (.leaf 3904) (.x (run .x 59332 4) (run .x 59338 9))) (.y (.leaf 3905) (run .x 59102 14))) (.x (.y (.leaf 3906) (run .x 58874 14)) (.x (.y (.leaf 3907) (run .x 58648 14)) (.y (.leaf 3908) (.x (run .x 58424 13) (.leaf 61640))))))

private def block179 : Plan :=
  (.x (.x (.y (.leaf 3909) (.x (.leaf 58202) (.x (run .x 58211 12) (.leaf 65468)))) (.y (.leaf 3910) (run .x 57981 13))) (.x (.y (.leaf 3911) (.x (run .x 57762 6) (run .x 57770 6))) (.x (.y (.leaf 3912) (run .x 57554 13)) (.y (.leaf 3914) (run .x 57116 13)))))

private def block180 : Plan :=
  (.x (.x (.y (.leaf 3915) (.x (.x (run .x 56904 7) (run .x 56913 3)) (.x (.leaf 56918) (.leaf 56919)))) (.y (.leaf 3916) (run .x 56706 13))) (.x (.y (.leaf 3917) (run .x 56486 13)) (.x (.y (.leaf 3918) (run .x 56279 13)) (.y (.leaf 3919) (run .x 56073 13)))))

private def block181 : Plan :=
  (.x (.x (.y (.leaf 3920) (run .x 55884 13)) (.x (.y (.leaf 3921) (run .x 55667 13)) (.y (.leaf 3922) (run .x 55475 13)))) (.x (.y (.leaf 3923) (run .x 55268 13)) (.x (.y (.leaf 3924) (run .x 55070 13)) (run .y 11486 2))))

private def block182 : Plan :=
  (.y (.x (.leaf 135) (.y (.y (run .y 15968 5) (.y (.leaf 15975) (.leaf 15976))) (.y (run .y 15978 35) (.y (run .y 16015 55) (run .y 16072 16))))) (.x (.leaf 570) (.x (run .x 572 2) (.y (run .y 2281 2) (.leaf 2291)))))

private def block183 : Plan :=
  (.x (.y (.leaf 60) (.x (.x block175 (.x block176 block177)) (.x (.x block178 block179) (.x block180 block181)))) (.y (.leaf 134) block182))

private def block184 : Plan :=
  (.y (.y (.leaf 41) (.x (.leaf 48) (.y (.y (.x (.leaf 295) (.y (run .y 43617 29) (.y (run .y 43650 23) (run .y 43692 92)))) block169) block170))) (.y block173 block183))

private def block185 : Plan :=
  (.y (.x (.leaf 1710) (.y (.y (run .y 51516 7) (.leaf 51528)) (.y (run .y 51533 17) (run .y 51552 2)))) (.y (.x (.leaf 1711) (run .y 50626 28)) (.x (.leaf 1720) (.y (run .y 43845 12) (run .y 43861 11)))))

private def block186 : Plan :=
  (.y (.x (.leaf 1721) (.y (run .y 43206 4) (run .y 43213 19))) (.y (.x (.leaf 1746) (.y (run .y 31791 9) (.y (.leaf 31809) (run .y 31811 6)))) (.x (.leaf 1747) (.y (.y (run .y 31463 5) (run .y 31470 4)) (.y (run .y 31476 5) (.leaf 31617))))))

private def block187 : Plan :=
  (.y block186 (.y (.x (.leaf 1748) (.y (run .y 31144 16) (.leaf 38830))) (.y (.x (.leaf 1749) (.y (.leaf 30829) (.y (run .y 30837 15) (.leaf 50074)))) (.x (.leaf 1750) (run .y 30522 16)))))

private def block188 : Plan :=
  (.y (.y (.x (.leaf 1752) (run .y 29928 16)) (.y (.x (.leaf 1753) (.y (run .y 29639 15) (.leaf 33173))) (.x (.leaf 1760) (.y (run .y 27790 14) (.leaf 35778))))) (.y (.x (.leaf 1761) (.y (run .y 27527 14) (.leaf 44495))) (.y (.x (.leaf 1762) (.y (run .y 27285 14) (.x (.leaf 57728) (.leaf 57729)))) (.x (.leaf 1763) (run .y 27059 14)))))

private def block189 : Plan :=
  (.y (.x (.leaf 1766) (.y (run .y 26361 3) (.y (run .y 26366 9) (.leaf 28810)))) (.y (.x (.leaf 1767) (.y (run .y 26141 13) (.leaf 33434))) (.x (.leaf 1768) (.y (run .y 25924 13) (.leaf 39825)))))

private def block190 : Plan :=
  (.y (.x (.leaf 1769) (.y (run .y 25711 13) (.x (.leaf 49214) (.leaf 53838)))) (.y (.x (.leaf 1770) (.y (run .y 25502 13) (.x (.leaf 64347) (.leaf 64348)))) (.x (.leaf 1903) (.y (run .y 12713 5) (.x (.leaf 18754) (.y (.leaf 39470) (.leaf 39471)))))))

private def block191 : Plan :=
  (.y (.y (.y (.y (.x (.leaf 1707) (.y (run .y 54397 30) (.leaf 64802))) (.y (.x (.leaf 1708) (run .y 53398 30)) (.x (.leaf 1709) (run .y 52453 29)))) block185) block187) (.y block188 (.y block189 block190)))

private def block192 : Plan :=
  (.y (.y (.x (.leaf 1283) (run .y 65405 49)) (.x (.leaf 1284) (run .y 62840 47))) (.y (.x (.leaf 1285) (run .y 60579 46)) (.x (run .x 4821 2) (.y (.leaf 5810) (.x (run .x 28321 3) (.leaf 32385))))))

private def block193 : Plan :=
  (.y (run .y 1022 3) (.y (run .y 1027 8) (.x (.leaf 1387) (.y (.leaf 3864) (.y (.leaf 3865) (.x (.leaf 4925) (.y (run .y 17929 2) (.x (.leaf 28019) (.y (.leaf 49786) (.leaf 64091))))))))))

private def block194 : Plan :=
  (.x (.x (.x (run .x 11608 3) (run .x 11613 17)) (.x (run .x 11632 3) (.x (run .x 11649 11) (run .x 11666 5)))) (.x (.x (run .x 11673 12) (.x (run .x 11687 5) (run .x 11694 9))) (.x (run .x 11712 29) (.x (run .x 11743 8) (.y (.leaf 33946) (.y (.leaf 33947) (.leaf 36736)))))))

private def block195 : Plan :=
  (.x (.leaf 205) (.y (.y (.y (run .y 43785 59) (run .y 43958 38)) (.y (run .y 44015 11) (.leaf 44028))) (.y (.y (run .y 44077 7) (run .y 44086 42)) (.y (.leaf 44162) (.y (run .y 44166 5) (run .y 44179 41))))))

private def block196 : Plan :=
  (.x (.x (.x (run .x 58555 3) (.x (run .x 58620 14) (run .x 58636 11))) (.x (.x (run .x 58663 25) (run .x 58701 35)) (.x (run .x 58741 33) (run .x 58780 8)))) (.x (.x (run .x 58790 15) (.x (.leaf 59436) (run .x 59458 8))) (.x (.x (run .x 59468 22) (run .x 59515 48)) (.x (run .x 59579 38) (run .x 59619 8)))))

private def block197 : Plan :=
  (.y (.leaf 68) (.y (.x (.leaf 69) (.y (.y (run .y 4829 10) (run .y 4844 18)) (.y (run .y 4865 37) (.x (.leaf 8456) (.y (.leaf 11262) (run .x 33936 2)))))) (.x (.leaf 71) block191)))

private def block198 : Plan :=
  (.y (.x (.leaf 73) block193) (.x (.y (.leaf 103) block194) (.y block195 (.x (.y (.leaf 208) block196) (.y (.y (run .y 10915 7) (run .y 10924 15)) (.y (run .y 10952 27) (run .x 33259 2)))))))

private def block199 : Plan :=
  (.x (.x (.x (run .x 6012 3) (run .x 6018 3)) (.x (run .x 6026 5) (.x (run .x 6034 2) (run .x 6058 6)))) (.x (.x (run .x 6067 2) (.x (.leaf 6071) (.leaf 6073))) (.x (run .x 6077 12) (.x (run .x 6092 35) (.leaf 6297)))))

private def block200 : Plan :=
  (.x (run .x 1577 18) (.y (.leaf 1895) (.x (.x (.leaf 8756) (.leaf 8757)) (.x (.leaf 8759) (.x (.leaf 8760) (.y (.leaf 14102) (.x (.leaf 23102) (.y (.leaf 36199) (.leaf 63854)))))))))

private def block201 : Plan :=
  (.x (.x (.y (.leaf 1286) (run .x 64563 49)) (.y (.leaf 1287) (.x (run .x 62159 6) (.x (run .x 62167 34) (run .x 62203 5))))) (.x (.y (.leaf 1288) (.x (run .x 59919 3) (run .x 59945 41))) (.y (.leaf 1290) (.x (run .x 55916 19) (run .x 55937 22)))))

private def block202 : Plan :=
  (.x (.x (.y (.leaf 1291) (.x (run .x 54072 40) (.leaf 62344))) (.y (.leaf 1292) (run .x 52413 39))) (.x (.y (.leaf 1293) (.x (run .x 50823 33) (run .x 50858 4))) (.y (.leaf 1294) (run .x 49330 37))))

private def block203 : Plan :=
  (.x (.x (.y (.leaf 1295) (.x (run .x 47889 35) (.leaf 49611))) (.y (.leaf 1296) (.x (run .x 46564 34) (.leaf 50898)))) (.x (.y (.leaf 1297) (.x (run .x 45326 20) (.x (run .x 45350 12) (.leaf 48536)))) (.y (.leaf 1298) (.x (run .x 44129 32) (.leaf 44836)))))

private def block204 : Plan :=
  (.x (.y (.leaf 1301) (.x (.x (.leaf 40959) (.leaf 40960)) (.x (.leaf 40962) (.x (.leaf 40963) (run .x 40966 26))))) (.y (.leaf 1314) (.x (.x (.leaf 31237) (run .x 31239 6)) (.x (run .x 31247 9) (.x (run .x 31258 4) (.leaf 40402))))))

private def block205 : Plan :=
  (.x (.x block201 block202) (.x block203 (.x (.x (.y (.leaf 1299) (.x (run .x 43006 15) (run .x 43023 16))) (.y (.leaf 1300) (.x (run .x 41942 2) (run .x 41946 28)))) block204)))

private def block206 : Plan :=
  (.x (.x (run .x 1076 4) (.y (.leaf 1081) (run .x 64732 58))) (.x (.y (.leaf 1082) (.x (run .x 61309 9) (run .x 61344 45))) (.x (.y (.leaf 1083) (.x (run .x 58269 15) (.x (run .x 58287 24) (run .x 58313 11)))) (.y (.leaf 1084) (run .x 55537 50)))))

private def block207 : Plan :=
  (.x (.y (.leaf 1088) (.x (.x (.x (.leaf 46751) (.leaf 46752)) (.x (run .x 46756 14) (run .x 46773 2))) (.x (.x (run .x 46799 12) (run .x 46817 4)) (.x (run .x 46823 3) (.leaf 48447))))) (.y (run .y 5228 3) (.x (.leaf 5738) (.y (run .y 58689 5) (run .y 58697 3)))))

private def block208 : Plan :=
  (.x (.x (.y (.leaf 1085) (.x (run .x 53029 47) (.leaf 62254))) (.y (.leaf 1086) (.x (.x (run .x 50753 35) (.leaf 50790)) (.x (.leaf 50791) (.x (run .x 50796 2) (run .x 50802 4)))))) (.x (.y (.leaf 1087) (.x (run .x 48668 30) (.x (run .x 48701 12) (.leaf 64676)))) block207))

private def block209 : Plan :=
  (.y (.x (.leaf 485) (.y (.y (run .y 38715 10) (.y (.leaf 38735) (run .y 38738 24))) (.y (.y (run .y 38764 8) (run .y 38785 7)) (.y (run .y 38796 24) (.leaf 63168))))) (.x (run .x 1693 2) (.y (.leaf 3189) (.x (.leaf 3613) (.y (run .y 27152 6) (.x (.leaf 52825) (.leaf 55869)))))))

private def block210 : Plan :=
  (.y (.y (run .y 479 2) (.x (.leaf 483) (.y (.y (run .y 57916 7) (run .y 57925 55)) (.y (run .y 57995 31) (.y (run .y 58050 3) (run .y 58073 18)))))) (.y (.x (.leaf 484) (.y (.y (run .y 46391 4) (run .y 46397 15)) (.y (run .y 46415 18) (run .y 46495 54)))) block209))

private def block211 : Plan :=
  (.x (.x (.leaf 75) (.x (.y (.leaf 76) block199) (.y (.leaf 79) block200))) (.x (.y (.leaf 80) block205) (.x (.y (.leaf 81) (.x block206 block208)) block210)))

private def block212 : Plan :=
  (.y (.leaf 86) (.x (.x (.leaf 1859) (run .x 1864 3)) (.x (run .x 1869 10) (.x (run .x 1884 4) (.y (.leaf 3366) (.x (.leaf 4093) (.y (run .y 18897 3) (.x (.leaf 30693) (.leaf 49173)))))))))

private def block213 : Plan :=
  (.x (.leaf 155) (.y (.y (.y (run .y 52783 13) (run .y 52798 26)) (.y (run .y 52826 58) (run .y 52927 101))) (.y (.y (run .y 53164 39) (run .y 53221 50)) (.y (run .y 53273 14) (.y (run .y 53289 28) (.leaf 62209))))))

private def block214 : Plan :=
  (.x (.y (.leaf 83) (.x (.x (run .x 7193 23) (run .x 7219 2)) (.x (run .x 7251 58) (.y (.leaf 18119) (.y (.leaf 18120) (.x (.leaf 33680) (.leaf 39219))))))) (.y (.leaf 84) (.x (.x (.leaf 3612) (.x (run .x 3614 6) (run .x 3622 10))) (.x (.x (run .x 3648 7) (run .x 3667 2)) (.x (run .x 3671 11) (.y (.leaf 3997) (run .x 37323 8)))))))

private def block215 : Plan :=
  (.x block212 (.y block213 (.x (.leaf 179) (.y (.leaf 1147) (.y (run .y 1149 4) (.x (.leaf 3043) (.x (.leaf 3044) (.y (.leaf 4611) (.x (.leaf 8950) (.leaf 9511))))))))))

private def block216 : Plan :=
  (.x (.x (.leaf 82) block214) (.x (.y (.leaf 85) (.x (run .x 2477 3) (.x (run .x 2482 23) (.y (.leaf 2541) (.x (run .x 57893 19) (.x (.leaf 57914) (.leaf 57915))))))) block215))

private def block217 : Plan :=
  (.x (.x (.x (.leaf 56801) (run .x 56803 3)) (.x (run .x 56808 34) (.x (run .x 56845 58) (run .x 56920 17)))) (.x (.x (run .x 56958 8) (run .x 57058 57)) (.x (run .x 57327 89) (.x (run .x 57418 24) (run .x 57446 29)))))

private def block218 : Plan :=
  (.x (.x (.x (.x (.leaf 56278) (run .x 56293 124)) (.x (run .x 56419 4) (run .x 56475 10))) (.x (.x (run .x 56500 16) (run .x 56606 28)) (.x (run .x 56637 45) (.x (run .x 56788 9) (.leaf 56800))))) block217)

private def block219 : Plan :=
  (.y (run .y 797 3) (.y (.x (.leaf 801) (.y (.y (run .y 63518 7) (run .y 63528 16)) (.y (run .y 63555 15) (.y (run .y 63594 12) (run .y 63608 24))))) (.x (.leaf 802) (.y (run .y 57822 70) (.leaf 60023)))))

private def block220 : Plan :=
  (.y (.x (.leaf 803) (.y (run .y 53077 64) (.leaf 54394))) (.y (.x (.leaf 804) (.y (.y (run .y 49043 2) (run .y 49047 41)) (.y (run .y 49090 14) (.leaf 55267)))) (.x (run .x 20413 24) (.leaf 25842))))

private def block221 : Plan :=
  (.y (.leaf 87) (.x (.leaf 89) (.y (.y (.y (run .y 3960 2) (run .y 3966 3)) (.y (.leaf 3984) (.leaf 3985))) (.y (.y (run .y 3988 8) (run .y 3998 15)) (.y (run .y 4017 8) (.leaf 4172))))))

private def block222 : Plan :=
  (.y (.x (.leaf 92) (.y (run .y 1640 13) (.y (run .y 1657 2) (.x (.leaf 2953) (.y (.leaf 3670) (run .x 15126 3)))))) (.x (.y (.leaf 98) block218) (.y block219 block220)))

private def block223 : Plan :=
  (.x (.x (.y (.leaf 2443) (run .x 61319 24)) (.x (.y (.leaf 2444) (run .x 60712 23)) (.y (.leaf 2445) (.x (run .x 60087 15) (run .x 60104 7))))) (.x (.y (.leaf 2446) (run .x 59491 23)) (.x (.y (.leaf 2447) (run .x 58923 23)) (.y (.leaf 2448) (.x (run .x 58333 2) (run .x 58350 19))))))

private def block224 : Plan :=
  (.x (.x (.y (.leaf 2452) (.x (run .x 56154 9) (.x (run .x 56165 11) (.leaf 62623)))) (.y (.leaf 2453) (.x (.leaf 55635) (run .x 55637 20)))) (.x (.y (.leaf 2463) (run .x 50956 19)) (.y (.leaf 2464) (run .x 50528 19))))

private def block225 : Plan :=
  (.x (.x (.y (.leaf 2465) (run .x 50111 19)) (.x (.y (.leaf 2466) (run .x 49702 19)) (.y (.leaf 2467) (.x (run .x 49306 13) (.x (run .x 49324 4) (.leaf 50190)))))) (.x (.y (.leaf 2468) (.x (run .x 48905 8) (.x (run .x 48915 9) (.leaf 60249)))) (.x (.y (.leaf 2469) (run .x 48516 18)) (.y (.leaf 2470) (run .x 48133 18)))))

private def block226 : Plan :=
  (.x (.x (.y (.leaf 2474) (.x (run .x 46665 17) (.leaf 54374))) (.y (.leaf 2475) (.x (run .x 46313 17) (.leaf 65371)))) (.x (.y (.leaf 2476) (.x (run .x 45966 4) (run .x 45979 12))) (.y (run .y 21948 8) (.x (.leaf 65113) (.leaf 65114)))))

private def block227 : Plan :=
  (.x block225 (.x (.x (.y (.leaf 2471) (run .x 47757 18)) (.x (.y (.leaf 2472) (run .x 47405 18)) (.y (.leaf 2473) (.x (run .x 47023 6) (.x (run .x 47031 6) (run .x 47040 4)))))) block226))

private def block228 : Plan :=
  (.y (.leaf 97) (.x (.x block223 (.x (.x (.y (.leaf 2449) (run .x 57799 22)) (.x (.y (.leaf 2450) (run .x 57228 22)) (.y (.leaf 2451) (run .x 56683 22)))) block224)) block227))

private def block229 : Plan :=
  (.y (.x (.leaf 557) (.y (.y (.leaf 53397) (run .y 53429 10)) (.y (run .y 53511 10) (run .y 53544 71)))) (.x (.leaf 558) (.y (.y (run .y 45764 27) (.leaf 45793)) (.y (run .y 45847 35) (.y (run .y 45884 15) (.leaf 53388))))))

private def block230 : Plan :=
  (.y (.x (.leaf 560) (.y (run .y 35281 32) (.y (run .y 35317 28) (.leaf 42146)))) (.x (.leaf 624) (.y (run .y 4742 6) (.x (.leaf 8124) (.y (.leaf 11389) (.x (.leaf 28341) (.x (.leaf 28342) (.y (.leaf 58031) (.leaf 58032)))))))))

private def block231 : Plan :=
  (.y (.y (.x (.leaf 556) (.y (run .y 64471 32) (.y (run .y 64613 62) (run .y 64677 18)))) block229) (.y (.x (.leaf 559) (.y (.y (.leaf 39761) (.y (.leaf 39764) (run .y 39774 50))) (.y (run .y 39826 2) (.y (run .y 39832 13) (.leaf 41429))))) block230))

private def block232 : Plan :=
  (.x (.y (.leaf 94) (.x (run .x 9137 95) (.y (.leaf 13339) (.x (.leaf 28823) (.leaf 28824))))) (.y (.leaf 95) (.x (run .x 4646 47) (.y (.leaf 7178) (.x (.leaf 12858) (.y (.leaf 16250) (run .x 61610 2)))))))

private def block233 : Plan :=
  (.x (.x (.leaf 93) block232) (.x (.y (.leaf 96) (.x (.x (run .x 3103 10) (run .x 3115 12)) (.x (run .x 3129 7) (.y (run .y 18484 4) (.leaf 19308))))) (.x block228 block231)))

private def block234 : Plan :=
  (.y (.y (.leaf 2713) (.y (.leaf 2714) (.leaf 2716))) (.y (run .y 2719 4) (.y (run .y 2725 13) (.x (.leaf 3688) (.y (.leaf 10257) (.y (.leaf 10258) (.x (.leaf 13139) (run .y 46753 2))))))))

private def block235 : Plan :=
  (.y (.x (.leaf 114) (.y (.y (run .y 13109 8) (.y (run .y 13145 24) (.leaf 13196))) (.y (run .y 13201 41) (.y (run .y 13254 35) (.leaf 14182))))) (.x (.leaf 116) (.y (.y (run .y 4445 14) (.leaf 4461)) (.y (.leaf 4462) (.y (run .y 4464 19) (.x (.leaf 5263) (run .y 28610 4)))))))

private def block236 : Plan :=
  (.y (.x (.leaf 117) (.y (run .y 3383 3) (.y (run .y 3397 23) (.x (.leaf 5403) (.y (.leaf 8904) (.x (.leaf 13735) (.y (.leaf 25313) (.leaf 30034)))))))) (.y (.x (.leaf 118) block234) (.x (run .x 1730 5) (.x (run .x 1737 8) (run .y 6933 3)))))

private def block237 : Plan :=
  (.y (.x (.leaf 120) (.y (.y (run .y 14552 65) (run .y 14619 23)) (.y (.leaf 14646) (.y (run .y 14651 27) (.leaf 18376))))) (.x (.leaf 121) (.y (.y (.leaf 7387) (.y (.leaf 7389) (.leaf 7390))) (.y (run .y 7392 16) (.y (run .y 7410 39) (run .x 22231 2))))))

private def block238 : Plan :=
  (.y (.x (.leaf 122) (.y (.leaf 4924) (.y (run .y 4926 37) (.x (.leaf 5577) (run .y 41707 6))))) (.y (.x (.leaf 123) (.y (run .y 3727 28) (.x (.leaf 3964) (run .y 60203 14)))) (.x (run .x 406 2) (.y (.leaf 1020) (.y (.leaf 1021) (.x (.leaf 2016) (.leaf 2063)))))))

private def block239 : Plan :=
  (.y (.x (.leaf 193) (.y (.y (run .y 44278 44) (.y (run .y 44345 74) (run .y 44422 14))) (.y (.y (run .y 44438 7) (run .y 44520 11)) (.y (run .y 44533 71) (.leaf 49676))))) (.x (.leaf 355) (.y (.leaf 422) (.x (run .x 2225 4) (.y (run .y 8059 2) (.x (.leaf 12869) (.y (.leaf 21564) (.leaf 31920))))))))

private def block240 : Plan :=
  (.x (.y (.leaf 126) (.x (.x (run .x 8184 19) (run .x 8205 26)) (.x (run .x 8233 16) (.y (.leaf 11672) (.x (.leaf 26076) (.leaf 26077)))))) (.x (.y (.leaf 127) (.x (run .x 5473 28) (.x (run .x 5503 12) (.y (.leaf 5921) (run .x 63545 9))))) block239))

private def block241 : Plan :=
  (.y (.y (.y (run .y 16883 8) (run .y 16896 6)) (.y (run .y 16906 21) (run .y 16930 15))) (.y (.y (run .y 17200 47) (.leaf 17249)) (.y (.leaf 17251) (.y (run .y 17259 25) (.x (.leaf 29465) (.leaf 38921))))))

private def block242 : Plan :=
  (.y (.y (.leaf 8462) (.y (.leaf 8463) (.leaf 8467))) (.y (.y (run .y 8470 29) (run .y 8501 19)) (.y (run .y 8527 10) (.x (.leaf 20867) (.x (.leaf 20868) (.y (.leaf 44420) (.leaf 44421)))))))

private def block243 : Plan :=
  (.y (.leaf 331) (.x (.leaf 571) (.y (.leaf 790) (.x (.leaf 2061) (.x (.leaf 2062) (.y (.leaf 3393) (.x (.leaf 5251) (.y (.leaf 9592) (.x (.leaf 11602) (run .y 55357 3))))))))))

private def block244 : Plan :=
  (.y (.x (.leaf 131) (.y (run .y 5675 41) (.x (.leaf 6796) (run .y 34415 4)))) (.x (.y (.leaf 210) (.x (.x (run .x 30017 16) (run .x 30035 36)) (.x (run .x 30073 36) (.x (run .x 30111 50) (.leaf 49486))))) block243))

private def block245 : Plan :=
  (.y (.leaf 314) (.x (.x (.x (run .x 19654 5) (run .x 19672 33)) (.x (run .x 19716 2) (.leaf 19721))) (.x (.x (.leaf 19722) (run .x 19724 6)) (.x (run .x 19732 9) (.y (.leaf 36311) (.leaf 42846))))))

private def block246 : Plan :=
  (.x (.y (.leaf 311) (.x (.x (.x (run .x 48858 13) (run .x 48888 16)) (.x (run .x 48925 21) (run .x 49004 38))) (.x (.x (run .x 49105 20) (run .x 49127 9)) (.x (run .x 49155 17) (run .x 49174 15))))) (.x (.y (.leaf 312) (.x (.x (run .x 32666 18) (run .x 32686 21)) (.x (run .x 32709 43) (.x (run .x 32754 18) (.leaf 60934))))) (.y (.leaf 313) (run .x 24545 77))))

private def block247 : Plan :=
  (.x (.y (.leaf 317) (.x (.x (.leaf 12415) (.leaf 12416)) (.x (run .x 12418 2) (.x (run .x 12422 6) (run .x 12430 26))))) (.y (run .y 2610 6) (.y (.leaf 2618) (.x (.leaf 6372) (.x (.leaf 6373) (.y (.leaf 14254) (.y (.leaf 14255) (.x (.leaf 60232) (run .x 60234 2)))))))))

private def block248 : Plan :=
  (.x (.x block245 (.y (.leaf 315) (.x (run .x 16430 29) (.x (run .x 16462 5) (run .x 16470 15))))) (.x (.y (.leaf 316) (.x (run .x 14151 30) (.x (run .x 14183 12) (.y (.leaf 19900) (.x (.leaf 48699) (.leaf 48700)))))) block247))

private def block249 : Plan :=
  (.x (.y (.leaf 449) (.x (.x (run .x 33475 2) (run .x 33619 39)) (.x (run .x 33695 6) (.x (run .x 33703 23) (.leaf 41719))))) (.y (.leaf 450) (.x (.x (.x (.leaf 28770) (.leaf 28771)) (.x (run .x 28774 10) (run .x 28786 4))) (.x (.x (run .x 28850 9) (run .x 28861 24)) (.x (run .x 28892 9) (.leaf 29887))))))

private def block250 : Plan :=
  (.x (.x (run .x 443 3) (.y (.leaf 447) (.x (run .x 50342 37) (.x (run .x 50381 40) (run .x 50423 32))))) (.x (.y (.leaf 448) (.x (run .x 40234 27) (.x (run .x 40263 60) (.leaf 56753)))) block249))

private def block251 : Plan :=
  (.x (.y (.leaf 451) (.x (run .x 25197 54) (.leaf 31238))) (.x (.y (.leaf 452) (.x (run .x 22517 48) (.leaf 29599))) (.y (.leaf 453) (.x (run .x 20246 43) (.y (.leaf 31460) (.leaf 56802))))))

private def block252 : Plan :=
  (.x (.y (.leaf 454) (.x (.x (run .x 18459 6) (run .x 18469 14)) (.x (run .x 18493 17) (.y (.leaf 29408) (.leaf 49487))))) (.x (.y (.leaf 455) (run .x 16946 36)) (.y (run .y 6354 13) (.x (run .x 21367 2) (.y (.leaf 58695) (.leaf 58696))))))

private def block253 : Plan :=
  (.x (.y (.leaf 488) (.x (run .x 19517 38) (.leaf 20501))) (.x (.y (.leaf 489) (.x (.x (run .x 18052 5) (run .x 18060 25)) (.x (run .x 18089 3) (.leaf 20475)))) (.y (.leaf 490) (.x (run .x 16797 30) (run .x 16829 2)))))

private def block254 : Plan :=
  (.x (.x (run .x 476 2) (.x (.y (.leaf 486) (.x (run .x 23383 23) (run .x 23419 23))) (.y (.leaf 487) (.x (run .x 21265 34) (.x (run .x 21301 7) (.y (.leaf 34264) (.leaf 55936))))))) block253)

private def block255 : Plan :=
  (.x (.x (.y (.leaf 494) (.x (run .x 13170 25) (.y (.leaf 20816) (.x (.leaf 35859) (.leaf 49620))))) (.y (.leaf 495) (.x (.leaf 12502) (.x (run .x 12504 23) (run .y 53536 3))))) (.x (.y (.leaf 496) (.x (run .x 11901 13) (.x (run .x 11923 8) (.leaf 12207)))) (.y (run .y 2418 4) (.x (run .x 36178 13) (.leaf 37591)))))

private def block256 : Plan :=
  (.x (.x (.y (.leaf 491) (run .x 15734 31)) (.x (.y (.leaf 492) (.x (run .x 14776 12) (.x (run .x 14791 5) (run .x 14798 10)))) (.y (.leaf 493) (.x (run .x 13918 23) (run .x 13943 3))))) block255)

private def block257 : Plan :=
  (.y (.x (.leaf 501) (.y (.y (run .y 62526 32) (run .y 62560 2)) (.y (run .y 62564 58) (.y (run .y 62624 15) (run .y 62641 12))))) (.x (.leaf 502) (.y (.y (.y (run .y 50162 23) (.leaf 50188)) (.y (.leaf 50189) (run .y 50191 7))) (.y (.y (run .y 50200 21) (run .y 50225 5)) (.y (run .y 50281 10) (run .y 50316 25))))))

private def block258 : Plan :=
  (.y (.x (.leaf 520) (.y (.y (run .y 11287 9) (run .y 11298 5)) (.y (run .y 11305 4) (.x (.leaf 17462) (.y (.leaf 31864) (.leaf 38638)))))) (.x (.leaf 521) (.y (run .y 10833 5) (.y (run .y 10840 13) (.x (.leaf 14724) (.y (.leaf 40964) (.y (.leaf 40965) (.leaf 52379))))))))

private def block259 : Plan :=
  (.y (.y (run .y 497 3) block257) (.y (.x (.leaf 519) (.y (.y (run .y 11770 2) (run .y 11782 10)) (.y (run .y 11797 7) (.x (.leaf 18631) (.y (.leaf 31965) (.leaf 44667)))))) block258))

private def block260 : Plan :=
  (.y (.x (.leaf 522) (.y (run .y 10421 18) (.leaf 11483))) (.y (.x (.leaf 523) (.y (run .y 10043 2) (run .y 10047 15))) (.x (.leaf 524) (.y (run .y 9683 11) (.y (run .y 9696 5) (.x (.leaf 22577) (.leaf 22578)))))))

private def block261 : Plan :=
  (.y block260 (.y (.x (.leaf 525) (.y (run .y 9371 3) (.y (run .y 9376 12) (.x (.leaf 11693) (run .y 46778 3))))) (.y (.x (.leaf 526) (.y (run .y 9085 16) (run .x 40354 3))) (run .x 2506 4))))

private def block262 : Plan :=
  (.x (.y (.leaf 547) (.x (.x (run .x 37155 10) (.x (run .x 37167 7) (run .x 37176 3))) (.x (run .x 37185 33) (.x (run .x 37224 9) (.leaf 42590))))) (.y (.leaf 548) (.x (run .x 33100 37) (run .x 33139 21))))

private def block263 : Plan :=
  (.x (.x (run .x 539 3) (.x (.y (.leaf 544) (.x (run .x 59243 88) (run .x 59348 18))) (.y (.leaf 545) (.x (.x (run .x 49893 36) (run .x 49932 19)) (.x (run .x 49968 28) (run .x 49998 4)))))) (.x (.y (.leaf 546) (.x (run .x 42359 51) (.x (run .x 42412 2) (run .x 42416 21)))) block262))

private def block264 : Plan :=
  (.x (.y (.leaf 549) (.x (.x (run .x 29868 9) (run .x 29882 4)) (.x (run .x 29888 11) (run .x 29901 26)))) (.x (.y (.leaf 550) (.x (run .x 27181 4) (run .x 27187 43))) (.y (.leaf 551) (.x (run .x 25029 44) (.y (.leaf 65231) (.leaf 65232))))))

private def block265 : Plan :=
  (.x (.y (.leaf 555) (.x (run .x 18832 19) (.x (run .x 18853 12) (.leaf 20902)))) (.y (.leaf 681) (.x (run .x 2601 2) (.y (.leaf 3174) (.x (.x (.leaf 14400) (.leaf 14401)) (.x (.leaf 14403) (.x (.leaf 14404) (.y (.leaf 26827) (.leaf 31088)))))))))

private def block266 : Plan :=
  (.y (.x (.leaf 589) (.y (.y (run .y 57476 8) (run .y 57568 2)) (.y (.leaf 57572) (.y (run .y 57597 42) (run .y 57642 40))))) (.x (.leaf 590) (.y (.y (run .y 49638 37) (run .y 49693 8)) (.y (run .y 49722 35) (.leaf 52271)))))

private def block267 : Plan :=
  (.y (.x (.leaf 591) (.y (run .y 43263 63) (run .y 43329 8))) (.y (.x (.leaf 592) (.y (.y (run .y 38479 3) (run .y 38484 32)) (.y (.leaf 38518) (.y (run .y 38525 25) (.leaf 45730))))) (.x (.leaf 593) (.y (run .y 34727 42) (run .y 34781 14)))))

private def block268 : Plan :=
  (.y (.x (.leaf 595) (.y (run .y 29011 17) (.y (run .y 29035 29) (.leaf 45119)))) (.y (.x (.leaf 596) (.y (.y (run .y 26838 29) (run .y 26870 11)) (.y (.leaf 26884) (.y (.leaf 26885) (.leaf 29193))))) (.x (.leaf 597) (.y (run .y 24988 40) (.leaf 33216)))))

private def block269 : Plan :=
  (.y (.x (.leaf 599) (.y (run .y 21899 11) (.y (run .y 21913 23) (.x (.leaf 46413) (.leaf 46414))))) (.x (run .x 2123 2) (.y (.leaf 3327) (.x (.leaf 5861) (.y (.leaf 7693) (run .x 24623 2))))))

private def block270 : Plan :=
  (.x (.y (.leaf 634) (.x (.x (run .x 50061 12) (.x (run .x 50075 10) (run .x 50087 23))) (.x (run .x 50131 20) (.x (run .x 50153 8) (.leaf 54879))))) (.x (.y (.leaf 635) (.x (.x (run .x 44449 33) (run .x 44484 10)) (.x (run .x 44496 23) (.leaf 47087)))) (.y (.leaf 636) (run .x 40116 62))))

private def block271 : Plan :=
  (.x (.y (.leaf 637) (.x (run .x 36587 13) (.x (run .x 36602 32) (run .x 36636 9)))) (.x (.y (.leaf 638) (.x (.x (run .x 33514 3) (run .x 33519 20)) (.x (run .x 33541 7) (run .x 33559 18)))) (.y (.leaf 639) (.x (run .x 30972 23) (run .x 31003 23)))))

private def block272 : Plan :=
  (.x (.y (.leaf 640) (.x (.x (run .x 28797 12) (run .x 28811 11)) (.x (run .x 28825 12) (.x (run .x 28844 5) (.leaf 29900))))) (.x (.y (.leaf 641) (.x (run .x 26920 33) (.x (run .x 26957 6) (.leaf 27919)))) (.y (run .y 9102 10) (.y (run .y 9114 2) (.x (.leaf 17951) (.leaf 18446))))))

private def block273 : Plan :=
  (.y (.x (.leaf 651) (.y (run .y 52559 20) (run .y 52599 58))) (.y (.x (.leaf 652) (.y (.y (run .y 46725 14) (run .y 46741 9)) (.y (run .y 46827 24) (run .y 46870 20)))) (.x (.leaf 653) (run .y 42254 63))))

private def block274 : Plan :=
  (.y (.x (.leaf 654) (.y (run .y 38402 8) (.y (run .y 38413 48) (.leaf 65287)))) (.y (.x (.leaf 655) (.y (run .y 35205 52) (.leaf 56184))) (.x (.leaf 656) (.y (.y (run .y 32563 25) (run .y 32590 13)) (.y (run .y 32605 3) (.y (run .y 32610 4) (.leaf 61664)))))))

private def block275 : Plan :=
  (.y (.x (.leaf 658) (.y (run .y 28294 26) (.y (run .y 28325 14) (.leaf 31257)))) (.x (.leaf 831) (.y (.y (.leaf 2850) (.leaf 2852)) (.y (.leaf 2853) (.x (.leaf 6665) (.x (.leaf 6666) (.y (.leaf 19660) (.y (.leaf 19661) (.leaf 20712)))))))))

private def block276 : Plan :=
  (.y (.y (.y (.leaf 643) (.y (run .y 645 4) (.x (.leaf 650) (.y (.y (run .y 59987 33) (run .y 60057 21)) (.y (run .y 60081 5) (run .y 60112 29)))))) block273) (.y block274 (.y (.x (.leaf 657) (.y (run .y 30267 22) (.y (run .y 30297 21) (.leaf 31221)))) block275)))

private def block277 : Plan :=
  (.x (.y (.leaf 690) (.x (.x (run .x 47236 9) (run .x 47250 34)) (.x (run .x 47289 11) (run .x 47302 10)))) (.y (.leaf 691) (.x (.x (run .x 42997 8) (.leaf 43040)) (.x (.leaf 43041) (.x (run .x 43059 23) (run .x 43084 26))))))

private def block278 : Plan :=
  (.x (.x (.leaf 680) (.x (run .x 682 5) (.y (.leaf 688) (.x (.x (run .x 58821 2) (run .x 58843 2)) (.x (run .x 58947 11) (.x (run .x 58980 6) (run .x 58990 59))))))) (.x (.y (.leaf 689) (run .x 52483 75)) block277))

private def block279 : Plan :=
  (.x (.y (.leaf 692) (.x (.x (run .x 39441 28) (run .x 39472 3)) (.x (run .x 39486 10) (.x (run .x 39500 11) (.leaf 41001))))) (.x (.y (.leaf 693) (.x (run .x 36507 51) (.leaf 56912))) (.y (.leaf 694) (.x (.x (run .x 33923 12) (run .x 33939 6)) (.x (run .x 33948 27) (.leaf 39935))))))

private def block280 : Plan :=
  (.x (.y (.leaf 696) (.x (.x (.leaf 29751) (run .x 29763 11)) (.x (run .x 29777 28) (.leaf 40656)))) (.y (.leaf 1764) (.y (.leaf 1765) (.x (.leaf 2992) (.y (.leaf 4298) (.x (.leaf 9848) (.x (.leaf 9849) (run .y 33809 2))))))))

private def block281 : Plan :=
  (.y (.x (.leaf 706) (.y (run .y 54939 16) (.y (run .y 54957 26) (run .y 54986 32)))) (.y (.x (.leaf 707) (.y (run .y 49430 55) (.y (run .y 49488 12) (.leaf 64307)))) (.x (.leaf 708) (.y (run .y 44989 13) (run .y 45019 48)))))

private def block282 : Plan :=
  (.y (.x (.leaf 712) (.y (run .y 33178 37) (run .y 33217 7))) (.y (.x (.leaf 713) (.y (run .y 31161 42) (.leaf 50789))) (.x (run .x 11442 15) (.y (.leaf 28292) (.y (.leaf 28293) (.x (.leaf 59858) (.leaf 59859)))))))

private def block283 : Plan :=
  (.y (.y (.x (.leaf 709) (run .y 41338 57)) (.y (.x (.leaf 710) (.y (run .y 38175 52) (.leaf 58245))) (.x (.leaf 711) (.y (run .y 35498 4) (.y (run .y 35504 43) (.leaf 43083)))))) block282)

private def block284 : Plan :=
  (.x (.y (.leaf 724) (.x (.x (run .x 52121 7) (run .x 52130 12)) (.x (run .x 52144 49) (.leaf 55318)))) (.y (.leaf 725) (.x (.x (run .x 47320 19) (.leaf 47355)) (.x (run .x 47358 16) (.x (run .x 47376 6) (run .x 47385 19))))))

private def block285 : Plan :=
  (.x (.x (.y (.leaf 726) (.x (run .x 43436 58) (.leaf 55148))) (.y (.leaf 727) (run .x 40179 54))) (.x (.y (.leaf 728) (.x (run .x 37446 17) (run .x 37468 32))) (.x (.y (.leaf 729) (.x (run .x 34892 2) (.x (run .x 34927 43) (.leaf 40114)))) (.y (run .y 5095 6) (run .x 41494 7)))))

private def block286 : Plan :=
  (.x (.x (.x (run .x 714 7) (.y (.leaf 722) (.x (run .x 65118 63) (run .x 65194 25)))) (.x (.y (.leaf 723) (.x (run .x 57703 24) (.x (run .x 57730 31) (run .x 57777 21)))) block284)) block285)

private def block287 : Plan :=
  (.y (.x (.leaf 744) (.y (.y (run .y 49758 27) (run .y 49787 3)) (.y (run .y 49792 2) (run .y 49797 30)))) (.y (.x (.leaf 745) (.y (run .y 45700 29) (.y (run .y 45731 8) (run .y 45742 21)))) (.x (.leaf 746) (.y (run .y 42196 15) (run .y 42214 39)))))

private def block288 : Plan :=
  (.y (.x (.leaf 748) (.y (run .y 36651 20) (.y (run .y 36674 26) (.leaf 40594)))) (.x (.leaf 891) (.y (run .y 4143 3) (.x (.leaf 6442) (.y (.leaf 11612) (.x (.leaf 14473) (run .y 58737 3)))))))

private def block289 : Plan :=
  (.y (.y (.y (.leaf 733) (.leaf 734)) (.y (run .y 736 5) (.y (.x (.leaf 742) (.y (run .y 60626 60) (run .y 60689 19))) (.x (.leaf 743) (run .y 54609 72))))) (.y block287 (.y (.x (.leaf 747) (run .y 39234 51)) block288)))

private def block290 : Plan :=
  (.x (.x (run .x 749 5) (.leaf 757)) (.x (.y (.leaf 758) (.x (run .x 63416 3) (run .x 63421 78))) (.x (.y (.leaf 759) (.x (run .x 57151 35) (.x (run .x 57188 35) (run .x 57225 2)))) (.y (.leaf 760) (run .x 52053 67)))))

private def block291 : Plan :=
  (.x (.y (.leaf 761) (.x (run .x 47875 13) (.x (run .x 47950 47) (.leaf 51488)))) (.x (.y (.leaf 762) (.x (run .x 44221 56) (.leaf 44483))) (.y (.leaf 763) (.x (run .x 41069 52) (.leaf 51982)))))

private def block292 : Plan :=
  (.x block291 (.x (.y (.leaf 764) (run .x 38352 49)) (.x (.y (.leaf 765) (run .x 36007 46)) (.y (.leaf 836) (.x (run .x 7233 7) (.y (.leaf 11096) (.x (.leaf 20774) (.leaf 23818))))))))

private def block293 : Plan :=
  (.y (.y (.x (.leaf 778) (.y (.y (.leaf 49828) (.leaf 49829)) (.y (run .y 49832 60) (.leaf 53798)))) (.x (.leaf 779) (run .y 46067 58))) (.y (.x (.leaf 780) (.y (run .y 42787 12) (.y (run .y 42801 40) (.leaf 56917)))) (.x (.leaf 1597) (.x (.leaf 1598) (.y (run .y 19013 10) (.leaf 21131))))))

private def block294 : Plan :=
  (.x (.x (run .x 781 8) (.y (.leaf 791) (.x (run .x 62295 29) (.x (run .x 62371 8) (run .x 62383 38))))) (.x (.y (.leaf 792) (run .x 56517 70)) (.y (.leaf 793) (.x (run .x 51872 20) (run .x 51894 43)))))

private def block295 : Plan :=
  (.x (.x (.y (.leaf 794) (.x (run .x 47998 54) (run .x 48054 4))) (.y (.leaf 795) (.x (.x (.leaf 44605) (.leaf 44606)) (.x (run .x 44610 34) (run .x 44646 18))))) (.x (.y (.leaf 796) (run .x 41654 51)) (.y (.leaf 1483) (.x (.leaf 1655) (.y (run .y 14287 7) (.x (.leaf 22724) (.y (.leaf 38483) (.leaf 55492))))))))

private def block296 : Plan :=
  (.y (.x (.leaf 850) (.y (.y (run .y 54871 2) (run .y 54875 3)) (.y (run .y 54881 34) (run .y 54917 21)))) (.y (.x (.leaf 851) (.y (run .y 50998 15) (.y (run .y 51018 42) (.leaf 61752)))) (.x (.leaf 1026) (.y (run .y 4553 3) (.x (.leaf 10510) (.x (.leaf 10511) (run .y 34083 2)))))))

private def block297 : Plan :=
  (.x (.y (.leaf 870) (.x (.x (.leaf 53440) (.leaf 53441)) (.x (run .x 53447 16) (.x (run .x 53466 4) (run .x 53474 36))))) (.x (.y (.leaf 871) (.x (run .x 50003 42) (run .x 50047 13))) (.y (.leaf 888) (.x (run .x 23862 25) (.leaf 27451)))))

private def block298 : Plan :=
  (.y (.x (.leaf 892) (.y (.y (run .y 48947 8) (run .y 48957 36)) (.y (run .y 48995 4) (.y (run .y 49001 2) (.leaf 62501))))) (.y (.x (.leaf 893) (.y (run .y 46126 13) (run .y 46155 36))) (.x (.leaf 1668) (.y (.leaf 1848) (.x (run .x 17120 8) (.y (.leaf 64340) (.y (.leaf 64341) (.leaf 64343))))))))

private def block299 : Plan :=
  (.x (.x (run .x 902 12) (.y (.leaf 915) (.x (run .x 63868 15) (.x (run .x 63885 13) (run .x 63900 38))))) (.x (.y (.leaf 917) (.x (run .x 55414 4) (run .x 55420 54))) (.y (.leaf 1162) (.x (run .x 4046 2) (.y (.leaf 8407) (.leaf 8408))))))

private def block300 : Plan :=
  (.y (.x (.leaf 951) (.y (.y (run .y 63799 27) (run .y 63829 24)) (.y (run .y 63855 12) (.leaf 64935)))) (.x (.leaf 1736) (.y (.leaf 2039) (.x (run .x 11661 4) (.y (.leaf 16201) (.x (.leaf 41623) (.leaf 41624)))))))

private def block301 : Plan :=
  (.x (.y (.leaf 1057) (.x (.x (.leaf 64957) (.leaf 64958)) (.x (run .x 64961 16) (run .x 64980 41)))) (.x (.y (.leaf 1058) (.x (run .x 61390 45) (.x (run .x 61438 10) (.leaf 61571)))) (.y (run .y 21390 11) (.y (run .y 21403 7) (.x (.leaf 39687) (.leaf 46396))))))

private def block302 : Plan :=
  (.y (.y (.y (run .y 5300 7) (.leaf 5312)) (.y (.leaf 5313) (run .y 5316 20))) (.y (.y (run .y 5339 6) (run .y 5347 4)) (.y (.leaf 5353) (.y (.leaf 5354) (.x (.leaf 14419) (.x (.leaf 14420) (.y (.leaf 20019) (.x (.leaf 51526) (.leaf 51527)))))))))

private def block303 : Plan :=
  (.x (.x (.x (run .x 6181 3) (run .x 6187 2)) (.x (run .x 6214 6) (run .x 6223 6))) (.x (.x (run .x 6232 5) (run .x 6241 15)) (.x (run .x 6258 4) (.x (.leaf 6264) (.y (.leaf 8500) (.x (.leaf 22667) (.x (.leaf 22668) (.leaf 33997))))))))

private def block304 : Plan :=
  (.x (.x (.x (.leaf 7001) (.x (.leaf 7002) (.leaf 7006))) (.x (.x (run .x 7008 6) (run .x 7018 8)) (.x (run .x 7030 9) (run .x 7044 7)))) (.x (.x (run .x 7055 3) (.x (.leaf 7062) (.leaf 7063))) (.x (.x (run .x 7067 5) (.leaf 7074)) (.x (.leaf 7075) (.leaf 7697)))))

private def block305 : Plan :=
  (.y (.y (.y (.leaf 8051) (run .y 8053 5)) (.y (run .y 8062 19) (.leaf 8083))) (.y (.y (run .y 8086 2) (run .y 8128 17)) (.y (run .y 8150 6) (.x (.leaf 13574) (.y (.leaf 19791) (.x (.leaf 43211) (.leaf 43212)))))))

private def block306 : Plan :=
  (.y (.y (run .y 8925 13) (.y (run .y 8940 5) (.leaf 8949))) (.y (.y (run .y 8951 6) (run .y 8959 25)) (.y (run .y 8986 3) (.x (.leaf 21911) (.x (.leaf 21912) (.y (.leaf 48169) (.leaf 48170)))))))

private def block307 : Plan :=
  (.x (.x (.x (.leaf 10602) (.leaf 10603)) (.x (run .x 10609 7) (.x (run .x 10620 3) (.leaf 10692)))) (.x (.x (.leaf 10693) (.x (run .x 10695 4) (run .x 10701 8))) (.x (run .x 10717 18) (.x (run .x 10744 13) (run .y 44323 3)))))

private def block308 : Plan :=
  (.x (.x (.x (.leaf 33288) (.leaf 33289)) (.x (run .x 33291 12) (.x (run .x 33309 16) (run .x 33380 7)))) (.x (.x (run .x 33389 13) (run .x 33407 24)) (.x (run .x 33443 8) (.x (run .x 33456 18) (.leaf 63700)))))

private def block309 : Plan :=
  (.x (.y (.y (run .y 63939 92) (run .y 64036 18)) (.y (run .y 64057 16) (.y (run .y 64075 15) (run .y 64092 4)))) (.y (.y (run .y 64097 15) (.y (run .y 64114 16) (run .y 64156 10))) (.y (run .y 64168 27) (.y (run .y 64208 38) (run .y 64252 38)))))

private def block310 : Plan :=
  (.x (.x block309 (.x (run .x 64291 15) (.x (run .x 64308 13) (run .x 64323 16)))) (.x (.x (run .x 64344 2) (.x (run .x 64349 2) (.leaf 64357))) (.x (run .x 64370 62) (.x (run .x 64436 21) (run .x 64461 9)))))

private def block311 : Plan :=
  (.y (.x (.x (run .x 63223 58) (.leaf 63284)) (.x (.leaf 63285) (.x (run .x 63302 52) (run .x 63356 34)))) (.y (.x (.x (run .x 63391 9) (.x (run .x 63402 13) (.leaf 63500))) (.x (.x (run .x 63502 15) (run .x 63633 14)) (.x (run .x 63703 68) (run .x 63774 24)))) block310))

private def block312 : Plan :=
  (.y (.x (.x (run .x 62654 26) (.x (run .x 62685 75) (.leaf 62777))) (.x (run .x 62779 4) (.x (run .x 62785 23) (run .x 62810 16)))) (.x (.y (.y (run .y 62827 12) (run .y 62888 18)) (.y (run .y 62911 110) (run .y 63023 5))) (.x (.y (.y (run .y 63068 61) (run .y 63134 32)) (.y (run .y 63169 53) (.leaf 64074))) block311)))

private def block313 : Plan :=
  (.y (.x (.x (run .x 61530 20) (.x (run .x 61553 17) (run .x 61572 37))) (.x (run .x 61613 26) (.x (run .x 61641 22) (run .x 61665 20)))) (.x (.y (run .y 61792 77) (run .y 61871 69)) (.y (.x (run .x 61941 49) (.x (run .x 62006 28) (run .x 62090 68))) block312)))

private def block314 : Plan :=
  (.x (.y (.y (.y (run .y 61204 26) (run .y 61233 7)) (.y (run .y 61256 17) (run .y 61275 3))) (.y (.y (run .y 61280 20) (run .y 61302 4)) (.y (run .y 61449 39) (.y (run .y 61504 16) (run .y 61522 7))))) block313)

private def block315 : Plan :=
  (.y (.x (.x (run .x 60369 47) (.x (run .x 60459 31) (run .x 60495 5))) (.x (run .x 60502 7) (.x (run .x 60525 9) (run .x 60536 42)))) (.x (.y (.y (run .y 60990 4) (run .y 61011 85)) (.y (run .y 61098 29) (run .y 61129 26))) block314))

private def block316 : Plan :=
  (.x (.y (.y (run .y 58257 11) (.y (run .y 58325 7) (run .y 58370 30))) (.y (run .y 58402 21) (.y (run .y 58464 24) (run .y 58510 44)))) (.y (.x (.x (run .x 60142 60) (.x (run .x 60218 13) (run .x 60237 11))) (.x (run .x 60250 20) (.x (run .x 60287 37) (.leaf 62166)))) block315))

private def block317 : Plan :=
  (.y (.x (.x (run .x 55736 79) (.x (run .x 55818 6) (run .x 55828 35))) (.x (run .x 55865 3) (.x (run .x 55870 6) (run .x 55880 3)))) (.x (.y (.y (run .y 58092 109) (run .y 58224 20)) (.y (run .y 58246 10) (.leaf 64167))) block316))

private def block318 : Plan :=
  (.y (.x (.x (run .x 55256 10) (.x (run .x 55282 35) (run .x 55319 37))) (.x (run .x 55361 34) (.x (run .x 55397 16) (.leaf 59096)))) (.x (.y (.y (run .y 55489 2) (.y (run .y 55493 24) (run .y 55588 4))) (.y (.y (run .y 55594 40) (run .y 55658 8)) (.y (run .y 55681 13) (run .y 55696 39)))) block317))

private def block319 : Plan :=
  (.y (.x (.x (run .x 54428 30) (run .x 54463 37)) (.x (run .x 54520 66) (.leaf 63899))) (.x (.y (.y (run .y 55019 50) (run .y 55084 32)) (.y (run .y 55118 19) (.y (run .y 55139 8) (run .y 55149 23)))) block318))

private def block320 : Plan :=
  (.y (.x (.x (run .x 53732 65) (run .x 53799 38)) (.x (run .x 53839 4) (run .x 53862 25))) (.y (run .x 53888 135) (.x (.y (.y (.leaf 54169) (.y (run .y 54188 58) (run .y 54317 42))) (.y (.y (run .y 54362 11) (run .y 54375 18)) (.y (.leaf 54395) (.leaf 54396)))) block319)))

private def block321 : Plan :=
  (.y (.x (.x (run .x 51611 18) (run .x 51631 36)) (.x (run .x 51669 2) (.x (run .x 51689 27) (run .x 51743 43)))) (.x (.y (.y (run .y 51834 37) (run .y 51938 18)) (.y (run .y 51959 11) (run .y 51990 62))) block320))

private def block322 : Plan :=
  (.y (.x (.x (run .x 50985 12) (run .x 51061 23)) (.x (run .x 51102 29) (.x (run .x 51133 34) (run .x 51169 28)))) (.x (.y (.y (run .y 51423 21) (.y (run .y 51446 11) (run .y 51459 28))) (.y (.y (run .y 51489 10) (run .y 51513 2)) (.y (run .y 51555 39) (run .y 51596 14)))) block321))

private def block323 : Plan :=
  (.y (.x (.x (run .x 48632 14) (.x (run .x 48648 14) (run .x 48665 2))) (.x (.x (.leaf 48714) (run .x 48716 5)) (.x (run .x 48770 62) (run .x 48834 23)))) (.x (.y (.y (run .y 49190 13) (run .y 49205 8)) (.y (run .y 49215 46) (.y (run .y 49265 10) (run .y 49368 45)))) (.x (.y (run .y 50714 38) (.y (run .y 50863 34) (run .y 50899 56))) block322)))

private def block324 : Plan :=
  (.y (.x (.x (run .x 48250 22) (run .x 48274 34)) (.x (run .x 48328 21) (.x (run .x 48366 26) (run .x 48394 19)))) (.x (.y (.y (run .y 48469 3) (run .y 48474 41)) (.y (.leaf 48535) (run .y 48537 78))) block323))

private def block325 : Plan :=
  (.x (.y (.y (run .y 45900 7) (run .y 45927 38)) (.y (run .y 45992 62) (.y (run .y 46056 10) (.leaf 51168)))) (.y (.x (.x (run .x 46192 23) (run .x 46220 9)) (.x (run .x 46269 43) (.x (run .x 46331 21) (run .x 46354 21)))) (.x (.y (run .y 47675 53) (.y (run .y 47730 26) (run .y 47776 43))) block324)))

private def block326 : Plan :=
  (.x (.y (.y (.leaf 42778) (.y (run .y 43111 19) (run .y 43135 6))) (.y (.y (run .y 43143 57) (run .y 43202 3)) (.y (run .y 43233 11) (run .y 43249 13)))) (.x (.y (run .y 43342 12) (.y (run .y 43408 27) (run .y 43541 75))) (.y (.x (run .x 45270 17) (.x (run .x 45363 86) (run .x 45465 15))) (.y (.x (run .x 45481 101) (run .x 45585 18)) block325))))

private def block327 : Plan :=
  (.y (.x (.x (.x (.leaf 42331) (.leaf 42332)) (.x (run .x 42337 6) (run .x 42345 5))) (.x (.x (run .x 42455 25) (run .x 42545 2)) (.x (run .x 42553 3) (.x (run .x 42559 30) (run .x 42591 35))))) (.y (.x (.x (run .x 42627 52) (run .x 42681 17)) (.x (run .x 42714 12) (.x (run .x 42729 4) (run .x 42751 26)))) block326))

private def block328 : Plan :=
  (.x (.y (.y (run .y 41847 75) (run .y 41937 4)) (.y (run .y 41975 32) (.leaf 45677))) (.x (.y (.y (run .y 42008 62) (run .y 42107 6)) (.y (run .y 42127 2) (.y (run .y 42153 14) (run .y 42169 26)))) block327))

private def block329 : Plan :=
  (.y (.x (.x (run .x 41528 29) (.x (run .x 41559 31) (run .x 41592 12))) (.x (run .x 41607 5) (.x (run .x 41614 8) (run .x 41625 24)))) (.y (.x (.x (run .x 41650 3) (.x (.leaf 41706) (run .x 41714 4))) (.x (.x (run .x 41724 9) (run .x 41747 75)) (.x (run .x 41824 14) (run .x 41843 3)))) block328))

private def block330 : Plan :=
  (.y (.x (.leaf 41210) (.x (.leaf 41211) (run .x 41213 112))) (.x (.y (.y (.y (run .y 41396 3) (run .y 41402 9)) (.y (run .y 41415 13) (run .y 41430 23))) (.y (.y (run .y 41456 37) (run .y 41502 20)) (.y (run .y 41524 3) (.leaf 62809)))) block329))

private def block331 : Plan :=
  (.y (.x (.x (run .x 40795 5) (run .x 40805 9)) (.x (run .x 40819 30) (.x (run .x 40889 55) (run .x 40947 11)))) (.x (.y (.y (.y (run .y 40993 5) (run .y 41002 25)) (.y (run .y 41122 3) (run .y 41129 43))) (.y (.y (run .y 41174 32) (.leaf 41208)) (.y (.leaf 41209) (.leaf 57551)))) block330))

private def block332 : Plan :=
  (.y (.x (.x (run .x 40448 2) (run .x 40454 107)) (.x (run .x 40564 2) (.leaf 40961))) (.x (.y (.y (run .y 40567 3) (.y (run .y 40572 15) (run .y 40590 3))) (.y (.y (run .y 40595 3) (run .y 40666 18)) (.y (run .y 40686 38) (run .y 40726 28)))) block331))

private def block333 : Plan :=
  (.x (.y (.y (run .y 39992 67) (run .y 40069 44)) (.y (.leaf 40115) (.leaf 59467))) (.x (.y (.y (run .y 40324 6) (.y (run .y 40333 20) (run .y 40358 30))) (.y (.y (run .y 40390 11) (run .y 40403 18)) (.y (run .y 40423 24) (.leaf 63884)))) block332))

private def block334 : Plan :=
  (.y (.x (.x (run .x 38932 2) (.x (.leaf 38947) (.leaf 38948))) (.x (.x (run .x 38951 51) (run .x 39012 17)) (.x (run .x 39031 37) (.leaf 58312)))) (.x (.y (run .y 39069 27) (.y (run .y 39106 23) (run .y 39131 60))) (.y (.x (.x (run .x 39295 84) (run .x 39390 12)) (.x (run .x 39405 14) (.leaf 58401))) block333)))

private def block335 : Plan :=
  (.x (.y (.y (run .y 38474 4) (run .y 38551 61)) (.y (run .y 38625 8) (.y (run .y 38651 27) (run .y 38680 8)))) (.y (.x (.x (run .x 38689 13) (.x (run .x 38706 8) (run .x 38831 78))) (.x (.x (.leaf 38919) (.leaf 38920)) (.x (run .x 38922 5) (run .x 38929 2)))) block334))

private def block336 : Plan :=
  (.x (.y (.y (run .y 37928 45) (run .y 37976 10)) (.y (run .y 37999 9) (.y (run .y 38010 44) (.leaf 54874)))) (.y (.x (.x (run .x 38171 3) (.x (run .x 38228 27) (run .x 38257 39))) (.x (.x (.leaf 38309) (.leaf 38310)) (.x (run .x 38312 16) (run .x 38331 20)))) block335))

private def block337 : Plan :=
  (.x (.y (.y (run .y 37256 66) (run .y 37332 7)) (.y (run .y 37410 35) (.leaf 50086))) (.x (.y (run .y 37501 29) (.y (run .y 37543 47) (run .y 37592 33))) (.y (.x (.x (run .x 37626 25) (run .x 37660 5)) (.x (run .x 37789 6) (.x (run .x 37797 21) (run .x 37877 50)))) block336)))

private def block338 : Plan :=
  (.y (.x (.x (run .x 36166 11) (.x (run .x 36192 6) (run .x 36200 8))) (.x (.x (run .x 36210 38) (run .x 36287 11)) (.x (run .x 36300 10) (run .x 36312 19)))) (.x (.y (.y (run .y 36391 21) (run .y 36414 29)) (.y (run .y 36448 2) (run .y 36452 54))) (.y (.x (.x (run .x 36786 39) (run .x 36831 42)) (.x (run .x 36875 12) (run .x 36896 14))) block337)))

private def block339 : Plan :=
  (.x (.y (.y (.leaf 35496) (.leaf 35497)) (.y (run .y 35548 43) (run .y 35597 62))) (.x (.y (run .y 35660 11) (.y (run .y 35674 96) (.leaf 42411))) (.y (.x (run .x 36054 31) (.x (run .x 36087 68) (run .x 36157 8))) block338)))

private def block340 : Plan :=
  (.y (.x (.x (.leaf 35026) (.leaf 35027)) (.x (run .x 35029 5) (.x (run .x 35097 77) (run .x 35177 22)))) (.y (.x (.x (run .x 35200 4) (run .x 35258 22)) (.x (run .x 35346 2) (.x (run .x 35418 77) (.leaf 40389)))) block339))

private def block341 : Plan :=
  (.x (.y (.y (.y (run .y 34796 10) (run .y 34844 3)) (.y (run .y 34849 6) (run .y 34857 30))) (.y (.y (run .y 34889 2) (.leaf 34971)) (.y (.leaf 34972) (.y (run .y 34974 5) (run .y 34981 44))))) block340)

private def block342 : Plan :=
  (.x (.y (.y (run .y 34480 14) (run .y 34496 8)) (.y (run .y 34506 11) (.y (run .y 34529 25) (run .y 34558 46)))) (.y (.x (.x (run .x 34605 38) (run .x 34655 18)) (.x (run .x 34677 49) (.leaf 58635))) block341))

private def block343 : Plan :=
  (.y (.x (run .x 34113 7) (.x (run .x 34122 25) (run .x 34159 74))) (.x (.y (.y (run .y 34301 32) (.y (run .y 34360 33) (run .y 34406 8))) (.y (run .y 34425 16) (.y (run .y 34444 14) (.leaf 50046)))) block342))

private def block344 : Plan :=
  (.x (.y (.y (run .y 33727 37) (run .y 33766 18)) (.y (run .y 33796 12) (.y (run .y 33812 37) (.leaf 42168)))) (.y (.x (.x (.x (run .x 33850 11) (run .x 33864 15)) (.x (run .x 33976 20) (run .x 33998 8))) (.x (.x (run .x 34039 23) (.leaf 34064)) (.x (.leaf 34065) (run .x 34089 23)))) block343))

private def block345 : Plan :=
  (.x (.y (.y (.y (run .y 32970 40) (run .y 33161 3)) (.y (run .y 33174 3) (.leaf 33225))) (.y (.y (run .y 33227 12) (run .y 33241 17)) (.y (run .y 33262 25) (.leaf 45014)))) (.y block308 block344))

private def block346 : Plan :=
  (.x (.y (.y (run .y 32334 8) (.y (run .y 32350 29) (run .y 32381 3))) (.y (.y (.leaf 32386) (.leaf 32387)) (.y (run .y 32423 42) (run .y 32473 17)))) (.y (.x (run .x 32491 54) (.x (run .x 32615 50) (.leaf 36874))) (.x (.y (run .y 32864 105) (.leaf 33388)) block345)))

private def block347 : Plan :=
  (.y (.x (.x (run .x 32091 7) (.x (run .x 32106 31) (run .x 32139 20))) (.x (.x (run .x 32167 13) (run .x 32184 8)) (.x (run .x 32196 21) (.y (.leaf 64978) (.leaf 64979))))) (.y (.x (.x (run .x 32218 35) (run .x 32255 26)) (.x (run .x 32290 2) (.x (run .x 32294 39) (.leaf 36209)))) block346))

private def block348 : Plan :=
  (.x (.y (.y (run .y 31638 28) (.y (run .y 31669 4) (run .y 31677 5))) (.y (run .y 31840 19) (.y (run .y 31868 8) (run .y 31878 36)))) (.x (.y (.y (run .y 31915 3) (.y (.leaf 31927) (run .y 31929 35))) (.y (.y (run .y 31966 12) (run .y 32029 9)) (.y (.leaf 32046) (run .y 32049 41)))) block347))

private def block349 : Plan :=
  (.x (.y (.y (run .y 31368 24) (.y (run .y 31400 49) (run .y 31457 2))) (.y (.leaf 31461) (.y (.leaf 31462) (run .y 31482 25)))) (.y (.x (.x (run .x 31515 50) (run .x 31573 43)) (.x (run .x 31620 10) (.leaf 57491))) block348))

private def block350 : Plan :=
  (.x (.y (.y (.y (run .y 31027 22) (.leaf 31051)) (.y (run .y 31059 25) (.leaf 31086))) (.y (.y (.leaf 31087) (run .y 31089 35)) (.y (run .y 31126 9) (.y (run .y 31137 6) (.leaf 34121))))) (.y (.x (.x (run .x 31204 8) (run .x 31263 52)) (.x (run .x 31317 17) (.x (run .x 31342 25) (.leaf 48473)))) block349))

private def block351 : Plan :=
  (.x (.y (.y (run .y 29521 13) (run .y 29538 22)) (.y (run .y 29628 10) (.y (run .y 29655 52) (.leaf 33240)))) (.y (.x (.x (run .x 30819 9) (run .x 30853 31)) (.x (run .x 30892 48) (run .x 30957 14))) block350))

private def block352 : Plan :=
  (.x (.y (.y (.leaf 29065) (.y (run .y 29067 9) (run .y 29083 41))) (.y (.y (.leaf 29131) (.leaf 29132)) (.y (run .y 29134 38) (run .y 29182 6)))) (.y (.x (.x (run .x 29351 18) (run .x 29377 16)) (.x (run .x 29396 11) (.x (run .x 29409 45) (run .x 29456 7)))) block351))

private def block353 : Plan :=
  (.y (.x (.x (.x (run .x 28553 6) (run .x 28666 14)) (.x (run .x 28682 14) (run .x 28703 37))) (.x (.x (.leaf 28743) (.leaf 28744)) (.x (run .x 28746 4) (.x (run .x 28752 17) (.leaf 42147))))) block352)

private def block354 : Plan :=
  (.y (.x (.x (run .x 27746 26) (run .x 27805 8)) (.x (run .x 27815 61) (.y (.leaf 49329) (.leaf 63420)))) (.x (.y (.y (run .y 27877 41) (run .y 27920 4)) (.y (run .y 27927 49) (.leaf 28441))) block353))

private def block355 : Plan :=
  (.y (.x (.x (run .x 27231 11) (run .x 27248 36)) (.x (run .x 27300 47) (.leaf 39386))) (.x (.y (.y (run .y 27348 24) (run .y 27383 14)) (.y (run .y 27399 20) (.y (run .y 27421 29) (run .y 27452 5)))) block354))

private def block356 : Plan :=
  (.x (.y (.y (run .y 26738 51) (run .y 26792 28)) (.y (run .y 26822 4) (.y (run .y 26828 9) (.leaf 28860)))) (.y (.x (.x (.leaf 26886) (.leaf 26887)) (.x (run .x 26964 94) (.leaf 39733))) (.x (.y (.y (run .y 27074 6) (run .y 27082 42)) (.y (run .y 27127 24) (run .y 27159 21))) block355)))

private def block357 : Plan :=
  (.y (.x (.x (run .x 26480 3) (.x (run .x 26485 33) (run .x 26570 8))) (.x (run .x 26583 6) (.x (run .x 26591 37) (run .x 26631 4)))) (.y (.x (.x (.leaf 26636) (.x (.leaf 26637) (run .x 26639 13))) (.x (.x (run .x 26655 22) (run .x 26679 20)) (.x (run .x 26701 36) (.y (.leaf 51551) (.leaf 55117))))) block356))

private def block358 : Plan :=
  (.x (.y (.y (run .y 24766 7) (run .y 24775 14)) (.y (run .y 24791 57) (.y (run .y 24852 10) (.leaf 37859)))) (.y (.x (.x (run .x 24863 55) (run .x 24949 2)) (.x (run .x 24953 20) (.x (run .x 24975 7) (run .x 24984 3)))) (.x (.y (run .y 25074 38) (.y (run .y 25114 52) (.leaf 31810))) block357)))

private def block359 : Plan :=
  (.x (.y (run .y 24268 91) (.leaf 31136)) (.y (run .x 24360 91) (.y (.x (run .x 24452 22) (.x (run .x 24476 68) (.y (.leaf 51345) (.leaf 51346)))) (.x (.y (run .y 24671 4) (run .y 24679 86)) block358))))

private def block360 : Plan :=
  (.y (.x (.x (run .x 23838 23) (run .x 23888 30)) (.x (run .x 23920 3) (.x (run .x 23925 24) (run .x 23952 8)))) (.x (.y (run .y 23961 91) (.x (.leaf 39848) (.leaf 60103))) (.x (.y (run .y 24082 50) (run .y 24134 41)) (.y (.x (run .x 24176 91) (.y (.leaf 56255) (.leaf 56256))) block359))))

private def block361 : Plan :=
  (.x (.y (.y (run .y 23443 89) (.leaf 23534)) (.y (.leaf 23535) (.x (.leaf 39960) (.leaf 56720)))) (.y (.x (.x (run .x 23538 17) (.x (run .x 23557 16) (run .x 23586 5))) (.x (run .x 23594 5) (.x (run .x 23608 15) (run .x 23625 28)))) block360))

private def block362 : Plan :=
  (.x (.y (.y (run .y 22901 13) (run .y 22984 3)) (.y (run .y 22989 16) (.y (run .y 23023 55) (.leaf 31928)))) (.y (.x (run .x 23079 18) (.x (run .x 23140 58) (run .x 23200 13))) (.x (.y (run .y 23214 11) (.y (run .y 23266 78) (.leaf 28410))) block361)))

private def block363 : Plan :=
  (.y (.x (.x (run .x 22620 18) (.x (.leaf 22711) (.leaf 22712))) (.x (.x (run .x 22731 53) (run .x 22786 8)) (.x (run .x 22796 6) (.y (.leaf 38093) (.leaf 55695))))) (.y (.x (run .x 22803 34) (.x (run .x 22842 39) (run .x 22884 16))) block362))

private def block364 : Plan :=
  (.x (.y (run .y 22262 46) (.y (run .y 22321 42) (.leaf 25267))) (.x (.y (.y (run .y 22364 21) (.y (run .y 22387 39) (run .y 22443 14))) (.y (run .y 22471 2) (.y (run .y 22476 5) (run .y 22484 4)))) block363))

private def block365 : Plan :=
  (.x (.y (.y (run .y 21683 8) (.y (run .y 21693 32) (run .y 21727 2))) (.y (.y (run .y 21741 13) (run .y 21790 11)) (.y (run .y 21803 17) (.x (.leaf 38950) (.leaf 48914))))) (.y (.x (.x (run .x 22139 8) (run .x 22176 19)) (.x (run .x 22197 33) (.x (run .x 22234 27) (.y (.leaf 47038) (.leaf 47039))))) block364))

private def block366 : Plan :=
  (.y (.x (.x (run .x 21463 28) (.x (run .x 21494 2) (run .x 21501 2))) (.x (run .x 21506 47) (.x (run .x 21555 5) (.y (.leaf 36635) (.leaf 51833))))) (.y (.x (.x (run .x 21561 2) (.x (run .x 21565 24) (run .x 21601 10))) (.x (run .x 21630 15) (.x (.leaf 21647) (run .x 21649 33)))) block365))

private def block367 : Plan :=
  (.y (.x (.x (run .x 21072 14) (run .x 21173 2)) (.x (run .x 21177 4) (.x (run .x 21193 11) (run .x 21211 53)))) (.x (.y (.y (run .y 21309 6) (run .y 21327 27)) (.y (run .y 21373 16) (.y (run .y 21411 2) (run .y 21417 34)))) block366))

private def block368 : Plan :=
  (.x (.y (.y (run .y 20845 6) (.y (run .y 20853 5) (run .y 20879 15))) (.y (.y (.leaf 20900) (.leaf 20901)) (.y (run .y 20903 16) (run .y 20931 40)))) (.x (.y (run .y 20972 77) (.y (run .y 21061 10) (.x (.leaf 41212) (.leaf 42705)))) block367))

private def block369 : Plan :=
  (.y (.x (.x (run .x 20590 8) (.x (run .x 20634 9) (run .x 20645 14))) (.x (run .x 20661 2) (.x (run .x 20675 36) (run .x 20713 14)))) (.y (.x (.x (run .x 20728 32) (.x (run .x 20766 7) (run .x 20775 15))) (.x (run .x 20812 3) (.x (run .x 20817 27) (.y (.leaf 40262) (.leaf 42728))))) block368))

private def block370 : Plan :=
  (.x (.y (.y (run .y 20348 2) (run .y 20354 58)) (.y (run .y 20438 25) (.leaf 23624))) (.x (.y (.y (.leaf 20464) (.y (.leaf 20465) (run .y 20491 9))) (.y (run .y 20502 36) (.y (run .y 20550 39) (.x (.leaf 44846) (.leaf 44847))))) block369))

private def block371 : Plan :=
  (.y (.x (.x (run .x 20002 16) (run .x 20113 33)) (.x (run .x 20177 36) (.y (.leaf 29133) (.x (.leaf 63827) (.leaf 63828))))) (.y (.x (.x (run .x 20214 31) (run .x 20290 51)) (.x (run .x 20343 4) (.y (.leaf 55967) (.leaf 55968)))) block370))

private def block372 : Plan :=
  (.x (.y (.y (run .y 19651 2) (run .y 19742 48)) (.y (run .y 19792 26) (run .y 19820 8))) (.x (.y (.y (run .y 19901 34) (run .y 19946 19)) (.y (run .y 19968 12) (.y (run .y 19982 19) (.leaf 22493)))) block371))

private def block373 : Plan :=
  (.y (.x (.x (run .x 19388 68) (run .x 19458 4)) (.x (run .x 19464 12) (.y (.leaf 34555) (.leaf 44177)))) (.y (.x (.x (run .x 19477 5) (run .x 19487 29)) (.x (run .x 19588 4) (.x (run .x 19603 42) (run .x 19647 3)))) block372))

private def block374 : Plan :=
  (.y (.x (.x (run .x 19024 6) (run .x 19032 12)) (.x (run .x 19047 34) (.x (run .x 19084 30) (.leaf 20631)))) (.x (.y (.y (run .y 19228 33) (run .y 19272 8)) (.y (run .y 19311 14) (.y (run .y 19349 28) (.leaf 19888)))) block373))

private def block375 : Plan :=
  (.y (.x (run .x 18538 31) (.x (run .x 18571 52) (.y (.leaf 27186) (.x (.leaf 58285) (.leaf 58286))))) (.x (.y (.y (.leaf 18802) (.leaf 18803)) (.y (run .y 18866 6) (.y (run .y 18935 77) (.x (.leaf 44793) (.leaf 44794))))) block374))

private def block376 : Plan :=
  (.x (.y (.y (.y (run .y 18364 8) (.leaf 18374)) (.y (.leaf 18375) (run .y 18377 3))) (.y (.y (run .y 18386 8) (run .y 18396 10)) (.y (run .y 18408 37) (.y (run .y 18447 11) (.leaf 20660))))) block375)

private def block377 : Plan :=
  (.y (run .x 17551 82) (.x (.y (.y (run .y 18022 15) (.y (run .y 18040 11) (run .y 18170 25))) (.y (run .y 18200 15) (.y (run .y 18220 13) (.x (.leaf 28247) (.y (.leaf 49791) (.leaf 65286)))))) block376))

private def block378 : Plan :=
  (.y (.x (.x (.x (run .x 17285 5) (run .x 17293 2)) (.x (run .x 17300 6) (run .x 17308 3))) (.x (.x (.leaf 17317) (run .x 17319 8)) (.x (run .x 17329 41) (.x (run .x 17372 9) (.leaf 20342))))) (.x (.y (run .y 17382 73) (.y (run .y 17458 3) (run .y 17463 4))) (.y (.x (run .x 17468 67) (.x (run .x 17537 13) (.y (.leaf 26312) (.x (.leaf 51978) (.leaf 53288))))) block377)))

private def block379 : Plan :=
  (.y (.x (.x (run .x 16409 20) (run .x 16552 6)) (.x (run .x 16606 4) (.x (run .x 16615 21) (run .x 16638 24)))) (.x (.y (.y (run .y 16663 9) (.y (run .y 16685 20) (run .y 16714 7))) (.y (run .y 16724 25) (.y (run .y 16752 14) (.leaf 19284)))) block378))

private def block380 : Plan :=
  (.x (.y (.y (run .y 16219 11) (run .y 16232 17)) (.y (run .y 16277 31) (.y (run .y 16310 16) (.x (.leaf 22795) (.y (.leaf 56227) (.leaf 56228)))))) (.x (.y (run .y 16327 61) (run .y 16391 17)) block379))

private def block381 : Plan :=
  (.y (.x (.x (.x (run .x 15429 2) (run .x 15433 16)) (.x (run .x 15481 8) (run .x 15491 3))) (.x (.x (run .x 15496 24) (run .x 15524 10)) (.x (run .x 15537 6) (.leaf 17784)))) (.y (.x (.x (run .x 15544 43) (run .x 15595 2)) (.x (run .x 15623 7) (.x (run .x 15632 21) (.y (.leaf 40999) (.y (.leaf 41000) (.leaf 64322)))))) block380))

private def block382 : Plan :=
  (.x (.y (run .y 15242 21) (.y (run .y 15265 53) (.leaf 18818))) (.x (.y (.y (run .y 15323 14) (.y (run .y 15339 2) (run .y 15343 14))) (.y (run .y 15382 2) (.y (run .y 15388 40) (run .x 50799 2)))) block381))

private def block383 : Plan :=
  (.x (.y (.y (run .y 15041 27) (run .y 15070 12)) (.y (run .y 15090 33) (.y (.leaf 15125) (.leaf 18570)))) (.y (.x (run .x 15164 17) (.x (run .x 15183 58) (.y (.leaf 35856) (.leaf 35857)))) block382))

private def block384 : Plan :=
  (.x (.y (.y (run .y 14475 27) (run .y 14504 29)) (.y (run .y 14535 16) (.leaf 16583))) (.y (.x (run .x 14679 20) (.x (run .x 14809 54) (run .y 44607 2))) (.y (.x (run .x 14895 2) (.x (run .x 14899 15) (run .x 14916 57))) block383)))

private def block385 : Plan :=
  (.x (.y (run .y 14277 9) (.y (run .y 14298 64) (.leaf 16231))) (.y (.x (.x (run .x 14367 25) (.x (run .x 14421 16) (run .x 14441 24))) (.x (run .x 14467 5) (.x (.leaf 14474) (.y (.leaf 35035) (.leaf 35036))))) block384))

private def block386 : Plan :=
  (.y (.x (.x (run .x 14035 5) (run .x 14043 19)) (.x (run .x 14073 21) (.x (run .x 14124 26) (.y (.leaf 21648) (.x (.leaf 39917) (.leaf 47301)))))) (.x (.y (.y (run .y 14196 40) (.y (run .y 14239 14) (run .y 14256 4))) (.y (run .y 14262 5) (.y (run .y 14269 7) (.x (.leaf 34556) (.leaf 34557))))) block385))

private def block387 : Plan :=
  (.x (.y (run .y 13748 11) (.y (run .y 13769 29) (run .y 13800 32))) (.y (.x (.x (run .x 13833 16) (run .x 13851 7)) (.x (run .x 13868 45) (.x (run .x 13915 2) (.y (.leaf 27784) (.leaf 27785))))) block386))

private def block388 : Plan :=
  (.y (.x (.x (run .x 13404 14) (run .x 13421 15)) (.x (run .x 13438 29) (.x (run .x 13469 5) (run .x 13476 6)))) (.x (.y (.y (run .y 13671 52) (run .y 13726 8)) (.y (run .y 13736 11) (.x (.leaf 23199) (.leaf 33290)))) block387))

private def block389 : Plan :=
  (.x (.y (run .y 12934 21) (.y (run .y 12957 49) (.x (.leaf 24983) (.leaf 26821)))) (.x (.y (run .y 13007 12) (run .y 13049 59)) (.y (.x (.x (run .x 13290 10) (run .x 13302 36)) (.x (run .x 13340 24) (.y (.leaf 26868) (.leaf 26869)))) block388)))

private def block390 : Plan :=
  (.y (.x (.x (.x (run .x 12734 3) (run .x 12739 5)) (.x (.leaf 12775) (.leaf 12776))) (.x (.x (run .x 12779 3) (run .x 12788 21)) (.x (run .x 12818 33) (.y (.leaf 21554) (.leaf 31125))))) (.y (.x (.x (run .x 12852 5) (.x (run .x 12859 9) (run .x 12870 6))) (.x (run .x 12879 27) (.x (run .x 12910 6) (run .x 12918 14)))) block389))

private def block391 : Plan :=
  (.x (.y (.y (run .y 12475 2) (.y (run .y 12580 22) (run .y 12605 16))) (.y (run .y 12623 17) (.y (run .y 12642 10) (.x (.leaf 26431) (.leaf 26432))))) (.x (.y (.y (run .y 12654 49) (run .y 12706 6)) (.y (run .y 12719 14) (.leaf 13437))) block390))

private def block392 : Plan :=
  (.x (.y (.y (.y (.leaf 12161) (.leaf 12163)) (.y (run .y 12165 9) (run .y 12177 2))) (.y (.y (run .y 12208 12) (run .y 12222 34)) (.y (run .y 12258 8) (run .x 51014 3)))) (.y (.x (.x (run .x 12267 30) (run .x 12302 11)) (.x (run .x 12315 27) (.y (.leaf 17248) (.x (.leaf 42488) (.leaf 42489))))) (.y (run .x 12343 71) block391)))

private def block393 : Plan :=
  (.y (.x (.x (run .x 10448 9) (.x (run .x 10459 10) (run .x 10475 14))) (.x (.x (run .x 10497 7) (.leaf 10509)) (.x (run .x 10512 16) (.leaf 10694)))) (.x (.y (.y (run .y 10529 14) (run .y 10551 18)) (.y (run .y 10573 28) (.x (.leaf 23536) (.leaf 23537)))) (.y block307 block392)))

private def block394 : Plan :=
  (.x (.y (.y (run .y 10063 15) (run .y 10085 3)) (.y (run .y 10119 9) (.y (run .y 10136 30) (.x (.leaf 13636) (.y (.leaf 38411) (.y (.leaf 38412) (.leaf 47030))))))) (.x (.y (.y (run .y 10307 14) (.y (run .y 10323 8) (run .y 10373 10))) (.y (.y (run .y 10391 10) (run .y 10403 3)) (.y (run .y 10408 12) (run .x 42142 3)))) block393))

private def block395 : Plan :=
  (.y (.x (run .x 9746 44) (.x (run .x 9794 14) (.y (.leaf 15490) (.x (.leaf 26290) (.leaf 37710))))) (.y (.x (.x (.x (run .x 9809 18) (run .x 9831 3)) (.x (run .x 9837 3) (run .x 9850 10))) (.x (.x (run .x 9925 3) (run .x 9930 4)) (.x (run .x 9945 13) (run .y 41839 3)))) block394))

private def block396 : Plan :=
  (.y (.x (.x (run .x 9562 6) (run .x 9586 5)) (.x (run .x 9593 38) (.x (run .x 9633 7) (.y (.leaf 16545) (.x (.leaf 22661) (.y (.leaf 61307) (.leaf 61308))))))) (.x (.y (run .y 9641 41) (.y (run .y 9702 13) (run .y 9717 4))) block395))

private def block397 : Plan :=
  (.x (.y (.y (run .y 9233 5) (.y (.leaf 9259) (.leaf 9260))) (.y (run .y 9278 34) (.y (run .y 9329 15) (.x (.leaf 15432) (.y (.leaf 22988) (.x (.leaf 46954) (.leaf 46955))))))) (.x (.y (.y (run .y 9442 15) (run .y 9481 29)) (.y (run .y 9512 13) (.x (.leaf 11603) (run .y 50710 3)))) block396))

private def block398 : Plan :=
  (.x (.y (.y (run .y 8746 9) (.y (run .y 8761 10) (run .y 8773 15))) (.y (run .y 8790 11) (.y (run .y 8803 8) (run .x 36444 3)))) (.y (.x (run .x 8866 37) (.x (run .x 8905 19) (.leaf 8985))) (.x block306 (.y (.x (run .x 9006 57) (.leaf 9996)) block397))))

private def block399 : Plan :=
  (.y (.x (run .x 8538 29) (.x (run .x 8570 27) (.y (.leaf 10776) (.x (run .x 41126 2) (.leaf 50380))))) (.x (.y (run .y 8598 3) (.y (run .y 8616 53) (run .x 28124 2))) (.y (.x (run .x 8670 57) (.y (.leaf 12745) (.x (.leaf 27125) (.leaf 27126)))) block398)))

private def block400 : Plan :=
  (.x (.y (run .y 7994 12) (run .y 8008 42)) (.x block305 (.y (.x (run .x 8337 11) (.x (run .x 8351 44) (.y (.leaf 20083) (.y (.leaf 20084) (.x (.leaf 49153) (.leaf 49154)))))) block399)))

private def block401 : Plan :=
  (.x (.y (.y (run .y 7830 2) (.y (run .y 7876 32) (run .y 7913 6))) (.y (run .y 7921 3) (.y (run .y 7926 8) (run .x 42548 4)))) (.y (.x (.x (run .x 7935 17) (run .x 7954 18)) (.x (run .x 7974 12) (.x (run .x 7988 5) (.y (.leaf 12503) (.x (.leaf 21726) (.leaf 29455)))))) block400))

private def block402 : Plan :=
  (.y (.x (run .x 7522 53) (.y (.leaf 11631) (.x (.leaf 21300) (.leaf 25623)))) (.y (.x (.x (run .x 7769 19) (run .x 7792 25)) (.x (run .x 7820 9) (.y (.leaf 16928) (.leaf 16929)))) block401))

private def block403 : Plan :=
  (.x (.y (.y (run .y 6937 5) (.y (run .y 6945 14) (run .y 6962 12))) (.y (.y (run .y 6976 2) (run .y 6982 8)) (.y (run .y 6994 5) (.x (.leaf 18830) (.x (.leaf 18831) (.leaf 26365)))))) (.y block304 (.x (.y (.y (.leaf 7310) (run .y 7314 5)) (.y (run .y 7332 35) (.y (run .y 7369 10) (run .x 36953 4)))) block402)))

private def block404 : Plan :=
  (.x (.y (.y (run .y 6870 20) (.y (run .y 6892 6) (run .y 6904 6))) (.y (.y (run .y 6913 11) (.leaf 6926)) (.y (run .y 6930 2) (.x (.leaf 8052) (.y (run .y 46812 4) (.leaf 57571)))))) block403)

private def block405 : Plan :=
  (.x (.y (run .y 6452 48) (.x (.leaf 9716) (.y (.leaf 19210) (.leaf 19663)))) (.y (.x (run .x 6566 31) (.x (run .x 6616 17) (.y (.leaf 11482) (.x (.leaf 15342) (.y (.leaf 45640) (.y (.leaf 45641) (.leaf 46822))))))) block404))

private def block406 : Plan :=
  (.x (.y (.y (run .y 6265 18) (run .y 6285 11)) (.y (run .y 6298 13) (.y (run .y 6313 3) (run .x 26579 3)))) (.y (.x (.x (run .x 6317 21) (run .x 6344 7)) (.x (run .x 6369 2) (.x (run .x 6374 15) (.y (.leaf 9434) (.x (.leaf 19128) (.leaf 19129)))))) block405))

private def block407 : Plan :=
  (.y (.x (run .x 5931 31) (.x (run .x 5965 15) (.y (.leaf 11898) (.leaf 11899)))) (.x (.y (.y (run .y 6128 32) (run .y 6164 13)) (.y (.leaf 6179) (.y (.leaf 6180) (run .x 38519 5)))) (.y block303 block406)))

private def block408 : Plan :=
  (.y (.x (.x (run .x 5828 10) (.x (run .x 5840 10) (run .x 5852 8))) (.x (run .x 5862 12) (.x (run .x 5876 3) (.y (.leaf 8789) (.x (.leaf 17307) (.leaf 17856)))))) (.x (.y (.y (run .y 5880 7) (run .y 5890 30)) (.y (run .y 5922 8) (.x (run .x 33304 4) (.leaf 50199)))) block407))

private def block409 : Plan :=
  (.y (.x (.x (run .x 5384 15) (.x (run .x 5404 3) (.leaf 5410))) (.x (run .x 5413 2) (.x (run .x 5417 20) (.leaf 5565)))) (.x (.y (.y (run .y 5516 2) (run .y 5583 35)) (.y (run .y 5623 6) (.x (.leaf 8772) (.y (.leaf 14865) (.x (.leaf 21402) (.y (.leaf 48663) (.leaf 48664))))))) block408))

private def block410 : Plan :=
  (.y (.x (.x (run .x 5252 3) (.x (run .x 5257 2) (.leaf 5261))) (.x (.leaf 5262) (.x (run .x 5264 35) (.y (.leaf 6403) (.x (run .x 29236 3) (.leaf 51630)))))) (.x block302 block409))

private def block411 : Plan :=
  (.y (.x (run .x 4562 39) (.y (.leaf 5839) (.x (run .x 20876 2) (.y (.leaf 36299) (.leaf 49126))))) (.x (.y (.y (run .y 4602 7) (run .y 4612 23)) (.y (run .y 4638 7) (.x (run .x 18086 2) (.leaf 19457)))) block410))

private def block412 : Plan :=
  (.y (.x (run .x 4196 7) (.x (run .x 4216 29) (.y (.leaf 7073) (.x (.leaf 10322) (.y (.leaf 22474) (.leaf 22475)))))) (.x (.y (.y (run .y 4246 2) (.y (run .y 4250 2) (run .y 4271 12))) (.y (run .y 4292 5) (.y (run .y 4299 12) (run .x 17296 3)))) block411))

private def block413 : Plan :=
  (.y (.x (.x (.leaf 3444) (.x (.leaf 3445) (run .x 3460 11))) (.x (.x (run .x 3483 3) (run .x 3498 3)) (.x (run .x 3503 9) (.y (.leaf 4249) (.x (run .x 18196 3) (run .y 64433 2)))))) (.x (.y (run .y 3540 6) (.y (run .y 3587 24) (.x (.leaf 4110) (run .y 25538 5)))) block412))

private def block414 : Plan :=
  (.x (.y (.y (run .y 2538 2) (.y (.leaf 2548) (run .y 2567 7))) (.y (run .y 2576 2) (.y (run .y 2580 9) (.x (run .x 9791 2) (.leaf 11426))))) (.y (.x (run .x 2748 25) (.leaf 2779)) (.x (.y (run .y 2800 25) (.x (.leaf 4702) (.y (.leaf 6925) (.x (.leaf 14649) (.leaf 14650))))) block413)))

private def block415 : Plan :=
  (.x (.y (.y (run .y 2205 10) (.leaf 2235)) (.y (run .y 2242 9) (.x (.leaf 2559) (run .y 15952 5)))) (.y (.x (.x (run .x 2252 3) (run .x 2278 2)) (.x (run .x 2299 15) (run .y 6899 2))) block414))

private def block416 : Plan :=
  (.y (.x (.x (.leaf 2126) (.leaf 2127)) (.x (run .x 2129 5) (.x (run .x 2143 13) (.y (.leaf 2790) (.x (run .x 8946 2) (.y (run .y 43245 3) (.leaf 51893))))))) (.y (.x (.x (run .x 2157 10) (run .x 2173 3)) (.x (run .x 2178 2) (.x (run .x 2182 4) (.y (run .y 29826 12) (.leaf 36451))))) block415))

private def block417 : Plan :=
  (.y (.x (run .x 1519 10) (.x (run .x 1537 5) (.y (run .y 6340 3) (.x (run .x 37180 4) (.leaf 43022))))) (.x (.y (.y (run .y 1553 7) (.leaf 1563)) (.y (run .y 1569 7) (.x (.leaf 2959) (.y (.leaf 3271) (run .x 30948 8))))) block416))

private def block418 : Plan :=
  (.x (.y (run .y 1460 9) (.y (run .y 1475 6) (.x (.leaf 3335) (.x (.leaf 3336) (.y (run .y 11760 2) (.x (.leaf 22386) (.leaf 24774))))))) (.x (.y (run .y 1496 3) (.y (run .y 1506 12) (.x (.leaf 1681) (run .y 13610 7)))) block417))

private def block419 : Plan :=
  (.x (.y (run .y 1204 14) (.x (.leaf 3318) (.x (.leaf 3319) (.y (.leaf 4398) (run .x 13519 2))))) (.y (.x (run .x 1219 14) (.y (.leaf 2544) (.y (.leaf 2545) (.x (run .x 29752 10) (.leaf 42680))))) block418))

private def block420 : Plan :=
  (.y (.x (run .x 1089 14) (.y (.leaf 1500) (.x (.leaf 3986) (.x (.leaf 3987) (.y (.leaf 6072) (.x (.leaf 11604) (.leaf 12738))))))) (.x (.y (run .y 1120 14) (run .x 4514 3)) (.y (.x (run .x 1188 15) (run .y 13243 10)) block419)))

private def block421 : Plan :=
  (.y (.x (.x (run .x 1040 6) (run .x 1050 6)) block301) (.x (.y (run .y 1060 13) (.y (.leaf 1075) (.x (.leaf 2546) (.x (.leaf 2547) (.y (.leaf 6352) (.y (.leaf 6353) (.x (.leaf 12746) (.leaf 12747)))))))) block420))

private def block422 : Plan :=
  (.y (.x (run .x 952 14) (.y (.leaf 1535) (.x (.leaf 2514) (.y (.leaf 3941) (.x (.leaf 6944) (.y (.leaf 9113) (run .x 29173 2))))))) (.x (.y (run .y 1005 14) (.x (.leaf 1691) (.y (.leaf 2481) (.x (.leaf 5314) (.x (.leaf 5315) (run .y 37369 6)))))) block421))

private def block423 : Plan :=
  (.y (.x (.x (run .x 856 11) (.y (.leaf 869) (.x (.x (run .x 57485 5) (run .x 57492 27)) (.x (run .x 57521 29) (.x (.leaf 57552) (.leaf 57553)))))) block297) (.x (.y (.y (run .y 876 11) (.x (.leaf 890) (.y (run .y 55960 6) (run .y 55969 54)))) block298) (.y block299 (.x (.y (run .y 937 13) block300) block422))))

private def block424 : Plan :=
  (.x (.y (.y (run .y 837 10) (.y (.x (.leaf 848) (.y (.y (run .y 64870 17) (run .y 64897 10)) (.y (run .y 64909 25) (run .y 64936 20)))) (.x (.leaf 849) (run .y 59367 68)))) block296) block423)

private def block425 : Plan :=
  (.x (.y (.y (run .y 766 9) (.y (.x (.leaf 776) (.y (run .y 59648 5) (run .y 59655 69))) (.x (.leaf 777) (.y (run .y 54247 31) (run .y 54280 36))))) block293) (.y (.x block294 block295) block424))

private def block426 : Plan :=
  (.x (.y (.y (.y (run .y 697 2) (.y (run .y 701 3) (.x (.leaf 705) (.y (run .y 61686 10) (.y (run .y 61700 38) (run .y 61755 36)))))) block281) block283) (.y block286 (.x block289 (.y (.x block290 block292) block425))))

private def block427 : Plan :=
  (.y (.x (.x (.x (run .x 626 6) (.y (.leaf 633) (.x (run .x 56968 38) (.x (run .x 57008 49) (.leaf 61521))))) block270) (.x block271 block272)) (.x block276 (.y (.x block278 (.x block279 (.x (.y (.leaf 695) (.x (run .x 31690 44) (.leaf 56164))) block280))) block426)))

private def block428 : Plan :=
  (.y (.x block263 (.x block264 (.x (.y (.leaf 554) (.x (run .x 20070 12) (.x (run .x 20085 5) (run .x 20096 16)))) block265))) (.x (.y (.y (.y (run .y 583 4) block266) block267) (.y block268 (.y (.x (.leaf 598) (.y (run .y 23345 37) (.leaf 24790))) block269))) block427))

private def block429 : Plan :=
  (.y (.y (.x (.x (.x (.leaf 309) (.leaf 310)) block246) block248) (.x block250 (.x block251 block252))) (.y (.x block254 block256) (.x (.y block259 block261) block428)))

private def block430 : Plan :=
  (.y (.x (.x (.leaf 124) (.y (.leaf 125) (.x (run .x 16089 111) (.x (.leaf 16202) (run .x 16204 14))))) block240) (.x (.y (.y (.leaf 128) (.x (.leaf 129) block241)) (.y (.x (.leaf 130) block242) block244)) block429))

private def block431 : Plan :=
  (.x (.y block221 (.y (.x (.leaf 91) (.y (.y (run .y 2024 2) (.y (.leaf 2046) (.leaf 2047))) (.y (run .y 2050 10) (.y (run .y 2064 5) (run .x 20802 9))))) block222)) (.y block233 (.x (.y (.y (.leaf 113) block235) block236) (.x (.y (.y (.leaf 119) block237) block238) block430))))

private def block432 : Plan :=
  (.x (.y block197 (.y (.x (.leaf 72) (.y (.y (.y (.leaf 1259) (.leaf 1260)) (.y (run .y 1270 2) (run .y 1274 8))) block192)) block198)) (.y block211 (.y block216 block431)))

private def block433 : Plan :=
  (.y (.x (.leaf 14) (.y (.x (.leaf 15) block90) (.x block96 (.x block98 block101)))) (.x block126 (.y block168 (.x block184 block432))))

private def block434 : Plan :=
  (.x (.y (.leaf 9) (.x (.y (.leaf 12) (.x block59 (.x block61 block64))) (.y (.y (.x (.leaf 53) block66) block69) block78))) block433)

private def block435 : Plan :=
  (.x (.x (.y (.leaf 2697) (.x (run .x 64131 9) (run .x 64143 12))) (.y (.leaf 2698) (run .x 63571 22))) (.x (.y (.leaf 2699) (run .x 63045 22)) (.x (.y (.leaf 2700) (.x (run .x 62486 14) (run .x 62502 7))) (.y (.leaf 2703) (.x (run .x 60920 12) (run .x 60935 8))))))

private def block436 : Plan :=
  (.x (.x (.x (.leaf 2693) (.leaf 2694)) (.x (.y (.leaf 2695) (.x (run .x 65281 4) (run .x 65288 18))) (.y (.leaf 2696) (.x (run .x 64708 18) (.x (run .x 64728 3) (.leaf 64908)))))) block435)

private def block437 : Plan :=
  (.x (.x (.y (.leaf 2704) (run .x 60417 21)) (.y (.leaf 2705) (run .x 59923 21))) (.x (.y (.leaf 2706) (.x (run .x 59437 20) (.leaf 61870))) (.x (.y (.leaf 2707) (run .x 58959 20)) (.y (.leaf 2708) (run .x 58489 20)))))

private def block438 : Plan :=
  (.x (.y (.leaf 2711) (run .x 57130 20)) (.x (.y (.leaf 2712) (.x (run .x 56721 19) (.leaf 62275))) (.y (.leaf 6902) (.y (.leaf 6903) (.x (.leaf 10368) (.y (.leaf 20625) (.leaf 20852)))))))

private def block439 : Plan :=
  (.y (.leaf 146) (.x block436 (.x block437 (.x (.x (.y (.leaf 2709) (.x (run .x 58027 3) (run .x 58033 16))) (.y (.leaf 2710) (.x (run .x 57573 8) (run .x 57585 11)))) block438))))

private def block440 : Plan :=
  (.x (.x (.leaf 2316) (.x (.leaf 2318) (.leaf 2319))) (.x (.leaf 2321) (.x (run .x 2337 10) (.y (.leaf 2963) (.x (run .x 10617 2) (.y (.leaf 18219) (.x (.leaf 25445) (.y (.leaf 64141) (.leaf 64142)))))))))

private def block441 : Plan :=
  (.y (.x (.leaf 282) (.y (.y (run .y 50456 55) (.y (run .y 50548 51) (run .y 50601 24))) (.y (run .y 50655 28) (.y (run .y 50693 6) (run .y 50701 8))))) (.x (run .x 11375 13) (.x (run .x 11390 25) (.y (.leaf 22882) (.leaf 22883)))))

private def block442 : Plan :=
  (.x (.y (.leaf 140) (.x (.x (run .x 9959 11) (.x (run .x 9972 10) (run .x 9989 6))) (.x (run .x 9997 33) (.x (run .x 10037 5) (.leaf 10814))))) (.y (.leaf 141) (.x (.x (run .x 6675 13) (run .x 6691 26)) (.x (.leaf 6720) (.x (run .x 6722 4) (run .y 35592 4))))))

private def block443 : Plan :=
  (.x (.y (.leaf 142) (.x (.x (run .x 5047 32) (.leaf 5081)) (.x (.leaf 5082) (.y (.leaf 12064) (.y (.leaf 12065) (.x (.leaf 30613) (.x (.leaf 30614) (.leaf 56945)))))))) (.y (.leaf 143) (.x (.x (run .x 4073 12) (run .x 4088 4)) (.x (run .x 4094 9) (.y (.leaf 10346) (.y (.leaf 10347) (.x (.leaf 18852) (.leaf 22932))))))))

private def block444 : Plan :=
  (.x (.y (.leaf 144) (.x (run .x 3421 22) (.y (.leaf 5080) (.x (.leaf 10332) (.leaf 10333))))) (.y (.leaf 145) (.x (.x (run .x 2939 13) (run .x 2954 3)) (.x (.leaf 2960) (.x (.leaf 2961) (.y (run .y 14363 3) (.leaf 16203)))))))

private def block445 : Plan :=
  (.x (.y (.leaf 150) (.x (run .x 1772 10) (.y (.leaf 2294) (.x (run .x 7789 2) (.y (.leaf 19719) (.y (.leaf 19720) (.x (.leaf 37094) (.leaf 42100)))))))) (.y (.leaf 152) (.x (run .x 1543 9) (.y (run .y 12810 7) (run .x 39829 2)))))

private def block446 : Plan :=
  (.x (.x (.y (.leaf 148) (.x (run .x 2109 13) (.y (run .y 10342 3) (.leaf 11166)))) (.y (.leaf 149) (.x (run .x 1930 11) (.y (.leaf 2128) (.x (.leaf 19662) (run .x 19664 7)))))) block445)

private def block447 : Plan :=
  (.x (.y (.leaf 153) (.x (run .x 1450 8) (.y (.leaf 3247) (.y (.leaf 3248) (run .x 13197 3))))) (.y (.leaf 154) (.x (.x (.leaf 1363) (.leaf 1364)) (.x (run .x 1369 5) (.y (.leaf 1627) (.x (run .x 8421 4) (run .y 48215 4)))))))

private def block448 : Plan :=
  (.x (.y (.leaf 156) (.x (.leaf 1234) (.x (run .x 1240 5) (.y (.leaf 1361) (run .x 12488 8))))) (.x (.y (.leaf 157) (.x (.x (run .x 1170 4) (.leaf 1176)) (.x (.leaf 1177) (.y (.leaf 2717) (.y (.leaf 2718) (run .x 8464 2)))))) (.y (.leaf 281) block441)))

private def block449 : Plan :=
  (.y (.leaf 8) (.x (.x (.x block442 block443) (.x block444 (.x block439 (.y (.leaf 147) block440)))) (.x block446 (.x block447 block448))))

private def block450 : Plan :=
  (.y (.x (.leaf 344) (.y (.y (run .y 39420 10) (.y (run .y 39436 4) (run .y 39512 21))) (.y (.y (run .y 39640 27) (run .y 39677 9)) (.y (run .y 39688 19) (run .y 39709 17))))) (.x (.leaf 345) (.y (.y (.leaf 29708) (.y (.leaf 29709) (run .y 29711 34))) (.y (.y (run .y 29806 14) (run .y 29822 3)) (.y (run .y 29839 28) (.leaf 34856))))))

private def block451 : Plan :=
  (.y (.x (.leaf 346) (.y (.y (.leaf 23765) (.leaf 23766)) (.y (run .y 23769 48) (.y (run .y 23819 16) (.x (.leaf 59731) (.leaf 59732)))))) (.x (.leaf 347) (.y (.y (run .y 19839 5) (.y (run .y 19846 6) (run .y 19855 21))) (.y (run .y 19878 9) (.y (run .y 19889 10) (.leaf 21176))))))

private def block452 : Plan :=
  (.y (.x (.leaf 348) (.y (.y (.leaf 17071) (.y (.leaf 17072) (run .y 17075 12))) (.y (.leaf 17164) (.y (run .y 17166 3) (run .y 17171 28))))) (.y (.x (.leaf 349) (.y (run .y 14974 21) (.y (run .y 14997 19) (.x (.leaf 20644) (.y (.leaf 54360) (.leaf 54361)))))) (.x (.leaf 350) (.y (run .y 13365 14) (run .y 13381 22)))))

private def block453 : Plan :=
  (.y (.y (.y (.leaf 342) (.x (.leaf 343) (.y (.y (run .y 59725 5) (run .y 59733 51)) (.y (run .y 59787 9) (.y (run .y 59812 45) (run .y 59860 58)))))) block450) (.y block451 block452))

private def block454 : Plan :=
  (.y (.y (.x (.leaf 351) (.y (run .y 12038 3) (.y (run .y 12069 29) (run .x 54459 3)))) (.x (.leaf 352) (.y (run .y 10980 18) (run .y 11006 11)))) (.y (.x (.leaf 353) (.y (run .y 10090 16) (.y (run .y 10108 10) (.x (.leaf 21625) (.leaf 21626))))) (.x (.leaf 354) (.y (run .y 9345 25) (run .x 32193 2)))))

private def block455 : Plan :=
  (.y (.x (.leaf 361) (.y (run .y 6190 3) (.y (run .y 6196 5) (run .y 6205 6)))) (.x (.leaf 563) (.y (.leaf 868) (.x (.leaf 1604) (.y (.leaf 1894) (.x (run .x 10470 4) (.y (.leaf 19819) (.leaf 22196))))))))

private def block456 : Plan :=
  (.y (.y (.x (.leaf 357) (.y (run .y 7652 20) (.x (.leaf 22010) (.x (.leaf 22011) (.leaf 25113))))) (.x (.leaf 358) (.y (run .y 7222 9) (run .y 7241 9)))) (.y (.x (.leaf 360) (.y (run .y 6501 16) (.leaf 6601))) block455))

private def block457 : Plan :=
  (.y (.x (.leaf 196) (.y (run .y 2085 9) (.x (.leaf 3713) (.y (.leaf 4758) (.x (run .x 16903 2) (.y (.leaf 30581) (.leaf 37796))))))) (.x (.leaf 197) (.y (run .y 1979 8) (.leaf 2035))))

private def block458 : Plan :=
  (.y (.x (.leaf 199) (.y (run .y 1809 8) (.x (run .x 60838 8) (run .x 60867 23)))) (.x (.leaf 200) (.y (run .y 1722 7) (.x (.leaf 3128) (.y (.leaf 3833) (.x (run .x 17017 3) (.y (.leaf 38736) (.leaf 38737))))))))

private def block459 : Plan :=
  (.y block457 (.y (.x (.leaf 198) (.y (.y (run .y 1889 4) (.leaf 1896)) (.y (run .y 1898 2) (.x (.leaf 3942) (.x (.leaf 3943) (.y (run .y 42987 9) (.leaf 47375))))))) block458))

private def block460 : Plan :=
  (.y (.x (.leaf 201) (.y (run .y 1660 7) (.x (run .x 8146 3) (.leaf 8758)))) (.x (.leaf 212) (.y (.y (.leaf 1161) (run .y 1163 2)) (.y (.leaf 1167) (.x (.leaf 2598) (.x (.leaf 2599) (.y (run .y 10948 3) (run .x 51351 3))))))))

private def block461 : Plan :=
  (.y (.x (.leaf 214) (.y (run .y 1105 4) (.x (run .x 8259 3) (.x (run .x 8264 2) (.y (.leaf 17456) (.leaf 17457)))))) (.x (.leaf 266) (.y (.leaf 552) (.y (.leaf 553) (.x (run .x 7624 12) (.y (.leaf 9375) (run .x 40815 3)))))))

private def block462 : Plan :=
  (.x (.x (run .x 2860 5) (run .x 2883 17)) (.x (.leaf 2903) (.x (.leaf 2904) (.y (.leaf 3963) (.x (.leaf 10277) (.x (.leaf 10278) (.y (.leaf 17318) (.x (.leaf 25280) (.y (.leaf 54984) (.leaf 54985))))))))))

private def block463 : Plan :=
  (.x (.x (.y (.leaf 2414) (.x (run .x 52658 15) (.x (run .x 52675 4) (.leaf 65087)))) (.x (.y (.leaf 2415) (run .x 52194 20)) (.y (.leaf 2416) (.x (run .x 51717 12) (run .x 51735 7))))) (.x (.y (.leaf 2417) (run .x 51270 20)) (.x (.y (.leaf 2424) (.x (run .x 48309 18) (.leaf 52216))) (.y (.leaf 2425) (.x (run .x 47925 18) (.leaf 63167))))))

private def block464 : Plan :=
  (.x (.x (.y (.leaf 2426) (.x (run .x 47530 2) (run .x 47536 15))) (.x (.y (.leaf 2427) (run .x 47150 18)) (.y (.leaf 2428) (.x (.leaf 46776) (.x (.leaf 46777) (run .x 46782 16)))))) (.x (.y (.leaf 2435) (run .x 44327 17)) (.x (.y (.leaf 2436) (run .x 43997 17)) (.y (.leaf 2437) (.x (run .x 43674 12) (.x (run .x 43688 3) (.leaf 47603)))))))

private def block465 : Plan :=
  (.x (.x (.y (.leaf 2438) (.x (run .x 43355 16) (.leaf 55636))) (.x (.y (.leaf 2439) (run .x 43042 16)) (.y (.leaf 2440) (run .x 42734 16)))) (.x (.y (.leaf 2441) (run .x 42438 16)) (.x (.y (.leaf 2442) (.x (run .x 42130 11) (run .x 42148 4))) (.y (run .y 17252 6) (.x (.leaf 36672) (.leaf 36673))))))

private def block466 : Plan :=
  (.y (.leaf 108) (.x (.x (.x (.x (.leaf 2315) (.leaf 2348)) (.x (.leaf 2349) (.x (.leaf 2356) (.y (.leaf 2413) (run .x 53142 21))))) block463) (.x block464 block465)))

private def block467 : Plan :=
  (.x (.x (run .x 1348 7) (.y (.leaf 1356) (.x (run .x 64504 16) (run .x 64533 29)))) (.x (.y (.leaf 1357) (.x (run .x 62325 18) (run .x 62345 25))) (.x (.y (.leaf 1358) (run .x 60325 43)) (.y (.leaf 1378) (.x (run .x 36707 25) (.leaf 57520))))))

private def block468 : Plan :=
  (.y (.x (.leaf 813) (.y (.y (run .y 65034 3) (run .y 65039 12)) (.y (run .y 65053 33) (.y (run .y 65088 24) (run .y 65115 2))))) (.x (.leaf 1111) (.y (.leaf 2901) (.y (.leaf 2902) (.x (.leaf 4768) (.y (.leaf 7409) (.x (.leaf 13380) (.leaf 16601))))))))

private def block469 : Plan :=
  (.x (.y (.leaf 107) block462) (.x block466 (.y (.leaf 109) (.x (.x (.leaf 1942) (.leaf 1947)) (.x (run .x 1960 4) (.x (run .x 1969 9) (.y (.leaf 2217) (run .x 15588 6))))))))

private def block470 : Plan :=
  (.x (.y (.leaf 110) (.x (.x (run .x 1688 2) (.leaf 1692)) (.x (run .x 1696 10) (.y (run .y 5549 2) (.x (run .x 18216 2) (run .y 64458 2)))))) (.y (.leaf 111) (.x (.leaf 1482) (.x (run .x 1484 11) (.y (run .y 4921 2) (run .x 15385 2))))))

private def block471 : Plan :=
  (.y (.x (.leaf 19) (.y block459 (.y block460 (.y (.x (.leaf 213) (.y (run .y 1136 3) (.y (.leaf 1141) (.x (run .x 3759 2) (run .y 11764 2))))) block461)))) (.x block469 (.x block470 (.x (.y (.leaf 112) block467) (.y (.y (run .y 806 2) (run .y 810 2)) block468)))))

private def block472 : Plan :=
  (.x (.x (.x (run .x 7576 4) (run .x 7585 38)) (.x (run .x 7637 9) (.x (run .x 7649 2) (run .x 7703 32)))) (.x (.x (run .x 7737 7) (run .x 7746 7)) (.x (run .x 7755 11) (.x (.leaf 7768) (.leaf 8232)))))

private def block473 : Plan :=
  (.x (.y (.leaf 1771) (.x (run .x 35902 6) (run .x 35910 12))) (.x (.y (.leaf 1797) (.x (run .x 27773 10) (.x (run .x 27786 3) (.y (.leaf 61551) (.leaf 61552))))) (.y (.leaf 1798) (run .x 27542 14))))

private def block474 : Plan :=
  (.x (.x (.y (.leaf 1818) (.x (run .x 23574 11) (.leaf 24475))) (.y (.leaf 1819) (.x (run .x 23407 11) (.leaf 27081)))) (.x (.y (.leaf 1820) (.x (run .x 23254 11) (.leaf 30072))) (.y (.leaf 1825) (run .x 22459 11))))

private def block475 : Plan :=
  (.x (.x (.y (.leaf 1829) (.x (run .x 21871 10) (.leaf 22916))) (.y (.leaf 1830) (.x (run .x 21730 10) (.leaf 24952)))) (.x (.y (.leaf 1831) (.x (run .x 21590 10) (.leaf 27398))) (.y (.leaf 1832) (.x (run .x 21452 10) (.leaf 30372)))))

private def block476 : Plan :=
  (.x (.x block473 block474) (.x (.x (.y (.leaf 1826) (run .x 22309 11)) (.x (.y (.leaf 1827) (run .x 22164 11)) (.y (.leaf 1828) (.x (run .x 22015 3) (run .x 22021 7))))) block475))

private def block477 : Plan :=
  (.x (.y (.leaf 1833) (.x (run .x 21316 10) (.y (.leaf 34063) (.leaf 56967)))) (.x (.y (.leaf 1834) (.x (run .x 21182 10) (.y (.leaf 38763) (.leaf 46707)))) (.y (.leaf 1835) (.x (run .x 21050 10) (.y (.leaf 44952) (.leaf 44953))))))

private def block478 : Plan :=
  (.x (.x (.y (.leaf 1836) (.x (run .x 20920 10) (.y (.leaf 53464) (.leaf 53465)))) (.y (.leaf 1837) (run .x 20791 10))) (.x (.y (.leaf 1838) (run .x 20664 10)) (.y (.leaf 1839) (run .x 20539 10))))

private def block479 : Plan :=
  (.x (.y (.leaf 1844) (.x (run .x 19936 9) (.leaf 24667))) (.x (.y (.leaf 1845) (.x (run .x 19829 9) (.leaf 26638))) (.y (.leaf 1846) (.x (run .x 19706 9) (.y (.leaf 29325) (.x (.leaf 60079) (.leaf 60080)))))))

private def block480 : Plan :=
  (.x (.x (.y (.leaf 1847) (.x (run .x 19593 9) (.y (.leaf 32380) (.leaf 49616)))) (.y (.leaf 1849) (.x (run .x 19378 9) (.y (.leaf 40588) (.leaf 40589))))) (.x (.y (.leaf 1850) (.x (run .x 19262 9) (.y (.leaf 47081) (.leaf 47082)))) (.y (.leaf 2522) (.x (.leaf 5109) (.leaf 5110)))))

private def block481 : Plan :=
  (.y (.x (.leaf 204) (.y (run .y 16767 29) (.y (run .y 16832 50) (.x (.leaf 23919) (.y (.leaf 55816) (.leaf 55817)))))) (.x (run .x 1142 4) (.y (.leaf 1751) (.x (.leaf 3199) (.y (.leaf 3869) (.x (run .x 18489 3) (.leaf 23732)))))))

private def block482 : Plan :=
  (.x (.y (.leaf 65) (.x block476 (.x (.x block477 block478) (.x block479 block480)))) (.y (.y (.leaf 202) (.x (.leaf 203) (.y (.y (run .y 27977 20) (.y (run .y 28038 9) (run .y 28057 27))) (.y (run .y 28086 18) (.y (run .y 28106 17) (run .y 28127 40)))))) block481))

private def block483 : Plan :=
  (.x (.x (.y (.leaf 3938) (run .x 51500 12)) (.y (.leaf 3939) (.x (run .x 51342 2) (.x (run .x 51347 3) (run .x 51355 5))))) (.x (.y (.leaf 4026) (.x (run .x 40060 8) (.leaf 42213))) (.y (.leaf 4028) (.x (run .x 39863 8) (.leaf 44532)))))

private def block484 : Plan :=
  (.x (.x (.y (.leaf 4029) (.x (run .x 39765 8) (.leaf 45792))) (.y (.leaf 4030) (.x (run .x 39668 8) (.leaf 47119)))) (.x (.y (.leaf 4031) (.x (run .x 39578 8) (.leaf 48436))) (.y (.leaf 4032) (.x (.x (.leaf 39476) (.leaf 39477)) (.x (run .x 39479 6) (.leaf 49997))))))

private def block485 : Plan :=
  (.x (.x (.y (.leaf 4033) (.x (run .x 39380 5) (.x (run .x 39387 2) (.leaf 51595)))) (.y (.leaf 4034) (.x (run .x 39286 8) (.leaf 53272)))) (.x (.y (.leaf 4036) (.x (run .x 39097 8) (.leaf 57007))) (.y (.leaf 4037) (.x (run .x 39003 8) (.leaf 59082)))))

private def block486 : Plan :=
  (.x (.x (.y (.leaf 4038) (.x (run .x 38910 8) (.leaf 61301))) (.y (.leaf 4039) (.x (run .x 38821 8) (.leaf 63607)))) (.x (.y (.leaf 4040) (run .x 38726 8)) (.x (.y (.leaf 4041) (.x (run .x 38634 3) (run .x 38639 4))) (.y (.leaf 4123) (.x (run .x 32466 6) (.leaf 37175))))))

private def block487 : Plan :=
  (.x (.x (.y (.leaf 4124) (.x (.leaf 32404) (.x (run .x 32406 5) (.leaf 37830)))) (.y (.leaf 4125) (.x (run .x 32343 6) (.leaf 38517)))) (.x (.y (.leaf 4126) (.x (.leaf 32282) (.x (run .x 32284 5) (.leaf 39215)))) (.y (.leaf 4128) (.x (run .x 32160 6) (.leaf 40725)))))

private def block488 : Plan :=
  (.x (.x (.y (.leaf 4129) (.x (run .x 32099 6) (.leaf 41523))) (.y (.leaf 4130) (.x (run .x 32039 6) (.leaf 42344)))) (.x (.y (.leaf 4131) (.x (run .x 31979 6) (.leaf 43201))) (.y (.leaf 4132) (.x (.leaf 31919) (.x (run .x 31921 5) (.leaf 44085))))))

private def block489 : Plan :=
  (.x (.x (.y (.leaf 4133) (.x (run .x 31860 3) (.x (run .x 31865 2) (.leaf 45013)))) (.y (.leaf 4134) (.x (.leaf 31801) (.x (run .x 31803 5) (.leaf 45971))))) (.x (.y (.leaf 4135) (.x (run .x 31742 6) (.leaf 46994))) (.y (.leaf 4136) (.x (run .x 31683 6) (.leaf 48053)))))

private def block490 : Plan :=
  (.x (.x (.y (.leaf 4137) (.x (run .x 31631 6) (.leaf 49046))) (.y (.leaf 4138) (.x (run .x 31566 6) (.leaf 50315)))) (.x (.y (.leaf 4139) (.x (run .x 31508 6) (.leaf 51525))) (.x (.y (.leaf 4140) (.x (run .x 31450 6) (.leaf 52797))) (.y (.leaf 4141) (.x (run .x 31393 6) (.leaf 54118))))))

private def block491 : Plan :=
  (.x (.x (.y (.leaf 4142) (.x (run .x 31335 6) (.leaf 55533))) (.y (.leaf 4147) (.x (run .x 31052 6) (.y (.leaf 63772) (.leaf 63773))))) (.x (.y (.leaf 4148) (run .x 30996 6)) (.y (.leaf 4149) (run .x 30941 6))))

private def block492 : Plan :=
  (.x (.x (.y (.leaf 4154) (run .x 30666 6)) (.y (.leaf 4155) (.x (.leaf 30611) (.x (.leaf 30612) (run .x 30615 4))))) (.x (.y (.leaf 4156) (run .x 30557 6)) (.y (.leaf 4157) (run .x 30503 6))))

private def block493 : Plan :=
  (.x (.x (.y (.leaf 4158) (run .x 30450 6)) (.y (.leaf 4159) (.x (run .x 30396 2) (run .x 30400 3)))) (.x (.y (.leaf 4160) (run .x 30343 6)) (.x (.y (.leaf 4161) (run .x 30290 6)) (.y (.leaf 4162) (run .x 30237 6)))))

private def block494 : Plan :=
  (.x (.x block491 (.x (.x (.y (.leaf 4150) (run .x 30885 6)) (.y (.leaf 4151) (run .x 30830 6))) (.x (.y (.leaf 4152) (run .x 30775 6)) (.y (.leaf 4153) (run .x 30720 6))))) (.x block492 block493))

private def block495 : Plan :=
  (.x (.x (.y (.leaf 4182) (.x (run .x 29223 5) (.leaf 29612))) (.y (.leaf 4183) (.x (run .x 29176 5) (.leaf 29956)))) (.x (.y (.leaf 4184) (.x (run .x 29125 5) (.leaf 30335))) (.x (.y (.leaf 4185) (.x (run .x 29077 5) (.leaf 30705))) (.y (.leaf 4186) (.x (run .x 29029 5) (.leaf 31085))))))

private def block496 : Plan :=
  (.x (.x (.x (.y (.leaf 4163) (run .x 30184 6)) (.y (.leaf 4179) (run .x 29370 6))) (.x (.y (.leaf 4180) (.x (run .x 29321 3) (run .x 29326 2))) (.y (.leaf 4181) (run .x 29272 6)))) block495)

private def block497 : Plan :=
  (.x (.x (.y (.leaf 4187) (.x (run .x 28981 5) (.leaf 31475))) (.y (.leaf 4188) (.x (run .x 28933 5) (.leaf 31877)))) (.x (.y (.leaf 4189) (.x (run .x 28886 5) (.leaf 32283))) (.y (.leaf 4190) (.x (run .x 28838 5) (.leaf 32708)))))

private def block498 : Plan :=
  (.x (.x (.y (.leaf 4191) (.x (run .x 28791 5) (.leaf 33138))) (.y (.leaf 4193) (.x (run .x 28697 5) (.leaf 34036)))) (.x (.y (.leaf 4194) (.x (run .x 28650 5) (.leaf 34505))) (.x (.y (.leaf 4195) (.x (run .x 28604 5) (.leaf 34980))) (.y (.leaf 5502) (.x (.leaf 10923) (.leaf 11087))))))

private def block499 : Plan :=
  (.x (.x (.x (.x block483 block484) (.x block485 block486)) (.x (.x block487 block488) (.x block489 block490))) (.x block494 (.x block496 (.x block497 block498))))

private def block500 : Plan :=
  (.y (.y (.x (.leaf 1178) (run .y 53318 44)) (.x (.leaf 1179) (.y (run .y 51361 6) (.y (run .y 51370 6) (run .y 51394 28))))) (.y (.x (.leaf 1180) (.y (run .y 49506 40) (.leaf 54916))) (.x (.leaf 1181) (.y (run .y 47820 18) (run .y 47854 20)))))

private def block501 : Plan :=
  (.y (.x (.leaf 1187) (.y (run .y 39727 5) (run .y 39734 26))) (.x (.leaf 2100) (.y (.leaf 2557) (.x (run .x 11752 3) (.y (.leaf 19731) (.x (.leaf 29066) (.y (.leaf 61436) (.leaf 61437))))))))

private def block502 : Plan :=
  (.y (.y (.x (.leaf 1182) (run .y 46230 38)) (.y (.x (.leaf 1183) (.y (run .y 44775 6) (.y (run .y 44798 29) (.leaf 55138)))) (.x (.leaf 1184) (run .y 43372 35)))) (.y (.y (.x (.leaf 1185) (.y (run .y 42071 28) (run .y 42101 5))) (.x (.leaf 1186) (.y (run .y 40850 10) (run .y 40866 22)))) block501))

private def block503 : Plan :=
  (.y (.leaf 55) (.x (.x (run .x 5119 30) (.x (run .x 5151 22) (run .x 5175 2))) (.x (.x (run .x 5193 9) (run .x 5221 5)) (.x (run .x 5232 18) (.y (.leaf 11209) (.y (.leaf 11210) (run .x 50792 3)))))))

private def block504 : Plan :=
  (.y (.y (.y (run .y 11018 34) (run .y 11081 5)) (.y (run .y 11088 7) (.y (run .y 11108 11) (run .y 11161 4)))) (.y (.y (run .y 11167 37) (.y (.leaf 11208) (run .y 11211 17))) (.y (run .y 11231 19) (.y (run .y 11252 9) (run .y 11263 15)))))

private def block505 : Plan :=
  (.x (.y (.leaf 389) (.x (run .x 30416 33) (run .x 30457 43))) (.y (.leaf 390) (.x (.x (run .x 25379 14) (.x (run .x 25395 7) (run .x 25405 9))) (.x (.x (run .x 25416 28) (.leaf 25446)) (.x (.leaf 25447) (.leaf 25476))))))

private def block506 : Plan :=
  (.x (.y (.leaf 391) (.x (.x (run .x 21857 13) (.leaf 21898)) (.x (run .x 21937 10) (.x (run .x 21957 28) (.leaf 22785))))) (.y (.leaf 392) (.x (run .x 19115 7) (.x (run .x 19132 39) (.leaf 26590)))))

private def block507 : Plan :=
  (.x (.x (.y (.leaf 388) (.x (.x (run .x 38055 23) (.x (run .x 38084 8) (run .x 38094 8))) (.x (run .x 38104 36) (.x (run .x 38153 17) (.leaf 39200))))) block505) (.x block506 (.x (.y (.leaf 393) (.x (run .x 17027 12) (.x (run .x 17041 29) (run .y 62380 2)))) (.y (run .y 6656 8) (.y (run .y 6667 7) (.x (run .x 24676 2) (.leaf 34888)))))))

private def block508 : Plan :=
  (.x (.x (run .x 4415 29) (.x (run .x 4484 19) (.leaf 4505))) (.x (run .x 4507 6) (.x (run .x 4518 25) (.y (.leaf 7383) (.x (.leaf 10407) (.y (.leaf 25403) (.y (.leaf 25404) (.x (.leaf 57640) (.leaf 57641)))))))))

private def block509 : Plan :=
  (.x (.y (.leaf 178) (.x (.x (run .x 27458 66) (.leaf 27526)) (.x (run .x 27557 42) (.x (run .x 27601 41) (.leaf 29821))))) (.y (.leaf 457) (.y (.leaf 458) (.x (.leaf 805) (.y (.leaf 1059) (.x (run .x 3367 2) (.y (run .y 18381 4) (.x (.leaf 39879) (.leaf 39880)))))))))

private def block510 : Plan :=
  (.y (.x (.leaf 74) (.y (.y (run .y 17693 22) (.y (run .y 17717 23) (run .y 17798 44))) (.y (.y (run .y 17872 56) (run .y 17932 18)) (.y (run .y 17952 52) (run .y 18008 13))))) (.x (.leaf 177) block509))

private def block511 : Plan :=
  (.x (.x (.x (run .x 11852 26) (run .x 11880 17)) (.x (.leaf 11900) (run .x 11932 40))) (.x (.x (run .x 11974 19) (run .x 12016 21)) (.x (run .x 12099 24) (.x (run .x 12137 23) (.y (.leaf 17853) (.x (.leaf 30192) (.leaf 43687)))))))

private def block512 : Plan :=
  (.y (.leaf 49) (.x (.x (.x (.x (.leaf 11279) (run .x 11592 9)) (.x (run .x 11605 2) (run .x 11756 3))) (.x (.x (.leaf 11763) (run .x 11767 2)) (.x (run .x 11805 30) (run .x 11837 6)))) block511))

private def block513 : Plan :=
  (.y (.y (.leaf 380) (.leaf 381)) (.y (.x (.leaf 382) (.y (.y (run .y 54587 21) (run .y 54682 47)) (.y (run .y 54781 53) (run .y 54853 17)))) (.x (run .x 1328 2) (.y (.leaf 2676) (.leaf 2677)))))

private def block514 : Plan :=
  (.x block512 (.y (.leaf 88) (.x (.y (.leaf 115) (.x (.x (run .x 25752 84) (.x (run .x 25843 21) (run .x 25896 27))) (.x (run .x 25938 2) (.x (run .x 25944 76) (run .x 26022 7))))) block513)))

private def block515 : Plan :=
  (.x (.x (.x (run .x 5657 7) (run .x 5666 8)) (.x (run .x 5717 20) (.x (run .x 5739 2) (run .x 5743 22)))) (.x (.x (run .x 5769 36) (.x (.leaf 5808) (.leaf 5809))) (.x (run .x 5811 12) (.x (run .x 5825 2) (.y (.leaf 6178) (.x (run .x 54764 7) (.leaf 63355)))))))

private def block516 : Plan :=
  (.y (.x (.leaf 106) (.y (.y (run .y 8250 8) (run .y 8267 31)) (.y (run .y 8302 34) (.x (.leaf 9971) (run .y 42333 3))))) (.x (run .x 503 3) (.y (.leaf 642) (.x (run .x 2322 2) (.y (.leaf 3762) (.x (.leaf 6070) (.y (.leaf 9890) (.x (.leaf 15717) (.y (.leaf 26678) (.leaf 38256))))))))))

private def block517 : Plan :=
  (.x (.y (.leaf 47) block515) (.y (.x (.leaf 105) (.y (.y (run .y 28168 27) (.y (run .y 28209 37) (run .y 28248 42))) (.y (.y (run .y 28387 22) (run .y 28411 2)) (.y (run .y 28422 18) (run .y 28442 110))))) block516))

private def block518 : Plan :=
  (.x (.x (.x (run .x 6634 21) (.x (run .x 6727 29) (run .x 6758 3))) (.x (run .x 6763 17) (.x (run .x 6782 9) (.leaf 6795)))) (.x (.x (run .x 6797 5) (.x (run .x 6806 7) (run .x 6818 7))) (.x (run .x 6829 23) (.x (run .x 6854 15) (.y (run .y 24849 2) (.leaf 31987))))))

private def block519 : Plan :=
  (.y (.y (.y (run .y 4763 4) (.leaf 4769)) (.y (run .y 4771 9) (run .y 4782 5))) (.y (.y (run .y 4789 10) (.leaf 4801)) (.y (.leaf 4802) (.x (.leaf 10831) (.x (.leaf 10832) (.y (run .y 39497 2) (.leaf 61097)))))))

private def block520 : Plan :=
  (.y (.leaf 151) (.x (.x (.x (run .x 44828 7) (run .x 44837 6)) (.x (run .x 44891 60) (run .x 44954 21))) (.x (.x (run .x 44977 3) (run .x 44982 6)) (.x (run .x 45068 50) (.x (run .x 45120 104) (run .x 45239 30))))))

private def block521 : Plan :=
  (.y (.x (.leaf 133) block519) (.x block520 (.y (run .y 922 4) (.y (.x (.leaf 927) (.y (run .y 62210 35) (.y (run .y 62263 11) (run .y 62276 18)))) (.x (run .x 12124 12) (.y (run .y 45347 2) (.leaf 61279)))))))

private def block522 : Plan :=
  (.y (.y (run .y 983 6) (.x (.leaf 990) (.y (run .y 64791 10) (.y (run .y 64803 4) (run .y 64809 48))))) (.y (.x (.leaf 991) (.y (run .y 60736 15) (run .y 60767 44))) (.x (.leaf 992) (run .y 57251 56))))

private def block523 : Plan :=
  (.y (.y (.x (.leaf 993) (.y (run .y 54113 4) (.y (run .y 54119 25) (run .y 54146 22)))) (.x (.leaf 994) (run .y 51291 50))) (.y (.x (.leaf 995) (.y (run .y 48722 47) (.leaf 54515))) (.x (.leaf 996) (run .y 46449 45))))

private def block524 : Plan :=
  (.y (.y (.x (.leaf 998) (.y (.y (run .y 42481 6) (run .y 42490 12)) (.y (.leaf 42517) (.y (.leaf 42518) (run .y 42525 19))))) (.x (.leaf 999) (.y (run .y 40755 39) (.leaf 55419)))) (.y (.x (.leaf 1000) (.y (.y (run .y 39192 7) (run .y 39201 13)) (.y (run .y 39216 2) (run .y 39220 13)))) (.x (.leaf 1001) (.y (run .y 37693 16) (.y (run .y 37711 19) (.leaf 62778))))))

private def block525 : Plan :=
  (.y (.y (.x (.leaf 1002) (.y (run .y 36354 32) (run .y 36388 2))) (.x (.leaf 1003) (.y (run .y 35063 33) (.leaf 38679)))) (.y (.x (.leaf 1004) (.y (run .y 33880 32) (.leaf 48715))) (.x (.leaf 1562) (.y (.leaf 2600) (.x (.leaf 3913) (.y (.leaf 7736) (.leaf 7920)))))))

private def block526 : Plan :=
  (.y (.x (.leaf 528) (.y (.leaf 12530) (.y (run .y 12533 21) (.x (.leaf 18732) (.y (.leaf 37841) (.leaf 37842)))))) (.x (.leaf 529) (.y (run .y 11994 21) (.x (.leaf 19646) (.y (.leaf 30791) (.leaf 54279))))))

private def block527 : Plan :=
  (.y (.x (.leaf 530) (.y (run .y 11520 20) (.x (.leaf 17040) (.y (.leaf 35403) (.leaf 35404))))) (.y (.x (.leaf 531) (.y (.y (run .y 11053 6) (.leaf 11067)) (.y (run .y 11069 11) (.x (.leaf 14402) (run .y 47533 2))))) (.x (.leaf 532) (.y (run .y 10638 18) (.leaf 11304)))))

private def block528 : Plan :=
  (.y (.x (.leaf 533) (.y (.y (.leaf 10255) (.leaf 10256)) (.y (run .y 10259 16) (run .x 53442 4)))) (.y (.x (.leaf 534) (.y (run .y 9907 17) (.x (.leaf 19723) (.leaf 19877)))) (.x (.leaf 535) (.y (run .y 9569 16) (.x (.leaf 11430) (run .y 58775 4))))))

private def block529 : Plan :=
  (.y (.x (.leaf 536) (.y (run .y 9261 16) (run .x 39902 3))) (.y (.x (.leaf 537) (.y (run .y 8990 15) (.x (.leaf 12917) (.y (.leaf 29394) (.leaf 29395))))) (.x (run .x 4284 7) (.y (.leaf 9549) (.y (.leaf 9550) (run .x 41720 3))))))

private def block530 : Plan :=
  (.y (.y (.y (.x (.leaf 527) (.y (.y (run .y 13118 2) (run .y 13122 16)) (.y (run .y 13140 2) (.y (.leaf 13144) (.leaf 15911))))) block526) block527) (.y block528 block529))

private def block531 : Plan :=
  (.x (.y (.leaf 136) (.x (run .x 5519 29) (.x (run .x 5552 9) (.y (.leaf 12603) (.y (.leaf 12604) (run .x 44446 2)))))) (.y (.leaf 137) (.x (.x (run .x 4361 4) (.x (run .x 4379 4) (run .x 4385 2))) (.x (.x (.leaf 4391) (run .x 4393 4)) (.x (run .x 4399 11) (.y (.leaf 5352) (run .x 21497 3)))))))

private def block532 : Plan :=
  (.x (.y (.leaf 138) (.x (.x (run .x 3513 8) (.leaf 3523)) (.x (run .x 3525 14) (.y (.leaf 9389) (.y (.leaf 9390) (.x (.leaf 13942) (.y (.leaf 28741) (.leaf 28742)))))))) (.y (run .y 663 3) (.x (.leaf 700) (.y (run .y 12457 13) (.y (run .y 12472 2) (.x (.leaf 16014) (run .y 55877 2)))))))

private def block533 : Plan :=
  (.x (.y (.leaf 27) (.x (.y (.leaf 63) block472) block482)) (.y (.leaf 28) (.x (.leaf 58) (.x (.y (.leaf 59) block499) (.y (.y (.y (run .y 1154 6) (.y (.leaf 1168) (.leaf 1169))) block500) block502)))))

private def block534 : Plan :=
  (.x block533 (.x (.y (.leaf 29) (.x block503 (.y (.x (.leaf 64) block504) block507))) (.y (.leaf 30) (.x (.y (.leaf 52) block508) block510))))

private def block535 : Plan :=
  (.x (.y (.leaf 33) (.x (.y (.leaf 45) block518) (.y (.x (.leaf 132) (.y (run .y 6518 47) (.x (.leaf 7864) (.y (run .y 37464 3) (.leaf 49089))))) block521))) (.y (.x (.leaf 44) (.y (.y block522 block523) (.y block524 block525))) (.y (.x (.leaf 46) block530) (.x block531 block532))))

private def block536 : Plan :=
  (.y (.x (.leaf 426) (.y (.y (run .y 25676 34) (run .y 25725 15)) (.y (.leaf 25742) (.y (.leaf 25743) (run .y 25745 6))))) (.x (.leaf 427) (.y (run .y 22566 10) (.y (run .y 22579 40) (.leaf 33765)))))

private def block537 : Plan :=
  (.y (.y (.x (.leaf 423) (.y (.y (.leaf 44665) (.leaf 44666)) (.y (run .y 44668 29) (.y (.leaf 44700) (run .y 44703 71))))) (.x (.leaf 424) (run .y 35923 83))) (.y (.x (.leaf 425) (.y (run .y 29945 10) (.y (run .y 29957 51) (run .y 30010 6)))) block536))

private def block538 : Plan :=
  (.y (.x (.leaf 430) (.y (run .y 16513 31) (.y (run .y 16546 5) (run .x 60709 2)))) (.y (.x (.leaf 431) (.y (run .y 15130 33) (.leaf 15378))) (.x (.leaf 432) (.y (run .y 14003 31) (run .x 45924 2)))))

private def block539 : Plan :=
  (.y block537 (.y (.y (.x (.leaf 428) (.y (run .y 20020 17) (.y (run .y 20042 27) (.x (.leaf 32293) (.leaf 52674))))) (.x (.leaf 429) (.y (run .y 18127 34) (run .y 18163 6)))) block538))

private def block540 : Plan :=
  (.y (.x (.leaf 436) (.y (.y (run .y 10796 12) (run .y 10811 2)) (.y (run .y 10815 7) (.x (.leaf 15849) (.y (.leaf 33862) (.leaf 33863)))))) (.x (.leaf 437) (.y (.y (run .y 10220 8) (run .y 10236 11)) (.y (.leaf 10249) (.y (.leaf 10250) (run .x 32022 2))))))

private def block541 : Plan :=
  (.y (.y (.x (.leaf 433) (.y (run .y 13020 28) (.leaf 13468))) (.x (.leaf 434) (.y (run .y 12180 26) (.leaf 12568)))) (.y (.x (.leaf 435) (.y (.y (run .y 11458 23) (.leaf 11484)) (.y (.leaf 11485) (.x (run .x 45309 2) (.leaf 47247))))) block540))

private def block542 : Plan :=
  (.y (.x (.leaf 442) (.y (run .y 8089 17) (run .x 33452 3))) (.x (.leaf 594) (.y (.leaf 1428) (.y (.leaf 1429) (.x (.leaf 3559) (.x (.leaf 3560) (.y (.leaf 7217) (.leaf 7218))))))))

private def block543 : Plan :=
  (.y (.y (.x (.leaf 438) (.y (run .y 9722 11) (run .y 9736 9))) (.x (.leaf 439) (.y (run .y 9239 19) (.leaf 9475)))) (.y (.x (.leaf 441) (.y (run .y 8442 13) (run .y 8457 4))) block542))

private def block544 : Plan :=
  (.x (.leaf 238) (.y (.y (run .y 2787 2) (.leaf 2791)) (.y (.leaf 2792) (.y (run .y 2794 5) (.x (.leaf 4319) (.y (.leaf 7699) (.x (.leaf 9842) (.y (run .y 35363 2) (.leaf 59654)))))))))

private def block545 : Plan :=
  (.y (.x (.leaf 231) (.y (run .y 4253 17) (.x (run .x 14295 2) (.y (.leaf 39564) (.y (.leaf 39565) (.leaf 51524)))))) (.x (.leaf 232) (.y (run .y 3944 15) (.x (.leaf 4414) (run .y 36888 7)))))

private def block546 : Plan :=
  (.y (.x (.leaf 234) (.y (run .y 3446 13) (.x (.leaf 5416) (.y (.leaf 9477) (.x (.leaf 12641) (.y (.leaf 37835) (.y (.leaf 37836) (.leaf 38103)))))))) (.x (.leaf 235) (.y (run .y 3249 12) (.x (.leaf 4384) (.y (.leaf 12481) (.y (.leaf 12482) (.leaf 14750)))))))

private def block547 : Plan :=
  (.y block545 (.y (.x (.leaf 233) (.y (run .y 3683 4) (.y (run .y 3689 9) (.x (.leaf 5174) (.y (.leaf 12704) (.y (.leaf 12705) (.x (.leaf 27925) (.leaf 27926)))))))) block546))

private def block548 : Plan :=
  (.y (.x (.leaf 236) (.y (.y (.leaf 3067) (.leaf 3068)) (.y (run .y 3072 9) (.x (.leaf 3312) (run .y 41326 11))))) (.y (.x (.leaf 237) (.y (run .y 2923 11) (.x (run .x 11205 2) (.leaf 13143)))) block544))

private def block549 : Plan :=
  (.y (.x (.leaf 240) (.y (run .y 2527 9) (.x (.leaf 5401) (.x (.leaf 5402) (run .y 38644 6))))) (.x (run .x 730 2) (.y (run .y 2236 2) (.x (.x (run .x 37100 3) (run .x 37110 6)) (.x (run .x 37120 4) (.leaf 62563))))))

private def block550 : Plan :=
  (.x (.leaf 209) (.y (.leaf 568) (.y (.leaf 569) (.x (.leaf 809) (.y (.leaf 1904) (.y (.leaf 1905) (.x (.leaf 5411) (.x (.leaf 5412) (.y (.leaf 6420) (run .x 34420 4))))))))))

private def block551 : Plan :=
  (.y (.x (.leaf 158) (.y (run .y 4312 6) (run .y 4320 19))) (.y (.x (.leaf 159) (.y (run .y 3699 13) (.y (run .y 3716 8) (.x (run .x 58856 14) (.leaf 59121))))) (.x (.leaf 160) (.y (run .y 3220 9) (.y (run .y 3238 8) (.leaf 3341))))))

private def block552 : Plan :=
  (.y (.x (.leaf 161) (.y (run .y 2866 16) (.x (.leaf 4463) (.y (.leaf 8007) (.x (.leaf 10089) (.y (run .y 38793 2) (.leaf 45917))))))) (.x (.leaf 162) (.y (.y (run .y 2634 4) (.leaf 2674)) (.y (.leaf 2675) (.y (run .y 2678 8) (.x (run .x 9828 2) (.y (.leaf 12257) (run .x 49600 3))))))))

private def block553 : Plan :=
  (.y block551 (.y block552 (.y (.x (.leaf 163) (.y (run .y 2362 2) (.y (run .y 2374 10) (.x (.leaf 5806) (.x (.leaf 5807) (.y (.leaf 12531) (.leaf 12532))))))) block550)))

private def block554 : Plan :=
  (.x (.x (.y (.leaf 2971) (run .x 60439 19)) (.x (.y (.leaf 2972) (.x (.leaf 60021) (.x (.leaf 60022) (run .x 60024 17)))) (.y (.leaf 2973) (run .x 59628 19)))) (.x (.y (.leaf 2974) (.x (.leaf 59222) (.x (run .x 59225 17) (.leaf 65052)))) (.x (.y (.leaf 2975) (run .x 58824 18)) (.y (.leaf 2976) (.x (run .x 58438 6) (run .x 58452 11))))))

private def block555 : Plan :=
  (.x (.x (.y (.leaf 2977) (run .x 58054 18)) (.y (.leaf 2978) (.x (.leaf 57683) (run .x 57685 17)))) (.x (.y (.leaf 2979) (run .x 57308 18)) (.x (.y (.leaf 2980) (.x (run .x 56938 6) (run .x 56946 11))) (.y (.leaf 2981) (.x (run .x 56588 17) (.leaf 57769))))))

private def block556 : Plan :=
  (.x (.x (.y (.leaf 2982) (.x (run .x 56218 8) (.x (run .x 56229 2) (run .x 56233 5)))) (.x (.y (.leaf 2983) (run .x 55898 17)) (.y (.leaf 2984) (.x (run .x 55518 14) (run .x 55534 2))))) (.x (.y (.leaf 2985) (.x (run .x 55174 6) (.x (run .x 55189 5) (run .x 55196 4)))) (.x (.y (.leaf 2986) (run .x 54835 17)) (.y (.leaf 2987) (.x (run .x 54501 13) (run .x 54516 3))))))

private def block557 : Plan :=
  (.x (.y (.leaf 2990) (.x (.x (run .x 53522 3) (run .x 53527 8)) (.x (run .x 53540 3) (.leaf 59618)))) (.x (.y (.leaf 2991) (run .x 53204 16)) (.y (.leaf 2993) (.x (run .x 52580 7) (run .x 52590 8)))))

private def block558 : Plan :=
  (.x (.x (.y (.leaf 2994) (.x (run .x 52274 15) (.leaf 52291))) (.x (.y (.leaf 2995) (.x (run .x 51971 6) (.x (run .x 51979 2) (run .x 51983 6)))) (.y (.leaf 2996) (run .x 51672 16)))) (.x (.y (.leaf 2997) (run .x 51377 16)) (.x (.y (.leaf 2998) (run .x 51085 16)) (.y (.leaf 2999) (.x (run .x 50807 15) (.leaf 54145))))))

private def block559 : Plan :=
  (.x (.x (.y (.leaf 3000) (.x (run .x 50512 15) (.leaf 60535))) (.x (.y (.leaf 3001) (.x (run .x 50231 12) (run .x 50247 2))) (.y (.leaf 3002) (run .x 49952 15)))) (.x (.y (.leaf 3003) (run .x 49677 15)) (.x (.y (.leaf 3004) (run .x 49414 15)) (.y (.leaf 3005) (run .x 49137 15)))))

private def block560 : Plan :=
  (.x (.x (.y (.leaf 3006) (run .x 48872 15)) (.x (.y (.leaf 3007) (run .x 48616 15)) (.y (.leaf 3008) (run .x 48350 15)))) (.x (.y (.leaf 3009) (.x (run .x 48097 14) (.leaf 49000))) (.x (.y (.leaf 3010) (.x (run .x 47839 14) (.leaf 53716))) (.y (.leaf 3011) (.x (run .x 47588 14) (.leaf 59337))))))

private def block561 : Plan :=
  (.x (.x (.x (.x (.x (run .x 2834 4) (run .x 2841 8)) (.x (run .x 2854 5) (.x (run .x 2935 3) (.y (.leaf 2970) (run .x 60847 19))))) block554) (.x block555 block556)) (.x (.x (.x (.x (.y (.leaf 2988) (run .x 54170 17)) (.y (.leaf 2989) (run .x 53844 17))) block557) block558) (.x block559 block560)))

private def block562 : Plan :=
  (.x (.x (.y (.leaf 3012) (run .x 47340 14)) (.y (.leaf 3013) (run .x 47097 14))) (.x (.y (.leaf 3014) (.x (.leaf 46852) (run .x 46856 13))) (.x (.y (.leaf 3015) (run .x 46612 14)) (.y (.leaf 3016) (run .x 46376 14)))))

private def block563 : Plan :=
  (.x (.x (.y (.leaf 3017) (run .x 46140 14)) (.x (.y (.leaf 3018) (.x (run .x 45908 8) (run .x 45918 5))) (.y (.leaf 3019) (run .x 45685 14)))) (.x (.y (.leaf 3020) (run .x 45450 14)) (.x (.y (.leaf 3021) (.x (run .x 45225 13) (.leaf 46740))) (.y (.leaf 3022) (.x (run .x 45003 9) (.x (run .x 45015 3) (.leaf 50600)))))))

private def block564 : Plan :=
  (.x (.x (.y (.leaf 3023) (.x (run .x 44782 10) (.x (run .x 44795 2) (.leaf 55195)))) (.x (.y (.leaf 3032) (run .x 42898 13)) (.y (.leaf 3033) (.x (run .x 42699 5) (run .x 42706 7))))) (.x (.y (.leaf 3034) (run .x 42503 13)) (.x (.y (.leaf 3035) (.x (run .x 42318 12) (.leaf 44976))) (.y (.leaf 3036) (.x (run .x 42114 12) (.leaf 48455))))))

private def block565 : Plan :=
  (.x (.y (.leaf 3037) (.x (run .x 41923 11) (.x (.leaf 41936) (.leaf 52290)))) (.x (.y (.leaf 3038) (.x (run .x 41734 12) (.leaf 56781))) (.y (.leaf 3054) (.x (run .x 38935 11) (.leaf 52143)))))

private def block566 : Plan :=
  (.x block564 (.x block565 (.x (.y (.leaf 3055) (.x (run .x 38773 11) (.leaf 56232))) (.x (.y (.leaf 3056) (.x (run .x 38613 11) (.leaf 60997))) (.y (.leaf 3057) (run .x 38462 11))))))

private def block567 : Plan :=
  (.x (.x (.y (.leaf 3058) (run .x 38297 11)) (.y (.leaf 3059) (run .x 38141 11))) (.x (.y (.leaf 3060) (run .x 37987 11)) (.x (.y (.leaf 3061) (.x (.x (.leaf 37833) (.leaf 37834)) (.x (run .x 37837 3) (run .x 37843 5)))) (.y (.leaf 3062) (run .x 37681 11)))))

private def block568 : Plan :=
  (.x (.x (.y (.leaf 3063) (run .x 37531 11)) (.x (.y (.leaf 3064) (run .x 37382 11)) (.y (.leaf 3065) (run .x 37244 11)))) (.x (.y (.leaf 3066) (.x (run .x 37087 6) (run .x 37095 4))) (.x (.y (.leaf 3082) (run .x 34898 10)) (.y (.leaf 3083) (run .x 34770 10)))))

private def block569 : Plan :=
  (.x (.x (.y (.leaf 3084) (run .x 34644 10)) (.x (.y (.leaf 3085) (run .x 34518 10)) (.y (.leaf 3086) (.x (run .x 34394 4) (run .x 34400 5))))) (.x (.y (.leaf 3087) (run .x 34270 10)) (.x (.y (.leaf 3088) (run .x 34148 10)) (.y (.leaf 3089) (.x (run .x 34027 8) (.x (.leaf 34037) (.leaf 34038)))))))

private def block570 : Plan :=
  (.x (.y (.leaf 3090) (.x (run .x 33913 9) (.leaf 34848))) (.x (.y (.leaf 3091) (.x (.leaf 33785) (.x (run .x 33787 8) (.leaf 36387)))) (.y (.leaf 3092) (.x (run .x 33667 9) (.leaf 37975)))))

private def block571 : Plan :=
  (.x (.y (.leaf 3094) (.x (.x (.leaf 33432) (.leaf 33433)) (.x (run .x 33435 7) (.leaf 41591)))) (.y (.leaf 4800) (.x (.leaf 6912) (.y (.leaf 15709) (.y (.leaf 15710) (run .x 57582 2))))))

private def block572 : Plan :=
  (.x (.x (.x block562 block563) block566) (.x (.x block567 block568) (.x block569 (.x block570 (.x (.y (.leaf 3093) (.x (run .x 33549 9) (.leaf 39708))) block571)))))

private def block573 : Plan :=
  (.y (.y (.leaf 7143) (.y (run .y 7145 3) (run .y 7150 2))) (.y (.y (run .y 7156 3) (run .y 7161 16)) (.y (run .y 7179 13) (.x (.leaf 18827) (.x (.leaf 18829) (.y (.leaf 27600) (.x (.leaf 59223) (.leaf 59224))))))))

private def block574 : Plan :=
  (.y (.leaf 90) (.x (.x (.x (run .x 26030 21) (run .x 26053 22)) (.x (run .x 26078 62) (run .x 26155 84))) (.x (.x (run .x 26242 47) (run .x 26291 3)) (.x (run .x 26296 15) (.x (run .x 26313 25) (.leaf 34495))))))

private def block575 : Plan :=
  (.y (.x (.leaf 511) (.y (.y (run .y 48112 20) (.y (run .y 48152 16) (run .y 48171 3))) (.y (run .y 48192 20) (.y (run .y 48220 29) (.leaf 51668))))) (.x (.leaf 889) (.y (.leaf 1175) (.x (run .x 3641 2) (run .y 37234 9)))))

private def block576 : Plan :=
  (.y (.x (.leaf 78) (.y (.y (run .y 3294 11) (.y (run .y 3315 2) (.leaf 3320))) (.y (run .y 3322 2) (.y (run .y 3344 21) (.x (.leaf 4915) (.y (.leaf 9869) (.leaf 9870))))))) (.x block574 (.y (.y (run .y 507 2) (.x (.leaf 510) (.y (.y (run .y 58806 14) (run .y 59050 31)) (.y (run .y 59083 10) (run .y 59165 56))))) block575)))

private def block577 : Plan :=
  (.x (.y (.leaf 26) (.x block561 block572)) (.y (.x (.leaf 77) (.y (.y (.y (run .y 7080 8) (.y (run .y 7092 9) (run .y 7105 4))) (.y (run .y 7111 3) (.y (run .y 7118 8) (run .y 7130 9)))) block573)) block576))

private def block578 : Plan :=
  (.y (.x (.leaf 20) (.y block539 (.y block541 block543))) (.x (.leaf 21) (.y block547 (.y block548 (.y (.x (.leaf 239) (run .y 2645 10)) block549)))))

private def block579 : Plan :=
  (.x (.y (.leaf 164) (.x (run .x 2619 14) (.y (.leaf 2851) (.x (run .x 28048 8) (.leaf 33518))))) (.x (.y (.leaf 165) (.x (run .x 2399 13) (.y (.leaf 4842) (.leaf 4843)))) (.y (.leaf 166) (.x (run .x 2187 12) (.y (run .y 15934 6) (run .x 53471 2))))))

private def block580 : Plan :=
  (.x (.y (.leaf 167) (.x (.x (run .x 2027 5) (.leaf 2034)) (.x (run .x 2041 4) (run .y 16706 7)))) (.y (.leaf 168) (.x (run .x 1915 5) (.x (run .x 1925 4) (.y (.leaf 5092) (.y (.leaf 5093) (.x (.leaf 7388) (.y (.leaf 16389) (.leaf 16390)))))))))

private def block581 : Plan :=
  (.x (.y (.leaf 169) (.x (.x (.leaf 1783) (.leaf 1784)) (.x (run .x 1789 7) (.y (.leaf 3321) (.x (.leaf 3824) (.y (run .y 25256 5) (.x (.leaf 41935) (.leaf 63501)))))))) (.y (.leaf 170) (.x (run .x 1678 2) (.x (run .x 1682 5) (.y (.leaf 1990) (.x (run .x 10604 4) (run .y 32181 2)))))))

private def block582 : Plan :=
  (.x (.y (.leaf 174) (.x (run .x 1375 2) (.x (run .x 1379 3) (.y (.leaf 1561) (.x (run .x 11280 6) (run .y 50294 3)))))) (.y (.leaf 175) (.x (.leaf 1313) (.x (run .x 1315 5) (.y (.leaf 2701) (.y (.leaf 2702) (.x (run .x 48175 16) (.leaf 57684))))))))

private def block583 : Plan :=
  (.x (.y (.leaf 176) (.x (.x (run .x 1261 4) (.leaf 1267)) (.x (.leaf 1268) (.y (run .y 8521 5) (.x (.leaf 11297) (run .y 34674 2)))))) (.y (.leaf 186) (.x (run .x 918 3) (.y (.leaf 997) (run .x 11097 10)))))

private def block584 : Plan :=
  (.x (.y (.leaf 187) (.x (run .x 894 3) (.y (.leaf 1166) (.x (run .x 3800 2) (.y (run .y 14643 2) (.leaf 17165)))))) (.y (.leaf 188) (.x (run .x 872 3) (.y (.leaf 1395) (.x (.leaf 2317) (.y (.leaf 3502) (.x (.leaf 6853) (.leaf 7160))))))))

private def block585 : Plan :=
  (.x (.y (.leaf 189) (.x (run .x 852 3) (.y (.leaf 1718) (.leaf 1719)))) (.y (.leaf 294) (.x (.leaf 328) (.y (run .y 2826 7) (.x (.leaf 4841) (.y (.leaf 6757) (.x (.leaf 17073) (.x (.leaf 17074) (.y (.leaf 32405) (.leaf 36086))))))))))

private def block586 : Plan :=
  (.x (.leaf 245) (.y (.y (.y (run .y 3814 3) (run .y 3820 3)) (.y (run .y 3825 2) (.leaf 3831))) (.y (.y (.leaf 3832) (.leaf 3834)) (.y (.leaf 3835) (.x (.leaf 7818) (.leaf 7819))))))

private def block587 : Plan :=
  (.y (.x (.leaf 241) (.y (.y (run .y 5083 2) (.y (run .y 5089 2) (.leaf 5094))) (.y (.y (.leaf 5102) (.leaf 5103)) (.y (run .y 5105 3) (run .y 5111 7))))) (.x (.leaf 242) (.y (run .y 4694 7) (.y (run .y 4703 10) (.x (run .x 16502 2) (.y (.leaf 31246) (.leaf 34973)))))))

private def block588 : Plan :=
  (.y (.x (.leaf 243) (.y (run .y 4343 12) (.y (run .y 4357 3) (.x (.leaf 5665) (run .y 18466 2))))) (.x (.leaf 244) (.y (run .y 4042 3) (.y (run .y 4049 11) (.x (.leaf 8468) (.leaf 8469))))))

private def block589 : Plan :=
  (.y (.x (.leaf 247) (.y (run .y 3370 12) (.x (.leaf 5964) (.y (.leaf 7745) (run .x 25941 2))))) (.x (.leaf 248) (.y (run .y 3195 3) (.y (run .y 3200 7) (.x (.leaf 3940) (.y (run .y 16892 3) (run .x 58987 2)))))))

private def block590 : Plan :=
  (.y (.y block587 block588) (.y (.y block586 (.x (.leaf 246) (.y (run .y 3573 13) (.x (.leaf 8110) (.x (.leaf 8111) (.y (run .y 29535 2) (.leaf 46055))))))) block589))

private def block591 : Plan :=
  (.y (.x (.leaf 249) (.y (.y (run .y 3039 3) (run .y 3045 4)) (.y (run .y 3051 2) (.x (run .x 21205 5) (.leaf 21692))))) (.x (.leaf 250) (.y (run .y 2912 10) (.x (.leaf 5003) (.y (.leaf 6891) (.x (.leaf 18260) (.x (.leaf 18261) (.y (.leaf 28105) (.x (.leaf 52129) (.leaf 60984))))))))))

private def block592 : Plan :=
  (.y (.x (.leaf 251) (.y (.y (run .y 2774 4) (.leaf 2781)) (.y (run .y 2783 3) (.leaf 2793)))) (.x (.leaf 252) (.y (.leaf 2656) (.y (run .y 2665 8) (.x (.leaf 5227) (.leaf 5400))))))

private def block593 : Plan :=
  (.y (.x (.leaf 253) (.y (.y (.leaf 2555) (.leaf 2556)) (.y (.leaf 2558) (.y (run .y 2560 6) (.x (.leaf 50292) (.x (.leaf 50293) (run .x 50298 16))))))) (.x (.leaf 254) (.y (run .y 2454 8) (.x (.leaf 4035) (.y (.leaf 6263) (.x (.leaf 11350) (.y (.leaf 13972) (run .x 60491 3))))))))

private def block594 : Plan :=
  (.y (.x (.leaf 256) (.y (run .y 2284 6) (.y (.leaf 2292) (.x (.leaf 2617) (.y (run .y 17866 5) (.leaf 21646)))))) (.x (.leaf 359) (.y (.leaf 644) (.x (.leaf 815) (.y (run .y 3069 2) (.x (.leaf 4027) (.y (run .y 12907 2) (run .x 63130 3))))))))

private def block595 : Plan :=
  (.y block590 (.y (.y block591 block592) (.y block593 (.y (.x (.leaf 255) (.y (run .y 2365 8) (.x (run .x 10505 3) (.y (.leaf 23767) (.leaf 23768))))) block594))))

private def block596 : Plan :=
  (.x (.x (.leaf 1258) (.y (.leaf 1302) (.x (run .x 37340 5) (.x (run .x 37347 21) (.leaf 55864))))) (.x (.y (.leaf 1303) (run .x 36559 27)) (.x (.y (.leaf 1304) (.x (run .x 35772 5) (.x (run .x 35779 13) (run .x 35795 6)))) (.y (.leaf 1305) (.x (run .x 35037 25) (.leaf 41823))))))

private def block597 : Plan :=
  (.x (.y (.leaf 1309) (.x (run .x 32388 15) (.x (run .x 32415 7) (.leaf 44027)))) (.x (.y (.leaf 1310) (.x (.leaf 31789) (.x (.leaf 31790) (run .x 31818 21)))) (.y (.leaf 1311) (.x (run .x 31213 7) (.x (run .x 31222 14) (.leaf 39030))))))

private def block598 : Plan :=
  (.x (.x (.y (.leaf 1306) (run .x 34334 25)) (.x (.y (.leaf 1307) (.x (.x (run .x 33659 7) (run .x 33677 2)) (.x (run .x 33681 13) (.leaf 44981)))) (.y (.leaf 1308) (run .x 33011 24)))) block597)

private def block599 : Plan :=
  (.x (.y (.leaf 1332) (.x (run .x 22713 10) (run .x 22725 5))) (.x (.y (.leaf 1333) (.x (run .x 22427 15) (.leaf 27420))) (.y (.leaf 1334) (.x (run .x 22148 15) (.y (.leaf 37136) (.leaf 54880))))))

private def block600 : Plan :=
  (.x (.y (.leaf 1335) (.x (run .x 21882 15) (.y (.leaf 56843) (.leaf 56844)))) (.x (.y (.leaf 1336) (.x (run .x 21612 12) (run .x 21627 2))) (.y (.leaf 1337) (.x (run .x 21355 11) (.x (run .x 21370 2) (.leaf 22096))))))

private def block601 : Plan :=
  (.x (.y (.leaf 1338) (.x (run .x 21104 14) (.leaf 27525))) (.x (.y (.leaf 1339) (.x (run .x 20859 7) (.x (run .x 20869 6) (.y (.leaf 36413) (.leaf 48833))))) (.y (run .y 5308 3) (.x (run .x 24649 3) (.leaf 38311)))))

private def block602 : Plan :=
  (.x (.x block596 block598) (.x (.x (.x (.y (.leaf 1312) (.x (run .x 30660 5) (run .x 30673 16))) (.y (.leaf 1331) (run .x 23006 16))) block599) (.x block600 block601)))

private def block603 : Plan :=
  (.x (.x (run .x 967 5) (.y (.leaf 973) (run .x 62422 63))) (.x (.y (.leaf 974) (.x (run .x 58559 17) (run .x 58578 41))) (.x (.y (.leaf 975) (.x (.leaf 55173) (run .x 55201 54))) (.y (.leaf 976) (.x (.leaf 52215) (run .x 52217 51))))))

private def block604 : Plan :=
  (.x (.y (.leaf 978) (.x (.x (run .x 47045 35) (run .x 47083 3)) (.x (.leaf 47088) (.x (.leaf 47089) (run .x 47091 5))))) (.y (.leaf 979) (.x (.x (.leaf 44844) (.leaf 44845)) (.x (run .x 44848 42) (.leaf 57187)))))

private def block605 : Plan :=
  (.x (.y (.leaf 980) (.x (run .x 42849 42) (.leaf 61128))) (.x (.y (.leaf 981) (.x (run .x 41028 40) (.leaf 51220))) (.y (.leaf 2048) (.y (.leaf 2049) (.x (run .x 15083 6) (.y (.leaf 41454) (.y (.leaf 41455) (.leaf 55396))))))))

private def block606 : Plan :=
  (.x (.x (.y (.leaf 977) (.x (.x (run .x 49501 4) (.x (run .x 49547 4) (run .x 49591 8))) (.x (.x (run .x 49604 6) (run .x 49612 3)) (.x (run .x 49617 2) (run .x 49621 16))))) block604) block605)

private def block607 : Plan :=
  (.x (.x (.y (.leaf 516) (.x (run .x 33036 62) (.leaf 34399))) (.y (.leaf 517) (.x (.leaf 29464) (.x (run .x 29466 54) (.leaf 31469))))) (.x (.y (.leaf 518) (run .x 26519 50)) (.y (.leaf 735) (.x (.leaf 1654) (.x (.leaf 1656) (.y (run .y 6598 2) (.leaf 6689)))))))

private def block608 : Plan :=
  (.x (.x (.x (.leaf 512) (.y (.leaf 513) (.x (run .x 52680 93) (run .x 52775 7)))) (.x (.y (.leaf 514) (run .x 43873 84)) (.y (.leaf 515) (.x (run .x 37666 14) (run .x 37731 57))))) block607)

private def block609 : Plan :=
  (.x (.y (.leaf 464) (.x (.x (.leaf 35771) (run .x 35802 32)) (.x (.leaf 35858) (run .x 35860 41)))) (.y (.leaf 577) (.x (run .x 2239 2) (.y (.leaf 2537) (.x (run .x 18887 6) (.y (.leaf 42557) (.leaf 42558)))))))

private def block610 : Plan :=
  (.x (.x (run .x 459 2) (.y (.leaf 462) (.x (run .x 53616 99) (.x (run .x 53717 14) (.leaf 57913))))) (.x (.y (.leaf 463) (.x (.x (run .x 42779 7) (.x (run .x 42842 3) (.leaf 42847))) (.x (.x (.leaf 42848) (run .x 42892 5)) (.x (run .x 42912 58) (run .x 42974 12))))) block609))

private def block611 : Plan :=
  (.y (.y (.y (run .y 25167 29) (.y (run .y 25252 3) (run .y 25262 4))) (.y (run .y 25268 11) (.y (run .y 25281 31) (run .y 25314 64)))) (.y (.y (run .y 25448 27) (.y (run .y 25477 24) (run .y 25516 21))) (.y (.y (run .y 25544 4) (run .y 25550 72)) (.y (run .y 25624 51) (.x (.leaf 51368) (.leaf 51369))))))

private def block612 : Plan :=
  (.x (.y (.leaf 363) (.x (.x (run .x 26397 33) (.leaf 26441)) (.x (run .x 26443 36) (.leaf 41613)))) (.y (.leaf 364) (.x (.x (run .x 21986 4) (run .x 21992 17)) (.x (run .x 22012 2) (.x (run .x 22029 33) (.y (.leaf 63526) (.leaf 63527)))))))

private def block613 : Plan :=
  (.x (.y (.leaf 365) (.x (.x (run .x 18873 13) (run .x 18894 2)) (.x (run .x 18901 33) (.y (.leaf 28745) (.x (.leaf 54956) (.leaf 60271)))))) (.x (.y (.leaf 366) (.x (run .x 16559 23) (.x (run .x 16584 16) (run .x 16602 3)))) (.y (run .y 2350 5) (.x (.leaf 4356) (.y (.leaf 5104) (.x (run .x 29746 4) (.leaf 35909)))))))

private def block614 : Plan :=
  (.x (.y (.leaf 66) block608) (.x (.y (.leaf 67) block610) (.y (.x (.leaf 70) block611) (.x (.x (.y (.leaf 362) (.x (run .x 32773 27) (run .x 32802 61))) block612) block613))))

private def block615 : Plan :=
  (.x (.y (.leaf 11) (.x (.x block579 (.x block580 block581)) (.x (.x block582 block583) (.x block584 block585)))) (.y (.x (.leaf 13) block595) (.x (.x (.y (.leaf 61) block602) (.y (.leaf 62) (.x block603 block606))) block614)))

private def block616 : Plan :=
  (.x (.y (.leaf 3) (.x block534 (.x (.x (.y (.leaf 31) block514) (.y (.leaf 32) block517)) block535))) (.y (.x (.leaf 4) (.y block578 (.y (.x (.leaf 22) block553) block577))) (.x (.leaf 10) block615)))

private def block617 : Plan :=
  (.x (.y (.leaf 1) (.x (.x (.y (.leaf 6) block28) (.y (.leaf 7) (.x (.leaf 16) (.x (.y (.leaf 17) block41) block53)))) block434)) (.y (.x (.leaf 2) (.y (.leaf 5) (.x block449 (.y (.x (.leaf 18) (.y block453 (.y block454 block456))) block471)))) block616))

private def layout : Plan := (.y (.leaf 0) block617)

set_option maxRecDepth 140000 in
set_option maxHeartbeats 24000000 in
private theorem checks :
    layout.bounds.width ≤ grid ∧ layout.bounds.height ≤ grid ∧ layout.bounds.mask = 2^65535-1 := by
  decide +kernel

theorem prefixes_through_65535 {n : ℕ} (hn : n ≤ 65535) : RectangleLimit.PrefixFits n :=
  Plan.prefix checks hn

/-- Attach the remaining shelves to the right and top edges of the exact-square prefix. -/
theorem square_after_65535 :
    ∃ c : Mathoverflow34145.Configuration, (∀ n, (c.rect n).toSet ⊆
      Set.Icc (0 : ℝ) (65537/65536) ×ˢ Set.Icc (0 : ℝ) (65537/65536)) ∧ c.IsPacking := by
  have h : RectangleLimit.PrefixFits (2^16-1) := prefixes_through_65535 (by decide)
  convert RectangleStrip.square_of_dyadic_prefix 16 h using 1
  norm_num

end RectangleExtend
