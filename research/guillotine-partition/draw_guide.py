"""Draw the review copy of the Vol Case panel-saw guide. Requires ReportLab."""

from reportlab.lib.colors import HexColor
from reportlab.lib.pagesizes import letter
from reportlab.pdfgen import canvas

from verify import ROOT, load, replay


INK = "#172D34"
TEAL = "#00685F"
MUTED = "#475D60"
LINE = "#A8B9B6"
PAPER = "#FFFFFF"
PALE = "#EAF1EE"
RUST = "#963619"
WARM = "#FFE2C7"
example = load(ROOT / "author_example.json")
witness = {**load(ROOT / "search" / "symmetric-37.json"), "sheet": [0, 0, 16, 16]}
plan = load(ROOT / "three-piece-plan.json")
assert replay(example) == [2, 1, 1, 1, 1]
counts = replay({**witness, **plan})
assert counts[0] == 3 and counts.count(2) == 16 and counts.count(1) == 20 and len(plan["cuts"]) == 54
OUT = ROOT / "panel-saw-guide.pdf"
c = canvas.Canvas(str(OUT), pagesize=letter, pageCompression=1)
c.setTitle("Vol Case | Panel saw cutting guide")
c.setAuthor("Vol Case investigation")


def text(x, y, value, size=11, color=INK, font="Helvetica", where="left"):
    c.setFont(font, size)
    c.setFillColor(HexColor(color))
    getattr(c, {"left": "drawString", "right": "drawRightString", "center": "drawCentredString"}[where])(x, y, str(value))


def rect(x, y, w, h, fill, edge=None, weight=1):
    c.setFillColor(HexColor(fill))
    if edge:
        c.setStrokeColor(HexColor(edge))
        c.setLineWidth(weight)
    c.rect(x, y, w, h, fill=1, stroke=int(bool(edge)))


def line(x, y, X, Y, color=LINE, weight=1):
    c.setStrokeColor(HexColor(color))
    c.setLineWidth(weight)
    c.line(x, y, X, Y)


def header(section, title, subtitle):
    text(38, 751, "VOL CASE", 12, TEAL, "Helvetica-Bold")
    text(574, 751, section.upper(), 9, MUTED, "Helvetica", "right")
    line(38, 737, 574, 737)
    text(38, 696, title, 28, INK, "Helvetica-Bold")
    text(38, 669, subtitle, 11.5)


def footer(n):
    line(38, 42, 574, 42)
    text(38, 26, "PANEL SAW   /   MO-379390", 8, MUTED)
    text(574, 26, str(n) + " / 4", 8, MUTED, where="right")
    c.showPage()


def taxa(x, y, s, w, h, xs, ys):
    for i in xs:
        line(x+i*s, y-4, x+i*s, y)
        text(x+i*s, y-16, i, 8.5, MUTED, where="center")
    for j in ys:
        line(x-4, y+j*s, x, y+j*s)
        text(x-8, y+j*s-3, j, 8.5, MUTED, where="right")


header("Original question / cut order", "Five cuts release five panels",
       "The first cut divides cyan. The next four follow seams on the indicated piece.")
x, y, s = 72, 374, 22
palette = ["#7FF4F4", "#7DF772", "#FFF882", "#FFB56D", "#F788ED"]
for i, (a, b, u, v) in enumerate(example["panels"]):
    rect(x+a*s, y+b*s, (u-a)*s, (v-b)*s, palette[i], INK, 0.8)
    px, py = (a+u)/2, (b+v)/2
    if i == 0:
        px = 5.9
    text(x+px*s, y+py*s-3, example["names"][i].upper(), 9, INK, "Helvetica-Bold", "center")
taxa(x, y, s, 13, 11, [0, 3, 10, 13], [0, 3, 8, 11])
labels = [(3, 5), (11.7, 3), (1.4, 8), (10, 9.3), (7.7, 8)]
for i, (box, axis, t) in enumerate(example["cuts"]):
    a, b, u, v = box
    if axis == "x":
        line(x+t*s, y+b*s, x+t*s, y+v*s, INK, 2.5)
    else:
        line(x+a*s, y+t*s, x+u*s, y+t*s, INK, 2.5)
    lx, ly = labels[i]
    c.setFillColor(HexColor(INK))
    c.circle(x+lx*s, y+ly*s, 8.5, fill=1, stroke=0)
    text(x+lx*s, y+ly*s-3.2, i+1, 9, PAPER, "Helvetica-Bold", "center")
text(391, 583, "13 x 11 units", 16, TEAL, "Helvetica-Bold")
for i, ln in enumerate(["Coordinates start at the", "lower-left of the sheet.", "Measure x to the right", "and y upward."]):
    text(391, 556-15*i, ln, 11, MUTED)
for i, ln in enumerate(["Cuts have zero width in", "this geometric model."]):
    text(391, 473-15*i, ln, 11, MUTED)
text(38, 321, "Cut order", 16, INK, "Helvetica-Bold")
steps = [
    ("x = 3", "Cut vertically through the full sheet, splitting the cyan panel."),
    ("y = 3", "Cut the right piece horizontally to release yellow."),
    ("y = 8", "Cut the left strip horizontally to separate orange from cyan."),
    ("x = 10", "Cut the upper-right piece vertically to release green."),
    ("y = 8", "Separate magenta from the remaining piece of cyan."),
]
for i, (at, step) in enumerate(steps):
    yy = 297-29*i
    line(38, yy-10, 574, yy-10, "#DDE6E3", 0.5)
    text(39, yy, i+1, 11, TEAL, "Helvetica-Bold")
    text(65, yy, at, 10, INK, "Courier-Bold")
    text(146, yy, step, 10.5)
text(38, 139, "Six final pieces", 13, TEAL, "Helvetica-Bold")
text(38, 119, "Cyan yields two pieces. Green, yellow, orange and magenta each stay whole.", 11)
text(38, 82, "Drawing adapted from Erel Segal-Halevi, MathOverflow question 379390.", 9, MUTED)
text(38, 67, "Proportional dimensions and labels added. Adapted drawing licensed CC BY-SA 4.0.", 9, MUTED)
c.linkURL("https://mathoverflow.net/questions/379390", (38,79,360,93), relative=0)
c.linkURL("https://creativecommons.org/licenses/by-sa/4.0/", (38,63,410,76), relative=0)
footer(1)

header("Counterexample / first cuts", "A sheet that forces a third piece",
       "This 16 x 16 sheet has 37 panels. Every sequence that separates them splits one twice.")
x, y, s = 113, 245, 23.5
for i, (a, b, u, v) in enumerate(witness["panels"], 1):
    fill = WARM if i == 1 else (PALE if (u-a)*(v-b) == 1 else "#F9FBFA")
    rect(x+a*s, y+b*s, (u-a)*s, (v-b)*s, fill, INK, 0.9)
    text(x+(a+u)*s/2, y+(b+v)*s/2-3,
         i, 10, RUST if i == 1 else INK, "Helvetica-Bold", "center")
taxa(x, y, s, 16, 16, range(17), range(17))
text(38, 199, "What happens after the first cut?", 15, INK, "Helvetica-Bold")
for i, (pos, verdict) in enumerate([
    ("Up to 7", "Only the low-coordinate piece can be finished within budget."),
    ("Between 7 and 9", "Each side independently forces a third fragment."),
    ("9 and above", "Only the high-coordinate piece can be finished within budget."),
]):
    yy = 175-20*i
    text(39, yy, pos, 10.5, TEAL, "Helvetica-Bold")
    text(148, yy, verdict, 10.5)
text(38, 107, "Measure the interior cut from the left or bottom edge. The low side is left or below.", 10)
text(38, 90, "Both directions and all positions between the marks are included.", 10)
text(38, 65, "Page 4 gives a working sequence when panel 1 (shaded) may end in three pieces.", 10, RUST)
footer(2)

header("Counterexample / one blocked piece", "How a workpiece gets stuck",
       "Follow these three legal cuts on the numbered sheet. Keep the piece named at each step.")
for j, (tag, action) in enumerate([
    ("1", "Cut at x = 8. Keep the left half."),
    ("2", "Cut that half at x = 1. Keep the piece to the right."),
    ("3", "Cut that piece at y = 4. Keep the piece above."),
]):
    yy = 640-j*20
    text(40, yy, tag, 10.5, TEAL, "Helvetica-Bold")
    text(64, yy, action, 11)
box = (1, 4, 8, 16)
x, y, s = 75, 230, 27.5
for i, (a, b, u, v) in enumerate(witness["panels"], 1):
    a,b,u,v = max(a,box[0]),max(b,box[1]),min(u,box[2]),min(v,box[3])
    if a >= u or b >= v:
        continue
    xx, yy = x+(a-1)*s, y+(b-4)*s
    locked = i in (7, 17, 26, 37)
    rect(xx, yy, (u-a)*s, (v-b)*s, WARM if locked else "#F9FBFA", INK, 0.9)
    text(xx+(u-a)*s/2, yy+(v-b)*s/2-3, i, 10, RUST if locked else MUTED,
         "Helvetica-Bold" if locked else "Helvetica", "center")
for at in range(1, 9):
    text(x+(at-1)*s, y-15, at, 8.5, MUTED, where="center")
for at in range(4, 17):
    text(x-8, y+(at-4)*s-3, at, 8.5, MUTED, where="right")
text(299, 525, "Try a vertical cut", 15, TEAL, "Helvetica-Bold")
for j, ln in enumerate(["Panel 7 blocks x between 1 and 3.", "Panel 37 blocks x between 2 and 8.", "The intervals overlap, so no position", "inside this piece is free."]):
    text(299, 502-j*15, ln, 10.5)
text(299, 412, "Try a horizontal cut", 15, TEAL, "Helvetica-Bold")
for j, ln in enumerate(["Panel 7 blocks y from 4 to 8,", "panel 17 from 6 to 10, and panel 26", "from 9 to 16. Their interiors cover", "every height inside the piece."]):
    text(299, 389-j*15, ln, 10.5)
text(299, 293, "Shaded panels were already split.", 12, RUST, "Helvetica-Bold")
text(299, 272, "Cross one again and it has three pieces.", 10.5)
text(38, 174, "Why other first cuts also fail", 15, INK, "Helvetica-Bold")
for j, ln in enumerate(["This drawing follows one branch. The exhaustive proof applies the same rule to every branch.",
                        "For each possible cut, it checks whether a previously split panel crosses the cut. If the cut is",
                        "legal, both children must be finishable. Each child is smaller, so the check ends after finitely",
                        "many workpieces. The first-cut outcomes are on page 2."]):
    text(38, 151-j*15, ln, 10.5)
footer(3)

header("Cut list / 16 x 16 sheet", "A working three-piece allowance",
       "Panel 1 yields three pieces, 16 panels yield two each, and 20 panels stay whole.")
text(38, 643, "Find the current piece by its original x and y ranges. Left and bottom refer to its own edges.", 10)
text(38, 626, "V cuts vertically at the distance shown from its left edge. H cuts horizontally up from its bottom.", 10)
row = 19
for col, xx in enumerate([38, 319]):
    rect(xx, 590, 255, 21, TEAL)
    for off, label in [(7, "#"), (35, "x range"), (92, "y range"), (154, "Cut / offset")]:
        text(xx+off, 597, label, 8.7, PAPER, "Helvetica-Bold")
    for j in range(27):
        k = col*27+j
        (a,b,u,v), axis, t = plan["cuts"][k]
        yy = 577-j*row
        if j % 2 == 0:
            rect(xx, yy-5, 255, 18, PALE)
        if k+1 in (2, 6):
            rect(xx, yy-5, 255, 18, WARM)
        for off, value in [(7,str(k+1)), (35,f"{a}-{u}"), (92,f"{b}-{v}"),
                           (154, ("V   " if axis == "x" else "H   ")+str(t-(a if axis == "x" else b)))]:
            text(xx+off, yy, value, 10, INK, "Courier-Bold" if off == 154 else "Courier")
text(38, 60, "Cuts 2 and 6 (shaded) divide panel 1. Finish the left column before starting the right.", 10, RUST)
footer(4)
c.save()
print(OUT)
