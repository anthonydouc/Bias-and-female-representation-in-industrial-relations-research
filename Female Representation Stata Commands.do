///////   Definition of variables //////
* STATSIG: binary variable = 1 if effect size is reported to be statistically significant at least at the 5% level
* propfemaleauthors: share of authors who are female
* Unknown: binary variable = 1 if the gender of an author is unknown
* numberofauthors: the number of (co)author(s)
* authorgroupshareofestimate: authors' research area share of estimates
* ShareWEST:     share of authors located in the West (share of USA authors is base)
* ShareNonWEST:  share of authors located in non-Western nation (share of USA authors is base)
* OutsideTop100: share of authors affiliated with a non-top 100 university
* studyid: identifies primary studies included in meta-analyses
* Extreme: denotes an outlier (or leverage) observation

*****************************************************************************************************************************************************************************************
*** TABLE 1  Summary Statistics of Key Variables
* Column (1) All journals, all years
sum  propfemaleauthors ShareUSA ShareWEST ShareNonWEST OutsideTop100  STATSIG  ESSonetail citationZscore numberofauthors authorgroupshareofestimates temporal_rank tstatistic sign if Extreme == 0 & STATSIG != .
* Column (2)
sum  propfemaleauthors ShareUSA ShareWEST ShareNonWEST OutsideTop100  STATSIG  ESSonetail citationZscore numberofauthors authorgroupshareofestimates temporal_rank tstatistic sign if Extreme == 0 & STATSIG != . &  JournalLongTime == 1


*****************************************************************************************************************************************************************************************
*** TABLE 2 Researcher Representation and Statistical Significance (α = 0.05)
** Panel A.	Baseline results
* Column (1) No controls
reg STATSIG  propfemaleauthors Unknown if Extreme == 0, cluster(studyid)
* Column (2) Two-way fixed effects
reg STATSIG i.Njournal i.YEAR propfemaleauthors Unknown if Extreme == 0, cluster(studyid)
* Column (3) Research area fixed effects
reg STATSIG i.Njournal i.Nresearcharea i.YEAR propfemaleauthors Unknown if Extreme == 0, cluster(studyid)
testparm i.Nresearcharea
* Column (4) Controls
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates propfemaleauthors Unknown if Extreme == 0, cluster(studyid)
* Column (5) Country representation
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST Unknown if  Extreme == 0, cluster(studyid)
* Column (6) Institutional representation
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100 Unknown if Extreme == 0, cluster(studyid)
* Column (7) Journal trends
reg STATSIG i.Njournal##c.YEAR i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  propfemaleauthors Unknown if Extreme == 0, cluster(studyid)
* Column (8) Research area trends
reg STATSIG i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors Unknown if Extreme == 0, cluster(studyid)

*** Panel B. 31 journals with at least 10 years of data
** Column (1) No controls
reg STATSIG  propfemaleauthors Unknown if Extreme == 0 & JournalLongTime == 1, cluster(studyid)
* Column (2) Two-way fixed effects
reg STATSIG i.Njournal i.YEAR propfemaleauthors Unknown if Extreme == 0 & JournalLongTime == 1, cluster(studyid)
* Column (3) Research area fixed effects
reg STATSIG i.Njournal i.Nresearcharea i.YEAR propfemaleauthors Unknown if Extreme == 0 & JournalLongTime == 1, cluster(studyid)
testparm i.Nresearcharea
* Column (4) Controls
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates propfemaleauthors Unknown if Extreme ==0 & JournalLongTime == 1, cluster(studyid)
* Column (5) Country representation
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST Unknown if  Extreme ==0 & JournalLongTime == 1, cluster(studyid)
* Column (6) Institutional representation
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100 Unknown if Extreme ==0 & JournalLongTime == 1, cluster(studyid)
* Column (7) Journal trends
reg STATSIG i.Njournal##c.YEAR i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  propfemaleauthors Unknown if Extreme ==0 & JournalLongTime == 1, cluster(studyid)
* Column (8) Research area trends
reg STATSIG i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  propfemaleauthors Unknown if Extreme == 0 & ShortTime == 0 & JournalLongTime == 1, cluster(studyid)
psacalc delta  propfemaleauthors
** Used for Oster method results reported in the Online Appendix
* actual R-squared is 0.208 (so *1.3 = 0.2704)
psacalc beta propfemaleauthors, rmax(0.2704)
* R max
psacalc beta propfemaleauthors, rmax(0.36)


*****************************************************************************************************************************************************************************************
*** Table 3 Researcher Representation and Excess Statistical Significance (ESS)
** Panel A.
* Column (1) No controls
reg ESSonetail  propfemaleauthors Unknown if Extreme == 0, cluster(studyid)
* Column (2) Two-way fixed effects
reg ESSonetail i.Njournal i.YEAR propfemaleauthors Unknown if Extreme == 0, cluster(studyid)
* Column (3) Research area fixed effects
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR propfemaleauthors Unknown if Extreme == 0, cluster(studyid)
* Column (4) Controls
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates propfemaleauthors Unknown if Extreme == 0, cluster(studyid)
* Column (5) Country representation
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates ShareWEST ShareNonWEST propfemaleauthors Unknown if Extreme == 0, cluster(studyid)
* Column (6) Institutional representation
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors Unknown if Extreme == 0, cluster(studyid)
psacalc delta  propfemaleauthors
psacalc beta propfemaleauthors, rmax(0.2119)
* Column (7) Journal trends
reg ESSonetail i.Njournal##c.YEAR i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  propfemaleauthors Unknown if Extreme == 0, cluster(studyid)
* Column (8) Research area trends
reg ESSonetail i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors Unknown if Extreme == 0, cluster(studyid)

** Panel B.  31 journals with at least 10 years of data
* Column (1) No controls
reg ESSonetail  propfemaleauthors Unknown if Extreme == 0 & JournalLongTime == 1, cluster(studyid)
* Column (2) Two-way fixed effects
reg ESSonetail i.Njournal i.YEAR propfemaleauthors Unknown if Extreme == 0 & JournalLongTime == 1, cluster(studyid)
* Column (3) Research area fixed effects
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR propfemaleauthors Unknown if Extreme == 0 & JournalLongTime == 1, cluster(studyid)
* Column (4) Controls
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates propfemaleauthors Unknown if Extreme == 0 & JournalLongTime == 1, cluster(studyid)
* Column (5) Country representation
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates ShareWEST ShareNonWEST propfemaleauthors Unknown if Extreme ==0 & JournalLongTime == 1, cluster(studyid)
* Column (6) Institutional representation
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors Unknown if Extreme == 0 & JournalLongTime == 1, cluster(studyid)
psacalc delta  propfemaleauthors
psacalc beta propfemaleauthors, rmax(0.2119)
* Column (7) Journal trends
reg ESSonetail i.Njournal##c.YEAR i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  propfemaleauthors Unknown if Extreme == 0 & JournalLongTime == 1, cluster(studyid)
* Column (8) Research area trends
reg ESSonetail i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors Unknown if  Extreme == 0 & ShortTime == 0 & JournalLongTime == 1, cluster(studyid)
** Used for Oster method results reported in the Online Appendix
psacalc delta  propfemaleauthors
psacalc beta propfemaleauthors, rmax(0.2678)

*****************************************************************************************************************************************************************************************
*** Table 4: Researcher Representation and Citations
* These results use study level averages
preserve
*** correct multiple years published
replace YEAR = 1988 if filename == "r partiel January 2016 111 studies.xlsx" & title == "The effects of worker participation in management, profits, and ownership of assets on enterprise performance" 
replace YEAR = 1987 if filename == "Profit Sharing.xlsx" & title == "Forms of Profit Sharing and Firm Performance: Theoretical Foundations and Empirical Problems" 
replace journal = "International journal of industrial organization" if journal == "Book" & filename == "r partiel January 2016 111 studies.xlsx" & title == "The effects of worker participation in management, profits, and ownership of assets on enterprise performance" 
replace YEAR = 1981 if filename == "Copy of RD and productivity in OECD firms and industries_With Authors.xlsx" & doi == "https://doi.org/10.1016/0165-1765(83)90182-9" 
replace journal = "The american economic review" if journal == "Economics letters" & filename == "Copy of RD and productivity in OECD firms and industries_With Authors.xlsx" & doi == "https://doi.org/10.1016/0165-1765(83)90182-9" 

collapse (firstnm) journal filename (mean) citationZscore  propfemaleauthors  Unknown  YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates  ShareWEST ShareNonWEST OutsideTop100  ShortTime JournalLongTime OneFemale  Female50 AllFemale HengelFEMALE ImpactFactor lnacceptance_time_weeks absFAT if effectsize !=. & standarderror !=. & NonJournal !=1 & NONBUSINESS !=1 & Extreme == 0 , by(studyid)
encode journal, gen(Njournal)
encode filename, gen(Nresearcharea)
replace propfemaleauthors = round(propfemaleauthors, 0.0001)
sum citationZscore
sum citationZscore if ShortTime ==0 & JournalLongTime == 1

** PANEL A
*** Column (1) no controls
reg citationZscore  propfemaleauthors Unknown, cluster(studyid)
*** Column (2) Two-way fixed effects
reg citationZscore i.Njournal i.YEAR propfemaleauthors Unknown, cluster(studyid)
*** Column (3) Research area fixed effects
reg citationZscore i.Njournal i.Nresearcharea i.YEAR propfemaleauthors Unknown, cluster(studyid)
*** Column (4) Controls
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors Unknown, cluster(studyid)
*** Column (5) Country representation
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST Unknown, cluster(studyid)
*** Column (6) Institutional representation
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100 Unknown, cluster(studyid)
*** Column (7) Journal trends
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea i.YEAR temporal_rank tstatistic sign  numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100 Unknown, cluster(studyid)
*** Column (8) Research area trends
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100 Unknown, cluster(studyid)

*** Panel B
*** Column (1) no controls
reg citationZscore propfemaleauthors Unknown if JournalLongTime == 1, cluster(studyid)
*** Column (2) Two-way fixed effects
reg citationZscore i.Njournal i.YEAR propfemaleauthors Unknown if JournalLongTime == 1, cluster(studyid)
*** Column (3) Research area fixed effects
reg citationZscore i.Njournal i.Nresearcharea i.YEAR propfemaleauthors Unknown if JournalLongTime == 1, cluster(studyid)
*** Column (4) Controls
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors Unknown if JournalLongTime == 1, cluster(studyid)
*** Column (5) Country representation
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST Unknown if JournalLongTime == 1, cluster(studyid)
*** Column (6) Institutional representation
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100 Unknown if JournalLongTime == 1, cluster(studyid)
*** Column (7) Journal trends
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea i.YEAR temporal_rank tstatistic sign  numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100 Unknown if JournalLongTime == 1, cluster(studyid)
*** Column (8) Research area trends
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100 Unknown if ShortTime ==0 & JournalLongTime == 1, cluster(studyid)
** Used for Oster method results reported in the Online Appendix
*** actual R-squared is 0.606 (so *1.3 = 0.788)
psacalc delta  propfemaleauthors
psacalc beta propfemaleauthors
psacalc beta propfemaleauthors, rmax(0.788)
restore

*****************************************************************************************************************************************************************************************

*** Table 5 Alternative Measures of Female Representation
*** at least one female
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OneFemale ShareWEST ShareNonWEST OutsideTop100  Unknown if Extreme == 0, cluster(studyid)
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST OneFemale  Unknown if Extreme == 0, cluster(studyid)
*** need to collapse data as per Table 4 for the citations part of the analysis
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates OneFemale ShareWEST ShareNonWEST OutsideTop100   Unknown  , cluster(studyid)

*** at least 50%
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates Female50 ShareWEST ShareNonWEST OutsideTop100  Unknown if Extreme == 0, cluster(studyid)
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST Female50  Unknown if Extreme == 0, cluster(studyid)
*** need to collapse data as per Table 4 for the citations part of the analysis
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates Female50 ShareWEST ShareNonWEST OutsideTop100 Unknown, cluster(studyid)

*** all female
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates AllFemale ShareWEST ShareNonWEST OutsideTop100  Unknown if Extreme == 0, cluster(studyid)
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST AllFemale  Unknown if Extreme == 0, cluster(studyid)
*** need to collapse data as per Table 4 for the citations part of the analysis
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates AllFemale ShareWEST ShareNonWEST OutsideTop100  Unknown, cluster(studyid)

*** Hengel measure
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates HengelFEMALE ShareWEST ShareNonWEST OutsideTop100  Unknown if Extreme == 0, cluster(studyid)
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST HengelFEMALE  Unknown if Extreme == 0, cluster(studyid)
*** need to collapse data as per Table 4 for the citations part of the analysis
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates HengelFEMALE ShareWEST ShareNonWEST OutsideTop100 Unknown, cluster(studyid)

*** Panel B with trends
*** at least one female
reg STATSIG i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  OneFemale  Unknown if Extreme == 0 & ShortTime == 0 & JournalLongTime == 1, cluster(studyid)
reg ESSonetail i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  OneFemale  Unknown if Extreme == 0 & ShortTime == 0 & JournalLongTime == 1, cluster(studyid)
*** need to collapse data as per Table 4 for the citations part of the analysis
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates OneFemale ShareWEST ShareNonWEST OutsideTop100 Unknown  if ShortTime ==0 & JournalLongTime == 1, cluster(studyid)

*** at least 50%
reg STATSIG i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  Female50  Unknown if Extreme == 0 & ShortTime == 0 & JournalLongTime == 1, cluster(studyid)
reg ESSonetail i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  Female50  Unknown if Extreme == 0 & ShortTime == 0 & JournalLongTime == 1, cluster(studyid)
*** need to collapse data as per Table 4 for the citations part of the analysis
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates Female50 ShareWEST ShareNonWEST OutsideTop100 Unknown  if  ShortTime ==0 & JournalLongTime == 1, cluster(studyid)

*** all female
reg STATSIG i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  AllFemale Unknown if  Extreme == 0 & ShortTime == 0 & JournalLongTime == 1, cluster(studyid)
reg ESSonetail i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  AllFemale  Unknown if Extreme == 0 & ShortTime == 0 & JournalLongTime == 1, cluster(studyid)
*** need to collapse data as per Table 4 for the citations part of the analysis
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates AllFemale ShareWEST ShareNonWEST OutsideTop100 Unknown  if ShortTime ==0 & JournalLongTime == 1, cluster(studyid)

*** Hengel measure
reg STATSIG i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  HengelFEMALE Unknown if Extreme == 0 & ShortTime == 0 & JournalLongTime == 1, cluster(studyid)
reg ESSonetail i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  HengelFEMALE  Unknown if Extreme == 0 & ShortTime == 0 & JournalLongTime == 1, cluster(studyid)
*** need to collapse data as per Table 4 for the citations part of the analysis
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates HengelFEMALE ShareWEST ShareNonWEST OutsideTop100 Unknown if ShortTime ==0 & JournalLongTime == 1 , cluster(studyid)

************************************************************************************************************************************
*** Table 6. Share female Estimates for Different Subsamples
** Panel A
* All top 100
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown if  Extreme ==0 & OutsideTop100 == 0, cluster(studyid)
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown if Extreme ==0 & OutsideTop100 == 0, cluster(studyid)
* All non-Top 100
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown if Extreme ==0 & OutsideTop100 == 1, cluster(studyid)
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown if Extreme ==0 & OutsideTop100 == 1, cluster(studyid)
* t-statistic < 5
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown if Extreme ==0 & tstatistic < 5, cluster(studyid)
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown if Extreme ==0 & tstatistic < 5, cluster(studyid)
* Peer reviewed
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown if Extreme ==0 & NonJournal !=1, cluster(studyid)
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown if Extreme ==0 & NonJournal !=1, cluster(studyid)
*** Not peer reviewed
reg STATSIG i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown if Extreme ==0 & NonJournal ==1, cluster(studyid)
reg ESSonetail i.Njournal i.Nresearcharea i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown if Extreme ==0 & NonJournal ==1, cluster(studyid)
** Panel
* All non-Top 100
reg STATSIG i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  propfemaleauthors  Unknown if Extreme ==0 & ShortTime ==0 & JournalLongTime == 1 & OutsideTop100 == 1, cluster(studyid)
reg ESSonetail i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  propfemaleauthors  Unknown if  Extreme ==0 & ShortTime ==0 & JournalLongTime == 1 & OutsideTop100 == 1, cluster(studyid)
* t-statistic < 5
reg STATSIG i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  propfemaleauthors  Unknown if Extreme ==0 & ShortTime ==0 & JournalLongTime == 1 & tstatistic < 5, cluster(studyid)
reg ESSonetail i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  propfemaleauthors  Unknown if Extreme ==0 & ShortTime ==0 & JournalLongTime == 1 & tstatistic < 5, cluster(studyid)
*Peer reviewed
reg STATSIG i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  propfemaleauthors  Unknown if Extreme ==0 & ShortTime ==0 & JournalLongTime == 1 & NonJournal !=1, cluster(studyid)
reg ESSonetail i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST  propfemaleauthors  Unknown if Extreme ==0 & ShortTime ==0 & JournalLongTime == 1 & NonJournal !=1, cluster(studyid)

************************************************************************************************************************************
*** Table 6. Share female Estimates for Different Subsamples, citations
** This part of the analysis is conducted at the study level.
preserve
*** correct multiple years published
replace YEAR = 1988 if filename == "r partiel January 2016 111 studies.xlsx" & title == "The effects of worker participation in management, profits, and ownership of assets on enterprise performance" 
replace YEAR = 1987 if filename == "Profit Sharing.xlsx" & title == "Forms of Profit Sharing and Firm Performance: Theoretical Foundations and Empirical Problems" 
replace journal = "International journal of industrial organization" if journal == "Book" & filename == "r partiel January 2016 111 studies.xlsx" & title == "The effects of worker participation in management, profits, and ownership of assets on enterprise performance" 
replace YEAR = 1981 if filename == "Copy of RD and productivity in OECD firms and industries_With Authors.xlsx" & doi == "https://doi.org/10.1016/0165-1765(83)90182-9" 
replace journal = "The american economic review" if journal == "Economics letters" & filename == "Copy of RD and productivity in OECD firms and industries_With Authors.xlsx" & doi == "https://doi.org/10.1016/0165-1765(83)90182-9" 

collapse (firstnm) journal filename (mean) citationZscore  propfemaleauthors  Unknown  YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates  ShareWEST ShareNonWEST OutsideTop100  ShortTime JournalLongTime OneFemale  Female50 AllFemale HengelFEMALE ImpactFactor lnacceptance_time_weeks absFAT if effectsize !=. & standarderror !=. & NonJournal !=1 & NONBUSINESS !=1 & Extreme == 0 , by(studyid)
encode journal, gen(Njournal)
encode filename, gen(Nresearcharea)
replace propfemaleauthors = round(propfemaleauthors, 0.0001)
** Panel A
* All top 100
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors Unknown  if  OutsideTop100 == 0, cluster(studyid)
* All non-Top 100
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors Unknown  if OutsideTop100 == 1, cluster(studyid)
* t-statistic < 5
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors Unknown if tstatistic < 5, cluster(studyid)
* Peer reviewed
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors Unknown, cluster(studyid)

*** Panel B with trends
** only the top 100 Cant rely on these as sample size is too small to look at trends reliably
* All non-Top 100
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown  if  ShortTime ==0 & JournalLongTime == 1 &  OutsideTop100 == 1 , cluster(studyid)
* t-statistic < 5
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown  if  ShortTime ==0 & JournalLongTime == 1 &  tstatistic < 5 , cluster(studyid)
* Peer reviewed
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100   Unknown  if  ShortTime ==0 & JournalLongTime == 1 , cluster(studyid)
restore
*** Table 6, Panel A, Without trends, Not peer reviewed
preserve
*** correct multiple years published
replace YEAR = 1988 if filename == "r partiel January 2016 111 studies.xlsx" & title == "The effects of worker participation in management, profits, and ownership of assets on enterprise performance" 
replace YEAR = 1987 if filename == "Profit Sharing.xlsx" & title == "Forms of Profit Sharing and Firm Performance: Theoretical Foundations and Empirical Problems" 
replace journal = "International journal of industrial organization" if journal == "Book" & filename == "r partiel January 2016 111 studies.xlsx" & title == "The effects of worker participation in management, profits, and ownership of assets on enterprise performance" 
replace YEAR = 1981 if filename == "Copy of RD and productivity in OECD firms and industries_With Authors.xlsx" & doi == "https://doi.org/10.1016/0165-1765(83)90182-9" 
replace journal = "The american economic review" if journal == "Economics letters" & filename == "Copy of RD and productivity in OECD firms and industries_With Authors.xlsx" & doi == "https://doi.org/10.1016/0165-1765(83)90182-9" 
collapse (firstnm) journal filename (mean) citationZscore  propfemaleauthors  Unknown  YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates  ShareWEST ShareNonWEST OutsideTop100  ShortTime JournalLongTime OneFemale  Female50 AllFemale HengelFEMALE ImpactFactor lnacceptance_time_weeks absFAT if effectsize !=. & standarderror !=. & NonJournal ==1 & NONBUSINESS !=1 & Extreme ==0 , by(studyid)
encode journal, gen(Njournal)
encode filename, gen(Nresearcharea)
replace propfemaleauthors = round(propfemaleauthors, 0.0001)
reg citationZscore i.Njournal i.Nresearcharea i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates OutsideTop100 ShareWEST ShareNonWEST propfemaleauthors  Unknown  , cluster(studyid)
restore

*****************************************************************************************************************************************************************************************
*** TABLE 7  Impact Factors, Acceptance Time, and Publication Selection Bias
** Use the collapsed data for this citations analysis
preserve
*** correct multiple years published
replace YEAR = 1988 if filename == "r partiel January 2016 111 studies.xlsx" & title == "The effects of worker participation in management, profits, and ownership of assets on enterprise performance" 
replace YEAR = 1987 if filename == "Profit Sharing.xlsx" & title == "Forms of Profit Sharing and Firm Performance: Theoretical Foundations and Empirical Problems" 
replace journal = "International journal of industrial organization" if journal == "Book" & filename == "r partiel January 2016 111 studies.xlsx" & title == "The effects of worker participation in management, profits, and ownership of assets on enterprise performance" 
replace YEAR = 1981 if filename == "Copy of RD and productivity in OECD firms and industries_With Authors.xlsx" & doi == "https://doi.org/10.1016/0165-1765(83)90182-9" 
replace journal = "The american economic review" if journal == "Economics letters" & filename == "Copy of RD and productivity in OECD firms and industries_With Authors.xlsx" & doi == "https://doi.org/10.1016/0165-1765(83)90182-9" 

collapse (firstnm) journal filename (mean) citationZscore  propfemaleauthors  Unknown  YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates  ShareWEST ShareNonWEST OutsideTop100  ShortTime JournalLongTime OneFemale  Female50 AllFemale HengelFEMALE ImpactFactor lnacceptance_time_weeks absFAT author1_dummy1 author1_dummy2 author1_dummy3 author1_dummy4 author1_dummy5 author1_dummy6 author1_dummy7 author1_dummy8 author1_dummy9 author1_dummy10 author1_dummy11 author1_dummy12 author1_dummy13 author1_dummy14 author1_dummy15 author1_dummy16 author1_dummy17 author1_dummy18 author1_dummy19 author1_dummy20 author1_dummy21 author1_dummy22 author1_dummy23 author1_dummy24 author1_dummy25 author1_dummy26 author1_dummy27 author1_dummy28 author1_dummy29 author1_dummy30 author1_dummy31 author1_dummy32 author1_dummy33 author1_dummy34 author1_dummy35 author1_dummy36 author1_dummy37 author1_dummy38 author1_dummy39 author1_dummy40 author1_dummy41 author1_dummy42 author1_dummy43 author1_dummy44 author1_dummy45 author1_dummy46 author1_dummy47 author1_dummy48 author1_dummy49 author1_dummy50 author1_dummy51 author1_dummy52 author1_dummy53 author1_dummy54 author1_dummy55 author1_dummy56 author1_dummy57 author1_dummy58 author1_dummy59 author1_dummy60 author1_dummy61 author1_dummy62 author1_dummy63 author1_dummy64 author2_dummy1 author2_dummy2 author2_dummy3 author2_dummy4 author2_dummy5 author2_dummy6 author2_dummy7 author2_dummy8 author2_dummy9 author2_dummy10 author2_dummy11 author2_dummy12 author2_dummy13 author2_dummy14 author2_dummy15 author2_dummy16 author2_dummy17 author2_dummy18 author2_dummy19 author2_dummy20 author2_dummy21 author2_dummy22 author2_dummy23 author2_dummy24 author2_dummy25 author2_dummy26 author2_dummy27 author2_dummy28 author2_dummy29 author2_dummy30 author2_dummy31 author2_dummy32 author2_dummy33 author2_dummy34 author2_dummy35 author2_dummy36 author2_dummy37 author2_dummy38 author2_dummy39 author2_dummy40 author2_dummy41 author2_dummy42 author2_dummy43 author2_dummy44 author2_dummy45 author2_dummy46 author2_dummy47 author2_dummy48 author2_dummy49 author2_dummy50 author2_dummy51 author2_dummy52 author2_dummy53 author2_dummy54 author2_dummy55 author3_dummy1 author3_dummy2 author3_dummy3 author3_dummy4 author3_dummy5 author3_dummy6 author3_dummy7 author3_dummy8 author3_dummy9 author3_dummy10 author3_dummy11 author3_dummy12 author3_dummy13 author3_dummy14 author3_dummy15 author3_dummy16 author3_dummy17 author3_dummy18 author3_dummy19 author3_dummy20 author3_dummy21 author3_dummy22 author3_dummy23 author3_dummy24 author3_dummy25 author3_dummy26 author3_dummy27 author3_dummy28 author3_dummy29 author3_dummy30 author3_dummy31 author3_dummy32 author3_dummy33 author3_dummy34 author3_dummy35 author3_dummy36 author3_dummy37 author3_dummy38 author3_dummy39 author3_dummy40 author3_dummy41 author3_dummy42 author3_dummy43 author3_dummy44 author3_dummy45 author3_dummy46 author3_dummy47 author4_dummy1 author4_dummy2 author4_dummy3 author4_dummy4 author4_dummy5 author4_dummy6 author4_dummy7 author4_dummy8 author4_dummy9 author4_dummy10 author4_dummy11 author4_dummy12 author4_dummy13 author4_dummy14 author4_dummy15 author4_dummy16 author4_dummy17 author4_dummy18 author4_dummy19 author4_dummy20 author4_dummy21 author4_dummy22 author4_dummy23 author4_dummy24 author4_dummy25 author4_dummy26 author4_dummy27 author4_dummy28 author5_dummy1 author5_dummy2 author5_dummy3 author5_dummy4 author5_dummy5 author5_dummy6 author5_dummy7 author5_dummy8 author5_dummy9 author5_dummy10 author5_dummy11 author5_dummy12 author5_dummy13 author5_dummy14 author5_dummy15 author5_dummy16 author5_dummy17 author5_dummy18 author5_dummy19 author6_dummy1 author6_dummy2 author6_dummy3 author6_dummy4 author6_dummy5 author6_dummy6 author6_dummy7 author6_dummy8 author6_dummy9 author7_dummy1 author7_dummy2 author7_dummy3 author7_dummy4 author7_dummy5 author8_dummy1 author8_dummy2 author8_dummy3 author9_dummy1 author9_dummy2 author10_dummy1 author10_dummy2 author11_dummy1 if effectsize !=. & standarderror !=. & NonJournal !=1 & NONBUSINESS !=1 & Extreme == 0 , by(studyid)
encode journal, gen(Njournal)
encode filename, gen(Nresearcharea)
replace propfemaleauthors = round(propfemaleauthors, 0.0001)

*** Column (1) Baseline results
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100   Unknown  if  ShortTime ==0 & JournalLongTime == 1 , cluster(studyid)
*** Column (2) Impact factors
sum ImpactFactor if propfemaleauthors == 1, detail
sum ImpactFactor if propfemaleauthors == 0, detail
reg citationZscore  i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100 ImpactFactor  Unknown  if  ShortTime ==0 & JournalLongTime == 1 , cluster(studyid)
*** Column (3) journal fixed effects and interaction
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates c.propfemaleauthors##c.ImpactFactor ShareWEST ShareNonWEST OutsideTop100   Unknown  if  ShortTime ==0 & JournalLongTime == 1 , cluster(studyid)
margins, dydx(propfemaleauthors) at( Impact =(3.381253))
margins, dydx(propfemaleauthors) at( Impact =(0(1)13))
*** Column (4) Acceptance time
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100   Unknown lnacceptance_time_weeks  if  ShortTime ==0 & JournalLongTime == 1 , cluster(studyid)
*** Column (5) Without most biased
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100   Unknown  if ShortTime ==0 & JournalLongTime == 1 & absFAT < 2 , cluster(studyid)
*** Colunmn (6) Only most biased
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates propfemaleauthors ShareWEST ShareNonWEST OutsideTop100   Unknown  if ShortTime ==0 & JournalLongTime == 1 & absFAT >= 2 , cluster(studyid)
*** Column (7) Language
reg citationZscore i.Njournal##c.YEAR i.Nresearcharea##c.YEAR i.YEAR temporal_rank tstatistic sign numberofauthors authorgroupshareofestimates author1_dummy1 author1_dummy2 author1_dummy3 author1_dummy4 author1_dummy5 author1_dummy6 author1_dummy7 author1_dummy8 author1_dummy9 author1_dummy10 author1_dummy11 author1_dummy12 author1_dummy13 author1_dummy14 author1_dummy15 author1_dummy16 author1_dummy17 author1_dummy18 author1_dummy19 author1_dummy20 author1_dummy21 author1_dummy22 author1_dummy23 author1_dummy24 author1_dummy25 author1_dummy26 author1_dummy27 author1_dummy28 author1_dummy29 author1_dummy30 author1_dummy31 author1_dummy32 author1_dummy33 author1_dummy34 author1_dummy35 author1_dummy36 author1_dummy37 author1_dummy38 author1_dummy39 author1_dummy40 author1_dummy41 author1_dummy42 author1_dummy43 author1_dummy44 author1_dummy45 author1_dummy46 author1_dummy47 author1_dummy48 author1_dummy49 author1_dummy50 author1_dummy51 author1_dummy52 author1_dummy53 author1_dummy54 author1_dummy55 author1_dummy56 author1_dummy57 author1_dummy58 author1_dummy59 author1_dummy60 author1_dummy61 author1_dummy62 author1_dummy63 author1_dummy64 author2_dummy1 author2_dummy2 author2_dummy3 author2_dummy4 author2_dummy5 author2_dummy6 author2_dummy7 author2_dummy8 author2_dummy9 author2_dummy10 author2_dummy11 author2_dummy12 author2_dummy13 author2_dummy14 author2_dummy15 author2_dummy16 author2_dummy17 author2_dummy18 author2_dummy19 author2_dummy20 author2_dummy21 author2_dummy22 author2_dummy23 author2_dummy24 author2_dummy25 author2_dummy26 author2_dummy27 author2_dummy28 author2_dummy29 author2_dummy30 author2_dummy31 author2_dummy32 author2_dummy33 author2_dummy34 author2_dummy35 author2_dummy36 author2_dummy37 author2_dummy38 author2_dummy39 author2_dummy40 author2_dummy41 author2_dummy42 author2_dummy43 author2_dummy44 author2_dummy45 author2_dummy46 author2_dummy47 author2_dummy48 author2_dummy49 author2_dummy50 author2_dummy51 author2_dummy52 author2_dummy53 author2_dummy54 author2_dummy55 author3_dummy1 author3_dummy2 author3_dummy3 author3_dummy4 author3_dummy5 author3_dummy6 author3_dummy7 author3_dummy8 author3_dummy9 author3_dummy10 author3_dummy11 author3_dummy12 author3_dummy13 author3_dummy14 author3_dummy15 author3_dummy16 author3_dummy17 author3_dummy18 author3_dummy19 author3_dummy20 author3_dummy21 author3_dummy22 author3_dummy23 author3_dummy24 author3_dummy25 author3_dummy26 author3_dummy27 author3_dummy28 author3_dummy29 author3_dummy30 author3_dummy31 author3_dummy32 author3_dummy33 author3_dummy34 author3_dummy35 author3_dummy36 author3_dummy37 author3_dummy38 author3_dummy39 author3_dummy40 author3_dummy41 author3_dummy42 author3_dummy43 author3_dummy44 author3_dummy45 author3_dummy46 author3_dummy47 author4_dummy1 author4_dummy2 author4_dummy3 author4_dummy4 author4_dummy5 author4_dummy6 author4_dummy7 author4_dummy8 author4_dummy9 author4_dummy10 author4_dummy11 author4_dummy12 author4_dummy13 author4_dummy14 author4_dummy15 author4_dummy16 author4_dummy17 author4_dummy18 author4_dummy19 author4_dummy20 author4_dummy21 author4_dummy22 author4_dummy23 author4_dummy24 author4_dummy25 author4_dummy26 author4_dummy27 author4_dummy28 author5_dummy1 author5_dummy2 author5_dummy3 author5_dummy4 author5_dummy5 author5_dummy6 author5_dummy7 author5_dummy8 author5_dummy9 author5_dummy10 author5_dummy11 author5_dummy12 author5_dummy13 author5_dummy14 author5_dummy15 author5_dummy16 author5_dummy17 author5_dummy18 author5_dummy19 author6_dummy1 author6_dummy2 author6_dummy3 author6_dummy4 author6_dummy5 author6_dummy6 author6_dummy7 author6_dummy8 author6_dummy9 author7_dummy1 author7_dummy2 author7_dummy3 author7_dummy4 author7_dummy5 author8_dummy1 author8_dummy2 author8_dummy3 author9_dummy1 author9_dummy2 author10_dummy1 author10_dummy2 author11_dummy1 propfemaleauthors ShareWEST ShareNonWEST OutsideTop100   Unknown  if ShortTime ==0 & JournalLongTime == 1 , cluster(studyid)
restore