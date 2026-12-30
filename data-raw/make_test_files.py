"""Makes the test files. Every county, count and name here is invented.

    pip install openpyxl msoffcrypto-tool
    python data-raw/make_test_files.py
"""
import io
from pathlib import Path

import msoffcrypto
import openpyxl

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "tests" / "testthat" / "fixtures"
EXAMPLES = ROOT / "inst" / "extdata" / "yearly"
PASSWORD = "test-only"
PCT, COUNT = "Vaccinated (%)", "Number of Patients"
COUNTY, STATE = "County of Residence", "State of Residence"
ENDS = ["Total", "None of the above"]


def save(name, table, measure, session_id=False, lock=True, dates="1/1/2018 - 12/31/2020", folder=OUT):
    rows = [["Session Title", "Made-up session"]]
    if session_id:
        rows.append(["Session ID", 12345])
    rows += [
        ["Data Model", "Patients"],
        ["Population Base", "All Patients"],
        ["Population Criteria Filters: patients must meet all of these.", "Age: 5 to 6", "Seen: yes"],
        ["Session Date Range", dates],
        ["Measure", measure + "  "],
        ["Export User", "Test Person"],
        ["Date of Export", "2/3/2026"],
        [],
        [],
    ]
    book = openpyxl.Workbook()
    for r, row in enumerate(rows + table, 1):
        for c, value in enumerate(row, 1):
            if value is not None:
                book.active.cell(r, c, value)
    plain = io.BytesIO()
    book.save(plain)
    plain.seek(0)
    with open(folder / f"{name}.xlsx", "wb") as out:
        if lock:
            msoffcrypto.OfficeFile(plain).encrypt(PASSWORD, out)
        else:
            out.write(plain.read())


LAYOUTS = {
    "one_slice": ([[None, COUNT], [COUNTY], ["MAPLE, GA", 120], ["CEDAR, AL", 45], ["Total", 165]], COUNT),
    "slice_by_year": ([[None, 2018, 2019, 2020], [STATE], ["Georgia", "91.5%", "92%", "93.25%"],
                       ["Alabama", "80%", "81.1%", "82%"]], PCT),
    "two_slices": ([[STATE, "Georgia", "Alabama", "Total"], ["Patient Legal Sex"],
                    ["Female", 60, 20, 80], ["Male", 50, 30, 80]], COUNT),
    # The first label has a line break before its year, as some exports do.
    "year_turned": ([[COUNTY, "MAPLE, GA", "CEDAR, AL"] + ENDS, ["Year"],
                     ["Jan 1 \u2013 Dec 31\n2018", 100, 40, 140, 3], ["Jan 1 \u2013 Dec 312019", 110, 41, 151, 4]], COUNT),
    "quarter_turned": ([[None, COUNTY, "MAPLE, GA", "CEDAR, AL"], ["Year", "Quarter"],
                        [2025, "Jan 1 \u2013 Mar 31", "90%", "80%"], [None, "Apr 1 \u2013 Jun 30", "91%", "81%"],
                        [2026, "Jan 1 \u2013 Mar 31", "92%", "82%"]], PCT),
    "single_turned": ([[COUNTY, "MAPLE, GA", "CEDAR, AL"], [], [PCT, "90.5%", "80%"]], PCT),
}

OUT.mkdir(parents=True, exist_ok=True)
for name, (table, measure) in LAYOUTS.items():
    save(name, table, measure)
    save(name + "_id", table, measure, session_id=True)

# Some real exports word the measure differently above the values.
save("one_slice_wording", [[None, "Percentage with Vaccine: Made-up (%)"], [COUNTY], ["MAPLE, GA", "90.5%"],
                           ["CEDAR, AL", None], ["Total", "85.25%"]], PCT, lock=False)
save("extra_year", [[None, 2018, 2019, 2020, 2021], [STATE], ["Georgia", "91.5%", "92%", "93.25%", "94%"]], PCT)
save("masked", [[COUNTY, "MAPLE, GA", "CEDAR, AL"], ["Year"], ["Jan 1 \u2013 Dec 312018", 100, "10 or fewer"],
                ["Jan 1 \u2013 Dec 312019", "10 or fewer", 0]], COUNT)
save("blank_percent", [[None, COUNTY, "MAPLE, GA", "CEDAR, AL"], ["Year", "Quarter"],
                       [2025, "Jan 1 \u2013 Mar 31", "90%", None], [None, "Apr 1 \u2013 Jun 30", None, "81%"]], PCT)
# With a slice beside the quarter, the quarter is written only once.
save("quarter_and_slice", [[None, None, None, PCT], ["Year", "Quarter", COUNTY],
                           [2025, "Jan 1 \u2013 Mar 31", "MAPLE, GA", "90%"], [None, None, "CEDAR, AL", "80%"],
                           [None, None, "Total", "85%"],
                           [None, "Apr 1 \u2013 Jun 30", "MAPLE, GA", "91%"], [None, None, "CEDAR, AL", None],
                           [None, None, "Total", "86%"],
                           [2026, "Jan 1 \u2013 Mar 31", "MAPLE, GA", "92%"], [None, None, "CEDAR, AL", "82%"],
                           [None, None, "Total", "87%"]], PCT, dates="1/1/2025 - 3/31/2026")
save("unknown_layout", [[None, "Visits", "Patients"], [COUNTY], ["MAPLE, GA", 12, 34]], COUNT)
save("bad_cell", [[None, COUNT], [COUNTY], ["MAPLE, GA", 120], ["CEDAR, AL", "secret-ish"]], COUNT)
# The same slices as two_slices, but the other way round.
save("two_slices_swapped", [["Patient Legal Sex", "Female", "Male"], [STATE], ["Florida", 15, 25]], COUNT, lock=False)
# Two batches with different counties, as real batches have. Each has its own Total.
save("batch_1", [[COUNTY, "MAPLE, GA"] + ENDS, ["Year"], ["Jan 1 \u2013 Dec 312018", 100, 300, 200]], COUNT)
save("batch_2", [[COUNTY, "CEDAR, AL"] + ENDS, ["Year"], ["Jan 1 \u2013 Dec 312018", "10 or fewer", 300, 295]], COUNT)
# Slicer Dicer adds a note to the total when some rows are not displayed.
NOTE = "Total: Total includes all data, including data from rows not currently displayed."
save("total_note", [[None, 2022, 2023], ["Patient Race"], ["White", 60, 70], ["Asian", 30, "10 or fewer"],
                    ["None of the above", 25, 20], [NOTE, 100, 90]], COUNT)
save("total_note_top", [["Patient Race", "White", "Asian", NOTE], ["Patient Legal Sex"], ["Female", 60, 20, 75],
                        [NOTE, 90, 40, 120]], COUNT)
save("no_password", [[None, COUNT], [COUNTY], ["BIRCH, TN", 77]], COUNT, lock=False,
     dates="1/1/2022 - 12/31/2024 (Based On Arrival Date)")
(OUT / "not_a_workbook.xlsx").write_text("This is not a workbook.\n")

# The example folder used in the help pages and vignette
EXAMPLES.mkdir(parents=True, exist_ok=True)
years = [f"Jan 1 \u2013 Dec 31{y}" for y in (2018, 2019, 2020)]
few = "10 or fewer"
save("yearly_1", [[COUNTY, "MAPLE, GA", "BIRCH, GA", "WILLOW, GA"] + ENDS, ["Year"],
                  [years[0], 412, 35, few, 1650, 1190], [years[1], 430, 28, few, 1702, 1236],
                  [years[2], 398, few, 14, 1588, 1169]], COUNT, folder=EXAMPLES)
save("yearly_2", [[COUNTY, "CEDAR, AL", "ASPEN, AL"] + ENDS, ["Year"],
                  [years[0], 187, few, 1650, 1457], [years[1], 201, 16, 1702, 1485],
                  [years[2], 176, 0, 1588, 1412]], COUNT, folder=EXAMPLES)
