# AFTERHOURS_ | DAX reference

These measures come from the `Concerts` table in the packaged model. Start with Shows, Tickets, Gross and Per Ticket. Select a measure to view its formula.

<details>
<summary>Shows</summary>

```dax
Shows =
SUM(Concerts[ShowCount])
```

</details>

<details>
<summary>Tickets</summary>

```dax
Tickets =
SUM(Concerts[TicketsSold])
```

</details>

<details>
<summary>Gross</summary>

```dax
Gross =
SUM(Concerts[GrossUSD])
```

</details>

<details>
<summary>Per Ticket</summary>

```dax
Per Ticket =
DIVIDE([Gross],[Tickets])
```

</details>

<details>
<summary>Cities</summary>

```dax
Cities =
DISTINCTCOUNT(Concerts[City])
```

</details>

<details>
<summary>Venues</summary>

```dax
Venues =
DISTINCTCOUNT(Concerts[Venue])
```

</details>

<details>
<summary>Reports</summary>

```dax
Reports =
COUNTROWS(Concerts)
```

</details>

<details>
<summary>Avg Sold</summary>

```dax
Avg Sold =
CALCULATE(AVERAGE(Concerts[ReportedPct]),Concerts[ReportedPct] >= 0 && Concerts[ReportedPct] <= 100) / 100
```

</details>

<details>
<summary>Valid Reports</summary>

```dax
Valid Reports =
CALCULATE([Reports],Concerts[ReportedPct] >= 0 && Concerts[ReportedPct] <= 100)
```

</details>

<details>
<summary>Valid Shows</summary>

```dax
Valid Shows =
CALCULATE([Shows],Concerts[ReportedPct] >= 0 && Concerts[ReportedPct] <= 100)
```

</details>

<details>
<summary>At 100%</summary>

```dax
At 100% =
IF([Valid Reports]>0,CALCULATE([Reports],Concerts[ReportedPct]=100)+0)
```

</details>

<details>
<summary>Lower Avg</summary>

```dax
Lower Avg =
CALCULATE([Avg Sold],Concerts[Half]="Lower")
```

</details>

<details>
<summary>Lower N</summary>

```dax
Lower N =
CALCULATE([Reports],Concerts[Half]="Lower")
```

</details>

<details>
<summary>Lower Range</summary>

```dax
Lower Range =
VAR Src = FILTER(Concerts,Concerts[Half]="Lower") RETURN IF(COUNTROWS(Src)>0,FORMAT(MINX(Src,DIVIDE(Concerts[GrossUSD],Concerts[TicketsSold])),"$#,0.00") & " - " & FORMAT(MAXX(Src,DIVIDE(Concerts[GrossUSD],Concerts[TicketsSold])),"$#,0.00"))
```

</details>

<details>
<summary>Higher Avg</summary>

```dax
Higher Avg =
CALCULATE([Avg Sold],Concerts[Half]="Higher")
```

</details>

<details>
<summary>Higher N</summary>

```dax
Higher N =
CALCULATE([Reports],Concerts[Half]="Higher")
```

</details>

<details>
<summary>Higher Range</summary>

```dax
Higher Range =
VAR Src = FILTER(Concerts,Concerts[Half]="Higher") RETURN IF(COUNTROWS(Src)>0,FORMAT(MINX(Src,DIVIDE(Concerts[GrossUSD],Concerts[TicketsSold])),"$#,0.00") & " - " & FORMAT(MAXX(Src,DIVIDE(Concerts[GrossUSD],Concerts[TicketsSold])),"$#,0.00"))
```

</details>

<details>
<summary>Gap pp</summary>

```dax
Gap pp =
IF([Lower N]>0 && [Higher N]>0,([Higher Avg]-[Lower Avg])*100)
```

</details>

<details>
<summary>Ticket Display</summary>

```dax
Ticket Display =
IF(NOT ISBLANK([Tickets]),IF([Tickets]>=1000000,FORMAT([Tickets]/1000000,"0.00") & "M",FORMAT([Tickets],"#,0")))
```

</details>

<details>
<summary>Gross Display</summary>

```dax
Gross Display =
IF(NOT ISBLANK([Gross]),IF([Gross]>=1000000000,FORMAT([Gross]/1000000000,"$0.000") & "B",FORMAT([Gross]/1000000,"$0.00") & "M"))
```

</details>

<details>
<summary>Readout 1</summary>

```dax
Readout 1 =
VAR _str0 = FORMAT([Shows],"#,0")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>Readout 2</summary>

```dax
Readout 2 =
VAR _str1 = [Ticket Display]
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str1)),VAR _char = MID(_str1,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>Readout 3</summary>

```dax
Readout 3 =
VAR _str2 = [Gross Display]
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str2)),VAR _char = MID(_str2,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>Readout 4</summary>

```dax
Readout 4 =
VAR _str3 = FORMAT([Per Ticket],"$0.00")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str3)),VAR _char = MID(_str3,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>Trend 1</summary>

```dax
Trend 1 =
VAR _months = ADDCOLUMNS(ALL(Concerts[Month]),"@n",CALCULATE([Shows]))
VAR _active = FILTER(_months,[@n]>0)
VAR _first = MINX(_active,VALUE(LEFT(Concerts[Month],4))*12+VALUE(RIGHT(Concerts[Month],2)))
VAR _last = MAXX(_active,VALUE(LEFT(Concerts[Month],4))*12+VALUE(RIGHT(Concerts[Month],2)))
VAR _span = _last-_first
VAR _peak = MAXX(_active,[@n])
VAR _unit = SWITCH(TRUE(),_peak<=6,1,_peak<=15,2,_peak<=40,5,10)
VAR _top = MAX(1,ROUNDUP(DIVIDE(_peak,_unit),0)*_unit)
VAR _grid = CONCATENATEX(GENERATESERIES(0,_top,IF(MOD(_top,2)=0,_top/2,_top)),VAR _y = 115-ROUND(100*[Value]/_top,0) RETURN "<text x='1' y='" & (_y+5) & "' fill='rgb(208,194,226)' font-size='16' font-family='monospace'>" & [Value] & "</text><path d='M38 " & _y & "h757' stroke='rgb(105,77,133)' stroke-dasharray='2 5'/>","")
VAR _points = ADDCOLUMNS(GENERATESERIES(0,_span),
"@x",IF(_span=0,252,55+ROUND(715*DIVIDE([Value],_span),0)),
"@key",FORMAT(INT((_first+[Value]-1)/12),"0000") & "-" & FORMAT(1+MOD(_first+[Value]-1,12),"00"))
VAR _pts = ADDCOLUMNS(_points,"@shows",VAR _key=[@key] RETURN SUMX(FILTER(_months,Concerts[Month]=_key),[@n])+0)
VAR _line = CONCATENATEX(FILTER(_pts,[Value]>0),
 VAR _i=[Value]
 VAR _a=MAXX(FILTER(_pts,[Value]=_i-1),[@x])
 VAR _b=[@x]
 VAR _p=MAXX(FILTER(_pts,[Value]=_i-1),[@shows])
 VAR _q=[@shows]
 VAR _steps=MAX(1,ROUND((_b-_a)/5,0))
 RETURN CONCATENATEX(GENERATESERIES(0,_steps-1),
 VAR _x=_a+ROUND((_b-_a)*[Value]/_steps,0)
 VAR _y=113-4*ROUND(25*(_p+(_q-_p)*[Value]/_steps)/_top,0)
 RETURN "<rect x='" & _x & "' y='" & _y & "' width='4' height='4' fill='rgb(" & IF(_x<480,"255,112,197","255,170,101") & ")'/>",""),"")
VAR _labels = CONCATENATEX(_pts,
 VAR _x=[@x]
 VAR _y=115-ROUND(100*[@shows]/_top,0)
 VAR _date=DATE(VALUE(LEFT([@key],4)),VALUE(RIGHT([@key],2)),1)
 VAR _lab=UPPER(FORMAT(_date,IF(_span<9,"MMM yy","MMM"),"en-US"))
 RETURN "<rect x='" & (_x-5) & "' y='" & (_y-5) & "' width='10' height='10' fill='white'/><text x='" & _x & "' y='142' text-anchor='middle' font-family='monospace' font-size='16' fill='rgb(228,217,244)'>" & _lab & "</text>" &
 IF(_span<=7,"<text x='" & _x & "' y='" & IF(_y<28,_y+23,_y-10) & "' text-anchor='middle' font-family='monospace' font-size='17' fill='white'>" & [@shows] & "</text>",""),"")
RETURN IF(_peak>0,"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='407' height='148' viewBox='0 0 407 148'>" & _grid & _line & _labels & "</svg>")
```

</details>

<details>
<summary>Trend 2</summary>

```dax
Trend 2 =
VAR _months = ADDCOLUMNS(ALL(Concerts[Month]),"@n",CALCULATE([Shows]))
VAR _active = FILTER(_months,[@n]>0)
VAR _first = MINX(_active,VALUE(LEFT(Concerts[Month],4))*12+VALUE(RIGHT(Concerts[Month],2)))
VAR _last = MAXX(_active,VALUE(LEFT(Concerts[Month],4))*12+VALUE(RIGHT(Concerts[Month],2)))
VAR _span = _last-_first
VAR _peak = MAXX(_active,[@n])
VAR _unit = SWITCH(TRUE(),_peak<=6,1,_peak<=15,2,_peak<=40,5,10)
VAR _top = MAX(1,ROUNDUP(DIVIDE(_peak,_unit),0)*_unit)
VAR _grid = CONCATENATEX(GENERATESERIES(0,_top,IF(MOD(_top,2)=0,_top/2,_top)),VAR _y = 115-ROUND(100*[Value]/_top,0) RETURN "<text x='1' y='" & (_y+5) & "' fill='rgb(208,194,226)' font-size='16' font-family='monospace'>" & [Value] & "</text><path d='M38 " & _y & "h757' stroke='rgb(105,77,133)' stroke-dasharray='2 5'/>","")
VAR _points = ADDCOLUMNS(GENERATESERIES(0,_span),
"@x",IF(_span=0,252,55+ROUND(715*DIVIDE([Value],_span),0)),
"@key",FORMAT(INT((_first+[Value]-1)/12),"0000") & "-" & FORMAT(1+MOD(_first+[Value]-1,12),"00"))
VAR _pts = ADDCOLUMNS(_points,"@shows",VAR _key=[@key] RETURN SUMX(FILTER(_months,Concerts[Month]=_key),[@n])+0)
VAR _line = CONCATENATEX(FILTER(_pts,[Value]>0),
 VAR _i=[Value]
 VAR _a=MAXX(FILTER(_pts,[Value]=_i-1),[@x])
 VAR _b=[@x]
 VAR _p=MAXX(FILTER(_pts,[Value]=_i-1),[@shows])
 VAR _q=[@shows]
 VAR _steps=MAX(1,ROUND((_b-_a)/5,0))
 RETURN CONCATENATEX(GENERATESERIES(0,_steps-1),
 VAR _x=_a+ROUND((_b-_a)*[Value]/_steps,0)
 VAR _y=113-4*ROUND(25*(_p+(_q-_p)*[Value]/_steps)/_top,0)
 RETURN "<rect x='" & _x & "' y='" & _y & "' width='4' height='4' fill='rgb(" & IF(_x<480,"255,112,197","255,170,101") & ")'/>",""),"")
VAR _labels = CONCATENATEX(_pts,
 VAR _x=[@x]
 VAR _y=115-ROUND(100*[@shows]/_top,0)
 VAR _date=DATE(VALUE(LEFT([@key],4)),VALUE(RIGHT([@key],2)),1)
 VAR _lab=UPPER(FORMAT(_date,IF(_span<9,"MMM yy","MMM"),"en-US"))
 RETURN "<rect x='" & (_x-5) & "' y='" & (_y-5) & "' width='10' height='10' fill='white'/><text x='" & _x & "' y='142' text-anchor='middle' font-family='monospace' font-size='16' fill='rgb(228,217,244)'>" & _lab & "</text>" &
 IF(_span<=7,"<text x='" & _x & "' y='" & IF(_y<28,_y+23,_y-10) & "' text-anchor='middle' font-family='monospace' font-size='17' fill='white'>" & [@shows] & "</text>",""),"")
RETURN IF(_peak>0,"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='407' height='148' viewBox='407 0 407 148'>" & _grid & _line & _labels & "</svg>")
```

</details>

<details>
<summary>Acts</summary>

```dax
Acts =
DISTINCTCOUNT(Concerts[Artist])
```

</details>

<details>
<summary>Full share</summary>

```dax
Full share =
DIVIDE([At 100%]+0,[Valid Reports])
```

</details>

<details>
<summary>Sold Display</summary>

```dax
Sold Display =
IF(ISBLANK([Avg Sold]),"-",FORMAT([Avg Sold],"0.00%"))
```

</details>

<details>
<summary>LV Shows</summary>

```dax
LV Shows =
CALCULATE([Shows],KEEPFILTERS(Concerts[City]="Las Vegas"))
```

</details>

<details>
<summary>LV Tickets</summary>

```dax
LV Tickets =
CALCULATE([Tickets],KEEPFILTERS(Concerts[City]="Las Vegas"))
```

</details>

<details>
<summary>LV Gross</summary>

```dax
LV Gross =
CALCULATE([Gross],KEEPFILTERS(Concerts[City]="Las Vegas"))
```

</details>

<details>
<summary>LV Per Ticket</summary>

```dax
LV Per Ticket =
CALCULATE([Per Ticket],KEEPFILTERS(Concerts[City]="Las Vegas"))
```

</details>

<details>
<summary>MX Shows</summary>

```dax
MX Shows =
CALCULATE([Shows],KEEPFILTERS(Concerts[City]="Mexico City"))
```

</details>

<details>
<summary>MX Tickets</summary>

```dax
MX Tickets =
CALCULATE([Tickets],KEEPFILTERS(Concerts[City]="Mexico City"))
```

</details>

<details>
<summary>MX Gross</summary>

```dax
MX Gross =
CALCULATE([Gross],KEEPFILTERS(Concerts[City]="Mexico City"))
```

</details>

<details>
<summary>MX Per Ticket</summary>

```dax
MX Per Ticket =
CALCULATE([Per Ticket],KEEPFILTERS(Concerts[City]="Mexico City"))
```

</details>

<details>
<summary>Both Shows</summary>

```dax
Both Shows =
CALCULATE([Shows],KEEPFILTERS(Concerts[City] IN {"Las Vegas","Mexico City"}))
```

</details>

<details>
<summary>Both Ticket Display</summary>

```dax
Both Ticket Display =
CALCULATE([Ticket Display],KEEPFILTERS(Concerts[City] IN {"Las Vegas","Mexico City"}))
```

</details>

<details>
<summary>Both Gross Display</summary>

```dax
Both Gross Display =
CALCULATE([Gross Display],KEEPFILTERS(Concerts[City] IN {"Las Vegas","Mexico City"}))
```

</details>

<details>
<summary>Both Per Ticket</summary>

```dax
Both Per Ticket =
CALCULATE([Per Ticket],KEEPFILTERS(Concerts[City] IN {"Las Vegas","Mexico City"}))
```

</details>

<details>
<summary>KPI Acts</summary>

```dax
KPI Acts =
VAR _str0 = FORMAT([Acts],"#,0")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Cities</summary>

```dax
KPI Cities =
VAR _str0 = FORMAT([Cities],"#,0")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Venues</summary>

```dax
KPI Venues =
VAR _str0 = FORMAT([Venues],"#,0")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Valid Reports</summary>

```dax
KPI Valid Reports =
VAR _str0 = FORMAT([Valid Reports],"#,0")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI At 100%</summary>

```dax
KPI At 100% =
VAR _str0 = FORMAT([At 100%],"#,0")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Valid Shows</summary>

```dax
KPI Valid Shows =
VAR _str0 = FORMAT([Valid Shows],"#,0")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Sold</summary>

```dax
KPI Sold =
VAR _str0 = [Sold Display]
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Pair 1</summary>

```dax
KPI Pair 1 =
VAR _str0 = FORMAT([Both Shows],"#,0")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Pair 2</summary>

```dax
KPI Pair 2 =
VAR _str1 = [Both Ticket Display]
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str1)),VAR _char = MID(_str1,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Pair 3</summary>

```dax
KPI Pair 3 =
VAR _str2 = [Both Gross Display]
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str2)),VAR _char = MID(_str2,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Pair 4</summary>

```dax
KPI Pair 4 =
VAR _str3 = FORMAT([Both Per Ticket],"$0.00")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str3)),VAR _char = MID(_str3,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>Value Pixel Gross</summary>

```dax
Value Pixel Gross =
VAR _label = SELECTEDVALUE('Market3'[City])
VAR _list = ADDCOLUMNS(ALL('Market3'[City]),"@amount",CALCULATE([Gross],REMOVEFILTERS('Market1'), REMOVEFILTERS('Market2')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Market3'[City],ASC)
RETURN MAXX(FILTER(_topSix,'Market3'[City]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Pixel Gross</summary>

```dax
Blocks Pixel Gross =
VAR _label = SELECTEDVALUE('Market3'[City])
VAR _list = ADDCOLUMNS(ALL('Market3'[City]),"@amount",CALCULATE([Gross],REMOVEFILTERS('Market1'), REMOVEFILTERS('Market2')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Market3'[City],ASC)
VAR _n=[Value Pixel Gross]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"255,170,101","143,84,59")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Pixel Tickets</summary>

```dax
Value Pixel Tickets =
VAR _label = SELECTEDVALUE('Market2'[City])
VAR _list = ADDCOLUMNS(ALL('Market2'[City]),"@amount",CALCULATE([Tickets],REMOVEFILTERS('Market1'), REMOVEFILTERS('Market3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Market2'[City],ASC)
RETURN MAXX(FILTER(_topSix,'Market2'[City]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Pixel Tickets</summary>

```dax
Blocks Pixel Tickets =
VAR _label = SELECTEDVALUE('Market2'[City])
VAR _list = ADDCOLUMNS(ALL('Market2'[City]),"@amount",CALCULATE([Tickets],REMOVEFILTERS('Market1'), REMOVEFILTERS('Market3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Market2'[City],ASC)
VAR _n=[Value Pixel Tickets]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"255,112,197","129,55,106")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Pixel Shows</summary>

```dax
Value Pixel Shows =
VAR _label = SELECTEDVALUE('Market1'[City])
VAR _list = ADDCOLUMNS(ALL('Market1'[City]),"@amount",CALCULATE([Shows],REMOVEFILTERS('Market2'), REMOVEFILTERS('Market3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Market1'[City],ASC)
RETURN MAXX(FILTER(_topSix,'Market1'[City]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Pixel Shows</summary>

```dax
Blocks Pixel Shows =
VAR _label = SELECTEDVALUE('Market1'[City])
VAR _list = ADDCOLUMNS(ALL('Market1'[City]),"@amount",CALCULATE([Shows],REMOVEFILTERS('Market2'), REMOVEFILTERS('Market3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Market1'[City],ASC)
VAR _n=[Value Pixel Shows]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"174,145,255","88,67,128")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Tour Tickets</summary>

```dax
Value Tour Tickets =
VAR _label = SELECTEDVALUE('Act3'[Artist])
VAR _list = ADDCOLUMNS(ALL('Act3'[Artist]),"@amount",CALCULATE([Tickets],REMOVEFILTERS('Act1'), REMOVEFILTERS('Act2')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Act3'[Artist],ASC)
RETURN MAXX(FILTER(_topSix,'Act3'[Artist]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Tour Tickets</summary>

```dax
Blocks Tour Tickets =
VAR _label = SELECTEDVALUE('Act3'[Artist])
VAR _list = ADDCOLUMNS(ALL('Act3'[Artist]),"@amount",CALCULATE([Tickets],REMOVEFILTERS('Act1'), REMOVEFILTERS('Act2')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Act3'[Artist],ASC)
VAR _n=[Value Tour Tickets]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"255,170,101","143,84,59")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Tour Cities</summary>

```dax
Value Tour Cities =
VAR _label = SELECTEDVALUE('Act2'[Artist])
VAR _list = ADDCOLUMNS(ALL('Act2'[Artist]),"@amount",CALCULATE([Cities],REMOVEFILTERS('Act1'), REMOVEFILTERS('Act3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Act2'[Artist],ASC)
RETURN MAXX(FILTER(_topSix,'Act2'[Artist]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Tour Cities</summary>

```dax
Blocks Tour Cities =
VAR _label = SELECTEDVALUE('Act2'[Artist])
VAR _list = ADDCOLUMNS(ALL('Act2'[Artist]),"@amount",CALCULATE([Cities],REMOVEFILTERS('Act1'), REMOVEFILTERS('Act3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Act2'[Artist],ASC)
VAR _n=[Value Tour Cities]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"255,112,197","129,55,106")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Tour Shows</summary>

```dax
Value Tour Shows =
VAR _label = SELECTEDVALUE('Act1'[Artist])
VAR _list = ADDCOLUMNS(ALL('Act1'[Artist]),"@amount",CALCULATE([Shows],REMOVEFILTERS('Act2'), REMOVEFILTERS('Act3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Act1'[Artist],ASC)
RETURN MAXX(FILTER(_topSix,'Act1'[Artist]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Tour Shows</summary>

```dax
Blocks Tour Shows =
VAR _label = SELECTEDVALUE('Act1'[Artist])
VAR _list = ADDCOLUMNS(ALL('Act1'[Artist]),"@amount",CALCULATE([Shows],REMOVEFILTERS('Act2'), REMOVEFILTERS('Act3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Act1'[Artist],ASC)
VAR _n=[Value Tour Shows]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"174,145,255","88,67,128")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Shows per band</summary>

```dax
Value Shows per band =
VAR _label = SELECTEDVALUE('Size3'[Capacity Band])
VAR _list = ADDCOLUMNS(ALL('Size3'),"@amount",CALCULATE([Shows],REMOVEFILTERS('Place1'), REMOVEFILTERS('Place2')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Size3'[Capacity Band],ASC)
RETURN MAXX(FILTER(_topSix,'Size3'[Capacity Band]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Shows per band</summary>

```dax
Blocks Shows per band =
VAR _label = SELECTEDVALUE('Size3'[Capacity Band])
VAR _list = ADDCOLUMNS(ALL('Size3'),"@amount",CALCULATE([Shows],REMOVEFILTERS('Place1'), REMOVEFILTERS('Place2')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Size3'[Capacity Band],ASC)
VAR _n=[Value Shows per band]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"255,170,101","143,84,59")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Venue show bars</summary>

```dax
Value Venue show bars =
VAR _label = SELECTEDVALUE('Place1'[Venue])
VAR _list = ADDCOLUMNS(ALL('Place1'[Venue]),"@amount",CALCULATE([Shows],REMOVEFILTERS('Place2'), REMOVEFILTERS('Size3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Place1'[Venue],ASC)
RETURN MAXX(FILTER(_topSix,'Place1'[Venue]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Venue show bars</summary>

```dax
Blocks Venue show bars =
VAR _label = SELECTEDVALUE('Place1'[Venue])
VAR _list = ADDCOLUMNS(ALL('Place1'[Venue]),"@amount",CALCULATE([Shows],REMOVEFILTERS('Place2'), REMOVEFILTERS('Size3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Place1'[Venue],ASC)
VAR _n=[Value Venue show bars]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"174,145,255","88,67,128")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Venue ticket bars</summary>

```dax
Value Venue ticket bars =
VAR _label = SELECTEDVALUE('Place2'[Venue])
VAR _list = ADDCOLUMNS(ALL('Place2'[Venue]),"@amount",CALCULATE([Tickets],REMOVEFILTERS('Place1'), REMOVEFILTERS('Size3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Place2'[Venue],ASC)
RETURN MAXX(FILTER(_topSix,'Place2'[Venue]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Venue ticket bars</summary>

```dax
Blocks Venue ticket bars =
VAR _label = SELECTEDVALUE('Place2'[Venue])
VAR _list = ADDCOLUMNS(ALL('Place2'[Venue]),"@amount",CALCULATE([Tickets],REMOVEFILTERS('Place1'), REMOVEFILTERS('Size3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Place2'[Venue],ASC)
VAR _n=[Value Venue ticket bars]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"255,112,197","129,55,106")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Band Gap pp</summary>

```dax
Value Band Gap pp =
VAR _label = SELECTEDVALUE('Size3'[Capacity Band])
VAR _list = ADDCOLUMNS(ALL('Size3'),"@amount",CALCULATE([Gap pp],REMOVEFILTERS('Size1'), REMOVEFILTERS('Size2')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Size3'[Capacity Band],ASC)
RETURN MAXX(FILTER(_topSix,'Size3'[Capacity Band]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Band Gap pp</summary>

```dax
Blocks Band Gap pp =
VAR _label = SELECTEDVALUE('Size3'[Capacity Band])
VAR _list = ADDCOLUMNS(ALL('Size3'),"@amount",CALCULATE([Gap pp],REMOVEFILTERS('Size1'), REMOVEFILTERS('Size2')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Size3'[Capacity Band],ASC)
VAR _n=[Value Band Gap pp]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"255,170,101","143,84,59")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Band Valid Reports</summary>

```dax
Value Band Valid Reports =
VAR _label = SELECTEDVALUE('Size1'[Capacity Band])
VAR _list = ADDCOLUMNS(ALL('Size1'),"@amount",CALCULATE([Valid Reports],REMOVEFILTERS('Size2'), REMOVEFILTERS('Size3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Size1'[Capacity Band],ASC)
RETURN MAXX(FILTER(_topSix,'Size1'[Capacity Band]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Band Valid Reports</summary>

```dax
Blocks Band Valid Reports =
VAR _label = SELECTEDVALUE('Size1'[Capacity Band])
VAR _list = ADDCOLUMNS(ALL('Size1'),"@amount",CALCULATE([Valid Reports],REMOVEFILTERS('Size2'), REMOVEFILTERS('Size3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Size1'[Capacity Band],ASC)
VAR _n=[Value Band Valid Reports]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"174,145,255","88,67,128")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Band Full share</summary>

```dax
Value Band Full share =
VAR _label = SELECTEDVALUE('Size2'[Capacity Band])
VAR _list = ADDCOLUMNS(ALL('Size2'),"@amount",CALCULATE([Full share],REMOVEFILTERS('Size1'), REMOVEFILTERS('Size3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Size2'[Capacity Band],ASC)
RETURN MAXX(FILTER(_topSix,'Size2'[Capacity Band]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Band Full share</summary>

```dax
Blocks Band Full share =
VAR _label = SELECTEDVALUE('Size2'[Capacity Band])
VAR _list = ADDCOLUMNS(ALL('Size2'),"@amount",CALCULATE([Full share],REMOVEFILTERS('Size1'), REMOVEFILTERS('Size3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Size2'[Capacity Band],ASC)
VAR _n=[Value Band Full share]
VAR _peak=1
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"255,112,197","129,55,106")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Compare Gross</summary>

```dax
Value Compare Gross =
VAR _label = SELECTEDVALUE('Market3'[City])
VAR _list = ADDCOLUMNS(FILTER(ALL('Market3'[City]),'Market3'[City] IN {"Las Vegas","Mexico City"}),"@amount",CALCULATE([Gross],REMOVEFILTERS('Market1'), REMOVEFILTERS('Market2')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Market3'[City],ASC)
RETURN MAXX(FILTER(_topSix,'Market3'[City]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Compare Gross</summary>

```dax
Blocks Compare Gross =
VAR _label = SELECTEDVALUE('Market3'[City])
VAR _list = ADDCOLUMNS(FILTER(ALL('Market3'[City]),'Market3'[City] IN {"Las Vegas","Mexico City"}),"@amount",CALCULATE([Gross],REMOVEFILTERS('Market1'), REMOVEFILTERS('Market2')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Market3'[City],ASC)
VAR _n=[Value Compare Gross]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"255,170,101","143,84,59")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Compare Per Ticket</summary>

```dax
Value Compare Per Ticket =
VAR _label = SELECTEDVALUE('Market2'[City])
VAR _list = ADDCOLUMNS(FILTER(ALL('Market2'[City]),'Market2'[City] IN {"Las Vegas","Mexico City"}),"@amount",CALCULATE([Per Ticket],REMOVEFILTERS('Market1'), REMOVEFILTERS('Market3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Market2'[City],ASC)
RETURN MAXX(FILTER(_topSix,'Market2'[City]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Compare Per Ticket</summary>

```dax
Blocks Compare Per Ticket =
VAR _label = SELECTEDVALUE('Market2'[City])
VAR _list = ADDCOLUMNS(FILTER(ALL('Market2'[City]),'Market2'[City] IN {"Las Vegas","Mexico City"}),"@amount",CALCULATE([Per Ticket],REMOVEFILTERS('Market1'), REMOVEFILTERS('Market3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Market2'[City],ASC)
VAR _n=[Value Compare Per Ticket]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"255,112,197","129,55,106")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Value Compare Tickets</summary>

```dax
Value Compare Tickets =
VAR _label = SELECTEDVALUE('Market1'[City])
VAR _list = ADDCOLUMNS(FILTER(ALL('Market1'[City]),'Market1'[City] IN {"Las Vegas","Mexico City"}),"@amount",CALCULATE([Tickets],REMOVEFILTERS('Market2'), REMOVEFILTERS('Market3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Market1'[City],ASC)
RETURN MAXX(FILTER(_topSix,'Market1'[City]=_label),[@amount])
```

</details>

<details>
<summary>Blocks Compare Tickets</summary>

```dax
Blocks Compare Tickets =
VAR _label = SELECTEDVALUE('Market1'[City])
VAR _list = ADDCOLUMNS(FILTER(ALL('Market1'[City]),'Market1'[City] IN {"Las Vegas","Mexico City"}),"@amount",CALCULATE([Tickets],REMOVEFILTERS('Market2'), REMOVEFILTERS('Market3')))
VAR _topSix = TOPN(6,FILTER(_list,NOT ISBLANK([@amount])),[@amount],DESC,'Market1'[City],ASC)
VAR _n=[Value Compare Tickets]
VAR _peak=MAXX(_topSix,[@amount])
VAR _lit=CALCULATE(COUNTROWS(Concerts))>0
VAR _color=IF(_lit,"174,145,255","88,67,128")
VAR _units=IF(_n>0,MAX(1,ROUND(28*DIVIDE(_n,_peak),0)),0)
VAR _tiles=CONCATENATEX(GENERATESERIES(0,27),"<path fill='rgb(" & IF([Value]<_units,_color,"40,27,58") & ")' d='M" & ([Value]*8) & " 2h7v7h-7Z M" & ([Value]*8) & " 11h7v7h-7Z'/>","")
RETURN IF(NOT ISBLANK(_n),"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='224' height='20' viewBox='0 0 224 20'>" & _tiles & "</svg>")
```

</details>

<details>
<summary>Top Ten Gross</summary>

```dax
Top Ten Gross =
SUMX(TOPN(10,ALL(Concerts[Artist]),[Gross],DESC,Concerts[Artist],ASC),[Gross])
```

</details>

<details>
<summary>Top Ten Share</summary>

```dax
Top Ten Share =
DIVIDE([Top Ten Gross],[Gross])
```

</details>

<details>
<summary>Act Gross</summary>

```dax
Act Gross =
IF(CONTAINS(TOPN(10,ALL(Concerts[Artist]),[Gross],DESC,Concerts[Artist],ASC),Concerts[Artist],SELECTEDVALUE(Concerts[Artist])),[Gross])
```

</details>

<details>
<summary>Act Share</summary>

```dax
Act Share =
DIVIDE([Act Gross],CALCULATE([Gross],REMOVEFILTERS(Concerts[Artist])))
```

</details>

<details>
<summary>Top Shows</summary>

```dax
Top Shows =
IF(NOT ISBLANK([Act Gross]),[Shows])
```

</details>

<details>
<summary>Leading Act</summary>

```dax
Leading Act =
CONCATENATEX(TOPN(1,VALUES(Concerts[Artist]),[Gross],DESC,Concerts[Artist],ASC),Concerts[Artist],"")
```

</details>

<details>
<summary>Lead Share</summary>

```dax
Lead Share =
DIVIDE(MAXX(VALUES(Concerts[Artist]),[Gross]),[Gross])
```

</details>

<details>
<summary>Per Show</summary>

```dax
Per Show =
DIVIDE([Gross],[Shows])
```

</details>

<details>
<summary>Minimum Shows</summary>

```dax
Minimum Shows =
VALUE(SELECTEDVALUE(ShowLimit[Minimum],"3"))
```

</details>

<details>
<summary>Minimum Acts</summary>

```dax
Minimum Acts =
VALUE(SELECTEDVALUE(ActLimit[Minimum],"1"))
```

</details>

<details>
<summary>Cities Included</summary>

```dax
Cities Included =
COUNTROWS(FILTER(VALUES(Concerts[City]),[Acts]>=[Minimum Acts]))+0
```

</details>

<details>
<summary>Included Acts</summary>

```dax
Included Acts =
IF([Acts]>=[Minimum Acts],[Acts])
```

</details>

<details>
<summary>City Revenue</summary>

```dax
City Revenue =
IF([Acts]>=[Minimum Acts],[Gross])
```

</details>

<details>
<summary>City Leader</summary>

```dax
City Leader =
IF([Acts]>=[Minimum Acts],[Leading Act])
```

</details>

<details>
<summary>City Share</summary>

```dax
City Share =
IF([Acts]>=[Minimum Acts],[Lead Share])
```

</details>

<details>
<summary>Repeat Venues</summary>

```dax
Repeat Venues =
COUNTROWS(FILTER(VALUES(Concerts[Venue]),[Shows]>=[Minimum Shows]))
```

</details>

<details>
<summary>Nights</summary>

```dax
Nights =
IF([Shows]>=[Minimum Shows],[Shows])
```

</details>

<details>
<summary>Repeat Yield</summary>

```dax
Repeat Yield =
IF([Shows]>=[Minimum Shows],[Per Show])
```

</details>

<details>
<summary>Minimum</summary>

```dax
Minimum =
MINX(Concerts,DIVIDE(Concerts[GrossUSD],Concerts[TicketsSold]))
```

</details>

<details>
<summary>Maximum</summary>

```dax
Maximum =
MAXX(Concerts,DIVIDE(Concerts[GrossUSD],Concerts[TicketsSold]))
```

</details>

<details>
<summary>Report Mean</summary>

```dax
Report Mean =
AVERAGEX(Concerts,DIVIDE(Concerts[GrossUSD],Concerts[TicketsSold]))
```

</details>

<details>
<summary>Q1</summary>

```dax
Q1 =
PERCENTILEX.INC(Concerts,DIVIDE(Concerts[GrossUSD],Concerts[TicketsSold]),0.25)
```

</details>

<details>
<summary>Median</summary>

```dax
Median =
PERCENTILEX.INC(Concerts,DIVIDE(Concerts[GrossUSD],Concerts[TicketsSold]),0.5)
```

</details>

<details>
<summary>Q3</summary>

```dax
Q3 =
PERCENTILEX.INC(Concerts,DIVIDE(Concerts[GrossUSD],Concerts[TicketsSold]),0.75)
```

</details>

<details>
<summary>IQR</summary>

```dax
IQR =
[Q3]-[Q1]
```

</details>

<details>
<summary>Mean Excl</summary>

```dax
Mean Excl =
CALCULATE([Report Mean],KEEPFILTERS(Concerts[Rank]<>216))
```

</details>

<details>
<summary>Ticket Excl</summary>

```dax
Ticket Excl =
CALCULATE([Per Ticket],KEEPFILTERS(Concerts[Rank]<>216))
```

</details>

<details>
<summary>Difference</summary>

```dax
Difference =
[Per Ticket]-[Ticket Excl]
```

</details>

<details>
<summary>Gross M</summary>

```dax
Gross M =
DIVIDE([Gross],1000000)
```

</details>

<details>
<summary>KPI Top Gross</summary>

```dax
KPI Top Gross =
VAR _str0 = FORMAT([Top Ten Gross]/1000000000,"$0.000") & "B"
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Concentration</summary>

```dax
KPI Concentration =
VAR _str0 = FORMAT([Top Ten Share],"0.00%")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Repeat Count</summary>

```dax
KPI Repeat Count =
VAR _str0 = FORMAT([Repeat Venues],"0")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Yield</summary>

```dax
KPI Yield =
VAR _str0 = FORMAT([Per Show]/1000000,"$0.00") & "M"
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Adjusted</summary>

```dax
KPI Adjusted =
VAR _str0 = FORMAT([Ticket Excl],"$0.00")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Delta</summary>

```dax
KPI Delta =
VAR _str0 = FORMAT([Difference],"$0.00")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>KPI Included</summary>

```dax
KPI Included =
VAR _str0 = FORMAT([Cities Included],"0")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

<details>
<summary>Pixel Reports</summary>

```dax
Pixel Reports =
VAR _str0 = FORMAT([Reports],"0")
RETURN "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='48' viewBox='0 0 200 48'>" & (CONCATENATEX(GENERATESERIES(1,LEN(_str0)),VAR _char = MID(_str0,[Value],1) VAR _d = SWITCH(_char,"0","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM3 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","1","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM2 2h1v1h-1ZM2 3h1v1h-1ZM2 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","2","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM0 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","3","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 1h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","4","M3 0h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM1 2h1v1h-1ZM3 2h1v1h-1ZM0 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM1 4h1v1h-1ZM2 4h1v1h-1ZM3 4h1v1h-1ZM4 4h1v1h-1ZM3 5h1v1h-1ZM3 6h1v1h-1Z","5","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","6","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM0 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","7","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM4 0h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM1 5h1v1h-1ZM1 6h1v1h-1Z","8","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","9","M1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1ZM4 4h1v1h-1ZM4 5h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","B","M0 0h1v1h-1ZM1 0h1v1h-1ZM2 0h1v1h-1ZM3 0h1v1h-1ZM0 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM1 6h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z","M","M0 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM4 2h1v1h-1ZM0 3h1v1h-1ZM2 3h1v1h-1ZM4 3h1v1h-1ZM0 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM4 6h1v1h-1Z","$","M2 0h1v1h-1ZM1 1h1v1h-1ZM2 1h1v1h-1ZM3 1h1v1h-1ZM4 1h1v1h-1ZM0 2h1v1h-1ZM2 2h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM2 4h1v1h-1ZM4 4h1v1h-1ZM0 5h1v1h-1ZM1 5h1v1h-1ZM2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1Z",".","M2 5h1v1h-1ZM3 5h1v1h-1ZM2 6h1v1h-1ZM3 6h1v1h-1Z",",","M2 4h1v1h-1ZM3 4h1v1h-1ZM2 5h1v1h-1ZM1 6h1v1h-1Z","%","M0 0h1v1h-1ZM1 0h1v1h-1ZM4 0h1v1h-1ZM0 1h1v1h-1ZM1 1h1v1h-1ZM4 1h1v1h-1ZM3 2h1v1h-1ZM2 3h1v1h-1ZM1 4h1v1h-1ZM0 5h1v1h-1ZM3 5h1v1h-1ZM4 5h1v1h-1ZM0 6h1v1h-1ZM3 6h1v1h-1ZM4 6h1v1h-1Z","-","M0 3h1v1h-1ZM1 3h1v1h-1ZM2 3h1v1h-1ZM3 3h1v1h-1ZM4 3h1v1h-1Z","") RETURN "<path fill='%23FFF4FD' transform='translate(" & (3+([Value]-1)*23) & " 10) scale(3.8)' d='" & _d & "'/>","",[Value],ASC)) & "</svg>"
```

</details>

