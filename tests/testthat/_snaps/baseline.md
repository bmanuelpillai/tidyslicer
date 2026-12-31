# read_cells() is unchanged

    Code
      writeLines(show_each(readable, function(f) read_cells(f, "test-only")))
    Output
      ## one_slice
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Data Model" | NA
      3 | 1 | "string" | "Population Base" | NA
      4 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      5 | 1 | "string" | "Session Date Range" | NA
      6 | 1 | "string" | "Measure" | NA
      7 | 1 | "string" | "Export User" | NA
      8 | 1 | "string" | "Date of Export" | NA
      12 | 1 | "string" | "County of Residence" | NA
      13 | 1 | "string" | "MAPLE, GA" | NA
      14 | 1 | "string" | "CEDAR, AL" | NA
      15 | 1 | "string" | "Total" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "string" | "Patients" | NA
      3 | 2 | "string" | "All Patients" | NA
      4 | 2 | "string" | "Age: 5 to 6" | NA
      5 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      6 | 2 | "string" | "Number of Patients  " | NA
      7 | 2 | "string" | "Test Person" | NA
      8 | 2 | "string" | "2/3/2026" | NA
      11 | 2 | "string" | "Number of Patients" | NA
      13 | 2 | "number" | "120" | 120
      14 | 2 | "number" | "45" | 45
      15 | 2 | "number" | "165" | 165
      4 | 3 | "string" | "Seen: yes" | NA
      
      ## one_slice_id
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Session ID" | NA
      3 | 1 | "string" | "Data Model" | NA
      4 | 1 | "string" | "Population Base" | NA
      5 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      6 | 1 | "string" | "Session Date Range" | NA
      7 | 1 | "string" | "Measure" | NA
      8 | 1 | "string" | "Export User" | NA
      9 | 1 | "string" | "Date of Export" | NA
      13 | 1 | "string" | "County of Residence" | NA
      14 | 1 | "string" | "MAPLE, GA" | NA
      15 | 1 | "string" | "CEDAR, AL" | NA
      16 | 1 | "string" | "Total" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "number" | "12345" | 12345
      3 | 2 | "string" | "Patients" | NA
      4 | 2 | "string" | "All Patients" | NA
      5 | 2 | "string" | "Age: 5 to 6" | NA
      6 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      7 | 2 | "string" | "Number of Patients  " | NA
      8 | 2 | "string" | "Test Person" | NA
      9 | 2 | "string" | "2/3/2026" | NA
      12 | 2 | "string" | "Number of Patients" | NA
      14 | 2 | "number" | "120" | 120
      15 | 2 | "number" | "45" | 45
      16 | 2 | "number" | "165" | 165
      5 | 3 | "string" | "Seen: yes" | NA
      
      ## slice_by_year
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Data Model" | NA
      3 | 1 | "string" | "Population Base" | NA
      4 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      5 | 1 | "string" | "Session Date Range" | NA
      6 | 1 | "string" | "Measure" | NA
      7 | 1 | "string" | "Export User" | NA
      8 | 1 | "string" | "Date of Export" | NA
      12 | 1 | "string" | "State of Residence" | NA
      13 | 1 | "string" | "Georgia" | NA
      14 | 1 | "string" | "Alabama" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "string" | "Patients" | NA
      3 | 2 | "string" | "All Patients" | NA
      4 | 2 | "string" | "Age: 5 to 6" | NA
      5 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      6 | 2 | "string" | "Vaccinated (%)  " | NA
      7 | 2 | "string" | "Test Person" | NA
      8 | 2 | "string" | "2/3/2026" | NA
      11 | 2 | "number" | "2018" | 2018
      13 | 2 | "string" | "91.5%" | NA
      14 | 2 | "string" | "80%" | NA
      4 | 3 | "string" | "Seen: yes" | NA
      11 | 3 | "number" | "2019" | 2019
      13 | 3 | "string" | "92%" | NA
      14 | 3 | "string" | "81.1%" | NA
      11 | 4 | "number" | "2020" | 2020
      13 | 4 | "string" | "93.25%" | NA
      14 | 4 | "string" | "82%" | NA
      
      ## slice_by_year_id
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Session ID" | NA
      3 | 1 | "string" | "Data Model" | NA
      4 | 1 | "string" | "Population Base" | NA
      5 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      6 | 1 | "string" | "Session Date Range" | NA
      7 | 1 | "string" | "Measure" | NA
      8 | 1 | "string" | "Export User" | NA
      9 | 1 | "string" | "Date of Export" | NA
      13 | 1 | "string" | "State of Residence" | NA
      14 | 1 | "string" | "Georgia" | NA
      15 | 1 | "string" | "Alabama" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "number" | "12345" | 12345
      3 | 2 | "string" | "Patients" | NA
      4 | 2 | "string" | "All Patients" | NA
      5 | 2 | "string" | "Age: 5 to 6" | NA
      6 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      7 | 2 | "string" | "Vaccinated (%)  " | NA
      8 | 2 | "string" | "Test Person" | NA
      9 | 2 | "string" | "2/3/2026" | NA
      12 | 2 | "number" | "2018" | 2018
      14 | 2 | "string" | "91.5%" | NA
      15 | 2 | "string" | "80%" | NA
      5 | 3 | "string" | "Seen: yes" | NA
      12 | 3 | "number" | "2019" | 2019
      14 | 3 | "string" | "92%" | NA
      15 | 3 | "string" | "81.1%" | NA
      12 | 4 | "number" | "2020" | 2020
      14 | 4 | "string" | "93.25%" | NA
      15 | 4 | "string" | "82%" | NA
      
      ## two_slices
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Data Model" | NA
      3 | 1 | "string" | "Population Base" | NA
      4 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      5 | 1 | "string" | "Session Date Range" | NA
      6 | 1 | "string" | "Measure" | NA
      7 | 1 | "string" | "Export User" | NA
      8 | 1 | "string" | "Date of Export" | NA
      11 | 1 | "string" | "State of Residence" | NA
      12 | 1 | "string" | "Patient Legal Sex" | NA
      13 | 1 | "string" | "Female" | NA
      14 | 1 | "string" | "Male" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "string" | "Patients" | NA
      3 | 2 | "string" | "All Patients" | NA
      4 | 2 | "string" | "Age: 5 to 6" | NA
      5 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      6 | 2 | "string" | "Number of Patients  " | NA
      7 | 2 | "string" | "Test Person" | NA
      8 | 2 | "string" | "2/3/2026" | NA
      11 | 2 | "string" | "Georgia" | NA
      13 | 2 | "number" | "60" | 60
      14 | 2 | "number" | "50" | 50
      4 | 3 | "string" | "Seen: yes" | NA
      11 | 3 | "string" | "Alabama" | NA
      13 | 3 | "number" | "20" | 20
      14 | 3 | "number" | "30" | 30
      11 | 4 | "string" | "Total" | NA
      13 | 4 | "number" | "80" | 80
      14 | 4 | "number" | "80" | 80
      
      ## two_slices_id
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Session ID" | NA
      3 | 1 | "string" | "Data Model" | NA
      4 | 1 | "string" | "Population Base" | NA
      5 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      6 | 1 | "string" | "Session Date Range" | NA
      7 | 1 | "string" | "Measure" | NA
      8 | 1 | "string" | "Export User" | NA
      9 | 1 | "string" | "Date of Export" | NA
      12 | 1 | "string" | "State of Residence" | NA
      13 | 1 | "string" | "Patient Legal Sex" | NA
      14 | 1 | "string" | "Female" | NA
      15 | 1 | "string" | "Male" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "number" | "12345" | 12345
      3 | 2 | "string" | "Patients" | NA
      4 | 2 | "string" | "All Patients" | NA
      5 | 2 | "string" | "Age: 5 to 6" | NA
      6 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      7 | 2 | "string" | "Number of Patients  " | NA
      8 | 2 | "string" | "Test Person" | NA
      9 | 2 | "string" | "2/3/2026" | NA
      12 | 2 | "string" | "Georgia" | NA
      14 | 2 | "number" | "60" | 60
      15 | 2 | "number" | "50" | 50
      5 | 3 | "string" | "Seen: yes" | NA
      12 | 3 | "string" | "Alabama" | NA
      14 | 3 | "number" | "20" | 20
      15 | 3 | "number" | "30" | 30
      12 | 4 | "string" | "Total" | NA
      14 | 4 | "number" | "80" | 80
      15 | 4 | "number" | "80" | 80
      
      ## year_turned
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Data Model" | NA
      3 | 1 | "string" | "Population Base" | NA
      4 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      5 | 1 | "string" | "Session Date Range" | NA
      6 | 1 | "string" | "Measure" | NA
      7 | 1 | "string" | "Export User" | NA
      8 | 1 | "string" | "Date of Export" | NA
      11 | 1 | "string" | "County of Residence" | NA
      12 | 1 | "string" | "Year" | NA
      13 | 1 | "string" | "Jan 1 – Dec 31\n2018" | NA
      14 | 1 | "string" | "Jan 1 – Dec 312019" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "string" | "Patients" | NA
      3 | 2 | "string" | "All Patients" | NA
      4 | 2 | "string" | "Age: 5 to 6" | NA
      5 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      6 | 2 | "string" | "Number of Patients  " | NA
      7 | 2 | "string" | "Test Person" | NA
      8 | 2 | "string" | "2/3/2026" | NA
      11 | 2 | "string" | "MAPLE, GA" | NA
      13 | 2 | "number" | "100" | 100
      14 | 2 | "number" | "110" | 110
      4 | 3 | "string" | "Seen: yes" | NA
      11 | 3 | "string" | "CEDAR, AL" | NA
      13 | 3 | "number" | "40" | 40
      14 | 3 | "number" | "41" | 41
      11 | 4 | "string" | "Total" | NA
      13 | 4 | "number" | "140" | 140
      14 | 4 | "number" | "151" | 151
      11 | 5 | "string" | "None of the above" | NA
      13 | 5 | "number" | "3" | 3
      14 | 5 | "number" | "4" | 4
      
      ## year_turned_id
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Session ID" | NA
      3 | 1 | "string" | "Data Model" | NA
      4 | 1 | "string" | "Population Base" | NA
      5 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      6 | 1 | "string" | "Session Date Range" | NA
      7 | 1 | "string" | "Measure" | NA
      8 | 1 | "string" | "Export User" | NA
      9 | 1 | "string" | "Date of Export" | NA
      12 | 1 | "string" | "County of Residence" | NA
      13 | 1 | "string" | "Year" | NA
      14 | 1 | "string" | "Jan 1 – Dec 31\n2018" | NA
      15 | 1 | "string" | "Jan 1 – Dec 312019" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "number" | "12345" | 12345
      3 | 2 | "string" | "Patients" | NA
      4 | 2 | "string" | "All Patients" | NA
      5 | 2 | "string" | "Age: 5 to 6" | NA
      6 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      7 | 2 | "string" | "Number of Patients  " | NA
      8 | 2 | "string" | "Test Person" | NA
      9 | 2 | "string" | "2/3/2026" | NA
      12 | 2 | "string" | "MAPLE, GA" | NA
      14 | 2 | "number" | "100" | 100
      15 | 2 | "number" | "110" | 110
      5 | 3 | "string" | "Seen: yes" | NA
      12 | 3 | "string" | "CEDAR, AL" | NA
      14 | 3 | "number" | "40" | 40
      15 | 3 | "number" | "41" | 41
      12 | 4 | "string" | "Total" | NA
      14 | 4 | "number" | "140" | 140
      15 | 4 | "number" | "151" | 151
      12 | 5 | "string" | "None of the above" | NA
      14 | 5 | "number" | "3" | 3
      15 | 5 | "number" | "4" | 4
      
      ## quarter_turned
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Data Model" | NA
      3 | 1 | "string" | "Population Base" | NA
      4 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      5 | 1 | "string" | "Session Date Range" | NA
      6 | 1 | "string" | "Measure" | NA
      7 | 1 | "string" | "Export User" | NA
      8 | 1 | "string" | "Date of Export" | NA
      12 | 1 | "string" | "Year" | NA
      13 | 1 | "number" | "2025" | 2025
      15 | 1 | "number" | "2026" | 2026
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "string" | "Patients" | NA
      3 | 2 | "string" | "All Patients" | NA
      4 | 2 | "string" | "Age: 5 to 6" | NA
      5 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      6 | 2 | "string" | "Vaccinated (%)  " | NA
      7 | 2 | "string" | "Test Person" | NA
      8 | 2 | "string" | "2/3/2026" | NA
      11 | 2 | "string" | "County of Residence" | NA
      12 | 2 | "string" | "Quarter" | NA
      13 | 2 | "string" | "Jan 1 – Mar 31" | NA
      14 | 2 | "string" | "Apr 1 – Jun 30" | NA
      15 | 2 | "string" | "Jan 1 – Mar 31" | NA
      4 | 3 | "string" | "Seen: yes" | NA
      11 | 3 | "string" | "MAPLE, GA" | NA
      13 | 3 | "string" | "90%" | NA
      14 | 3 | "string" | "91%" | NA
      15 | 3 | "string" | "92%" | NA
      11 | 4 | "string" | "CEDAR, AL" | NA
      13 | 4 | "string" | "80%" | NA
      14 | 4 | "string" | "81%" | NA
      15 | 4 | "string" | "82%" | NA
      
      ## quarter_turned_id
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Session ID" | NA
      3 | 1 | "string" | "Data Model" | NA
      4 | 1 | "string" | "Population Base" | NA
      5 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      6 | 1 | "string" | "Session Date Range" | NA
      7 | 1 | "string" | "Measure" | NA
      8 | 1 | "string" | "Export User" | NA
      9 | 1 | "string" | "Date of Export" | NA
      13 | 1 | "string" | "Year" | NA
      14 | 1 | "number" | "2025" | 2025
      16 | 1 | "number" | "2026" | 2026
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "number" | "12345" | 12345
      3 | 2 | "string" | "Patients" | NA
      4 | 2 | "string" | "All Patients" | NA
      5 | 2 | "string" | "Age: 5 to 6" | NA
      6 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      7 | 2 | "string" | "Vaccinated (%)  " | NA
      8 | 2 | "string" | "Test Person" | NA
      9 | 2 | "string" | "2/3/2026" | NA
      12 | 2 | "string" | "County of Residence" | NA
      13 | 2 | "string" | "Quarter" | NA
      14 | 2 | "string" | "Jan 1 – Mar 31" | NA
      15 | 2 | "string" | "Apr 1 – Jun 30" | NA
      16 | 2 | "string" | "Jan 1 – Mar 31" | NA
      5 | 3 | "string" | "Seen: yes" | NA
      12 | 3 | "string" | "MAPLE, GA" | NA
      14 | 3 | "string" | "90%" | NA
      15 | 3 | "string" | "91%" | NA
      16 | 3 | "string" | "92%" | NA
      12 | 4 | "string" | "CEDAR, AL" | NA
      14 | 4 | "string" | "80%" | NA
      15 | 4 | "string" | "81%" | NA
      16 | 4 | "string" | "82%" | NA
      
      ## single_turned
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Data Model" | NA
      3 | 1 | "string" | "Population Base" | NA
      4 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      5 | 1 | "string" | "Session Date Range" | NA
      6 | 1 | "string" | "Measure" | NA
      7 | 1 | "string" | "Export User" | NA
      8 | 1 | "string" | "Date of Export" | NA
      11 | 1 | "string" | "County of Residence" | NA
      13 | 1 | "string" | "Vaccinated (%)" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "string" | "Patients" | NA
      3 | 2 | "string" | "All Patients" | NA
      4 | 2 | "string" | "Age: 5 to 6" | NA
      5 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      6 | 2 | "string" | "Vaccinated (%)  " | NA
      7 | 2 | "string" | "Test Person" | NA
      8 | 2 | "string" | "2/3/2026" | NA
      11 | 2 | "string" | "MAPLE, GA" | NA
      13 | 2 | "string" | "90.5%" | NA
      4 | 3 | "string" | "Seen: yes" | NA
      11 | 3 | "string" | "CEDAR, AL" | NA
      13 | 3 | "string" | "80%" | NA
      
      ## single_turned_id
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Session ID" | NA
      3 | 1 | "string" | "Data Model" | NA
      4 | 1 | "string" | "Population Base" | NA
      5 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      6 | 1 | "string" | "Session Date Range" | NA
      7 | 1 | "string" | "Measure" | NA
      8 | 1 | "string" | "Export User" | NA
      9 | 1 | "string" | "Date of Export" | NA
      12 | 1 | "string" | "County of Residence" | NA
      14 | 1 | "string" | "Vaccinated (%)" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "number" | "12345" | 12345
      3 | 2 | "string" | "Patients" | NA
      4 | 2 | "string" | "All Patients" | NA
      5 | 2 | "string" | "Age: 5 to 6" | NA
      6 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      7 | 2 | "string" | "Vaccinated (%)  " | NA
      8 | 2 | "string" | "Test Person" | NA
      9 | 2 | "string" | "2/3/2026" | NA
      12 | 2 | "string" | "MAPLE, GA" | NA
      14 | 2 | "string" | "90.5%" | NA
      5 | 3 | "string" | "Seen: yes" | NA
      12 | 3 | "string" | "CEDAR, AL" | NA
      14 | 3 | "string" | "80%" | NA
      
      ## extra_year
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Data Model" | NA
      3 | 1 | "string" | "Population Base" | NA
      4 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      5 | 1 | "string" | "Session Date Range" | NA
      6 | 1 | "string" | "Measure" | NA
      7 | 1 | "string" | "Export User" | NA
      8 | 1 | "string" | "Date of Export" | NA
      12 | 1 | "string" | "State of Residence" | NA
      13 | 1 | "string" | "Georgia" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "string" | "Patients" | NA
      3 | 2 | "string" | "All Patients" | NA
      4 | 2 | "string" | "Age: 5 to 6" | NA
      5 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      6 | 2 | "string" | "Vaccinated (%)  " | NA
      7 | 2 | "string" | "Test Person" | NA
      8 | 2 | "string" | "2/3/2026" | NA
      11 | 2 | "number" | "2018" | 2018
      13 | 2 | "string" | "91.5%" | NA
      4 | 3 | "string" | "Seen: yes" | NA
      11 | 3 | "number" | "2019" | 2019
      13 | 3 | "string" | "92%" | NA
      11 | 4 | "number" | "2020" | 2020
      13 | 4 | "string" | "93.25%" | NA
      11 | 5 | "number" | "2021" | 2021
      13 | 5 | "string" | "94%" | NA
      
      ## masked
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Data Model" | NA
      3 | 1 | "string" | "Population Base" | NA
      4 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      5 | 1 | "string" | "Session Date Range" | NA
      6 | 1 | "string" | "Measure" | NA
      7 | 1 | "string" | "Export User" | NA
      8 | 1 | "string" | "Date of Export" | NA
      11 | 1 | "string" | "County of Residence" | NA
      12 | 1 | "string" | "Year" | NA
      13 | 1 | "string" | "Jan 1 – Dec 312018" | NA
      14 | 1 | "string" | "Jan 1 – Dec 312019" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "string" | "Patients" | NA
      3 | 2 | "string" | "All Patients" | NA
      4 | 2 | "string" | "Age: 5 to 6" | NA
      5 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      6 | 2 | "string" | "Number of Patients  " | NA
      7 | 2 | "string" | "Test Person" | NA
      8 | 2 | "string" | "2/3/2026" | NA
      11 | 2 | "string" | "MAPLE, GA" | NA
      13 | 2 | "number" | "100" | 100
      14 | 2 | "string" | "10 or fewer" | NA
      4 | 3 | "string" | "Seen: yes" | NA
      11 | 3 | "string" | "CEDAR, AL" | NA
      13 | 3 | "string" | "10 or fewer" | NA
      14 | 3 | "number" | "0" | 0
      
      ## blank_percent
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Data Model" | NA
      3 | 1 | "string" | "Population Base" | NA
      4 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      5 | 1 | "string" | "Session Date Range" | NA
      6 | 1 | "string" | "Measure" | NA
      7 | 1 | "string" | "Export User" | NA
      8 | 1 | "string" | "Date of Export" | NA
      12 | 1 | "string" | "Year" | NA
      13 | 1 | "number" | "2025" | 2025
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "string" | "Patients" | NA
      3 | 2 | "string" | "All Patients" | NA
      4 | 2 | "string" | "Age: 5 to 6" | NA
      5 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      6 | 2 | "string" | "Vaccinated (%)  " | NA
      7 | 2 | "string" | "Test Person" | NA
      8 | 2 | "string" | "2/3/2026" | NA
      11 | 2 | "string" | "County of Residence" | NA
      12 | 2 | "string" | "Quarter" | NA
      13 | 2 | "string" | "Jan 1 – Mar 31" | NA
      14 | 2 | "string" | "Apr 1 – Jun 30" | NA
      4 | 3 | "string" | "Seen: yes" | NA
      11 | 3 | "string" | "MAPLE, GA" | NA
      13 | 3 | "string" | "90%" | NA
      11 | 4 | "string" | "CEDAR, AL" | NA
      14 | 4 | "string" | "81%" | NA
      
      ## batch_1
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Data Model" | NA
      3 | 1 | "string" | "Population Base" | NA
      4 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      5 | 1 | "string" | "Session Date Range" | NA
      6 | 1 | "string" | "Measure" | NA
      7 | 1 | "string" | "Export User" | NA
      8 | 1 | "string" | "Date of Export" | NA
      11 | 1 | "string" | "County of Residence" | NA
      12 | 1 | "string" | "Year" | NA
      13 | 1 | "string" | "Jan 1 – Dec 312018" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "string" | "Patients" | NA
      3 | 2 | "string" | "All Patients" | NA
      4 | 2 | "string" | "Age: 5 to 6" | NA
      5 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      6 | 2 | "string" | "Number of Patients  " | NA
      7 | 2 | "string" | "Test Person" | NA
      8 | 2 | "string" | "2/3/2026" | NA
      11 | 2 | "string" | "MAPLE, GA" | NA
      13 | 2 | "number" | "100" | 100
      4 | 3 | "string" | "Seen: yes" | NA
      11 | 3 | "string" | "Total" | NA
      13 | 3 | "number" | "300" | 300
      11 | 4 | "string" | "None of the above" | NA
      13 | 4 | "number" | "200" | 200
      
      ## batch_2
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Data Model" | NA
      3 | 1 | "string" | "Population Base" | NA
      4 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      5 | 1 | "string" | "Session Date Range" | NA
      6 | 1 | "string" | "Measure" | NA
      7 | 1 | "string" | "Export User" | NA
      8 | 1 | "string" | "Date of Export" | NA
      11 | 1 | "string" | "County of Residence" | NA
      12 | 1 | "string" | "Year" | NA
      13 | 1 | "string" | "Jan 1 – Dec 312018" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "string" | "Patients" | NA
      3 | 2 | "string" | "All Patients" | NA
      4 | 2 | "string" | "Age: 5 to 6" | NA
      5 | 2 | "string" | "1/1/2018 - 12/31/2020" | NA
      6 | 2 | "string" | "Number of Patients  " | NA
      7 | 2 | "string" | "Test Person" | NA
      8 | 2 | "string" | "2/3/2026" | NA
      11 | 2 | "string" | "CEDAR, AL" | NA
      13 | 2 | "string" | "10 or fewer" | NA
      4 | 3 | "string" | "Seen: yes" | NA
      11 | 3 | "string" | "Total" | NA
      13 | 3 | "number" | "300" | 300
      11 | 4 | "string" | "None of the above" | NA
      13 | 4 | "number" | "295" | 295
      
      ## no_password
      data.frame
      row <integer integer> | col <integer integer> | type <character character> | value <character character> | number <double numeric>
      1 | 1 | "string" | "Session Title" | NA
      2 | 1 | "string" | "Data Model" | NA
      3 | 1 | "string" | "Population Base" | NA
      4 | 1 | "string" | "Population Criteria Filters: patients must meet all of these." | NA
      5 | 1 | "string" | "Session Date Range" | NA
      6 | 1 | "string" | "Measure" | NA
      7 | 1 | "string" | "Export User" | NA
      8 | 1 | "string" | "Date of Export" | NA
      12 | 1 | "string" | "County of Residence" | NA
      13 | 1 | "string" | "BIRCH, TN" | NA
      1 | 2 | "string" | "Made-up session" | NA
      2 | 2 | "string" | "Patients" | NA
      3 | 2 | "string" | "All Patients" | NA
      4 | 2 | "string" | "Age: 5 to 6" | NA
      5 | 2 | "string" | "1/1/2022 - 12/31/2024 (Based On Arrival Date)" | NA
      6 | 2 | "string" | "Number of Patients  " | NA
      7 | 2 | "string" | "Test Person" | NA
      8 | 2 | "string" | "2/3/2026" | NA
      11 | 2 | "string" | "Number of Patients" | NA
      13 | 2 | "number" | "77" | 77
      4 | 3 | "string" | "Seen: yes" | NA
      

# read_slicer() is unchanged on each file

    Code
      writeLines(show_each(c(readable, unreadable), function(f) read_slicer(f,
        "test-only")))
    Message
      These periods are partly or fully outside the Session Date Range, so their numbers may not cover the whole year or quarter: 2025 Q1, 2025 Q2, 2026 Q1.
      Check them before you compare them with other periods. Files: quarter_turned.xlsx
      These periods are partly or fully outside the Session Date Range, so their numbers may not cover the whole year or quarter: 2025 Q1, 2025 Q2, 2026 Q1.
      Check them before you compare them with other periods. Files: quarter_turned_id.xlsx
      These periods are partly or fully outside the Session Date Range, so their numbers may not cover the whole year or quarter: 2021.
      Check them before you compare them with other periods. Files: extra_year.xlsx
      These periods are partly or fully outside the Session Date Range, so their numbers may not cover the whole year or quarter: 2025 Q1, 2025 Q2.
      Check them before you compare them with other periods. Files: blank_percent.xlsx
    Output
      ## one_slice
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "one_slice.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2020-12-31 | 120 | "120" | FALSE | "category"
      "one_slice.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2020-12-31 | 45 | "45" | FALSE | "category"
      "one_slice.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2020-12-31 | 165 | "165" | FALSE | "total"
      
      ## one_slice_id
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "one_slice_id.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2020-12-31 | 120 | "120" | FALSE | "category"
      "one_slice_id.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2020-12-31 | 45 | "45" | FALSE | "category"
      "one_slice_id.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2020-12-31 | 165 | "165" | FALSE | "total"
      
      ## slice_by_year
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "slice_by_year.xlsx" | "Vaccinated (%)" | "Georgia" | 2018-01-01 | 2018-12-31 | 91.5 | "91.5%" | FALSE | "category"
      "slice_by_year.xlsx" | "Vaccinated (%)" | "Georgia" | 2019-01-01 | 2019-12-31 | 92 | "92%" | FALSE | "category"
      "slice_by_year.xlsx" | "Vaccinated (%)" | "Georgia" | 2020-01-01 | 2020-12-31 | 93.25 | "93.25%" | FALSE | "category"
      "slice_by_year.xlsx" | "Vaccinated (%)" | "Alabama" | 2018-01-01 | 2018-12-31 | 80 | "80%" | FALSE | "category"
      "slice_by_year.xlsx" | "Vaccinated (%)" | "Alabama" | 2019-01-01 | 2019-12-31 | 81.1 | "81.1%" | FALSE | "category"
      "slice_by_year.xlsx" | "Vaccinated (%)" | "Alabama" | 2020-01-01 | 2020-12-31 | 82 | "82%" | FALSE | "category"
      
      ## slice_by_year_id
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "slice_by_year_id.xlsx" | "Vaccinated (%)" | "Georgia" | 2018-01-01 | 2018-12-31 | 91.5 | "91.5%" | FALSE | "category"
      "slice_by_year_id.xlsx" | "Vaccinated (%)" | "Georgia" | 2019-01-01 | 2019-12-31 | 92 | "92%" | FALSE | "category"
      "slice_by_year_id.xlsx" | "Vaccinated (%)" | "Georgia" | 2020-01-01 | 2020-12-31 | 93.25 | "93.25%" | FALSE | "category"
      "slice_by_year_id.xlsx" | "Vaccinated (%)" | "Alabama" | 2018-01-01 | 2018-12-31 | 80 | "80%" | FALSE | "category"
      "slice_by_year_id.xlsx" | "Vaccinated (%)" | "Alabama" | 2019-01-01 | 2019-12-31 | 81.1 | "81.1%" | FALSE | "category"
      "slice_by_year_id.xlsx" | "Vaccinated (%)" | "Alabama" | 2020-01-01 | 2020-12-31 | 82 | "82%" | FALSE | "category"
      
      ## two_slices
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | patient_legal_sex <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "two_slices.xlsx" | "Number of Patients" | "Female" | "Georgia" | 2018-01-01 | 2020-12-31 | 60 | "60" | FALSE | "category"
      "two_slices.xlsx" | "Number of Patients" | "Female" | "Alabama" | 2018-01-01 | 2020-12-31 | 20 | "20" | FALSE | "category"
      "two_slices.xlsx" | "Number of Patients" | "Female" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      "two_slices.xlsx" | "Number of Patients" | "Male" | "Georgia" | 2018-01-01 | 2020-12-31 | 50 | "50" | FALSE | "category"
      "two_slices.xlsx" | "Number of Patients" | "Male" | "Alabama" | 2018-01-01 | 2020-12-31 | 30 | "30" | FALSE | "category"
      "two_slices.xlsx" | "Number of Patients" | "Male" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      
      ## two_slices_id
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | patient_legal_sex <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "two_slices_id.xlsx" | "Number of Patients" | "Female" | "Georgia" | 2018-01-01 | 2020-12-31 | 60 | "60" | FALSE | "category"
      "two_slices_id.xlsx" | "Number of Patients" | "Female" | "Alabama" | 2018-01-01 | 2020-12-31 | 20 | "20" | FALSE | "category"
      "two_slices_id.xlsx" | "Number of Patients" | "Female" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      "two_slices_id.xlsx" | "Number of Patients" | "Male" | "Georgia" | 2018-01-01 | 2020-12-31 | 50 | "50" | FALSE | "category"
      "two_slices_id.xlsx" | "Number of Patients" | "Male" | "Alabama" | 2018-01-01 | 2020-12-31 | 30 | "30" | FALSE | "category"
      "two_slices_id.xlsx" | "Number of Patients" | "Male" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      
      ## year_turned
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "year_turned.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "year_turned.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | 40 | "40" | FALSE | "category"
      "year_turned.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 140 | "140" | FALSE | "total"
      "year_turned.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 3 | "3" | FALSE | "none_of_above"
      "year_turned.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | 110 | "110" | FALSE | "category"
      "year_turned.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 41 | "41" | FALSE | "category"
      "year_turned.xlsx" | "Number of Patients" | "Total" | 2019-01-01 | 2019-12-31 | 151 | "151" | FALSE | "total"
      "year_turned.xlsx" | "Number of Patients" | "None of the above" | 2019-01-01 | 2019-12-31 | 4 | "4" | FALSE | "none_of_above"
      
      ## year_turned_id
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "year_turned_id.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "year_turned_id.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | 40 | "40" | FALSE | "category"
      "year_turned_id.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 140 | "140" | FALSE | "total"
      "year_turned_id.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 3 | "3" | FALSE | "none_of_above"
      "year_turned_id.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | 110 | "110" | FALSE | "category"
      "year_turned_id.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 41 | "41" | FALSE | "category"
      "year_turned_id.xlsx" | "Number of Patients" | "Total" | 2019-01-01 | 2019-12-31 | 151 | "151" | FALSE | "total"
      "year_turned_id.xlsx" | "Number of Patients" | "None of the above" | 2019-01-01 | 2019-12-31 | 4 | "4" | FALSE | "none_of_above"
      
      ## quarter_turned
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "quarter_turned.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-01-01 | 2025-03-31 | 90 | "90%" | FALSE | "category"
      "quarter_turned.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-01-01 | 2025-03-31 | 80 | "80%" | FALSE | "category"
      "quarter_turned.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-04-01 | 2025-06-30 | 91 | "91%" | FALSE | "category"
      "quarter_turned.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-04-01 | 2025-06-30 | 81 | "81%" | FALSE | "category"
      "quarter_turned.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2026-01-01 | 2026-03-31 | 92 | "92%" | FALSE | "category"
      "quarter_turned.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2026-01-01 | 2026-03-31 | 82 | "82%" | FALSE | "category"
      
      ## quarter_turned_id
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "quarter_turned_id.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-01-01 | 2025-03-31 | 90 | "90%" | FALSE | "category"
      "quarter_turned_id.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-01-01 | 2025-03-31 | 80 | "80%" | FALSE | "category"
      "quarter_turned_id.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-04-01 | 2025-06-30 | 91 | "91%" | FALSE | "category"
      "quarter_turned_id.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-04-01 | 2025-06-30 | 81 | "81%" | FALSE | "category"
      "quarter_turned_id.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2026-01-01 | 2026-03-31 | 92 | "92%" | FALSE | "category"
      "quarter_turned_id.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2026-01-01 | 2026-03-31 | 82 | "82%" | FALSE | "category"
      
      ## single_turned
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "single_turned.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2018-01-01 | 2020-12-31 | 90.5 | "90.5%" | FALSE | "category"
      "single_turned.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2018-01-01 | 2020-12-31 | 80 | "80%" | FALSE | "category"
      
      ## single_turned_id
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "single_turned_id.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2018-01-01 | 2020-12-31 | 90.5 | "90.5%" | FALSE | "category"
      "single_turned_id.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2018-01-01 | 2020-12-31 | 80 | "80%" | FALSE | "category"
      
      ## extra_year
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "extra_year.xlsx" | "Vaccinated (%)" | "Georgia" | 2018-01-01 | 2018-12-31 | 91.5 | "91.5%" | FALSE | "category"
      "extra_year.xlsx" | "Vaccinated (%)" | "Georgia" | 2019-01-01 | 2019-12-31 | 92 | "92%" | FALSE | "category"
      "extra_year.xlsx" | "Vaccinated (%)" | "Georgia" | 2020-01-01 | 2020-12-31 | 93.25 | "93.25%" | FALSE | "category"
      "extra_year.xlsx" | "Vaccinated (%)" | "Georgia" | 2021-01-01 | 2021-12-31 | 94 | "94%" | FALSE | "category"
      
      ## masked
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "masked.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "masked.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | NA | "10 or fewer" | TRUE | "category"
      "masked.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | NA | "10 or fewer" | TRUE | "category"
      "masked.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 0 | "0" | FALSE | "category"
      
      ## blank_percent
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "blank_percent.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-01-01 | 2025-03-31 | 90 | "90%" | FALSE | "category"
      "blank_percent.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-01-01 | 2025-03-31 | NA | NA | FALSE | "category"
      "blank_percent.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-04-01 | 2025-06-30 | NA | NA | FALSE | "category"
      "blank_percent.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-04-01 | 2025-06-30 | 81 | "81%" | FALSE | "category"
      
      ## batch_1
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "batch_1.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "batch_1.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "batch_1.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 200 | "200" | FALSE | "none_of_above"
      
      ## batch_2
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "batch_2.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | NA | "10 or fewer" | TRUE | "category"
      "batch_2.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "batch_2.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 295 | "295" | FALSE | "none_of_above"
      
      ## no_password
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "no_password.xlsx" | "Number of Patients" | "BIRCH, TN" | 2022-01-01 | 2024-12-31 | 77 | "77" | FALSE | "category"
      
      ## unknown_layout
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      tidyslicer could not read 1 of 1 file, so it stopped and returned nothing.
      
      unknown_layout.xlsx:
      Row 11 has several column headings, and they are not all years. This happens when a table has more than one measure.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## bad_cell
      tidyslicer_bad_cell, tidyslicer_error, error, condition
      tidyslicer could not read 1 of 1 file, so it stopped and returned nothing.
      
      bad_cell.xlsx:
      1 cell is not a number, a percentage, "10 or fewer" or blank: B14
      To fix it, open the file in Excel and look at this cell. If someone changed it, export the file again.
      
      ## not_a_workbook
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      tidyslicer could not read 1 of 1 file, so it stopped and returned nothing.
      
      not_a_workbook.xlsx:
      This file could not be opened as an Excel workbook.
      To fix it, check that it is an .xlsx file from Slicer Dicer. If it is, it may be damaged, so export it again.
      

# read_slicer() is unchanged on several files

    Code
      writeLines(unlist(shown))
    Output
      ## batches
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "batch_1.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "batch_1.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "batch_1.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 200 | "200" | FALSE | "none_of_above"
      "batch_2.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | NA | "10 or fewer" | TRUE | "category"
      "batch_2.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "batch_2.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 295 | "295" | FALSE | "none_of_above"
      
      ## same slices, other order
      tidyslicer_repeated_rows, tidyslicer_error, error, condition
      4 rows are in more than one file, so they would be counted twice: two_slices.xlsx, two_slices_id.xlsx
      Rows are the same when their measure, slices and dates all match.
      To fix it, remove the extra files, or read them one at a time. If they have different filters, give them different names, such as read_slicer(c(women = "women.xlsx", men = "men.xlsx")).
      
      ## different slices
      tidyslicer_different_slices, tidyslicer_error, error, condition
      These files have different slices, so they do not fit in one table.
      To fix it, put each group below in its own folder, and read one folder at a time.
      county_of_residence: batch_1.xlsx, batch_2.xlsx
      state_of_residence: slice_by_year.xlsx
      patient_legal_sex and state_of_residence: two_slices.xlsx
      
      ## repeats
      tidyslicer_repeated_rows, tidyslicer_error, error, condition
      4 rows are in more than one file, so they would be counted twice: year_turned.xlsx, year_turned_id.xlsx, batch_2.xlsx
      Rows are the same when their measure, slices and dates all match.
      To fix it, remove the extra files, or read them one at a time. If they have different filters, give them different names, such as read_slicer(c(women = "women.xlsx", men = "men.xlsx")).
      
      ## some unreadable
      tidyslicer_unknown_layout, tidyslicer_bad_cell, tidyslicer_not_an_export, tidyslicer_error, error, condition
      tidyslicer could not read 3 of 4 files, so it stopped and returned nothing.
      
      unknown_layout.xlsx:
      Row 11 has several column headings, and they are not all years. This happens when a table has more than one measure.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      bad_cell.xlsx:
      1 cell is not a number, a percentage, "10 or fewer" or blank: B14
      To fix it, open the file in Excel and look at this cell. If someone changed it, export the file again.
      
      not_a_workbook.xlsx:
      This file could not be opened as an Excel workbook.
      To fix it, check that it is an .xlsx file from Slicer Dicer. If it is, it may be damaged, so export it again.
      

# the parser is unchanged on damaged tables

    Code
      writeLines(unlist(shown))
    Output
      ## 1
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2018-01-01 | 2018-12-31 | 91.5 | "91.5%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2019-01-01 | 2019-12-31 | 92 | "92%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2020-01-01 | 2020-12-31 | 93.25 | "93.25%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2021-01-01 | 2021-12-31 | 94 | "94%" | FALSE | "category"
      
      ## 2
      tidyslicer_bad_cell, tidyslicer_error, error, condition
      1 cell is not a number, a percentage, "10 or fewer" or blank: D14
      To fix it, open the file in Excel and look at this cell. If someone changed it, export the file again.
      
      ## 3
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 4
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The top of the file has more than one Population Base.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 5
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2018-01-01 | 2018-12-31 | NA | NA | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2019-01-01 | 2019-12-31 | 92 | "92%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2020-01-01 | 2020-12-31 | 93.25 | "93.25%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Alabama" | 2018-01-01 | 2018-12-31 | 91.5 | "91.5%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Alabama" | 2019-01-01 | 2019-12-31 | 81.1 | "81.1%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Alabama" | 2020-01-01 | 2020-12-31 | 82 | "82%" | FALSE | "category"
      
      ## 6
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-01-01 | 2025-03-31 | 90 | "90%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-01-01 | 2025-03-31 | 80 | "80%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-04-01 | 2025-06-30 | NA | NA | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-04-01 | 2025-06-30 | 91 | "91%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2026-01-01 | 2026-03-31 | 92 | "92%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2026-01-01 | 2026-03-31 | 82 | "82%" | FALSE | "category"
      
      ## 7
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | patient_legal_sex <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "Female" | "Georgia" | 2018-01-01 | 2020-12-31 | 60 | "60" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Female" | "Alabama" | 2018-01-01 | 2020-12-31 | 20 | "20" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Female" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "Male" | "Georgia" | 2018-01-01 | 2020-12-31 | 50 | "50" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Alabama" | 2018-01-01 | 2020-12-31 | 30 | "30" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      
      ## 8
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has several column headings, and they are not all years. This happens when a table has more than one measure.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 9
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 10
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 11
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | 40 | "40" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 140 | "140" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 3 | "3" | FALSE | "none_of_above"
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | 110 | "110" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 41 | "41" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2019-01-01 | 2019-12-31 | 151 | "151" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2019-01-01 | 2019-12-31 | 4 | "4" | FALSE | "none_of_above"
      
      ## 12
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | NA | "10 or fewer" | TRUE | "category"
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | NA | "10 or fewer" | TRUE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 0 | "0" | FALSE | "category"
      
      ## 13
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | 40 | "40" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 140 | "140" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 3 | "3" | FALSE | "none_of_above"
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | 110 | "110" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 41 | "41" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2019-01-01 | 2019-12-31 | 151 | "151" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2019-01-01 | 2019-12-31 | 4 | "4" | FALSE | "none_of_above"
      
      ## 14
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell A14 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 15
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | 40 | "40" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 140 | "140" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 3 | "3" | FALSE | "none_of_above"
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | 110 | "110" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 41 | "41" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2019-01-01 | 2019-12-31 | 151 | "151" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2019-01-01 | 2019-12-31 | 4 | "4" | FALSE | "none_of_above"
      
      ## 16
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2020-12-31 | 120 | "120" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2020-12-31 | 45 | "45" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2020-12-31 | 165 | "165" | FALSE | "total"
      
      ## 17
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 18
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 19
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 20
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | 10_or_fewer <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | NA | NA | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | NA | "10 or fewer" | TRUE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 0 | "0" | FALSE | "category"
      
      ## 21
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 22
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | 40 | "40" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 140 | "140" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 3 | "3" | FALSE | "none_of_above"
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | 110 | "110" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 41 | "41" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2019-01-01 | 2019-12-31 | 151 | "151" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2019-01-01 | 2019-12-31 | 4 | "4" | FALSE | "none_of_above"
      
      ## 23
      tidyslicer_bad_cell, tidyslicer_error, error, condition
      1 cell is not a number, a percentage, "10 or fewer" or blank: B15
      To fix it, open the file in Excel and look at this cell. If someone changed it, export the file again.
      
      ## 24
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 25
      tidyslicer_bad_cell, tidyslicer_error, error, condition
      1 cell is not a number, a percentage, "10 or fewer" or blank: B14
      To fix it, open the file in Excel and look at this cell. If someone changed it, export the file again.
      
      ## 26
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 27
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 28
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 29
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 30
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 31
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The top of the file has more than one Session Date Range.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 32
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 33
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 34
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 35
      tidyslicer_bad_cell, tidyslicer_error, error, condition
      1 cell is not a number, a percentage, "10 or fewer" or blank: B14
      To fix it, open the file in Excel and look at this cell. If someone changed it, export the file again.
      
      ## 36
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | 40 | "40" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 140 | "140" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 3 | "3" | FALSE | "none_of_above"
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | 110 | "110" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 41 | "41" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2019-01-01 | 2019-12-31 | 151 | "151" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2019-01-01 | 2019-12-31 | 4 | "4" | FALSE | "none_of_above"
      
      ## 37
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 38
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The slice "Value" cannot be used, because the finished table already has a column named value.
      To fix it, use a different slice in Slicer Dicer and export the file again.
      
      ## 39
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 40
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2018-01-01 | 2020-12-31 | 90.5 | "90.5%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2018-01-01 | 2020-12-31 | 80 | "80%" | FALSE | "category"
      
      ## 41
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 42
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | NA | "10 or fewer" | TRUE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 295 | "295" | FALSE | "none_of_above"
      
      ## 43
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a blank cell where a name such as "County of Residence" should be. This happens when quarters run across the top.
      To fix it, put the dates down the side in Slicer Dicer, not across the top, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 44
      tidyslicer_repeated_rows, tidyslicer_error, error, condition
      Cells C13 and C15 have the same measure, slices and dates, so tidyslicer cannot tell which one is right.
      To fix it, open the file in Excel and look for a row or column that appears twice, or a missing year. If someone changed the file, export it again.
      
      ## 45
      tidyslicer_bad_cell, tidyslicer_error, error, condition
      1 cell is not a number, a percentage, "10 or fewer" or blank: D15
      To fix it, open the file in Excel and look at this cell. If someone changed it, export the file again.
      
      ## 46
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "None of the above" | 2025-01-01 | 2025-03-31 | 90 | "90%" | FALSE | "none_of_above"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-01-01 | 2025-03-31 | NA | NA | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "None of the above" | 2025-04-01 | 2025-06-30 | NA | NA | FALSE | "none_of_above"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-04-01 | 2025-06-30 | 81 | "81%" | FALSE | "category"
      
      ## 47
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "BIRCH, TN" | 2022-01-01 | 2024-12-31 | 77 | "77" | FALSE | "category"
      
      ## 48
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 49
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 200 | "200" | FALSE | "none_of_above"
      
      ## 50
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The top of the file has more than one Session Date Range.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 51
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 52
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 53
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 54
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2018-01-01 | 2018-12-31 | 91.5 | "91.5%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2019-01-01 | 2019-12-31 | 92 | "92%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2020-01-01 | 2020-12-31 | 93.25 | "93.25%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Alabama" | 2018-01-01 | 2018-12-31 | 80 | "80%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Alabama" | 2019-01-01 | 2019-12-31 | 81.1 | "81.1%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Alabama" | 2020-01-01 | 2020-12-31 | 82 | "82%" | FALSE | "category"
      
      ## 55
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell A15 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 56
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 57
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 58
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell A15 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 59
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has several column headings, and they are not all years. This happens when a table has more than one measure.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 60
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell A14 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 61
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 62
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | feb_1_feb_302019 <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "Female" | "Georgia" | 2018-01-01 | 2020-12-31 | 60 | "60" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Female" | "Alabama" | 2018-01-01 | 2020-12-31 | 20 | "20" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Female" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "Male" | "Georgia" | 2018-01-01 | 2020-12-31 | 50 | "50" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Alabama" | 2018-01-01 | 2020-12-31 | 30 | "30" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      
      ## 63
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 13 has a blank cell where a name such as "County of Residence" should be. This happens when quarters run across the top.
      To fix it, put the dates down the side in Slicer Dicer, not across the top, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 64
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 65
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 66
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2018-01-01 | 2020-12-31 | 90.5 | "90.5%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2018-01-01 | 2020-12-31 | 80 | "80%" | FALSE | "category"
      
      ## 67
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 68
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The top of the file has more than one Population Base.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 69
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | feb_1_feb_302019 <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2018-01-01 | 2018-12-31 | 91.5 | "91.5%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2019-01-01 | 2019-12-31 | 92 | "92%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2020-01-01 | 2020-12-31 | 93.25 | "93.25%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2021-01-01 | 2021-12-31 | 94 | "94%" | FALSE | "category"
      
      ## 70
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 200 | "200" | FALSE | "none_of_above"
      
      ## 71
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell A15 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 72
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 73
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 74
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 75
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | 10_or_fewer <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | NA | "10 or fewer" | TRUE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 295 | "295" | FALSE | "none_of_above"
      
      ## 76
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | 2019 <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | NA | "10 or fewer" | TRUE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 295 | "295" | FALSE | "none_of_above"
      
      ## 77
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 78
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 79
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | NA | NA | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "none_of_above"
      
      ## 80
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 81
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2020-12-31 | 120 | "120" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2020-12-31 | 45 | "45" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2020-12-31 | 165 | "165" | FALSE | "total"
      
      ## 82
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The top of the file has more than one Population Base.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 83
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 84
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-01-01 | 2025-03-31 | 90 | "90%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-01-01 | 2025-03-31 | 80 | "80%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-04-01 | 2025-06-30 | 91 | "91%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-04-01 | 2025-06-30 | 81 | "81%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2026-01-01 | 2026-03-31 | 92 | "92%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2026-01-01 | 2026-03-31 | 82 | "82%" | FALSE | "category"
      
      ## 85
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has text in a cell that should be blank.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 86
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | 40 | "40" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 140 | "140" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 3 | "3" | FALSE | "none_of_above"
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | 110 | "110" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 41 | "41" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2019-01-01 | 2019-12-31 | 151 | "151" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2019-01-01 | 2019-12-31 | 4 | "4" | FALSE | "none_of_above"
      
      ## 87
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 88
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 89
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 14 has a blank cell where a name such as "County of Residence" should be. This happens when quarters run across the top.
      To fix it, put the dates down the side in Slicer Dicer, not across the top, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 90
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The top of the file has more than one Session Date Range.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 91
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 92
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 93
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 94
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 95
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 96
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 97
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 98
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a blank cell where a name such as "County of Residence" should be. This happens when quarters run across the top.
      To fix it, put the dates down the side in Slicer Dicer, not across the top, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 99
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell B14 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 100
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 101
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 102
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-01-01 | 2025-03-31 | 90 | "90%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-01-01 | 2025-03-31 | NA | NA | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-04-01 | 2025-06-30 | NA | NA | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-04-01 | 2025-06-30 | 81 | "81%" | FALSE | "category"
      
      ## 103
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 104
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2018-01-01 | 2020-12-31 | 90.5 | "90.5%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2018-01-01 | 2020-12-31 | 80 | "80%" | FALSE | "category"
      
      ## 105
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "Year" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 200 | "200" | FALSE | "none_of_above"
      
      ## 106
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | patient_legal_sex <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "Female" | "Georgia" | 2018-01-01 | 2020-12-31 | 60 | "60" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Female" | "Alabama" | 2018-01-01 | 2020-12-31 | 20 | "20" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Female" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "Male" | "Georgia" | 2018-01-01 | 2020-12-31 | 50 | "50" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Alabama" | 2018-01-01 | 2020-12-31 | 30 | "30" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      
      ## 107
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | patient_legal_sex <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "Female" | "Georgia" | 2018-01-01 | 2020-12-31 | 60 | "60" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Female" | "Alabama" | 2018-01-01 | 2020-12-31 | 20 | "20" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Female" | "Year" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Georgia" | 2018-01-01 | 2020-12-31 | 50 | "50" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Alabama" | 2018-01-01 | 2020-12-31 | 30 | "30" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Year" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "category"
      
      ## 108
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 109
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 110
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 111
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 112
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 113
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2020-12-31 | NA | NA | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2020-12-31 | 45 | "45" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2020-12-31 | 165 | "165" | FALSE | "total"
      
      ## 114
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a blank cell where a name such as "County of Residence" should be. This happens when quarters run across the top.
      To fix it, put the dates down the side in Slicer Dicer, not across the top, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 115
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has several column headings, and they are not all years. This happens when a table has more than one measure.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 116
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The table has no columns of values. This can happen when quarters run across the top.
      To fix it, put the dates down the side in Slicer Dicer, not across the top, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 117
      tidyslicer_bad_cell, tidyslicer_error, error, condition
      1 cell is not a number, a percentage, "10 or fewer" or blank: B14
      To fix it, open the file in Excel and look at this cell. If someone changed it, export the file again.
      
      ## 118
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 119
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 9 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 120
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 121
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | NA | "10 or fewer" | TRUE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 295 | "295" | FALSE | "none_of_above"
      
      ## 122
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-01-01 | 2025-03-31 | 90 | "90%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-01-01 | 2025-03-31 | 80 | "80%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-04-01 | 2025-06-30 | 91 | "91%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-04-01 | 2025-06-30 | 81 | "81%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2026-01-01 | 2026-03-31 | 92 | "92%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2026-01-01 | 2026-03-31 | 82 | "82%" | FALSE | "category"
      
      ## 123
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2018-01-01 | 2020-12-31 | NA | NA | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2018-01-01 | 2020-12-31 | 80 | "80%" | FALSE | "category"
      
      ## 124
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 125
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "BIRCH, TN" | 2022-01-01 | 2024-12-31 | NA | NA | FALSE | "category"
      
      ## 126
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has several column headings, and they are not all years. This happens when a table has more than one measure.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 127
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a date or number where the name of the measure should be.
      To fix it, put Year or Quarter down the side in Slicer Dicer, or remove the dates, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 128
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 129
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 9 has a date or number where the name of the measure should be.
      To fix it, put Year or Quarter down the side in Slicer Dicer, or remove the dates, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 130
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 131
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-01-01 | 2025-03-31 | 90 | "90%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-01-01 | 2025-03-31 | 80 | "80%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-04-01 | 2025-06-30 | 91 | "91%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-04-01 | 2025-06-30 | 81 | "81%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2026-01-01 | 2026-03-31 | 92 | "92%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2026-01-01 | 2026-03-31 | NA | NA | FALSE | "category"
      
      ## 132
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell A12 is blank, but should have a name for the labels below it, such as "County of Residence".
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 133
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 134
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 135
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 136
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-01-01 | 2025-03-31 | 90 | "90%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-01-01 | 2025-03-31 | NA | NA | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-04-01 | 2025-06-30 | 91 | "91%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-04-01 | 2025-06-30 | 80 | "80%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2026-01-01 | 2026-03-31 | 92 | "92%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2026-01-01 | 2026-03-31 | 82 | "82%" | FALSE | "category"
      
      ## 137
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell B16 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 138
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 139
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 13 has a blank cell where a name such as "County of Residence" should be. This happens when quarters run across the top.
      To fix it, put the dates down the side in Slicer Dicer, not across the top, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 140
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell A14 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 141
      tidyslicer_bad_cell, tidyslicer_error, error, condition
      1 cell is not a number, a percentage, "10 or fewer" or blank: B13
      To fix it, open the file in Excel and look at this cell. If someone changed it, export the file again.
      
      ## 142
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 143
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 144
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a blank cell where a name such as "County of Residence" should be. This happens when quarters run across the top.
      To fix it, put the dates down the side in Slicer Dicer, not across the top, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 145
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 146
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 16 has something other than a year in the Year column.
      To fix it, open the file in Excel and look at this row. If someone changed it, export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 147
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 148
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 149
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The top of the file has more than one Session Date Range.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 150
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell B15 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 151
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-01-01 | 2025-03-31 | NA | NA | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-01-01 | 2025-03-31 | NA | NA | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "MAPLE, GA" | 2025-04-01 | 2025-06-30 | NA | NA | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "CEDAR, AL" | 2025-04-01 | 2025-06-30 | 81 | "81%" | FALSE | "category"
      
      ## 152
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 153
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 9 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 154
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2018-01-01 | 2018-12-31 | 91.5 | "91.5%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2019-01-01 | 2019-12-31 | 92 | "92%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2020-01-01 | 2020-12-31 | 93.25 | "93.25%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Alabama" | 2018-01-01 | 2018-12-31 | 80 | "80%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Alabama" | 2019-01-01 | 2019-12-31 | NA | NA | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Alabama" | 2020-01-01 | 2020-12-31 | 82 | "82%" | FALSE | "category"
      
      ## 155
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | patient_legal_sex <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "Female" | "Georgia" | 2018-01-01 | 2020-12-31 | 60 | "60" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Female" | "Alabama" | 2018-01-01 | 2020-12-31 | 20 | "20" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Female" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "Male" | "Georgia" | 2018-01-01 | 2020-12-31 | 50 | "50" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Alabama" | 2018-01-01 | 2020-12-31 | NA | NA | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Total" | 2018-01-01 | 2020-12-31 | 30 | "30" | FALSE | "total"
      
      ## 156
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 157
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 158
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | patient_legal_sex <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "Female" | "Georgia" | 2018-01-01 | 2020-12-31 | 60 | "60" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Female" | "Alabama" | 2018-01-01 | 2020-12-31 | 20 | "20" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Female" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "Male" | "Georgia" | 2018-01-01 | 2020-12-31 | 50 | "50" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Alabama" | 2018-01-01 | 2020-12-31 | 30 | "30" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Male" | "Total" | 2018-01-01 | 2020-12-31 | 80 | "80" | FALSE | "total"
      
      ## 159
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 160
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The top of the file has more than one Population Base.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 161
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | 40 | "40" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 140 | "140" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 3 | "3" | FALSE | "none_of_above"
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | 110 | "110" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 41 | "41" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2019-01-01 | 2019-12-31 | 151 | "151" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2019-01-01 | 2019-12-31 | 4 | "4" | FALSE | "none_of_above"
      
      ## 162
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 163
      tidyslicer_bad_cell, tidyslicer_error, error, condition
      1 cell is not a number, a percentage, "10 or fewer" or blank: B14
      To fix it, open the file in Excel and look at this cell. If someone changed it, export the file again.
      
      ## 164
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell A16 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 165
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 166
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 167
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 168
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | NA | "10 or fewer" | TRUE | "category"
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | NA | "10 or fewer" | TRUE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | NA | "10 or fewer" | TRUE | "category"
      
      ## 169
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 170
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | 40 | "40" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | NA | NA | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 140 | "140" | FALSE | "none_of_above"
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | 110 | "110" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 41 | "41" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2019-01-01 | 2019-12-31 | 151 | "151" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2019-01-01 | 2019-12-31 | 4 | "4" | FALSE | "none_of_above"
      
      ## 171
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The top of the file has more than one Population Base.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 172
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 173
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 174
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 175
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | state_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2018-01-01 | 2018-12-31 | NA | NA | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2019-01-01 | 2019-12-31 | 92 | "92%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Georgia" | 2020-01-01 | 2020-12-31 | 93.25 | "93.25%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Alabama" | 2018-01-01 | 2018-12-31 | 91.5 | "91.5%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Alabama" | 2019-01-01 | 2019-12-31 | 81.1 | "81.1%" | FALSE | "category"
      "file.xlsx" | "Vaccinated (%)" | "Alabama" | 2020-01-01 | 2020-12-31 | 82 | "82%" | FALSE | "category"
      
      ## 176
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell A14 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 177
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "file.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 200 | "200" | FALSE | "none_of_above"
      
      ## 178
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 179
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 180
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell A15 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 181
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 182
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Test Person" | "MAPLE, GA" | 2018-01-01 | 2020-12-31 | 120 | "120" | FALSE | "category"
      "file.xlsx" | "Test Person" | "CEDAR, AL" | 2018-01-01 | 2020-12-31 | 45 | "45" | FALSE | "category"
      "file.xlsx" | "Test Person" | "Total" | 2018-01-01 | 2020-12-31 | 165 | "165" | FALSE | "total"
      
      ## 183
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 13 has a blank cell where a name such as "County of Residence" should be. This happens when quarters run across the top.
      To fix it, put the dates down the side in Slicer Dicer, not across the top, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 184
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 185
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has several column headings, and they are not all years. This happens when a table has more than one measure.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 186
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a blank cell where a name such as "County of Residence" should be. This happens when quarters run across the top.
      To fix it, put the dates down the side in Slicer Dicer, not across the top, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 187
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Test Person" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | NA | "10 or fewer" | TRUE | "category"
      "file.xlsx" | "Test Person" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "file.xlsx" | "Test Person" | "None of the above" | 2018-01-01 | 2018-12-31 | 295 | "295" | FALSE | "none_of_above"
      
      ## 188
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Session Date Range" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 189
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has several column headings, and they are not all years. This happens when a table has more than one measure.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 190
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The slice "Value" cannot be used, because the finished table already has a column named value.
      To fix it, use a different slice in Slicer Dicer and export the file again.
      
      ## 191
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Date of Export" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 192
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2018-01-01 | 2018-12-31 | NA | "10 or fewer" | TRUE | "category"
      "file.xlsx" | "Number of Patients" | "MAPLE, GA" | 2019-01-01 | 2019-12-31 | NA | "10 or fewer" | TRUE | "category"
      "file.xlsx" | "Number of Patients" | "CEDAR, AL" | 2019-01-01 | 2019-12-31 | 0 | "0" | FALSE | "category"
      
      ## 193
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Cell A16 is blank, but should have a label.
      To fix it, export the file again, and do not change it in Excel.
      
      ## 194
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      This does not look like a Slicer Dicer export: there is no "Measure" at the top.
      To fix it, check that this is the right file. If it is, export it again and do not change it in Excel.
      
      ## 195
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 196
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 12 has a blank cell where a name such as "County of Residence" should be. This happens when quarters run across the top.
      To fix it, put the dates down the side in Slicer Dicer, not across the top, and export the file again. To see which layouts work, type ?read_slicer in the R console.
      
      ## 197
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "file.xlsx" | "Number of Patients" | "BIRCH, TN" | 2022-01-01 | 2024-12-31 | 77 | "77" | FALSE | "category"
      
      ## 198
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 11 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      
      ## 199
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      The Session Date Range at the top of the file has no dates. This can happen when the dates in Slicer Dicer are set to All Time.
      To fix it, open the Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again.
      
      ## 200
      tidyslicer_unknown_layout, tidyslicer_error, error, condition
      Row 9 has a column with no heading.
      To fix it, export the table again with one measure and one or two slices. To see which layouts work, type ?read_slicer in the R console.
      

# slicer_info() is unchanged

    Code
      writeLines(c(show_result("files", slicer_info(fixture(readable), "test-only")),
      show_result("with user", slicer_info(fixture("batch_1"), "test-only",
      include_user = TRUE)), show_result("unreadable", slicer_info(fixture(
        "not_a_workbook"), "test-only"))))
    Output
      ## files
      tbl_df, tbl, data.frame
      source_file <character character> | session_title <character character> | session_id <character character> | data_model <character character> | population_base <character character> | filters <list list> | date_start <double Date> | date_end <double Date> | date_basis <character character> | measure <character character> | export_date <double Date>
      "one_slice.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Number of Patients" | 2026-02-03
      "one_slice_id.xlsx" | "Made-up session" | "12345" | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Number of Patients" | 2026-02-03
      "slice_by_year.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Vaccinated (%)" | 2026-02-03
      "slice_by_year_id.xlsx" | "Made-up session" | "12345" | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Vaccinated (%)" | 2026-02-03
      "two_slices.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Number of Patients" | 2026-02-03
      "two_slices_id.xlsx" | "Made-up session" | "12345" | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Number of Patients" | 2026-02-03
      "year_turned.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Number of Patients" | 2026-02-03
      "year_turned_id.xlsx" | "Made-up session" | "12345" | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Number of Patients" | 2026-02-03
      "quarter_turned.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Vaccinated (%)" | 2026-02-03
      "quarter_turned_id.xlsx" | "Made-up session" | "12345" | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Vaccinated (%)" | 2026-02-03
      "single_turned.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Vaccinated (%)" | 2026-02-03
      "single_turned_id.xlsx" | "Made-up session" | "12345" | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Vaccinated (%)" | 2026-02-03
      "extra_year.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Vaccinated (%)" | 2026-02-03
      "masked.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Number of Patients" | 2026-02-03
      "blank_percent.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Vaccinated (%)" | 2026-02-03
      "batch_1.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Number of Patients" | 2026-02-03
      "batch_2.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Number of Patients" | 2026-02-03
      "no_password.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2022-01-01 | 2024-12-31 | "Based On Arrival Date" | "Number of Patients" | 2026-02-03
      
      ## with user
      tbl_df, tbl, data.frame
      source_file <character character> | session_title <character character> | session_id <character character> | data_model <character character> | population_base <character character> | filters <list list> | date_start <double Date> | date_end <double Date> | date_basis <character character> | measure <character character> | export_date <double Date> | export_user <character character>
      "batch_1.xlsx" | "Made-up session" | NA | "Patients" | "All Patients" | "Age: 5 to 6" + "Seen: yes" | 2018-01-01 | 2020-12-31 | NA | "Number of Patients" | 2026-02-03 | "Test Person"
      
      ## unreadable
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      tidyslicer could not read 1 of 1 file, so it stopped and returned nothing.
      
      not_a_workbook.xlsx:
      This file could not be opened as an Excel workbook.
      To fix it, check that it is an .xlsx file from Slicer Dicer. If it is, it may be damaged, so export it again.
      

# slicer_masking() is unchanged

    Code
      writeLines(c(show_result("default", slicer_masking(data)), show_result(
        "by county", slicer_masking(data, "county_of_residence")), show_result(
        "by county and file", slicer_masking(data, c("county_of_residence",
          "source_file"))), show_result("no rows", slicer_masking(data[0, ])),
      show_result("missing column", slicer_masking(data, "nope")), show_result(
        "no column", slicer_masking(data, character()))))
    Condition
      Warning:
      20 masked cells could not be checked, so a reader may still be able to work out their counts.
      The check needs the "Total" rows, and the columns in the order that read_slicer() gives them. merge() changes that order.
      To fix it, use the table as it was before you merged it or removed any rows. If the export has no totals, or holds percentages, averages or medians, tidyslicer cannot check it.
      Warning:
      20 masked cells could not be checked, so a reader may still be able to work out their counts.
      The check needs the "Total" rows, and the columns in the order that read_slicer() gives them. merge() changes that order.
      To fix it, use the table as it was before you merged it or removed any rows. If the export has no totals, or holds percentages, averages or medians, tidyslicer cannot check it.
      Warning:
      20 masked cells could not be checked, so a reader may still be able to work out their counts.
      The check needs the "Total" rows, and the columns in the order that read_slicer() gives them. merge() changes that order.
      To fix it, use the table as it was before you merged it or removed any rows. If the export has no totals, or holds percentages, averages or medians, tidyslicer cannot check it.
    Output
      ## default
      tbl_df, tbl, data.frame
      source_file <character character> | period_start <double Date> | period_end <double Date> | cells <integer integer> | masked <integer integer> | blank <integer integer> | pct_missing <double numeric> | can_work_out <integer integer>
      "b.xlsx" | 2018-01-01 | 2018-12-31 | 9 | 4 | 3 | 77.7777777777778 | NA
      "b.xlsx" | 2020-01-01 | 2020-12-30 | 8 | 5 | 1 | 75 | NA
      "a.xlsx" | 2018-01-01 | 2018-12-31 | 6 | 4 | 1 | 83.3333333333333 | NA
      "a.xlsx" | 2019-01-01 | 2019-12-31 | 5 | 3 | 0 | 60 | NA
      "b.xlsx" | 2019-01-01 | 2019-12-31 | 5 | 2 | 0 | 40 | NA
      "a.xlsx" | 2020-01-01 | 2020-12-30 | 5 | 2 | 0 | 40 | NA
      
      ## by county
      tbl_df, tbl, data.frame
      county_of_residence <character character> | cells <integer integer> | masked <integer integer> | blank <integer integer> | pct_missing <double numeric> | can_work_out <integer integer>
      "CEDAR, AL" | 14 | 9 | 3 | 85.7142857142857 | NA
      NA | 14 | 6 | 2 | 57.1428571428571 | NA
      "MAPLE, GA" | 10 | 5 | 0 | 50 | NA
      
      ## by county and file
      tbl_df, tbl, data.frame
      county_of_residence <character character> | source_file <character character> | cells <integer integer> | masked <integer integer> | blank <integer integer> | pct_missing <double numeric> | can_work_out <integer integer>
      "CEDAR, AL" | "b.xlsx" | 8 | 6 | 2 | 100 | NA
      NA | "b.xlsx" | 8 | 2 | 2 | 50 | NA
      "MAPLE, GA" | "a.xlsx" | 4 | 2 | 0 | 50 | NA
      "MAPLE, GA" | "b.xlsx" | 6 | 3 | 0 | 50 | NA
      NA | "a.xlsx" | 6 | 4 | 0 | 66.6666666666667 | NA
      "CEDAR, AL" | "a.xlsx" | 6 | 3 | 1 | 66.6666666666667 | NA
      
      ## no rows
      tbl_df, tbl, data.frame
      source_file <character character> | period_start <double Date> | period_end <double Date> | cells <integer integer> | masked <integer integer> | blank <integer integer> | pct_missing <double numeric> | can_work_out <integer integer>
      
      ## missing column
      simpleError, error, condition
      Your table has no column named nope.
      To fix it, check the spelling. Its columns are: source_file, county_of_residence, period_start, period_end, value, masked, row_type.
      
      ## no column
      simpleError, error, condition
      `by` must be one or more column names, inside quotes, such as "county_of_residence".
      

# split_county() is unchanged

    Code
      writeLines(c(show_result("names", split_county(data)), show_result(
        "missing column", split_county(data, "nope")), show_result("already split",
        split_county(split_county(data)))))
    Output
      ## names
      tbl_df, tbl, data.frame
      county_of_residence <character character> | county <character character> | state <character character>
      "TotalTX, Total" | "TotalTX" | "Total"
      " None of the above," | "None of the above" | ""
      "Total" | NA | NA
      "ST. MARYTXTX" | NA | NA
      ",Total" | "" | "Total"
      "TX," | "TX" | ""
      "TX, Total" | "TX" | "Total"
      "TXTXTotal," | "TXTXTotal" | ""
      "TX,," | "TX," | ""
      " GANone of the aboveNone of the above" | NA | NA
      "None of the aboveFULTON" | NA | NA
      "TXFULTON" | NA | NA
      "ST. MARYTotal" | NA | NA
      "TXNone of the above, " | "TXNone of the above" | ""
      ", , " | "," | ""
      "None of the above, FULTON, " | "None of the above, FULTON" | ""
      "," | "" | ""
      ",None of the aboveGANone of the above" | "" | "None of the aboveGANone of the above"
      " ,TotalTotal" | "" | "TotalTotal"
      ", FULTON" | "" | "FULTON"
      "GAGAGA" | NA | NA
      "TX, , " | "TX," | ""
      ", TX" | "" | "TX"
      "None of the aboveTotal " | NA | NA
      "," | "" | ""
      "TX,  " | "TX" | ""
      "FULTON,None of the aboveTotal" | "FULTON" | "None of the aboveTotal"
      "TXST. MARY," | "TXST. MARY" | ""
      "ST. MARYGAST. MARY," | "ST. MARYGAST. MARY" | ""
      "TX, Total " | "TX" | "Total"
      "ST. MARYGA" | NA | NA
      ", , FULTON" | "," | "FULTON"
      "None of the above" | NA | NA
      "None of the above, ,  " | "None of the above," | ""
      ",TX, " | ",TX" | ""
      ",, , None of the above" | ",," | "None of the above"
      "TotalTotalNone of the above, " | "TotalTotalNone of the above" | ""
      "TX" | NA | NA
      "None of the above" | NA | NA
      ",,None of the above" | "," | "None of the above"
      "Total" | NA | NA
      "TX, " | "TX" | ""
      "TotalTotalST. MARY" | NA | NA
      "GA,ST. MARY," | "GA,ST. MARY" | ""
      "TX,TotalTX" | "TX" | "TotalTX"
      " " | NA | NA
      "GA" | NA | NA
      ",None of the above, " | ",None of the above" | ""
      "None of the aboveGAFULTON," | "None of the aboveGAFULTON" | ""
      "GA" | NA | NA
      ", TX " | "" | "TX"
      "FULTONTotal" | NA | NA
      "None of the aboveNone of the above," | "None of the aboveNone of the above" | ""
      "ST. MARY" | NA | NA
      "None of the aboveTotal, " | "None of the aboveTotal" | ""
      "None of the aboveFULTONST. MARYGA" | NA | NA
      "GA,ST. MARYTotal" | "GA" | "ST. MARYTotal"
      " " | NA | NA
      "GAGA" | NA | NA
      "TotalGA" | NA | NA
      "FULTON" | NA | NA
      " TotalFULTONGA" | NA | NA
      "ST. MARY" | NA | NA
      "None of the above" | NA | NA
      "Total " | NA | NA
      " None of the aboveFULTON" | NA | NA
      "GA" | NA | NA
      ", Total,Total" | ", Total" | "Total"
      "ST. MARY" | NA | NA
      "TXNone of the aboveTotalFULTON" | NA | NA
      "ST. MARY" | NA | NA
      "ST. MARY  " | NA | NA
      ",  TXTotal" | "" | "TXTotal"
      ", None of the aboveNone of the above" | "" | "None of the aboveNone of the above"
      ", Total" | "" | "Total"
      "None of the above" | NA | NA
      " Total" | NA | NA
      "TotalTXFULTON" | NA | NA
      "ST. MARYTXGA" | NA | NA
      "ST. MARY,,  " | "ST. MARY," | ""
      ", None of the above" | "" | "None of the above"
      "ST. MARY, " | "ST. MARY" | ""
      ", None of the aboveFULTONNone of the above" | "" | "None of the aboveFULTONNone of the above"
      "FULTONST. MARY," | "FULTONST. MARY" | ""
      ",  ST. MARY" | "" | "ST. MARY"
      ", ST. MARY" | "" | "ST. MARY"
      "GAFULTONTX" | NA | NA
      " ST. MARYST. MARYNone of the above" | NA | NA
      "FULTON," | "FULTON" | ""
      "TX, " | "TX" | ""
      "TXTXNone of the above" | NA | NA
      "FULTON" | NA | NA
      "TX" | NA | NA
      ",TX" | "" | "TX"
      "TotalTotalTotal" | NA | NA
      "FULTONGAGA " | NA | NA
      "GA" | NA | NA
      ", " | "" | ""
      "GA" | NA | NA
      "Total" | NA | NA
      NA | NA | NA
      "" | NA | NA
      
      ## missing column
      simpleError, error, condition
      Your table has no column named nope.
      To fix it, check the spelling. Its columns are: county_of_residence.
      
      ## already split
      simpleError, error, condition
      Your table already has a column named county or state. It may already be split. If not, rename that column first.
      

# bad arguments and missing files are unchanged

    Code
      writeLines(hide(c(show_result("path not text", read_slicer(1)), show_result(
        "path missing", read_slicer(NA_character_)), show_result("not found",
        read_slicer(c("nowhere.xlsx", "nope.xlsx"))), show_result("empty folder",
        read_slicer(empty)), show_result("password not text", read_slicer(fixture(
        "batch_1"), 1)), show_result("password missing", read_slicer(fixture(
        "batch_1"), NA_character_)), show_result("no password saved", read_slicer(
        fixture("batch_1"))), show_result("wrong passwords", read_slicer(fixture(
        "batch_1"), c("wrong", "hunter2"))), show_result("second password",
        read_slicer(fixture("batch_1"), c("wrong", "test-only"))))))
    Output
      ## path not text
      simpleError, error, condition
      `path` must be the name of a file or folder, inside quotes, such as "my_exports".
      
      ## path missing
      simpleError, error, condition
      `path` must be the name of a file or folder, inside quotes, such as "my_exports".
      
      ## not found
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      R could not find: nowhere.xlsx, nope.xlsx
      To fix it, check the spelling. To see which folder R is looking in, type getwd() in the R console. To pick a file by clicking instead, use file.choose() in place of the file name, without quotes.
      
      ## empty folder
      tidyslicer_not_an_export, tidyslicer_error, error, condition
      There are no .xlsx files in this folder: <empty folder>
      To fix it, check that your exports are directly in this folder, not in a folder inside it.
      
      ## password not text
      simpleError, error, condition
      `password` must be text inside quotes. To use your saved password, leave it out.
      
      ## password missing
      simpleError, error, condition
      `password` must be text inside quotes. To use your saved password, leave it out.
      
      ## no password saved
      tidyslicer_no_password, tidyslicer_error, error, condition
      tidyslicer could not read 1 of 1 file, so it stopped and returned nothing.
      
      batch_1.xlsx:
      tidyslicer could not find your saved password. To save it:
      1. Type usethis::edit_r_environ() in the R console and press Enter. This opens a settings file. If R says there is no package called 'usethis', type install.packages("usethis") first.
      2. Add this line, with your own password after the equals sign: SLICER_PASSWORD=your_password
      3. Save the file and restart R. In RStudio, choose Session > Restart R.
      If it still does not work, type ?slicer_password in the R console for help.
      
      ## wrong passwords
      tidyslicer_wrong_password, tidyslicer_error, error, condition
      tidyslicer could not read 1 of 1 file, so it stopped and returned nothing.
      
      batch_1.xlsx:
      The password did not open this file. To fix it:
      1. Check which password was chosen when this file was exported. It may not be the same as for your other files.
      2. To check your saved password, type usethis::edit_r_environ() in the R console and press Enter. If R says there is no package called 'usethis', type install.packages("usethis") first.
      3. If this file has a different password, add it there on its own line, with a number you have not used yet, such as SLICER_PASSWORD_2=your_password
      4. Save the file and restart R. In RStudio, choose Session > Restart R.
      5. If the password is right, the file may be damaged, so export it again.
      
      ## second password
      tbl_df, tbl, data.frame
      source_file <character character> | measure <character character> | county_of_residence <character character> | period_start <double Date> | period_end <double Date> | value <double numeric> | value_raw <character character> | masked <logical logical> | row_type <character character>
      "batch_1.xlsx" | "Number of Patients" | "MAPLE, GA" | 2018-01-01 | 2018-12-31 | 100 | "100" | FALSE | "category"
      "batch_1.xlsx" | "Number of Patients" | "Total" | 2018-01-01 | 2018-12-31 | 300 | "300" | FALSE | "total"
      "batch_1.xlsx" | "Number of Patients" | "None of the above" | 2018-01-01 | 2018-12-31 | 200 | "200" | FALSE | "none_of_above"
      

