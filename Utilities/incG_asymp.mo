within ThermalMatters.Utilities;

function incG_asymp
  extends Modelica.Icons.Function;
  input Real a,x;
  // 0 < order < 21
  input Integer order;
  output Real G,last;
  protected
    Integer ord,m;
    Real core,term,sum;
algorithm
  if order < 1 or order > 20 then
    print("incG_asymp error: input must respect 0 < order < 21 ... using order=1");
    ord := 1;
  end if;
  core := 1.0 / x;
  term := 1.0;
  sum := 0.0;
  for m in 1:ord loop
    term := term * core * (a - m);
    sum := sum + term;
  end for;
  G := x^(a-1) * exp(-x);
  last := G * term;
  G := G * sum;
  annotation(
    Documentation(info = "<html><head></head><body><h4>Syntax</h4>\n<blockquote><pre>(G,last) = ThermalMatters.Utilities.<b>incG_asymp</b>(a,x,order);\n</pre></blockquote>\n\n<h4>Description</h4>\n<p>\nThis function computes the x&gt;&gt;1 asymptotic expansion of the upper incomplete Gamma function to \"order\" order. The output \"last\" is the contribution from the last term in the expansion.</p>\n\n<p>0 &lt; order &lt; 21.</p><p>\nFor more details, see <a href=\"https://en.wikipedia.org/wiki/Incomplete_gamma_function\">Wikipedia</a>.&nbsp;</p>\n\n<h4>Example</h4>\n<blockquote><pre><br></pre></blockquote>\n\n<h4>See also</h4><div><br></div>\n</body></html>", revisions = "<html><head></head><body><table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">\n<tbody><tr><th>Date</th> <th align=\"left\">Description</th></tr>\n\n<tr><td>December 29, 2026</td>\n    <td>\n\n<table border=\"0\">\n<tbody><tr><td>\n         Initial version implemented by T. Burch.<br></td></tr></tbody></table>\n</td></tr>\n\n</tbody></table>\n</body></html>"));
end incG_asymp;