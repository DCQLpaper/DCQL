declare namespace math = "http://www.w3.org/2005/xpath-functions/math";
for $e in json-doc("events.json")[]
let $vis := $e.particles[][$$.status = 1]
let $sumpx := sum($vis.momentum.px)
let $sumpy := sum($vis.momentum.py)
let $met := math:sqrt($sumpx * $sumpx + $sumpy * $sumpy)
where $met > 50000
return { "event_number": $e.event_number, "met": $met }
