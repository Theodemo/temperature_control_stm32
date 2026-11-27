<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<eagle version="9.7.0">
<drawing>
<settings>
<setting alwaysvectorfont="no"/>
<setting verticaltext="up"/>
</settings>
<grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" altdistance="0.01" altunitdist="inch" altunit="inch"/>
<layers>
<layer number="1" name="Top" color="4" fill="1" visible="no" active="no"/>
<layer number="2" name="Route2" color="16" fill="1" visible="no" active="no"/>
<layer number="3" name="Route3" color="17" fill="1" visible="no" active="no"/>
<layer number="4" name="Route4" color="18" fill="1" visible="no" active="no"/>
<layer number="5" name="Route5" color="19" fill="1" visible="no" active="no"/>
<layer number="6" name="Route6" color="25" fill="1" visible="no" active="no"/>
<layer number="7" name="Route7" color="26" fill="1" visible="no" active="no"/>
<layer number="8" name="Route8" color="27" fill="1" visible="no" active="no"/>
<layer number="9" name="Route9" color="28" fill="1" visible="no" active="no"/>
<layer number="10" name="Route10" color="29" fill="1" visible="no" active="no"/>
<layer number="11" name="Route11" color="30" fill="1" visible="no" active="no"/>
<layer number="12" name="Route12" color="20" fill="1" visible="no" active="no"/>
<layer number="13" name="Route13" color="21" fill="1" visible="no" active="no"/>
<layer number="14" name="Route14" color="22" fill="1" visible="no" active="no"/>
<layer number="15" name="Route15" color="23" fill="1" visible="no" active="no"/>
<layer number="16" name="Bottom" color="1" fill="1" visible="no" active="no"/>
<layer number="17" name="Pads" color="2" fill="1" visible="no" active="no"/>
<layer number="18" name="Vias" color="2" fill="1" visible="no" active="no"/>
<layer number="19" name="Unrouted" color="6" fill="1" visible="no" active="no"/>
<layer number="20" name="Dimension" color="24" fill="1" visible="no" active="no"/>
<layer number="21" name="tPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="22" name="bPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="23" name="tOrigins" color="15" fill="1" visible="no" active="no"/>
<layer number="24" name="bOrigins" color="15" fill="1" visible="no" active="no"/>
<layer number="25" name="tNames" color="7" fill="1" visible="no" active="no"/>
<layer number="26" name="bNames" color="7" fill="1" visible="no" active="no"/>
<layer number="27" name="tValues" color="7" fill="1" visible="no" active="no"/>
<layer number="28" name="bValues" color="7" fill="1" visible="no" active="no"/>
<layer number="29" name="tStop" color="7" fill="3" visible="no" active="no"/>
<layer number="30" name="bStop" color="7" fill="6" visible="no" active="no"/>
<layer number="31" name="tCream" color="7" fill="4" visible="no" active="no"/>
<layer number="32" name="bCream" color="7" fill="5" visible="no" active="no"/>
<layer number="33" name="tFinish" color="6" fill="3" visible="no" active="no"/>
<layer number="34" name="bFinish" color="6" fill="6" visible="no" active="no"/>
<layer number="35" name="tGlue" color="7" fill="4" visible="no" active="no"/>
<layer number="36" name="bGlue" color="7" fill="5" visible="no" active="no"/>
<layer number="37" name="tTest" color="7" fill="1" visible="no" active="no"/>
<layer number="38" name="bTest" color="7" fill="1" visible="no" active="no"/>
<layer number="39" name="tKeepout" color="4" fill="11" visible="no" active="no"/>
<layer number="40" name="bKeepout" color="1" fill="11" visible="no" active="no"/>
<layer number="41" name="tRestrict" color="4" fill="10" visible="no" active="no"/>
<layer number="42" name="bRestrict" color="1" fill="10" visible="no" active="no"/>
<layer number="43" name="vRestrict" color="2" fill="10" visible="no" active="no"/>
<layer number="44" name="Drills" color="7" fill="1" visible="no" active="no"/>
<layer number="45" name="Holes" color="7" fill="1" visible="no" active="no"/>
<layer number="46" name="Milling" color="3" fill="1" visible="no" active="no"/>
<layer number="47" name="Measures" color="7" fill="1" visible="no" active="no"/>
<layer number="48" name="Document" color="7" fill="1" visible="no" active="no"/>
<layer number="49" name="Reference" color="7" fill="1" visible="no" active="no"/>
<layer number="51" name="tDocu" color="7" fill="1" visible="no" active="no"/>
<layer number="52" name="bDocu" color="7" fill="1" visible="no" active="no"/>
<layer number="88" name="SimResults" color="9" fill="1" visible="yes" active="yes"/>
<layer number="89" name="SimProbes" color="9" fill="1" visible="yes" active="yes"/>
<layer number="90" name="Modules" color="5" fill="1" visible="yes" active="yes"/>
<layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes"/>
<layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes"/>
<layer number="93" name="Pins" color="2" fill="1" visible="no" active="yes"/>
<layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes"/>
<layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes"/>
<layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes"/>
<layer number="97" name="Info" color="7" fill="1" visible="yes" active="yes"/>
<layer number="98" name="Guide" color="6" fill="1" visible="yes" active="yes"/>
</layers>
<schematic xreflabel="%F%N/%S.%C%R" xrefpart="/%S.%C%R">
<libraries>
<library name="frames" urn="urn:adsk.eagle:library:229">
<description>&lt;b&gt;Frames for Sheet and Layout&lt;/b&gt;</description>
<packages>
</packages>
<symbols>
<symbol name="A4L-LOC" urn="urn:adsk.eagle:symbol:13874/1" library_version="1">
<wire x1="256.54" y1="3.81" x2="256.54" y2="8.89" width="0.1016" layer="94"/>
<wire x1="256.54" y1="8.89" x2="256.54" y2="13.97" width="0.1016" layer="94"/>
<wire x1="256.54" y1="13.97" x2="256.54" y2="19.05" width="0.1016" layer="94"/>
<wire x1="256.54" y1="19.05" x2="256.54" y2="24.13" width="0.1016" layer="94"/>
<wire x1="161.29" y1="3.81" x2="161.29" y2="24.13" width="0.1016" layer="94"/>
<wire x1="161.29" y1="24.13" x2="215.265" y2="24.13" width="0.1016" layer="94"/>
<wire x1="215.265" y1="24.13" x2="256.54" y2="24.13" width="0.1016" layer="94"/>
<wire x1="246.38" y1="3.81" x2="246.38" y2="8.89" width="0.1016" layer="94"/>
<wire x1="246.38" y1="8.89" x2="256.54" y2="8.89" width="0.1016" layer="94"/>
<wire x1="246.38" y1="8.89" x2="215.265" y2="8.89" width="0.1016" layer="94"/>
<wire x1="215.265" y1="8.89" x2="215.265" y2="3.81" width="0.1016" layer="94"/>
<wire x1="215.265" y1="8.89" x2="215.265" y2="13.97" width="0.1016" layer="94"/>
<wire x1="215.265" y1="13.97" x2="256.54" y2="13.97" width="0.1016" layer="94"/>
<wire x1="215.265" y1="13.97" x2="215.265" y2="19.05" width="0.1016" layer="94"/>
<wire x1="215.265" y1="19.05" x2="256.54" y2="19.05" width="0.1016" layer="94"/>
<wire x1="215.265" y1="19.05" x2="215.265" y2="24.13" width="0.1016" layer="94"/>
<text x="217.17" y="15.24" size="2.54" layer="94">&gt;DRAWING_NAME</text>
<text x="217.17" y="10.16" size="2.286" layer="94">&gt;LAST_DATE_TIME</text>
<text x="230.505" y="5.08" size="2.54" layer="94">&gt;SHEET</text>
<text x="216.916" y="4.953" size="2.54" layer="94">Sheet:</text>
<frame x1="0" y1="0" x2="260.35" y2="179.07" columns="6" rows="4" layer="94"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="A4L-LOC" urn="urn:adsk.eagle:component:13926/1" prefix="FRAME" uservalue="yes" library_version="1">
<description>&lt;b&gt;FRAME&lt;/b&gt;&lt;p&gt;
DIN A4, landscape with location and doc. field</description>
<gates>
<gate name="G$1" symbol="A4L-LOC" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="con-ptr500" urn="urn:adsk.eagle:library:181">
<description>&lt;b&gt;PTR Connectors&lt;/b&gt;&lt;p&gt;
Aug. 2004 / PTR Meßtechnik:&lt;br&gt;
Die Bezeichnung der Serie AK505 wurde geändert.&lt;br&gt;
Es handelt sich hierbei um AK500 in horizontaler Ausführung.&lt;p&gt;
&lt;TABLE BORDER=0 CELLSPACING=1 CELLPADDING=2&gt;
  &lt;TR&gt;
    &lt;TD ALIGN=LEFT&gt;
      &lt;FONT SIZE=4 FACE=ARIAL&gt;&lt;B&gt;Alte Bezeichnung&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=LEFT&gt;
      &lt;FONT SIZE=4 FACE=ARIAL&gt;&lt;B&gt;Neue Bezeichnung&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD ALIGN=LEFT&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#FF0000"&gt;AK505/2,grau&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=LEFT&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#0000FF"&gt;AK500/2-5.0-H-GRAU&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD ALIGN=LEFT&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#FF0000"&gt;AK505/2DS,grau&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=LEFT&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#0000FF"&gt;AK500/2DS-5.0-H-GRAU&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD ALIGN=LEFT&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#FF0000"&gt;AKZ505/2,grau&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=LEFT&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#0000FF"&gt;AKZ500/2-5.08-H-GRAU&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
  &lt;/TABLE&gt;

&lt;author&gt;Created by librarian@cadsoft.de&lt;/author&gt;</description>
<packages>
<package name="AK550/2" urn="urn:adsk.eagle:footprint:9876/1" library_version="3">
<description>&lt;b&gt;AK550/2-16DS-3.5V&lt;/b&gt; PTR- Meßtechnik&lt;p&gt;
Conrad Elektronik Best. Nr. 729981 - 49</description>
<wire x1="2.241" y1="0.872" x2="0.878" y2="-0.491" width="0.1524" layer="51"/>
<wire x1="2.622" y1="0.491" x2="1.259" y2="-0.872" width="0.1524" layer="51"/>
<wire x1="2.241" y1="0.491" x2="1.259" y2="-0.491" width="0.6096" layer="51"/>
<wire x1="2.622" y1="0.491" x2="2.241" y2="0.872" width="0.1524" layer="51"/>
<wire x1="1.259" y1="-0.872" x2="0.878" y2="-0.491" width="0.1524" layer="51"/>
<wire x1="-1.259" y1="0.872" x2="-2.622" y2="-0.491" width="0.1524" layer="51"/>
<wire x1="-0.878" y1="0.491" x2="-2.241" y2="-0.872" width="0.1524" layer="51"/>
<wire x1="-1.259" y1="0.491" x2="-2.241" y2="-0.491" width="0.6096" layer="51"/>
<wire x1="-0.878" y1="0.491" x2="-1.259" y2="0.872" width="0.1524" layer="51"/>
<wire x1="-2.241" y1="-0.872" x2="-2.622" y2="-0.491" width="0.1524" layer="51"/>
<wire x1="3.4" y1="2.6" x2="3.4" y2="-3.45" width="0.2032" layer="21"/>
<wire x1="3.4" y1="-3.45" x2="-3.4" y2="-3.45" width="0.2032" layer="21"/>
<wire x1="-3.4" y1="-3.45" x2="-3.4" y2="2.6" width="0.2032" layer="21"/>
<wire x1="-3.4" y1="2.6" x2="3.4" y2="2.6" width="0.2032" layer="21"/>
<wire x1="3.35" y1="1.8" x2="-3.3" y2="1.8" width="0.2032" layer="21"/>
<wire x1="-3.3" y1="-3.15" x2="3.3" y2="-3.15" width="0.2032" layer="21"/>
<wire x1="3.3" y1="-1.9" x2="-3.3" y2="-1.9" width="0.2032" layer="21"/>
<wire x1="-2.75" y1="-2" x2="-2.75" y2="-3" width="0.1016" layer="21"/>
<wire x1="-0.75" y1="-2" x2="-0.75" y2="-3" width="0.1016" layer="21"/>
<wire x1="0.75" y1="-2" x2="0.75" y2="-3" width="0.1016" layer="21"/>
<wire x1="2.75" y1="-2" x2="2.75" y2="-3" width="0.1016" layer="21"/>
<circle x="1.75" y="0" radius="1.05" width="0.2032" layer="21"/>
<circle x="-1.75" y="0" radius="1.05" width="0.2032" layer="21"/>
<pad name="2" x="1.75" y="0" drill="1" diameter="1.5" shape="long" rot="R90"/>
<pad name="1" x="-1.75" y="0" drill="1" diameter="1.5" shape="long" rot="R90"/>
<text x="-3.175" y="3.175" size="1.778" layer="25">&gt;NAME</text>
<text x="-3.175" y="-5.715" size="1.778" layer="27">&gt;VALUE</text>
</package>
</packages>
<packages3d>
<package3d name="AK550/2" urn="urn:adsk.eagle:package:9907/1" type="box">
<description>AK550/2-16DS-3.5V PTR- Meßtechnik
Conrad Elektronik Best. Nr. 729981 - 49</description>
<packageinstances>
<packageinstance name="AK550/2"/>
</packageinstances>
</package3d>
</packages3d>
<symbols>
<symbol name="KLV" urn="urn:adsk.eagle:symbol:9842/1" library_version="3">
<circle x="1.27" y="0" radius="1.27" width="0.254" layer="94"/>
<text x="-1.27" y="0.889" size="1.778" layer="95" rot="R180">&gt;NAME</text>
<text x="-3.81" y="-3.683" size="1.778" layer="96">&gt;VALUE</text>
<pin name="KL" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="AK550/2" urn="urn:adsk.eagle:component:9940/2" prefix="X" library_version="3">
<description>&lt;b&gt;CONNECTOR&lt;/b&gt;</description>
<gates>
<gate name="-1" symbol="KLV" x="0" y="0" addlevel="always" swaplevel="1"/>
<gate name="-2" symbol="KLV" x="0" y="-5.08" addlevel="always" swaplevel="1"/>
</gates>
<devices>
<device name="" package="AK550/2">
<connects>
<connect gate="-1" pin="KL" pad="1"/>
<connect gate="-2" pin="KL" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:9907/1"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="MF" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
<attribute name="POPULARITY" value="1" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="transistor-power" urn="urn:adsk.eagle:library:400">
<description>&lt;b&gt;Power Transistors&lt;/b&gt;&lt;p&gt;
&lt;author&gt;Created by librarian@cadsoft.de&lt;/author&gt;</description>
<packages>
<package name="TO220BH" urn="urn:adsk.eagle:footprint:29377/1" library_version="4">
<description>&lt;b&gt;Molded Package&lt;/b&gt;&lt;p&gt;
grid 2.54 mm</description>
<wire x1="-5.207" y1="-1.27" x2="5.207" y2="-1.27" width="0.1524" layer="21"/>
<wire x1="5.207" y1="14.605" x2="-5.207" y2="14.605" width="0.1524" layer="21"/>
<wire x1="5.207" y1="-1.27" x2="5.207" y2="11.176" width="0.1524" layer="21"/>
<wire x1="5.207" y1="11.176" x2="4.318" y2="11.176" width="0.1524" layer="21"/>
<wire x1="4.318" y1="11.176" x2="4.318" y2="12.7" width="0.1524" layer="21"/>
<wire x1="4.318" y1="12.7" x2="5.207" y2="12.7" width="0.1524" layer="21"/>
<wire x1="5.207" y1="12.7" x2="5.207" y2="14.605" width="0.1524" layer="21"/>
<wire x1="-5.207" y1="-1.27" x2="-5.207" y2="11.176" width="0.1524" layer="21"/>
<wire x1="-5.207" y1="11.176" x2="-4.318" y2="11.176" width="0.1524" layer="21"/>
<wire x1="-4.318" y1="11.176" x2="-4.318" y2="12.7" width="0.1524" layer="21"/>
<wire x1="-4.318" y1="12.7" x2="-5.207" y2="12.7" width="0.1524" layer="21"/>
<wire x1="-5.207" y1="12.7" x2="-5.207" y2="14.605" width="0.1524" layer="21"/>
<wire x1="-4.572" y1="-0.635" x2="4.572" y2="-0.635" width="0.0508" layer="21"/>
<wire x1="4.572" y1="7.62" x2="4.572" y2="-0.635" width="0.0508" layer="21"/>
<wire x1="4.572" y1="7.62" x2="-4.572" y2="7.62" width="0.0508" layer="21"/>
<wire x1="-4.572" y1="-0.635" x2="-4.572" y2="7.62" width="0.0508" layer="21"/>
<circle x="0" y="11.176" radius="1.8034" width="0.1524" layer="21"/>
<circle x="0" y="11.176" radius="4.191" width="0" layer="42"/>
<circle x="0" y="11.176" radius="4.191" width="0" layer="43"/>
<pad name="G" x="-2.54" y="-6.35" drill="1.1176" shape="long" rot="R90"/>
<pad name="D" x="0" y="-6.35" drill="1.1176" shape="long" rot="R90"/>
<pad name="S" x="2.54" y="-6.35" drill="1.1176" shape="long" rot="R90"/>
<text x="-3.81" y="5.207" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.937" y="2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
<text x="-4.445" y="7.874" size="1.016" layer="21" ratio="10">A17,5mm</text>
<rectangle x1="2.159" y1="-4.699" x2="2.921" y2="-4.064" layer="21"/>
<rectangle x1="-0.381" y1="-4.699" x2="0.381" y2="-4.064" layer="21"/>
<rectangle x1="-2.921" y1="-4.699" x2="-2.159" y2="-4.064" layer="21"/>
<rectangle x1="-3.175" y1="-4.064" x2="-1.905" y2="-1.27" layer="21"/>
<rectangle x1="-0.635" y1="-4.064" x2="0.635" y2="-1.27" layer="21"/>
<rectangle x1="1.905" y1="-4.064" x2="3.175" y2="-1.27" layer="21"/>
<rectangle x1="-2.921" y1="-6.604" x2="-2.159" y2="-4.699" layer="51"/>
<rectangle x1="-0.381" y1="-6.604" x2="0.381" y2="-4.699" layer="51"/>
<rectangle x1="2.159" y1="-6.604" x2="2.921" y2="-4.699" layer="51"/>
<hole x="0" y="11.176" drill="3.302"/>
</package>
</packages>
<packages3d>
<package3d name="TO220BH" urn="urn:adsk.eagle:package:29490/1" type="box">
<description>Molded Package
grid 2.54 mm</description>
<packageinstances>
<packageinstance name="TO220BH"/>
</packageinstances>
</package3d>
</packages3d>
<symbols>
<symbol name="MFNS" urn="urn:adsk.eagle:symbol:29370/1" library_version="4">
<wire x1="-1.1176" y1="2.413" x2="-1.1176" y2="-2.54" width="0.254" layer="94"/>
<wire x1="-1.1176" y1="-2.54" x2="-2.54" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="2.54" y1="1.905" x2="0.5334" y2="1.905" width="0.1524" layer="94"/>
<wire x1="2.54" y1="0" x2="2.54" y2="-1.905" width="0.1524" layer="94"/>
<wire x1="0.508" y1="-1.905" x2="2.54" y2="-1.905" width="0.1524" layer="94"/>
<wire x1="2.54" y1="2.54" x2="2.54" y2="1.905" width="0.1524" layer="94"/>
<wire x1="2.54" y1="1.905" x2="5.08" y2="1.905" width="0.1524" layer="94"/>
<wire x1="5.08" y1="1.905" x2="5.08" y2="0.762" width="0.1524" layer="94"/>
<wire x1="5.08" y1="0.762" x2="5.08" y2="-1.905" width="0.1524" layer="94"/>
<wire x1="5.08" y1="-1.905" x2="2.54" y2="-1.905" width="0.1524" layer="94"/>
<wire x1="2.54" y1="-1.905" x2="2.54" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="5.08" y1="0.762" x2="4.445" y2="-0.635" width="0.1524" layer="94"/>
<wire x1="4.445" y1="-0.635" x2="5.715" y2="-0.635" width="0.1524" layer="94"/>
<wire x1="5.715" y1="-0.635" x2="5.08" y2="0.762" width="0.1524" layer="94"/>
<wire x1="4.445" y1="0.762" x2="5.08" y2="0.762" width="0.1524" layer="94"/>
<wire x1="5.08" y1="0.762" x2="5.715" y2="0.762" width="0.1524" layer="94"/>
<wire x1="5.715" y1="0.762" x2="5.969" y2="1.016" width="0.1524" layer="94"/>
<wire x1="4.445" y1="0.762" x2="4.191" y2="0.508" width="0.1524" layer="94"/>
<wire x1="0.508" y1="0" x2="1.778" y2="-0.508" width="0.1524" layer="94"/>
<wire x1="1.778" y1="-0.508" x2="1.778" y2="0.508" width="0.1524" layer="94"/>
<wire x1="1.778" y1="0.508" x2="0.508" y2="0" width="0.1524" layer="94"/>
<wire x1="1.651" y1="0" x2="2.54" y2="0" width="0.1524" layer="94"/>
<wire x1="1.651" y1="0.254" x2="0.762" y2="0" width="0.3048" layer="94"/>
<wire x1="0.762" y1="0" x2="1.651" y2="-0.254" width="0.3048" layer="94"/>
<wire x1="1.651" y1="-0.254" x2="1.651" y2="0" width="0.3048" layer="94"/>
<wire x1="1.651" y1="0" x2="1.397" y2="0" width="0.3048" layer="94"/>
<circle x="2.54" y="-1.905" radius="0.127" width="0.4064" layer="94"/>
<circle x="2.54" y="1.905" radius="0.127" width="0.4064" layer="94"/>
<text x="7.62" y="2.54" size="1.778" layer="95">&gt;NAME</text>
<text x="7.62" y="0" size="1.778" layer="96">&gt;VALUE</text>
<text x="1.27" y="2.54" size="0.8128" layer="93">D</text>
<text x="1.27" y="-3.175" size="0.8128" layer="93">S</text>
<text x="-2.54" y="-1.27" size="0.8128" layer="93">G</text>
<rectangle x1="-0.254" y1="-2.54" x2="0.508" y2="-1.27" layer="94"/>
<rectangle x1="-0.254" y1="1.27" x2="0.508" y2="2.54" layer="94"/>
<rectangle x1="-0.254" y1="-0.889" x2="0.508" y2="0.889" layer="94"/>
<pin name="G" x="-2.54" y="-2.54" visible="off" length="point" direction="pas"/>
<pin name="D" x="2.54" y="5.08" visible="off" length="short" direction="pas" rot="R270"/>
<pin name="S" x="2.54" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="IRLZ44Z" urn="urn:adsk.eagle:component:29572/2" prefix="Q" library_version="4">
<description>&lt;b&gt;N-Channel HEXFET® Power MOSFET&lt;/b&gt; Logic Level&lt;p&gt;
 AUTOMOTIVE MOSFET&lt;br&gt;
Source: http://www.irf.com/product-info/datasheets/data/irlz44zpbf.pdf</description>
<gates>
<gate name="G$1" symbol="MFNS" x="0" y="0"/>
</gates>
<devices>
<device name="" package="TO220BH">
<connects>
<connect gate="G$1" pin="D" pad="D"/>
<connect gate="G$1" pin="G" pad="G"/>
<connect gate="G$1" pin="S" pad="S"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:29490/1"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="POPULARITY" value="0" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="Tutorial - Fusion 360">
<description>Library of several components used in the Getting Started With Fusion Electronics tutorial.</description>
<packages>
</packages>
<symbols>
<symbol name="GND" urn="urn:adsk.eagle:symbol:16997206/1">
<description>Ground (GND) Arrow</description>
<wire x1="-1.27" y1="0" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="1.27" y1="0" x2="0" y2="-1.27" width="0.254" layer="94"/>
<wire x1="0" y1="-1.27" x2="-1.27" y2="0" width="0.254" layer="94"/>
<text x="0.127" y="-3.175" size="1.778" layer="96" align="bottom-center">&gt;VALUE</text>
<pin name="GND" x="0" y="2.54" visible="off" length="short" direction="sup" rot="R270"/>
</symbol>
<symbol name="+V" urn="urn:adsk.eagle:symbol:16997213/1">
<wire x1="-1.905" y1="0" x2="1.905" y2="0" width="0.254" layer="94"/>
<text x="0.127" y="0.762" size="1.778" layer="96" align="bottom-center">&gt;VALUE</text>
<pin name="+V" x="0" y="-2.54" visible="off" length="short" direction="sup" rot="R90"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="GND" urn="urn:adsk.eagle:component:16997230/2" prefix="SUPPLY" uservalue="yes">
<description>&lt;b&gt;SUPPLY SYMBOL&lt;/b&gt; - Ground (GND) Arrow</description>
<gates>
<gate name="G$1" symbol="GND" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name="">
<attribute name="CATEGORY" value="Supply" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="+V" urn="urn:adsk.eagle:component:16997231/2" prefix="SUPPLY" uservalue="yes">
<description>&lt;b&gt;SUPPLY SYMBOL&lt;/b&gt;  Positive Voltage (+V) Bar</description>
<gates>
<gate name="G$1" symbol="+V" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name="">
<attribute name="CATEGORY" value="Supply" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="prj-ips-jmb">
<description>&lt;p&gt; projets IPS - composants utilsés en projet 

&lt;p&gt; Auteur : J.-M. Bourgeot (2019)

&lt;p&gt; CONN_STM32_NUCLEO : embase MORPHO pour les cartes NUCLEO</description>
<packages>
<package name="CONN_STM32_NUCLEO">
<wire x1="2.425" y1="24.259" x2="2.425" y2="-24.259" width="0.2032" layer="21"/>
<wire x1="2.425" y1="-24.259" x2="-2.425" y2="-24.259" width="0.2032" layer="21"/>
<wire x1="-2.425" y1="-24.259" x2="-2.425" y2="24.259" width="0.2032" layer="21"/>
<wire x1="-2.425" y1="24.259" x2="2.425" y2="24.259" width="0.2032" layer="21"/>
<wire x1="-0.515" y1="23.605" x2="-0.515" y2="22.105" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="22.105" x2="-2.015" y2="22.105" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="22.105" x2="-2.015" y2="23.605" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="23.605" x2="-0.515" y2="23.605" width="0.2032" layer="51"/>
<wire x1="2.025" y1="23.605" x2="2.025" y2="22.105" width="0.2032" layer="51"/>
<wire x1="2.025" y1="22.105" x2="0.525" y2="22.105" width="0.2032" layer="51"/>
<wire x1="0.525" y1="22.105" x2="0.525" y2="23.605" width="0.2032" layer="51"/>
<wire x1="0.525" y1="23.605" x2="2.025" y2="23.605" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="21.065" x2="-0.515" y2="19.565" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="19.565" x2="-2.015" y2="19.565" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="19.565" x2="-2.015" y2="21.065" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="21.065" x2="-0.515" y2="21.065" width="0.2032" layer="51"/>
<wire x1="2.025" y1="21.065" x2="2.025" y2="19.565" width="0.2032" layer="51"/>
<wire x1="2.025" y1="19.565" x2="0.525" y2="19.565" width="0.2032" layer="51"/>
<wire x1="0.525" y1="19.565" x2="0.525" y2="21.065" width="0.2032" layer="51"/>
<wire x1="0.525" y1="21.065" x2="2.025" y2="21.065" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="18.525" x2="-0.515" y2="17.025" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="17.025" x2="-2.015" y2="17.025" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="17.025" x2="-2.015" y2="18.525" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="18.525" x2="-0.515" y2="18.525" width="0.2032" layer="51"/>
<wire x1="2.025" y1="18.525" x2="2.025" y2="17.025" width="0.2032" layer="51"/>
<wire x1="2.025" y1="17.025" x2="0.525" y2="17.025" width="0.2032" layer="51"/>
<wire x1="0.525" y1="17.025" x2="0.525" y2="18.525" width="0.2032" layer="51"/>
<wire x1="0.525" y1="18.525" x2="2.025" y2="18.525" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="15.985" x2="-0.515" y2="14.485" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="14.485" x2="-2.015" y2="14.485" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="14.485" x2="-2.015" y2="15.985" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="15.985" x2="-0.515" y2="15.985" width="0.2032" layer="51"/>
<wire x1="2.025" y1="15.985" x2="2.025" y2="14.485" width="0.2032" layer="51"/>
<wire x1="2.025" y1="14.485" x2="0.525" y2="14.485" width="0.2032" layer="51"/>
<wire x1="0.525" y1="14.485" x2="0.525" y2="15.985" width="0.2032" layer="51"/>
<wire x1="0.525" y1="15.985" x2="2.025" y2="15.985" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="13.445" x2="-0.515" y2="11.945" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="11.945" x2="-2.015" y2="11.945" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="11.945" x2="-2.015" y2="13.445" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="13.445" x2="-0.515" y2="13.445" width="0.2032" layer="51"/>
<wire x1="2.025" y1="13.445" x2="2.025" y2="11.945" width="0.2032" layer="51"/>
<wire x1="2.025" y1="11.945" x2="0.525" y2="11.945" width="0.2032" layer="51"/>
<wire x1="0.525" y1="11.945" x2="0.525" y2="13.445" width="0.2032" layer="51"/>
<wire x1="0.525" y1="13.445" x2="2.025" y2="13.445" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="10.905" x2="-0.515" y2="9.405" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="9.405" x2="-2.015" y2="9.405" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="9.405" x2="-2.015" y2="10.905" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="10.905" x2="-0.515" y2="10.905" width="0.2032" layer="51"/>
<wire x1="2.025" y1="10.905" x2="2.025" y2="9.405" width="0.2032" layer="51"/>
<wire x1="2.025" y1="9.405" x2="0.525" y2="9.405" width="0.2032" layer="51"/>
<wire x1="0.525" y1="9.405" x2="0.525" y2="10.905" width="0.2032" layer="51"/>
<wire x1="0.525" y1="10.905" x2="2.025" y2="10.905" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="8.365" x2="-0.515" y2="6.865" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="6.865" x2="-2.015" y2="6.865" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="6.865" x2="-2.015" y2="8.365" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="8.365" x2="-0.515" y2="8.365" width="0.2032" layer="51"/>
<wire x1="2.025" y1="8.365" x2="2.025" y2="6.865" width="0.2032" layer="51"/>
<wire x1="2.025" y1="6.865" x2="0.525" y2="6.865" width="0.2032" layer="51"/>
<wire x1="0.525" y1="6.865" x2="0.525" y2="8.365" width="0.2032" layer="51"/>
<wire x1="0.525" y1="8.365" x2="2.025" y2="8.365" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="5.825" x2="-0.515" y2="4.325" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="4.325" x2="-2.015" y2="4.325" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="4.325" x2="-2.015" y2="5.825" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="5.825" x2="-0.515" y2="5.825" width="0.2032" layer="51"/>
<wire x1="2.025" y1="5.825" x2="2.025" y2="4.325" width="0.2032" layer="51"/>
<wire x1="2.025" y1="4.325" x2="0.525" y2="4.325" width="0.2032" layer="51"/>
<wire x1="0.525" y1="4.325" x2="0.525" y2="5.825" width="0.2032" layer="51"/>
<wire x1="0.525" y1="5.825" x2="2.025" y2="5.825" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="3.285" x2="-0.515" y2="1.785" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="1.785" x2="-2.015" y2="1.785" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="1.785" x2="-2.015" y2="3.285" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="3.285" x2="-0.515" y2="3.285" width="0.2032" layer="51"/>
<wire x1="2.025" y1="3.285" x2="2.025" y2="1.785" width="0.2032" layer="51"/>
<wire x1="2.025" y1="1.785" x2="0.525" y2="1.785" width="0.2032" layer="51"/>
<wire x1="0.525" y1="1.785" x2="0.525" y2="3.285" width="0.2032" layer="51"/>
<wire x1="0.525" y1="3.285" x2="2.025" y2="3.285" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="0.745" x2="-0.515" y2="-0.755" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-0.755" x2="-2.015" y2="-0.755" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-0.755" x2="-2.015" y2="0.745" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="0.745" x2="-0.515" y2="0.745" width="0.2032" layer="51"/>
<wire x1="2.025" y1="0.745" x2="2.025" y2="-0.755" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-0.755" x2="0.525" y2="-0.755" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-0.755" x2="0.525" y2="0.745" width="0.2032" layer="51"/>
<wire x1="0.525" y1="0.745" x2="2.025" y2="0.745" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-1.795" x2="-0.515" y2="-3.295" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-3.295" x2="-2.015" y2="-3.295" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-3.295" x2="-2.015" y2="-1.795" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-1.795" x2="-0.515" y2="-1.795" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-1.795" x2="2.025" y2="-3.295" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-3.295" x2="0.525" y2="-3.295" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-3.295" x2="0.525" y2="-1.795" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-1.795" x2="2.025" y2="-1.795" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-4.335" x2="-0.515" y2="-5.835" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-5.835" x2="-2.015" y2="-5.835" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-5.835" x2="-2.015" y2="-4.335" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-4.335" x2="-0.515" y2="-4.335" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-4.335" x2="2.025" y2="-5.835" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-5.835" x2="0.525" y2="-5.835" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-5.835" x2="0.525" y2="-4.335" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-4.335" x2="2.025" y2="-4.335" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-6.875" x2="-0.515" y2="-8.375" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-8.375" x2="-2.015" y2="-8.375" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-8.375" x2="-2.015" y2="-6.875" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-6.875" x2="-0.515" y2="-6.875" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-6.875" x2="2.025" y2="-8.375" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-8.375" x2="0.525" y2="-8.375" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-8.375" x2="0.525" y2="-6.875" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-6.875" x2="2.025" y2="-6.875" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-9.415" x2="-0.515" y2="-10.915" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-10.915" x2="-2.015" y2="-10.915" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-10.915" x2="-2.015" y2="-9.415" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-9.415" x2="-0.515" y2="-9.415" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-9.415" x2="2.025" y2="-10.915" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-10.915" x2="0.525" y2="-10.915" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-10.915" x2="0.525" y2="-9.415" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-9.415" x2="2.025" y2="-9.415" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-11.955" x2="-0.515" y2="-13.455" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-13.455" x2="-2.015" y2="-13.455" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-13.455" x2="-2.015" y2="-11.955" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-11.955" x2="-0.515" y2="-11.955" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-11.955" x2="2.025" y2="-13.455" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-13.455" x2="0.525" y2="-13.455" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-13.455" x2="0.525" y2="-11.955" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-11.955" x2="2.025" y2="-11.955" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-14.495" x2="-0.515" y2="-15.995" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-15.995" x2="-2.015" y2="-15.995" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-15.995" x2="-2.015" y2="-14.495" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-14.495" x2="-0.515" y2="-14.495" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-14.495" x2="2.025" y2="-15.995" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-15.995" x2="0.525" y2="-15.995" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-15.995" x2="0.525" y2="-14.495" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-14.495" x2="2.025" y2="-14.495" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-17.035" x2="-0.515" y2="-18.535" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-18.535" x2="-2.015" y2="-18.535" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-18.535" x2="-2.015" y2="-17.035" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-17.035" x2="-0.515" y2="-17.035" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-17.035" x2="2.025" y2="-18.535" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-18.535" x2="0.525" y2="-18.535" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-18.535" x2="0.525" y2="-17.035" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-17.035" x2="2.025" y2="-17.035" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-19.575" x2="-0.515" y2="-21.075" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-21.075" x2="-2.015" y2="-21.075" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-21.075" x2="-2.015" y2="-19.575" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-19.575" x2="-0.515" y2="-19.575" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-19.575" x2="2.025" y2="-21.075" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-21.075" x2="0.525" y2="-21.075" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-21.075" x2="0.525" y2="-19.575" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-19.575" x2="2.025" y2="-19.575" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-22.115" x2="-0.515" y2="-23.615" width="0.2032" layer="51"/>
<wire x1="-0.515" y1="-23.615" x2="-2.015" y2="-23.615" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-23.615" x2="-2.015" y2="-22.115" width="0.2032" layer="51"/>
<wire x1="-2.015" y1="-22.115" x2="-0.515" y2="-22.115" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-22.115" x2="2.025" y2="-23.615" width="0.2032" layer="51"/>
<wire x1="2.025" y1="-23.615" x2="0.525" y2="-23.615" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-23.615" x2="0.525" y2="-22.115" width="0.2032" layer="51"/>
<wire x1="0.525" y1="-22.115" x2="2.025" y2="-22.115" width="0.2032" layer="51"/>
<wire x1="63.385" y1="24.259" x2="63.385" y2="-24.259" width="0.2032" layer="21"/>
<wire x1="63.385" y1="-24.259" x2="58.535" y2="-24.259" width="0.2032" layer="21"/>
<wire x1="58.535" y1="-24.259" x2="58.535" y2="24.259" width="0.2032" layer="21"/>
<wire x1="58.535" y1="24.259" x2="63.385" y2="24.259" width="0.2032" layer="21"/>
<wire x1="60.445" y1="23.605" x2="60.445" y2="22.105" width="0.2032" layer="51"/>
<wire x1="60.445" y1="22.105" x2="58.945" y2="22.105" width="0.2032" layer="51"/>
<wire x1="58.945" y1="22.105" x2="58.945" y2="23.605" width="0.2032" layer="51"/>
<wire x1="58.945" y1="23.605" x2="60.445" y2="23.605" width="0.2032" layer="51"/>
<wire x1="62.985" y1="23.605" x2="62.985" y2="22.105" width="0.2032" layer="51"/>
<wire x1="62.985" y1="22.105" x2="61.485" y2="22.105" width="0.2032" layer="51"/>
<wire x1="61.485" y1="22.105" x2="61.485" y2="23.605" width="0.2032" layer="51"/>
<wire x1="61.485" y1="23.605" x2="62.985" y2="23.605" width="0.2032" layer="51"/>
<wire x1="60.445" y1="21.065" x2="60.445" y2="19.565" width="0.2032" layer="51"/>
<wire x1="60.445" y1="19.565" x2="58.945" y2="19.565" width="0.2032" layer="51"/>
<wire x1="58.945" y1="19.565" x2="58.945" y2="21.065" width="0.2032" layer="51"/>
<wire x1="58.945" y1="21.065" x2="60.445" y2="21.065" width="0.2032" layer="51"/>
<wire x1="62.985" y1="21.065" x2="62.985" y2="19.565" width="0.2032" layer="51"/>
<wire x1="62.985" y1="19.565" x2="61.485" y2="19.565" width="0.2032" layer="51"/>
<wire x1="61.485" y1="19.565" x2="61.485" y2="21.065" width="0.2032" layer="51"/>
<wire x1="61.485" y1="21.065" x2="62.985" y2="21.065" width="0.2032" layer="51"/>
<wire x1="60.445" y1="18.525" x2="60.445" y2="17.025" width="0.2032" layer="51"/>
<wire x1="60.445" y1="17.025" x2="58.945" y2="17.025" width="0.2032" layer="51"/>
<wire x1="58.945" y1="17.025" x2="58.945" y2="18.525" width="0.2032" layer="51"/>
<wire x1="58.945" y1="18.525" x2="60.445" y2="18.525" width="0.2032" layer="51"/>
<wire x1="62.985" y1="18.525" x2="62.985" y2="17.025" width="0.2032" layer="51"/>
<wire x1="62.985" y1="17.025" x2="61.485" y2="17.025" width="0.2032" layer="51"/>
<wire x1="61.485" y1="17.025" x2="61.485" y2="18.525" width="0.2032" layer="51"/>
<wire x1="61.485" y1="18.525" x2="62.985" y2="18.525" width="0.2032" layer="51"/>
<wire x1="60.445" y1="15.985" x2="60.445" y2="14.485" width="0.2032" layer="51"/>
<wire x1="60.445" y1="14.485" x2="58.945" y2="14.485" width="0.2032" layer="51"/>
<wire x1="58.945" y1="14.485" x2="58.945" y2="15.985" width="0.2032" layer="51"/>
<wire x1="58.945" y1="15.985" x2="60.445" y2="15.985" width="0.2032" layer="51"/>
<wire x1="62.985" y1="15.985" x2="62.985" y2="14.485" width="0.2032" layer="51"/>
<wire x1="62.985" y1="14.485" x2="61.485" y2="14.485" width="0.2032" layer="51"/>
<wire x1="61.485" y1="14.485" x2="61.485" y2="15.985" width="0.2032" layer="51"/>
<wire x1="61.485" y1="15.985" x2="62.985" y2="15.985" width="0.2032" layer="51"/>
<wire x1="60.445" y1="13.445" x2="60.445" y2="11.945" width="0.2032" layer="51"/>
<wire x1="60.445" y1="11.945" x2="58.945" y2="11.945" width="0.2032" layer="51"/>
<wire x1="58.945" y1="11.945" x2="58.945" y2="13.445" width="0.2032" layer="51"/>
<wire x1="58.945" y1="13.445" x2="60.445" y2="13.445" width="0.2032" layer="51"/>
<wire x1="62.985" y1="13.445" x2="62.985" y2="11.945" width="0.2032" layer="51"/>
<wire x1="62.985" y1="11.945" x2="61.485" y2="11.945" width="0.2032" layer="51"/>
<wire x1="61.485" y1="11.945" x2="61.485" y2="13.445" width="0.2032" layer="51"/>
<wire x1="61.485" y1="13.445" x2="62.985" y2="13.445" width="0.2032" layer="51"/>
<wire x1="60.445" y1="10.905" x2="60.445" y2="9.405" width="0.2032" layer="51"/>
<wire x1="60.445" y1="9.405" x2="58.945" y2="9.405" width="0.2032" layer="51"/>
<wire x1="58.945" y1="9.405" x2="58.945" y2="10.905" width="0.2032" layer="51"/>
<wire x1="58.945" y1="10.905" x2="60.445" y2="10.905" width="0.2032" layer="51"/>
<wire x1="62.985" y1="10.905" x2="62.985" y2="9.405" width="0.2032" layer="51"/>
<wire x1="62.985" y1="9.405" x2="61.485" y2="9.405" width="0.2032" layer="51"/>
<wire x1="61.485" y1="9.405" x2="61.485" y2="10.905" width="0.2032" layer="51"/>
<wire x1="61.485" y1="10.905" x2="62.985" y2="10.905" width="0.2032" layer="51"/>
<wire x1="60.445" y1="8.365" x2="60.445" y2="6.865" width="0.2032" layer="51"/>
<wire x1="60.445" y1="6.865" x2="58.945" y2="6.865" width="0.2032" layer="51"/>
<wire x1="58.945" y1="6.865" x2="58.945" y2="8.365" width="0.2032" layer="51"/>
<wire x1="58.945" y1="8.365" x2="60.445" y2="8.365" width="0.2032" layer="51"/>
<wire x1="62.985" y1="8.365" x2="62.985" y2="6.865" width="0.2032" layer="51"/>
<wire x1="62.985" y1="6.865" x2="61.485" y2="6.865" width="0.2032" layer="51"/>
<wire x1="61.485" y1="6.865" x2="61.485" y2="8.365" width="0.2032" layer="51"/>
<wire x1="61.485" y1="8.365" x2="62.985" y2="8.365" width="0.2032" layer="51"/>
<wire x1="60.445" y1="5.825" x2="60.445" y2="4.325" width="0.2032" layer="51"/>
<wire x1="60.445" y1="4.325" x2="58.945" y2="4.325" width="0.2032" layer="51"/>
<wire x1="58.945" y1="4.325" x2="58.945" y2="5.825" width="0.2032" layer="51"/>
<wire x1="58.945" y1="5.825" x2="60.445" y2="5.825" width="0.2032" layer="51"/>
<wire x1="62.985" y1="5.825" x2="62.985" y2="4.325" width="0.2032" layer="51"/>
<wire x1="62.985" y1="4.325" x2="61.485" y2="4.325" width="0.2032" layer="51"/>
<wire x1="61.485" y1="4.325" x2="61.485" y2="5.825" width="0.2032" layer="51"/>
<wire x1="61.485" y1="5.825" x2="62.985" y2="5.825" width="0.2032" layer="51"/>
<wire x1="60.445" y1="3.285" x2="60.445" y2="1.785" width="0.2032" layer="51"/>
<wire x1="60.445" y1="1.785" x2="58.945" y2="1.785" width="0.2032" layer="51"/>
<wire x1="58.945" y1="1.785" x2="58.945" y2="3.285" width="0.2032" layer="51"/>
<wire x1="58.945" y1="3.285" x2="60.445" y2="3.285" width="0.2032" layer="51"/>
<wire x1="62.985" y1="3.285" x2="62.985" y2="1.785" width="0.2032" layer="51"/>
<wire x1="62.985" y1="1.785" x2="61.485" y2="1.785" width="0.2032" layer="51"/>
<wire x1="61.485" y1="1.785" x2="61.485" y2="3.285" width="0.2032" layer="51"/>
<wire x1="61.485" y1="3.285" x2="62.985" y2="3.285" width="0.2032" layer="51"/>
<wire x1="60.445" y1="0.745" x2="60.445" y2="-0.755" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-0.755" x2="58.945" y2="-0.755" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-0.755" x2="58.945" y2="0.745" width="0.2032" layer="51"/>
<wire x1="58.945" y1="0.745" x2="60.445" y2="0.745" width="0.2032" layer="51"/>
<wire x1="62.985" y1="0.745" x2="62.985" y2="-0.755" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-0.755" x2="61.485" y2="-0.755" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-0.755" x2="61.485" y2="0.745" width="0.2032" layer="51"/>
<wire x1="61.485" y1="0.745" x2="62.985" y2="0.745" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-1.795" x2="60.445" y2="-3.295" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-3.295" x2="58.945" y2="-3.295" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-3.295" x2="58.945" y2="-1.795" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-1.795" x2="60.445" y2="-1.795" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-1.795" x2="62.985" y2="-3.295" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-3.295" x2="61.485" y2="-3.295" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-3.295" x2="61.485" y2="-1.795" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-1.795" x2="62.985" y2="-1.795" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-4.335" x2="60.445" y2="-5.835" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-5.835" x2="58.945" y2="-5.835" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-5.835" x2="58.945" y2="-4.335" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-4.335" x2="60.445" y2="-4.335" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-4.335" x2="62.985" y2="-5.835" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-5.835" x2="61.485" y2="-5.835" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-5.835" x2="61.485" y2="-4.335" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-4.335" x2="62.985" y2="-4.335" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-6.875" x2="60.445" y2="-8.375" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-8.375" x2="58.945" y2="-8.375" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-8.375" x2="58.945" y2="-6.875" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-6.875" x2="60.445" y2="-6.875" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-6.875" x2="62.985" y2="-8.375" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-8.375" x2="61.485" y2="-8.375" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-8.375" x2="61.485" y2="-6.875" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-6.875" x2="62.985" y2="-6.875" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-9.415" x2="60.445" y2="-10.915" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-10.915" x2="58.945" y2="-10.915" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-10.915" x2="58.945" y2="-9.415" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-9.415" x2="60.445" y2="-9.415" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-9.415" x2="62.985" y2="-10.915" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-10.915" x2="61.485" y2="-10.915" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-10.915" x2="61.485" y2="-9.415" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-9.415" x2="62.985" y2="-9.415" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-11.955" x2="60.445" y2="-13.455" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-13.455" x2="58.945" y2="-13.455" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-13.455" x2="58.945" y2="-11.955" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-11.955" x2="60.445" y2="-11.955" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-11.955" x2="62.985" y2="-13.455" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-13.455" x2="61.485" y2="-13.455" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-13.455" x2="61.485" y2="-11.955" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-11.955" x2="62.985" y2="-11.955" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-14.495" x2="60.445" y2="-15.995" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-15.995" x2="58.945" y2="-15.995" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-15.995" x2="58.945" y2="-14.495" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-14.495" x2="60.445" y2="-14.495" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-14.495" x2="62.985" y2="-15.995" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-15.995" x2="61.485" y2="-15.995" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-15.995" x2="61.485" y2="-14.495" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-14.495" x2="62.985" y2="-14.495" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-17.035" x2="60.445" y2="-18.535" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-18.535" x2="58.945" y2="-18.535" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-18.535" x2="58.945" y2="-17.035" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-17.035" x2="60.445" y2="-17.035" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-17.035" x2="62.985" y2="-18.535" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-18.535" x2="61.485" y2="-18.535" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-18.535" x2="61.485" y2="-17.035" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-17.035" x2="62.985" y2="-17.035" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-19.575" x2="60.445" y2="-21.075" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-21.075" x2="58.945" y2="-21.075" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-21.075" x2="58.945" y2="-19.575" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-19.575" x2="60.445" y2="-19.575" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-19.575" x2="62.985" y2="-21.075" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-21.075" x2="61.485" y2="-21.075" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-21.075" x2="61.485" y2="-19.575" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-19.575" x2="62.985" y2="-19.575" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-22.115" x2="60.445" y2="-23.615" width="0.2032" layer="51"/>
<wire x1="60.445" y1="-23.615" x2="58.945" y2="-23.615" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-23.615" x2="58.945" y2="-22.115" width="0.2032" layer="51"/>
<wire x1="58.945" y1="-22.115" x2="60.445" y2="-22.115" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-22.115" x2="62.985" y2="-23.615" width="0.2032" layer="51"/>
<wire x1="62.985" y1="-23.615" x2="61.485" y2="-23.615" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-23.615" x2="61.485" y2="-22.115" width="0.2032" layer="51"/>
<wire x1="61.485" y1="-22.115" x2="62.985" y2="-22.115" width="0.2032" layer="51"/>
<wire x1="-4.572" y1="54.864" x2="65.532" y2="54.864" width="0.127" layer="21"/>
<wire x1="65.532" y1="54.864" x2="65.532" y2="-27.686" width="0.127" layer="21"/>
<wire x1="65.532" y1="-27.686" x2="-4.572" y2="-27.686" width="0.127" layer="21"/>
<wire x1="-4.572" y1="-27.686" x2="-4.572" y2="54.864" width="0.127" layer="21"/>
<pad name="1" x="-1.27" y="22.86" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="2" x="1.27" y="22.86" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="3" x="-1.27" y="20.32" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="4" x="1.27" y="20.32" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="5" x="-1.27" y="17.78" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="6" x="1.27" y="17.78" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="7" x="-1.27" y="15.24" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="8" x="1.27" y="15.24" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="9" x="-1.27" y="12.7" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="10" x="1.27" y="12.7" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="11" x="-1.27" y="10.16" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="12" x="1.27" y="10.16" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="13" x="-1.27" y="7.62" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="14" x="1.27" y="7.62" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="15" x="-1.27" y="5.08" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="16" x="1.27" y="5.08" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="17" x="-1.27" y="2.54" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="18" x="1.27" y="2.54" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="19" x="-1.27" y="0" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="20" x="1.27" y="0" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="21" x="-1.27" y="-2.54" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="22" x="1.27" y="-2.54" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="23" x="-1.27" y="-5.08" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="24" x="1.27" y="-5.08" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="25" x="-1.27" y="-7.62" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="26" x="1.27" y="-7.62" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="27" x="-1.27" y="-10.16" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="28" x="1.27" y="-10.16" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="29" x="-1.27" y="-12.7" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="30" x="1.27" y="-12.7" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="31" x="-1.27" y="-15.24" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="32" x="1.27" y="-15.24" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="33" x="-1.27" y="-17.78" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="34" x="1.27" y="-17.78" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="35" x="-1.27" y="-20.32" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="36" x="1.27" y="-20.32" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="37" x="-1.27" y="-22.86" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="38" x="1.27" y="-22.86" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="39" x="59.69" y="22.86" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="40" x="62.23" y="22.86" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="41" x="59.69" y="20.32" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="42" x="62.23" y="20.32" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="43" x="59.69" y="17.78" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="44" x="62.23" y="17.78" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="45" x="59.69" y="15.24" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="46" x="62.23" y="15.24" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="47" x="59.69" y="12.7" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="48" x="62.23" y="12.7" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="49" x="59.69" y="10.16" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="50" x="62.23" y="10.16" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="51" x="59.69" y="7.62" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="52" x="62.23" y="7.62" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="53" x="59.69" y="5.08" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="54" x="62.23" y="5.08" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="55" x="59.69" y="2.54" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="56" x="62.23" y="2.54" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="57" x="59.69" y="0" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="58" x="62.23" y="0" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="59" x="59.69" y="-2.54" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="60" x="62.23" y="-2.54" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="61" x="59.69" y="-5.08" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="62" x="62.23" y="-5.08" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="63" x="59.69" y="-7.62" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="64" x="62.23" y="-7.62" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="65" x="59.69" y="-10.16" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="66" x="62.23" y="-10.16" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="67" x="59.69" y="-12.7" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="68" x="62.23" y="-12.7" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="69" x="59.69" y="-15.24" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="70" x="62.23" y="-15.24" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="71" x="59.69" y="-17.78" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="72" x="62.23" y="-17.78" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="73" x="59.69" y="-20.32" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="74" x="62.23" y="-20.32" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="75" x="59.69" y="-22.86" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<pad name="76" x="62.23" y="-22.86" drill="1" diameter="1.5" shape="octagon" rot="R270"/>
<text x="-4.318" y="23.368" size="1.6764" layer="21" font="vector" rot="R270">1</text>
<text x="2.794" y="23.368" size="1.6764" layer="21" font="vector" rot="R270">2</text>
<text x="-2.54" y="24.765" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-26.035" size="1.27" layer="27">&gt;VALUE</text>
<text x="56.642" y="23.368" size="1.6764" layer="21" font="vector" rot="R270">1</text>
<text x="63.754" y="23.368" size="1.6764" layer="21" font="vector" rot="R270">2</text>
<text x="58.42" y="24.765" size="1.27" layer="25">&gt;NAME</text>
<text x="58.42" y="-26.035" size="1.27" layer="27">&gt;VALUE</text>
</package>
</packages>
<symbols>
<symbol name="MPINV">
<text x="-1.27" y="1.27" size="1.778" layer="96">&gt;VALUE</text>
<text x="2.54" y="-0.762" size="1.524" layer="95">&gt;NAME</text>
<rectangle x1="0" y1="-0.254" x2="1.778" y2="0.254" layer="94"/>
<pin name="1" x="-2.54" y="0" visible="off" length="short" direction="pas"/>
</symbol>
<symbol name="MPIN">
<text x="2.54" y="-0.762" size="1.524" layer="95">&gt;NAME</text>
<rectangle x1="0" y1="-0.254" x2="1.778" y2="0.254" layer="94"/>
<pin name="1" x="-2.54" y="0" visible="off" length="short" direction="pas"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="NUCLEO-F411RE" prefix="STM-">
<gates>
<gate name="PC10" symbol="MPINV" x="-33.02" y="20.32" addlevel="always"/>
<gate name="PC11" symbol="MPIN" x="-30.48" y="17.78" addlevel="always"/>
<gate name="PC12" symbol="MPIN" x="-33.02" y="15.24" addlevel="always"/>
<gate name="PD2" symbol="MPIN" x="-30.48" y="12.7" addlevel="always"/>
<gate name="VDD" symbol="MPIN" x="-33.02" y="10.16" addlevel="always"/>
<gate name="E5V" symbol="MPIN" x="-30.48" y="7.62" addlevel="always"/>
<gate name="BOOT0" symbol="MPIN" x="-33.02" y="5.08" addlevel="always"/>
<gate name="GND@1" symbol="MPIN" x="-30.48" y="2.54" addlevel="always"/>
<gate name="NC@1" symbol="MPIN" x="-33.02" y="0" addlevel="always"/>
<gate name="NC@2" symbol="MPIN" x="-30.48" y="-2.54" addlevel="always"/>
<gate name="NC@3" symbol="MPIN" x="-33.02" y="-5.08" addlevel="always"/>
<gate name="IOREF" symbol="MPIN" x="-30.48" y="-7.62" addlevel="always"/>
<gate name="PA13" symbol="MPIN" x="-33.02" y="-10.16" addlevel="always"/>
<gate name="RESET" symbol="MPIN" x="-30.48" y="-12.7" addlevel="always"/>
<gate name="PA14" symbol="MPIN" x="-33.02" y="-15.24" addlevel="always"/>
<gate name="+3V3" symbol="MPIN" x="-30.48" y="-17.78" addlevel="always"/>
<gate name="PA15" symbol="MPIN" x="-33.02" y="-20.32" addlevel="always"/>
<gate name="+5V" symbol="MPIN" x="-30.48" y="-22.86" addlevel="always"/>
<gate name="GND@2" symbol="MPIN" x="-33.02" y="-25.4" addlevel="always"/>
<gate name="GND@3" symbol="MPIN" x="-30.48" y="-27.94" addlevel="always"/>
<gate name="PB7" symbol="MPIN" x="-33.02" y="-30.48" addlevel="always"/>
<gate name="GND@4" symbol="MPIN" x="-30.48" y="-33.02" addlevel="always"/>
<gate name="PC13" symbol="MPIN" x="-33.02" y="-35.56" addlevel="always"/>
<gate name="VIN" symbol="MPIN" x="-30.48" y="-38.1" addlevel="always"/>
<gate name="PC14" symbol="MPIN" x="-33.02" y="-40.64" addlevel="always"/>
<gate name="NC@4" symbol="MPIN" x="-30.48" y="-43.18" addlevel="always"/>
<gate name="PC15" symbol="MPIN" x="-33.02" y="-45.72" addlevel="always"/>
<gate name="PA0" symbol="MPIN" x="-30.48" y="-48.26" addlevel="always"/>
<gate name="PH0" symbol="MPIN" x="-33.02" y="-50.8" addlevel="always"/>
<gate name="PA1" symbol="MPIN" x="-30.48" y="-53.34" addlevel="always"/>
<gate name="PH1" symbol="MPIN" x="-33.02" y="-55.88" addlevel="always"/>
<gate name="PA4" symbol="MPIN" x="-30.48" y="-58.42" addlevel="always"/>
<gate name="VBAT" symbol="MPIN" x="-33.02" y="-60.96" addlevel="always"/>
<gate name="PB0" symbol="MPIN" x="-30.48" y="-63.5" addlevel="always"/>
<gate name="PC2" symbol="MPIN" x="-33.02" y="-66.04" addlevel="always"/>
<gate name="PC1" symbol="MPIN" x="-30.48" y="-68.58" addlevel="always"/>
<gate name="PC3" symbol="MPIN" x="-33.02" y="-71.12" addlevel="always"/>
<gate name="PC0" symbol="MPIN" x="-30.48" y="-73.66" addlevel="always"/>
<gate name="PC9" symbol="MPIN" x="15.24" y="20.32" addlevel="always"/>
<gate name="PC8" symbol="MPIN" x="17.78" y="17.78" addlevel="always"/>
<gate name="PB8" symbol="MPIN" x="15.24" y="15.24" addlevel="always"/>
<gate name="PC6" symbol="MPIN" x="17.78" y="12.7" addlevel="always"/>
<gate name="PB9" symbol="MPIN" x="15.24" y="10.16" addlevel="always"/>
<gate name="PC5" symbol="MPIN" x="17.78" y="7.62" addlevel="always"/>
<gate name="AVDD" symbol="MPIN" x="15.24" y="5.08" addlevel="always"/>
<gate name="U5V" symbol="MPIN" x="17.78" y="2.54" addlevel="always"/>
<gate name="GND@5" symbol="MPIN" x="15.24" y="0" addlevel="always"/>
<gate name="NC@5" symbol="MPIN" x="17.78" y="-2.54" addlevel="always"/>
<gate name="PA5" symbol="MPIN" x="15.24" y="-5.08" addlevel="always"/>
<gate name="PA12" symbol="MPIN" x="17.78" y="-7.62" addlevel="always"/>
<gate name="PA6" symbol="MPIN" x="15.24" y="-10.16" addlevel="always"/>
<gate name="PA11" symbol="MPIN" x="17.78" y="-12.7" addlevel="always"/>
<gate name="PA7" symbol="MPIN" x="15.24" y="-15.24" addlevel="always"/>
<gate name="PB12" symbol="MPIN" x="17.78" y="-17.78" addlevel="always"/>
<gate name="PB6" symbol="MPIN" x="15.24" y="-20.32" addlevel="always"/>
<gate name="NC@6" symbol="MPIN" x="17.78" y="-22.86" addlevel="always"/>
<gate name="PC7" symbol="MPIN" x="15.24" y="-25.4" addlevel="always"/>
<gate name="GND@6" symbol="MPIN" x="17.78" y="-27.94" addlevel="always"/>
<gate name="PA9" symbol="MPIN" x="15.24" y="-30.48" addlevel="always"/>
<gate name="PB2" symbol="MPIN" x="17.78" y="-33.02" addlevel="always"/>
<gate name="PA8" symbol="MPIN" x="15.24" y="-35.56" addlevel="always"/>
<gate name="PB1" symbol="MPIN" x="17.78" y="-38.1" addlevel="always"/>
<gate name="PB10" symbol="MPIN" x="15.24" y="-40.64" addlevel="always"/>
<gate name="PB15" symbol="MPIN" x="17.78" y="-43.18" addlevel="always"/>
<gate name="PB4" symbol="MPIN" x="15.24" y="-45.72" addlevel="always"/>
<gate name="PB14" symbol="MPIN" x="17.78" y="-48.26" addlevel="always"/>
<gate name="PB5" symbol="MPIN" x="15.24" y="-50.8" addlevel="always"/>
<gate name="PB13" symbol="MPIN" x="17.78" y="-53.34" addlevel="always"/>
<gate name="PB3" symbol="MPIN" x="15.24" y="-55.88" addlevel="always"/>
<gate name="AGND" symbol="MPIN" x="17.78" y="-58.42" addlevel="always"/>
<gate name="PA10" symbol="MPIN" x="15.24" y="-60.96" addlevel="always"/>
<gate name="PC4" symbol="MPIN" x="17.78" y="-63.5" addlevel="always"/>
<gate name="PA2" symbol="MPIN" x="15.24" y="-66.04" addlevel="always"/>
<gate name="NC@7" symbol="MPIN" x="17.78" y="-68.58" addlevel="always"/>
<gate name="PA3" symbol="MPIN" x="15.24" y="-71.12" addlevel="always"/>
<gate name="NC@8" symbol="MPIN" x="17.78" y="-73.66" addlevel="always"/>
</gates>
<devices>
<device name="" package="CONN_STM32_NUCLEO">
<connects>
<connect gate="+3V3" pin="1" pad="16"/>
<connect gate="+5V" pin="1" pad="18"/>
<connect gate="AGND" pin="1" pad="70"/>
<connect gate="AVDD" pin="1" pad="45"/>
<connect gate="BOOT0" pin="1" pad="7"/>
<connect gate="E5V" pin="1" pad="6"/>
<connect gate="GND@1" pin="1" pad="8"/>
<connect gate="GND@2" pin="1" pad="19"/>
<connect gate="GND@3" pin="1" pad="20"/>
<connect gate="GND@4" pin="1" pad="22"/>
<connect gate="GND@5" pin="1" pad="47"/>
<connect gate="GND@6" pin="1" pad="58"/>
<connect gate="IOREF" pin="1" pad="12"/>
<connect gate="NC@1" pin="1" pad="9"/>
<connect gate="NC@2" pin="1" pad="10"/>
<connect gate="NC@3" pin="1" pad="11"/>
<connect gate="NC@4" pin="1" pad="26"/>
<connect gate="NC@5" pin="1" pad="48"/>
<connect gate="NC@6" pin="1" pad="56"/>
<connect gate="NC@7" pin="1" pad="74"/>
<connect gate="NC@8" pin="1" pad="76"/>
<connect gate="PA0" pin="1" pad="28"/>
<connect gate="PA1" pin="1" pad="30"/>
<connect gate="PA10" pin="1" pad="71"/>
<connect gate="PA11" pin="1" pad="52"/>
<connect gate="PA12" pin="1" pad="50"/>
<connect gate="PA13" pin="1" pad="13"/>
<connect gate="PA14" pin="1" pad="15"/>
<connect gate="PA15" pin="1" pad="17"/>
<connect gate="PA2" pin="1" pad="73"/>
<connect gate="PA3" pin="1" pad="75"/>
<connect gate="PA4" pin="1" pad="32"/>
<connect gate="PA5" pin="1" pad="49"/>
<connect gate="PA6" pin="1" pad="51"/>
<connect gate="PA7" pin="1" pad="53"/>
<connect gate="PA8" pin="1" pad="61"/>
<connect gate="PA9" pin="1" pad="59"/>
<connect gate="PB0" pin="1" pad="34"/>
<connect gate="PB1" pin="1" pad="62"/>
<connect gate="PB10" pin="1" pad="63"/>
<connect gate="PB12" pin="1" pad="54"/>
<connect gate="PB13" pin="1" pad="68"/>
<connect gate="PB14" pin="1" pad="66"/>
<connect gate="PB15" pin="1" pad="64"/>
<connect gate="PB2" pin="1" pad="60"/>
<connect gate="PB3" pin="1" pad="69"/>
<connect gate="PB4" pin="1" pad="65"/>
<connect gate="PB5" pin="1" pad="67"/>
<connect gate="PB6" pin="1" pad="55"/>
<connect gate="PB7" pin="1" pad="21"/>
<connect gate="PB8" pin="1" pad="41"/>
<connect gate="PB9" pin="1" pad="43"/>
<connect gate="PC0" pin="1" pad="38"/>
<connect gate="PC1" pin="1" pad="36"/>
<connect gate="PC10" pin="1" pad="1"/>
<connect gate="PC11" pin="1" pad="2"/>
<connect gate="PC12" pin="1" pad="3"/>
<connect gate="PC13" pin="1" pad="23"/>
<connect gate="PC14" pin="1" pad="25"/>
<connect gate="PC15" pin="1" pad="27"/>
<connect gate="PC2" pin="1" pad="35"/>
<connect gate="PC3" pin="1" pad="37"/>
<connect gate="PC4" pin="1" pad="72"/>
<connect gate="PC5" pin="1" pad="44"/>
<connect gate="PC6" pin="1" pad="42"/>
<connect gate="PC7" pin="1" pad="57"/>
<connect gate="PC8" pin="1" pad="40"/>
<connect gate="PC9" pin="1" pad="39"/>
<connect gate="PD2" pin="1" pad="4"/>
<connect gate="PH0" pin="1" pad="29"/>
<connect gate="PH1" pin="1" pad="31"/>
<connect gate="RESET" pin="1" pad="14"/>
<connect gate="U5V" pin="1" pad="46"/>
<connect gate="VBAT" pin="1" pad="33"/>
<connect gate="VDD" pin="1" pad="5"/>
<connect gate="VIN" pin="1" pad="24"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="IC_Linear">
<description>&lt;B&gt;Amplifiers, OpAmp, Comparators, Video-processing</description>
<packages>
<package name="SOIC127P600X175-8N" urn="urn:adsk.eagle:footprint:29364298/1">
<description>8-SOIC, 1.27 mm pitch, 6.00 mm span, 4.90 X 3.90 X 1.75 mm body
 &lt;p&gt;8-pin SOIC package with 1.27 mm pitch, 6.00 mm span with body size 4.90 X 3.90 X 1.75 mm&lt;/p&gt;</description>
<smd name="1" x="-2.4736" y="1.905" dx="1.9694" dy="0.5922" layer="1"/>
<smd name="2" x="-2.4736" y="0.635" dx="1.9694" dy="0.5922" layer="1"/>
<smd name="3" x="-2.4736" y="-0.635" dx="1.9694" dy="0.5922" layer="1"/>
<smd name="4" x="-2.4736" y="-1.905" dx="1.9694" dy="0.5922" layer="1"/>
<smd name="5" x="2.4736" y="-1.905" dx="1.9694" dy="0.5922" layer="1"/>
<smd name="6" x="2.4736" y="-0.635" dx="1.9694" dy="0.5922" layer="1"/>
<smd name="7" x="2.4736" y="0.635" dx="1.9694" dy="0.5922" layer="1"/>
<smd name="8" x="2.4736" y="1.905" dx="1.9694" dy="0.5922" layer="1"/>
<circle x="-2.7292" y="2.7051" radius="0.25" width="0" layer="21"/>
<wire x1="-2" y1="2.5151" x2="2" y2="2.5151" width="0.12" layer="21"/>
<wire x1="-2" y1="-2.5151" x2="2" y2="-2.5151" width="0.12" layer="21"/>
<wire x1="-2" y1="-2.5" x2="-2" y2="2.5" width="0.12" layer="51"/>
<wire x1="-2" y1="2.5" x2="2" y2="2.5" width="0.12" layer="51"/>
<wire x1="2" y1="2.5" x2="2" y2="-2.5" width="0.12" layer="51"/>
<wire x1="2" y1="-2.5" x2="-2" y2="-2.5" width="0.12" layer="51"/>
<text x="0" y="3.5901" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-3.1501" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="DIP826W53P254L959H508Q8B" urn="urn:adsk.eagle:footprint:18493706/3">
<description>8-DIP, 2.54 mm (0.10 in) pitch, 8.26 mm (0.33 in) span, 9.59 X 6.35 X 5.08 mm body
&lt;p&gt;8-pin DIP package with 2.54 mm (0.10 in) pitch, 8.26 mm (0.33 in) span with body size 9.59 X 6.35 X 5.08 mm&lt;/p&gt;</description>
<circle x="-5.327" y="3.81" radius="0.25" width="0" layer="21"/>
<wire x1="-3.3" y1="4.757" x2="-3.3" y2="5.08" width="0.12" layer="21"/>
<wire x1="-3.3" y1="5.08" x2="3.3" y2="5.08" width="0.12" layer="21"/>
<wire x1="3.3" y1="5.08" x2="3.3" y2="4.757" width="0.12" layer="21"/>
<wire x1="-3.3" y1="-4.757" x2="-3.3" y2="-5.08" width="0.12" layer="21"/>
<wire x1="-3.3" y1="-5.08" x2="3.3" y2="-5.08" width="0.12" layer="21"/>
<wire x1="3.3" y1="-5.08" x2="3.3" y2="-4.757" width="0.12" layer="21"/>
<wire x1="3.3" y1="-5.08" x2="-3.3" y2="-5.08" width="0.12" layer="51"/>
<wire x1="-3.3" y1="-5.08" x2="-3.3" y2="5.08" width="0.12" layer="51"/>
<wire x1="-3.3" y1="5.08" x2="3.3" y2="5.08" width="0.12" layer="51"/>
<wire x1="3.3" y1="5.08" x2="3.3" y2="-5.08" width="0.12" layer="51"/>
<pad name="1" x="-4.13" y="3.81" drill="0.786" diameter="1.386"/>
<pad name="2" x="-4.13" y="1.27" drill="0.786" diameter="1.386"/>
<pad name="3" x="-4.13" y="-1.27" drill="0.786" diameter="1.386"/>
<pad name="4" x="-4.13" y="-3.81" drill="0.786" diameter="1.386"/>
<pad name="5" x="4.13" y="-3.81" drill="0.786" diameter="1.386"/>
<pad name="6" x="4.13" y="-1.27" drill="0.786" diameter="1.386"/>
<pad name="7" x="4.13" y="1.27" drill="0.786" diameter="1.386"/>
<pad name="8" x="4.13" y="3.81" drill="0.786" diameter="1.386"/>
<text x="0" y="5.715" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-5.715" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
</packages>
<packages3d>
<package3d name="SOIC127P600X175-8N" urn="urn:adsk.eagle:package:16378355/3" type="model">
<description>8-SOIC, 1.27 mm pitch, 6.00 mm span, 4.90 X 3.90 X 1.75 mm body
 &lt;p&gt;8-pin SOIC package with 1.27 mm pitch, 6.00 mm span with body size 4.90 X 3.90 X 1.75 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="SOIC127P600X175-8N"/>
</packageinstances>
</package3d>
<package3d name="DIP826W53P254L959H508Q8B" urn="urn:adsk.eagle:package:18493555/7" type="model">
<description>8-DIP, 2.54 mm (0.10 in) pitch, 8.26 mm (0.33 in) span, 9.59 X 6.35 X 5.08 mm body
&lt;p&gt;8-pin DIP package with 2.54 mm (0.10 in) pitch, 8.26 mm (0.33 in) span with body size 9.59 X 6.35 X 5.08 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="DIP826W53P254L959H508Q8B"/>
</packageinstances>
</package3d>
</packages3d>
<symbols>
<symbol name="INS-AMP" urn="urn:adsk.eagle:symbol:34332035/1">
<wire x1="-2.54" y1="-1.905" x2="-2.54" y2="-3.175" width="0.1524" layer="94"/>
<wire x1="-3.175" y1="-2.54" x2="-1.905" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="-3.175" y1="2.54" x2="-1.905" y2="2.54" width="0.1524" layer="94"/>
<wire x1="-3.81" y1="5.08" x2="-3.81" y2="2.54" width="0.127" layer="94"/>
<wire x1="-3.81" y1="2.54" x2="-3.81" y2="-2.54" width="0.127" layer="94"/>
<wire x1="-3.81" y1="-2.54" x2="-3.81" y2="-5.08" width="0.127" layer="94"/>
<wire x1="-10.16" y1="-10.16" x2="-10.16" y2="-2.54" width="0.254" layer="94"/>
<wire x1="-10.16" y1="-2.54" x2="-10.16" y2="2.54" width="0.254" layer="94"/>
<wire x1="-10.16" y1="2.54" x2="-10.16" y2="10.16" width="0.254" layer="94"/>
<wire x1="-10.16" y1="10.16" x2="10.16" y2="10.16" width="0.254" layer="94"/>
<wire x1="10.16" y1="10.16" x2="10.16" y2="0" width="0.254" layer="94"/>
<wire x1="10.16" y1="0" x2="10.16" y2="-10.16" width="0.254" layer="94"/>
<wire x1="10.16" y1="-10.16" x2="-10.16" y2="-10.16" width="0.254" layer="94"/>
<wire x1="-10.16" y1="2.54" x2="-3.81" y2="2.54" width="0.127" layer="94"/>
<wire x1="-3.81" y1="-2.54" x2="-10.16" y2="-2.54" width="0.127" layer="94"/>
<wire x1="5.08" y1="0" x2="10.16" y2="0" width="0.127" layer="94"/>
<wire x1="-3.81" y1="5.08" x2="5.08" y2="0" width="0.127" layer="94"/>
<wire x1="5.08" y1="0" x2="-3.81" y2="-5.08" width="0.127" layer="94"/>
<text x="0" y="12.7" size="1.778" layer="95" align="center">&gt;NAME</text>
<text x="0" y="-12.7" size="1.778" layer="96" align="center">&gt;VALUE</text>
<text x="-7.62" y="3.81" size="1.524" layer="93">-IN</text>
<text x="7.62" y="1.27" size="1.524" layer="97" align="center">OUT</text>
<text x="-6.35" y="-1.27" size="1.524" layer="97" align="center">+IN</text>
<pin name="BYPASS" x="12.7" y="-7.62" length="short" direction="pas" rot="R180"/>
<pin name="RG1" x="-12.7" y="7.62" length="short" direction="pas"/>
<pin name="-IN" x="-12.7" y="2.54" visible="pad" length="short" direction="in"/>
<pin name="+IN" x="-12.7" y="-2.54" visible="pad" length="short" direction="in"/>
<pin name="OUT" x="12.7" y="0" visible="pad" length="short" direction="out" rot="R180"/>
<pin name="RG2" x="12.7" y="7.62" length="short" direction="pas" rot="R180"/>
<pin name="V+" x="12.7" y="5.08" length="short" rot="R180"/>
<pin name="V-" x="-12.7" y="-7.62" length="short"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="LT1167" urn="urn:adsk.eagle:component:34332055/7" prefix="IC">
<description>&lt;b&gt;Precision Instrumentation Amplifier&lt;/b&gt;

&lt;p&gt;Reference 
&lt;a href="https://www.analog.com/media/en/technical-documentation/data-sheets/1167fc.pdf"&gt;Datasheet&lt;/a&gt;</description>
<gates>
<gate name="G$1" symbol="INS-AMP" x="0" y="0"/>
</gates>
<devices>
<device name="_SOIC" package="SOIC127P600X175-8N">
<connects>
<connect gate="G$1" pin="+IN" pad="3"/>
<connect gate="G$1" pin="-IN" pad="2"/>
<connect gate="G$1" pin="BYPASS" pad="5"/>
<connect gate="G$1" pin="OUT" pad="6"/>
<connect gate="G$1" pin="RG1" pad="1"/>
<connect gate="G$1" pin="RG2" pad="8"/>
<connect gate="G$1" pin="V+" pad="7"/>
<connect gate="G$1" pin="V-" pad="4"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378355/3"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY" value="Amplifier" constant="no"/>
<attribute name="DESCRIPTION" value="Precision Instrumentation Amplifier " constant="no"/>
<attribute name="MANUFACTURER" value="Analog Devices" constant="no"/>
<attribute name="MPN" value="Generic" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="LT1167" constant="no"/>
<attribute name="SUB-CATEGORY" value="Instrumentation" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="_DIP" package="DIP826W53P254L959H508Q8B">
<connects>
<connect gate="G$1" pin="+IN" pad="3"/>
<connect gate="G$1" pin="-IN" pad="2"/>
<connect gate="G$1" pin="BYPASS" pad="5"/>
<connect gate="G$1" pin="OUT" pad="6"/>
<connect gate="G$1" pin="RG1" pad="1"/>
<connect gate="G$1" pin="RG2" pad="8"/>
<connect gate="G$1" pin="V+" pad="7"/>
<connect gate="G$1" pin="V-" pad="4"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:18493555/7"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY" value="Amplifier" constant="no"/>
<attribute name="DESCRIPTION" value="Precision Instrumentation Amplifier " constant="no"/>
<attribute name="MANUFACTURER" value="Analog Devices" constant="no"/>
<attribute name="MPN" value="Generic" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="LT1167" constant="no"/>
<attribute name="SUB-CATEGORY" value="Instrumentation" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="Resistor" urn="urn:adsk.eagle:library:16378527">
<description>&lt;B&gt;Resistors, Potentiometers, TrimPot</description>
<packages>
<package name="RESC1005X40" urn="urn:adsk.eagle:footprint:16378540/5" library_version="19">
<description>Chip, 1.05 X 0.54 X 0.40 mm body
&lt;p&gt;Chip package with body size 1.05 X 0.54 X 0.40 mm&lt;/p&gt;</description>
<wire x1="0.55" y1="0.636" x2="-0.55" y2="0.636" width="0.127" layer="21"/>
<wire x1="0.55" y1="-0.636" x2="-0.55" y2="-0.636" width="0.127" layer="21"/>
<wire x1="0.55" y1="-0.3" x2="-0.55" y2="-0.3" width="0.12" layer="51"/>
<wire x1="-0.55" y1="-0.3" x2="-0.55" y2="0.3" width="0.12" layer="51"/>
<wire x1="-0.55" y1="0.3" x2="0.55" y2="0.3" width="0.12" layer="51"/>
<wire x1="0.55" y1="0.3" x2="0.55" y2="-0.3" width="0.12" layer="51"/>
<smd name="1" x="-0.5075" y="0" dx="0.5351" dy="0.644" layer="1"/>
<smd name="2" x="0.5075" y="0" dx="0.5351" dy="0.644" layer="1"/>
<text x="0" y="1.271" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.271" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="RESC1608X60" urn="urn:adsk.eagle:footprint:16378537/5" library_version="19">
<description>Chip, 1.60 X 0.82 X 0.60 mm body
&lt;p&gt;Chip package with body size 1.60 X 0.82 X 0.60 mm&lt;/p&gt;</description>
<wire x1="0.85" y1="0.8009" x2="-0.85" y2="0.8009" width="0.127" layer="21"/>
<wire x1="0.85" y1="-0.8009" x2="-0.85" y2="-0.8009" width="0.127" layer="21"/>
<wire x1="0.85" y1="-0.475" x2="-0.85" y2="-0.475" width="0.12" layer="51"/>
<wire x1="-0.85" y1="-0.475" x2="-0.85" y2="0.475" width="0.12" layer="51"/>
<wire x1="-0.85" y1="0.475" x2="0.85" y2="0.475" width="0.12" layer="51"/>
<wire x1="0.85" y1="0.475" x2="0.85" y2="-0.475" width="0.12" layer="51"/>
<smd name="1" x="-0.8152" y="0" dx="0.7987" dy="0.9739" layer="1"/>
<smd name="2" x="0.8152" y="0" dx="0.7987" dy="0.9739" layer="1"/>
<text x="0" y="1.4359" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.4359" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="RESC2012X65" urn="urn:adsk.eagle:footprint:16378532/5" library_version="19">
<description>Chip, 2.00 X 1.25 X 0.65 mm body
&lt;p&gt;Chip package with body size 2.00 X 1.25 X 0.65 mm&lt;/p&gt;</description>
<wire x1="1.075" y1="1.0241" x2="-1.075" y2="1.0241" width="0.127" layer="21"/>
<wire x1="1.075" y1="-1.0241" x2="-1.075" y2="-1.0241" width="0.127" layer="21"/>
<wire x1="1.075" y1="-0.7" x2="-1.075" y2="-0.7" width="0.12" layer="51"/>
<wire x1="-1.075" y1="-0.7" x2="-1.075" y2="0.7" width="0.12" layer="51"/>
<wire x1="-1.075" y1="0.7" x2="1.075" y2="0.7" width="0.12" layer="51"/>
<wire x1="1.075" y1="0.7" x2="1.075" y2="-0.7" width="0.12" layer="51"/>
<smd name="1" x="-0.9195" y="0" dx="1.0312" dy="1.4202" layer="1"/>
<smd name="2" x="0.9195" y="0" dx="1.0312" dy="1.4202" layer="1"/>
<text x="0" y="1.6591" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.6591" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="RESC3216X70" urn="urn:adsk.eagle:footprint:16378539/5" library_version="19">
<description>Chip, 3.20 X 1.60 X 0.70 mm body
&lt;p&gt;Chip package with body size 3.20 X 1.60 X 0.70 mm&lt;/p&gt;</description>
<wire x1="1.7" y1="1.2217" x2="-1.7" y2="1.2217" width="0.127" layer="21"/>
<wire x1="1.7" y1="-1.2217" x2="-1.7" y2="-1.2217" width="0.127" layer="21"/>
<wire x1="1.7" y1="-0.9" x2="-1.7" y2="-0.9" width="0.12" layer="51"/>
<wire x1="-1.7" y1="-0.9" x2="-1.7" y2="0.9" width="0.12" layer="51"/>
<wire x1="-1.7" y1="0.9" x2="1.7" y2="0.9" width="0.12" layer="51"/>
<wire x1="1.7" y1="0.9" x2="1.7" y2="-0.9" width="0.12" layer="51"/>
<smd name="1" x="-1.4754" y="0" dx="1.1646" dy="1.8153" layer="1"/>
<smd name="2" x="1.4754" y="0" dx="1.1646" dy="1.8153" layer="1"/>
<text x="0" y="1.8567" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.8567" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="RESC3224X71" urn="urn:adsk.eagle:footprint:16378536/5" library_version="19">
<description>Chip, 3.20 X 2.49 X 0.71 mm body
&lt;p&gt;Chip package with body size 3.20 X 2.49 X 0.71 mm&lt;/p&gt;</description>
<wire x1="1.675" y1="1.6441" x2="-1.675" y2="1.6441" width="0.127" layer="21"/>
<wire x1="1.675" y1="-1.6441" x2="-1.675" y2="-1.6441" width="0.127" layer="21"/>
<wire x1="1.675" y1="-1.32" x2="-1.675" y2="-1.32" width="0.12" layer="51"/>
<wire x1="-1.675" y1="-1.32" x2="-1.675" y2="1.32" width="0.12" layer="51"/>
<wire x1="-1.675" y1="1.32" x2="1.675" y2="1.32" width="0.12" layer="51"/>
<wire x1="1.675" y1="1.32" x2="1.675" y2="-1.32" width="0.12" layer="51"/>
<smd name="1" x="-1.4695" y="0" dx="1.1312" dy="2.6602" layer="1"/>
<smd name="2" x="1.4695" y="0" dx="1.1312" dy="2.6602" layer="1"/>
<text x="0" y="2.2791" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.2791" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="RESC5025X71" urn="urn:adsk.eagle:footprint:16378538/5" library_version="19">
<description>Chip, 5.00 X 2.50 X 0.71 mm body
&lt;p&gt;Chip package with body size 5.00 X 2.50 X 0.71 mm&lt;/p&gt;</description>
<wire x1="2.575" y1="1.6491" x2="-2.575" y2="1.6491" width="0.127" layer="21"/>
<wire x1="2.575" y1="-1.6491" x2="-2.575" y2="-1.6491" width="0.127" layer="21"/>
<wire x1="2.575" y1="-1.325" x2="-2.575" y2="-1.325" width="0.12" layer="51"/>
<wire x1="-2.575" y1="-1.325" x2="-2.575" y2="1.325" width="0.12" layer="51"/>
<wire x1="-2.575" y1="1.325" x2="2.575" y2="1.325" width="0.12" layer="51"/>
<wire x1="2.575" y1="1.325" x2="2.575" y2="-1.325" width="0.12" layer="51"/>
<smd name="1" x="-2.3195" y="0" dx="1.2312" dy="2.6702" layer="1"/>
<smd name="2" x="2.3195" y="0" dx="1.2312" dy="2.6702" layer="1"/>
<text x="0" y="2.2841" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.2841" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="RESC6332X71" urn="urn:adsk.eagle:footprint:16378533/5" library_version="19">
<description>Chip, 6.30 X 3.20 X 0.71 mm body
&lt;p&gt;Chip package with body size 6.30 X 3.20 X 0.71 mm&lt;/p&gt;</description>
<wire x1="3.225" y1="1.9991" x2="-3.225" y2="1.9991" width="0.127" layer="21"/>
<wire x1="3.225" y1="-1.9991" x2="-3.225" y2="-1.9991" width="0.127" layer="21"/>
<wire x1="3.225" y1="-1.675" x2="-3.225" y2="-1.675" width="0.12" layer="51"/>
<wire x1="-3.225" y1="-1.675" x2="-3.225" y2="1.675" width="0.12" layer="51"/>
<wire x1="-3.225" y1="1.675" x2="3.225" y2="1.675" width="0.12" layer="51"/>
<wire x1="3.225" y1="1.675" x2="3.225" y2="-1.675" width="0.12" layer="51"/>
<smd name="1" x="-2.9695" y="0" dx="1.2312" dy="3.3702" layer="1"/>
<smd name="2" x="2.9695" y="0" dx="1.2312" dy="3.3702" layer="1"/>
<text x="0" y="2.6341" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.6341" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="RESAD1176W63L850D250B" urn="urn:adsk.eagle:footprint:16378542/5" library_version="19">
<description>AXIAL Resistor, 11.76 mm pitch, 8.5 mm body length, 2.5 mm body diameter
&lt;p&gt;AXIAL Resistor package with 11.76 mm pitch, 0.63 mm lead diameter, 8.5 mm body length and 2.5 mm body diameter&lt;/p&gt;</description>
<wire x1="-4.25" y1="1.25" x2="-4.25" y2="-1.25" width="0.127" layer="21"/>
<wire x1="-4.25" y1="-1.25" x2="4.25" y2="-1.25" width="0.127" layer="21"/>
<wire x1="4.25" y1="-1.25" x2="4.25" y2="1.25" width="0.127" layer="21"/>
<wire x1="4.25" y1="1.25" x2="-4.25" y2="1.25" width="0.127" layer="21"/>
<wire x1="-4.25" y1="0" x2="-4.911" y2="0" width="0.127" layer="21"/>
<wire x1="4.25" y1="0" x2="4.911" y2="0" width="0.127" layer="21"/>
<wire x1="4.25" y1="-1.25" x2="-4.25" y2="-1.25" width="0.12" layer="51"/>
<wire x1="-4.25" y1="-1.25" x2="-4.25" y2="1.25" width="0.12" layer="51"/>
<wire x1="-4.25" y1="1.25" x2="4.25" y2="1.25" width="0.12" layer="51"/>
<wire x1="4.25" y1="1.25" x2="4.25" y2="-1.25" width="0.12" layer="51"/>
<pad name="1" x="-5.88" y="0" drill="0.83" diameter="1.43"/>
<pad name="2" x="5.88" y="0" drill="0.83" diameter="1.43"/>
<text x="0" y="1.885" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.885" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="RESMELF3515" urn="urn:adsk.eagle:footprint:16378534/5" library_version="19">
<description>MELF, 3.50 mm length, 1.52 mm diameter
&lt;p&gt;MELF Resistor package with 3.50 mm length and 1.52 mm diameter&lt;/p&gt;</description>
<wire x1="1.105" y1="1.1825" x2="-1.105" y2="1.1825" width="0.127" layer="21"/>
<wire x1="-1.105" y1="-1.1825" x2="1.105" y2="-1.1825" width="0.127" layer="21"/>
<wire x1="1.85" y1="-0.8" x2="-1.85" y2="-0.8" width="0.12" layer="51"/>
<wire x1="-1.85" y1="-0.8" x2="-1.85" y2="0.8" width="0.12" layer="51"/>
<wire x1="-1.85" y1="0.8" x2="1.85" y2="0.8" width="0.12" layer="51"/>
<wire x1="1.85" y1="0.8" x2="1.85" y2="-0.8" width="0.12" layer="51"/>
<smd name="1" x="-1.6813" y="0" dx="1.1527" dy="1.7371" layer="1"/>
<smd name="2" x="1.6813" y="0" dx="1.1527" dy="1.7371" layer="1"/>
<text x="0" y="1.8175" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.8175" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="RESMELF2014" urn="urn:adsk.eagle:footprint:16378535/5" library_version="19">
<description>MELF, 2.00 mm length, 1.40 mm diameter
&lt;p&gt;MELF Resistor package with 2.00 mm length and 1.40 mm diameter&lt;/p&gt;</description>
<wire x1="0.5189" y1="1.114" x2="-0.5189" y2="1.114" width="0.127" layer="21"/>
<wire x1="-0.5189" y1="-1.114" x2="0.5189" y2="-1.114" width="0.127" layer="21"/>
<wire x1="1.05" y1="-0.725" x2="-1.05" y2="-0.725" width="0.12" layer="51"/>
<wire x1="-1.05" y1="-0.725" x2="-1.05" y2="0.725" width="0.12" layer="51"/>
<wire x1="-1.05" y1="0.725" x2="1.05" y2="0.725" width="0.12" layer="51"/>
<wire x1="1.05" y1="0.725" x2="1.05" y2="-0.725" width="0.12" layer="51"/>
<smd name="1" x="-0.9918" y="0" dx="0.9456" dy="1.6" layer="1"/>
<smd name="2" x="0.9918" y="0" dx="0.9456" dy="1.6" layer="1"/>
<text x="0" y="1.749" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.749" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="RESMELF5924" urn="urn:adsk.eagle:footprint:16378541/5" library_version="19">
<description>MELF, 5.90 mm length, 2.45 mm diameter
&lt;p&gt;MELF Resistor package with 5.90 mm length and 2.45 mm diameter&lt;/p&gt;</description>
<wire x1="2.1315" y1="1.639" x2="-2.1315" y2="1.639" width="0.127" layer="21"/>
<wire x1="-2.1315" y1="-1.639" x2="2.1315" y2="-1.639" width="0.127" layer="21"/>
<wire x1="3.05" y1="-1.25" x2="-3.05" y2="-1.25" width="0.12" layer="51"/>
<wire x1="-3.05" y1="-1.25" x2="-3.05" y2="1.25" width="0.12" layer="51"/>
<wire x1="-3.05" y1="1.25" x2="3.05" y2="1.25" width="0.12" layer="51"/>
<wire x1="3.05" y1="1.25" x2="3.05" y2="-1.25" width="0.12" layer="51"/>
<smd name="1" x="-2.7946" y="0" dx="1.3261" dy="2.65" layer="1"/>
<smd name="2" x="2.7946" y="0" dx="1.3261" dy="2.65" layer="1"/>
<text x="0" y="2.274" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.274" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="RESMELF3218" urn="urn:adsk.eagle:footprint:16378531/5" library_version="19">
<description>MELF, 3.20 mm length, 1.80 mm diameter
&lt;p&gt;MELF Resistor package with 3.20 mm length and 1.80 mm diameter&lt;/p&gt;</description>
<wire x1="0.8815" y1="1.314" x2="-0.8815" y2="1.314" width="0.127" layer="21"/>
<wire x1="-0.8815" y1="-1.314" x2="0.8815" y2="-1.314" width="0.127" layer="21"/>
<wire x1="1.7" y1="-0.925" x2="-1.7" y2="-0.925" width="0.12" layer="51"/>
<wire x1="-1.7" y1="-0.925" x2="-1.7" y2="0.925" width="0.12" layer="51"/>
<wire x1="-1.7" y1="0.925" x2="1.7" y2="0.925" width="0.12" layer="51"/>
<wire x1="1.7" y1="0.925" x2="1.7" y2="-0.925" width="0.12" layer="51"/>
<smd name="1" x="-1.4946" y="0" dx="1.2261" dy="2" layer="1"/>
<smd name="2" x="1.4946" y="0" dx="1.2261" dy="2" layer="1"/>
<text x="0" y="1.949" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.949" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="RESAD724W46L381D178B" urn="urn:adsk.eagle:footprint:16378530/5" library_version="19">
<description>Axial Resistor, 7.24 mm pitch, 3.81 mm body length, 1.78 mm body diameter
&lt;p&gt;Axial Resistor package with 7.24 mm pitch (lead spacing), 0.46 mm lead diameter, 3.81 mm body length and 1.78 mm body diameter&lt;/p&gt;</description>
<wire x1="-2.16" y1="1.015" x2="-2.16" y2="-1.015" width="0.127" layer="21"/>
<wire x1="-2.16" y1="-1.015" x2="2.16" y2="-1.015" width="0.127" layer="21"/>
<wire x1="2.16" y1="-1.015" x2="2.16" y2="1.015" width="0.127" layer="21"/>
<wire x1="2.16" y1="1.015" x2="-2.16" y2="1.015" width="0.127" layer="21"/>
<wire x1="-2.16" y1="0" x2="-2.736" y2="0" width="0.127" layer="21"/>
<wire x1="2.16" y1="0" x2="2.736" y2="0" width="0.127" layer="21"/>
<wire x1="2.16" y1="-1.015" x2="-2.16" y2="-1.015" width="0.12" layer="51"/>
<wire x1="-2.16" y1="-1.015" x2="-2.16" y2="1.015" width="0.12" layer="51"/>
<wire x1="-2.16" y1="1.015" x2="2.16" y2="1.015" width="0.12" layer="51"/>
<wire x1="2.16" y1="1.015" x2="2.16" y2="-1.015" width="0.12" layer="51"/>
<pad name="1" x="-3.62" y="0" drill="0.66" diameter="1.26"/>
<pad name="2" x="3.62" y="0" drill="0.66" diameter="1.26"/>
<text x="0" y="1.65" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.65" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
</packages>
<packages3d>
<package3d name="RESC1005X40" urn="urn:adsk.eagle:package:16378568/5" type="model">
<description>Chip, 1.05 X 0.54 X 0.40 mm body
&lt;p&gt;Chip package with body size 1.05 X 0.54 X 0.40 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC1005X40"/>
</packageinstances>
</package3d>
<package3d name="RESC1608X60" urn="urn:adsk.eagle:package:16378565/5" type="model">
<description>Chip, 1.60 X 0.82 X 0.60 mm body
&lt;p&gt;Chip package with body size 1.60 X 0.82 X 0.60 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC1608X60"/>
</packageinstances>
</package3d>
<package3d name="RESC2012X65" urn="urn:adsk.eagle:package:16378559/5" type="model">
<description>Chip, 2.00 X 1.25 X 0.65 mm body
&lt;p&gt;Chip package with body size 2.00 X 1.25 X 0.65 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC2012X65"/>
</packageinstances>
</package3d>
<package3d name="RESC3216X70" urn="urn:adsk.eagle:package:16378566/5" type="model">
<description>Chip, 3.20 X 1.60 X 0.70 mm body
&lt;p&gt;Chip package with body size 3.20 X 1.60 X 0.70 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC3216X70"/>
</packageinstances>
</package3d>
<package3d name="RESC3224X71" urn="urn:adsk.eagle:package:16378563/7" type="model">
<description>Chip, 3.20 X 2.49 X 0.71 mm body
&lt;p&gt;Chip package with body size 3.20 X 2.49 X 0.71 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC3224X71"/>
</packageinstances>
</package3d>
<package3d name="RESC5025X71" urn="urn:adsk.eagle:package:16378564/5" type="model">
<description>Chip, 5.00 X 2.50 X 0.71 mm body
&lt;p&gt;Chip package with body size 5.00 X 2.50 X 0.71 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC5025X71"/>
</packageinstances>
</package3d>
<package3d name="RESC6332X71L" urn="urn:adsk.eagle:package:16378557/6" type="model">
<description>Chip, 6.30 X 3.20 X 0.71 mm body
&lt;p&gt;Chip package with body size 6.30 X 3.20 X 0.71 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC6332X71"/>
</packageinstances>
</package3d>
<package3d name="RESAD1176W63L850D250B" urn="urn:adsk.eagle:package:16378560/5" type="model">
<description>AXIAL Resistor, 11.76 mm pitch, 8.5 mm body length, 2.5 mm body diameter
&lt;p&gt;AXIAL Resistor package with 11.76 mm pitch, 0.63 mm lead diameter, 8.5 mm body length and 2.5 mm body diameter&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESAD1176W63L850D250B"/>
</packageinstances>
</package3d>
<package3d name="RESMELF3515" urn="urn:adsk.eagle:package:16378562/5" type="model">
<description>MELF, 3.50 mm length, 1.52 mm diameter
&lt;p&gt;MELF Resistor package with 3.50 mm length and 1.52 mm diameter&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESMELF3515"/>
</packageinstances>
</package3d>
<package3d name="RESMELF2014" urn="urn:adsk.eagle:package:16378558/5" type="model">
<description>MELF, 2.00 mm length, 1.40 mm diameter
&lt;p&gt;MELF Resistor package with 2.00 mm length and 1.40 mm diameter&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESMELF2014"/>
</packageinstances>
</package3d>
<package3d name="RESMELF5924" urn="urn:adsk.eagle:package:16378567/6" type="model">
<description>MELF, 5.90 mm length, 2.45 mm diameter
&lt;p&gt;MELF Resistor package with 5.90 mm length and 2.45 mm diameter&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESMELF5924"/>
</packageinstances>
</package3d>
<package3d name="RESMELF3218" urn="urn:adsk.eagle:package:16378556/5" type="model">
<description>MELF, 3.20 mm length, 1.80 mm diameter
&lt;p&gt;MELF Resistor package with 3.20 mm length and 1.80 mm diameter&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESMELF3218"/>
</packageinstances>
</package3d>
<package3d name="RESAD724W46L381D178B" urn="urn:adsk.eagle:package:16378561/5" type="model">
<description>Axial Resistor, 7.24 mm pitch, 3.81 mm body length, 1.78 mm body diameter
&lt;p&gt;Axial Resistor package with 7.24 mm pitch (lead spacing), 0.46 mm lead diameter, 3.81 mm body length and 1.78 mm body diameter&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESAD724W46L381D178B"/>
</packageinstances>
</package3d>
</packages3d>
<symbols>
<symbol name="R" urn="urn:adsk.eagle:symbol:16378529/3" library_version="19">
<description>RESISTOR</description>
<wire x1="-2.54" y1="-0.889" x2="2.54" y2="-0.889" width="0.254" layer="94"/>
<wire x1="2.54" y1="0.889" x2="-2.54" y2="0.889" width="0.254" layer="94"/>
<wire x1="2.54" y1="-0.889" x2="2.54" y2="0.889" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-0.889" x2="-2.54" y2="0.889" width="0.254" layer="94"/>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1" rot="R180"/>
<text x="0" y="2.54" size="1.778" layer="95" align="center">&gt;NAME</text>
<text x="0" y="-5.08" size="1.778" layer="95" align="center">&gt;SPICEMODEL</text>
<text x="0" y="-2.54" size="1.778" layer="96" align="center">&gt;VALUE</text>
<text x="0" y="-7.62" size="1.778" layer="95" align="center">&gt;SPICEEXTRA</text>
</symbol>
<symbol name="R-US" urn="urn:adsk.eagle:symbol:16378528/2" library_version="19">
<wire x1="-2.54" y1="0" x2="-2.159" y2="1.016" width="0.2032" layer="94"/>
<wire x1="-2.159" y1="1.016" x2="-1.524" y2="-1.016" width="0.2032" layer="94"/>
<wire x1="-1.524" y1="-1.016" x2="-0.889" y2="1.016" width="0.2032" layer="94"/>
<wire x1="-0.889" y1="1.016" x2="-0.254" y2="-1.016" width="0.2032" layer="94"/>
<wire x1="-0.254" y1="-1.016" x2="0.381" y2="1.016" width="0.2032" layer="94"/>
<wire x1="0.381" y1="1.016" x2="1.016" y2="-1.016" width="0.2032" layer="94"/>
<wire x1="1.016" y1="-1.016" x2="1.651" y2="1.016" width="0.2032" layer="94"/>
<wire x1="1.651" y1="1.016" x2="2.286" y2="-1.016" width="0.2032" layer="94"/>
<wire x1="2.286" y1="-1.016" x2="2.54" y2="0" width="0.2032" layer="94"/>
<text x="0" y="2.7686" size="1.778" layer="95" align="center">&gt;NAME</text>
<text x="0" y="-3.302" size="1.778" layer="96" align="center">&gt;VALUE</text>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1" rot="R180"/>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="R" urn="urn:adsk.eagle:component:16378570/11" prefix="R" uservalue="yes" library_version="19">
<description>&lt;b&gt;Resistor Fixed - Generic</description>
<gates>
<gate name="G$1" symbol="R" x="0" y="0"/>
</gates>
<devices>
<device name="CHIP-0402(1005-METRIC)" package="RESC1005X40">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378568/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-0603(1608-METRIC)" package="RESC1608X60">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378565/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-0805(2012-METRIC)" package="RESC2012X65">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378559/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-1206(3216-METRIC)" package="RESC3216X70">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378566/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-1210(3225-METRIC)" package="RESC3224X71">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378563/7"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-2010(5025-METRIC)" package="RESC5025X71">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378564/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-2512(6332-METRIC)" package="RESC6332X71">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378557/6"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="AXIAL-11.7MM-PITCH" package="RESAD1176W63L850D250B">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378560/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MELF(3515-METRIC)" package="RESMELF3515">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378562/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MELF(2014-METRIC)" package="RESMELF2014">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378558/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MELF(5924-METRIC)" package="RESMELF5924">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378567/6"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MELF(3218-METRIC)" package="RESMELF3218">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378556/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="AXIAL-7.2MM-PITCH" package="RESAD724W46L381D178B">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378561/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
<spice>
<pinmapping spiceprefix="R">
<pinmap gate="G$1" pin="1" pinorder="1"/>
<pinmap gate="G$1" pin="2" pinorder="2"/>
</pinmapping>
</spice>
</deviceset>
<deviceset name="R-US" urn="urn:adsk.eagle:component:16378569/12" prefix="R" uservalue="yes" library_version="19">
<description>&lt;B&gt;Resistor Fixed - ANSI</description>
<gates>
<gate name="G$1" symbol="R-US" x="0" y="0"/>
</gates>
<devices>
<device name="CHIP-0402(1005-METRIC)" package="RESC1005X40">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378568/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-0603(1608-METRIC)" package="RESC1608X60">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378565/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-0805(2012-METRIC)" package="RESC2012X65">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378559/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-1206(3216-METRIC)" package="RESC3216X70">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378566/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-1210(3225-METRIC)" package="RESC3224X71">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378563/7"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-2010(5025-METRIC)" package="RESC5025X71">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378564/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-2512(6332-METRIC)" package="RESC6332X71">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378557/6"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="AXIAL-11.7MM-PITCH" package="RESAD1176W63L850D250B">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378560/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MELF(3515-METRIC)" package="RESMELF3515">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378562/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MELF(2014-METRIC)" package="RESMELF2014">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378558/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MELF(5924-METRIC)" package="RESMELF5924">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378567/6"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MELF(3218-METRIC)" package="RESMELF3218">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378556/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="AXIAL-7.2MM-PITCH" package="RESAD724W46L381D178B">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378561/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Resistor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="RATING" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
<spice>
<pinmapping spiceprefix="R">
<pinmap gate="G$1" pin="1" pinorder="1"/>
<pinmap gate="G$1" pin="2" pinorder="2"/>
</pinmapping>
</spice>
</deviceset>
</devicesets>
</library>
</libraries>
<attributes>
</attributes>
<variantdefs>
</variantdefs>
<classes>
<class number="0" name="default" width="0" drill="0">
</class>
</classes>
<parts>
<part name="RES_THERMIQUE" library="con-ptr500" library_urn="urn:adsk.eagle:library:181" deviceset="AK550/2" device="" package3d_urn="urn:adsk.eagle:package:9907/1"/>
<part name="RES_CHAUFFANTE" library="con-ptr500" library_urn="urn:adsk.eagle:library:181" deviceset="AK550/2" device="" package3d_urn="urn:adsk.eagle:package:9907/1"/>
<part name="ALIMENTATION" library="con-ptr500" library_urn="urn:adsk.eagle:library:181" deviceset="AK550/2" device="" package3d_urn="urn:adsk.eagle:package:9907/1"/>
<part name="IRLZ34NPBF" library="transistor-power" library_urn="urn:adsk.eagle:library:400" deviceset="IRLZ44Z" device="" package3d_urn="urn:adsk.eagle:package:29490/1"/>
<part name="SUPPLY1" library="Tutorial - Fusion 360" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY5" library="Tutorial - Fusion 360" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY8" library="Tutorial - Fusion 360" deviceset="+V" device="" value="15V"/>
<part name="STM-1" library="prj-ips-jmb" deviceset="NUCLEO-F411RE" device=""/>
<part name="FRAME2" library="frames" library_urn="urn:adsk.eagle:library:229" deviceset="A4L-LOC" device=""/>
<part name="IC3" library="IC_Linear" deviceset="LT1167" device="_DIP" package3d_urn="urn:adsk.eagle:package:18493555/7" value="AD623AN"/>
<part name="IC1" library="IC_Linear" deviceset="LT1167" device="_DIP" package3d_urn="urn:adsk.eagle:package:18493555/7" value="AD623AN"/>
<part name="SUPPLY2" library="Tutorial - Fusion 360" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY3" library="Tutorial - Fusion 360" deviceset="GND" device="" value="GND"/>
<part name="R13" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="AXIAL-7.2MM-PITCH" package3d_urn="urn:adsk.eagle:package:16378561/5" technology="_" value="1.02K"/>
<part name="R3" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="AXIAL-7.2MM-PITCH" package3d_urn="urn:adsk.eagle:package:16378561/5" technology="_" value="47K"/>
<part name="R1" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="AXIAL-7.2MM-PITCH" package3d_urn="urn:adsk.eagle:package:16378561/5" technology="_" value="47K"/>
<part name="R2" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="AXIAL-7.2MM-PITCH" package3d_urn="urn:adsk.eagle:package:16378561/5" technology="_"/>
<part name="R5" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="AXIAL-7.2MM-PITCH" package3d_urn="urn:adsk.eagle:package:16378561/5" technology="_" value="1K"/>
<part name="R-SHUNT" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R-US" device="AXIAL-11.7MM-PITCH" package3d_urn="urn:adsk.eagle:package:16378560/5" technology="_" value="0.05"/>
<part name="R10" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R-US" device="AXIAL-11.7MM-PITCH" package3d_urn="urn:adsk.eagle:package:16378560/5" technology="_" value="100k"/>
<part name="R8" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R-US" device="AXIAL-11.7MM-PITCH" package3d_urn="urn:adsk.eagle:package:16378560/5" technology="_" value="3.3k"/>
<part name="R6" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R-US" device="AXIAL-11.7MM-PITCH" package3d_urn="urn:adsk.eagle:package:16378560/5" technology="_" value="3.3K"/>
<part name="R7" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R-US" device="AXIAL-11.7MM-PITCH" package3d_urn="urn:adsk.eagle:package:16378560/5" technology="_" value="100k"/>
<part name="R11" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R-US" device="AXIAL-11.7MM-PITCH" package3d_urn="urn:adsk.eagle:package:16378560/5" technology="_" value="1.0k"/>
</parts>
<sheets>
<sheet>
<plain>
</plain>
<instances>
<instance part="RES_THERMIQUE" gate="-1" x="411.48" y="256.54" smashed="yes">
<attribute name="NAME" x="410.21" y="257.429" size="1.778" layer="95" rot="R180"/>
<attribute name="VALUE" x="407.67" y="252.857" size="1.778" layer="96"/>
</instance>
<instance part="RES_THERMIQUE" gate="-2" x="411.48" y="248.92" smashed="yes">
<attribute name="NAME" x="410.21" y="249.809" size="1.778" layer="95" rot="R180"/>
<attribute name="VALUE" x="407.67" y="245.237" size="1.778" layer="96"/>
</instance>
<instance part="RES_CHAUFFANTE" gate="-1" x="421.64" y="172.72" smashed="yes" rot="R270">
<attribute name="NAME" x="422.529" y="173.99" size="1.778" layer="95" rot="R90"/>
<attribute name="VALUE" x="417.957" y="176.53" size="1.778" layer="96" rot="R270"/>
</instance>
<instance part="RES_CHAUFFANTE" gate="-2" x="414.02" y="172.72" smashed="yes" rot="R270">
<attribute name="NAME" x="414.909" y="173.99" size="1.778" layer="95" rot="R90"/>
<attribute name="VALUE" x="410.337" y="176.53" size="1.778" layer="96" rot="R270"/>
</instance>
<instance part="ALIMENTATION" gate="-1" x="386.08" y="205.74" smashed="yes" rot="MR180">
<attribute name="NAME" x="387.35" y="202.311" size="1.778" layer="95" rot="MR0"/>
<attribute name="VALUE" x="382.27" y="209.423" size="1.778" layer="96" rot="MR180"/>
</instance>
<instance part="ALIMENTATION" gate="-2" x="386.08" y="200.66" smashed="yes" rot="MR180">
<attribute name="NAME" x="384.81" y="199.771" size="1.778" layer="95" rot="MR0"/>
<attribute name="VALUE" x="382.27" y="204.343" size="1.778" layer="96" rot="MR180"/>
</instance>
<instance part="IRLZ34NPBF" gate="G$1" x="441.96" y="203.2" smashed="yes" rot="R90">
<attribute name="NAME" x="439.42" y="210.82" size="1.778" layer="95" rot="R90"/>
<attribute name="VALUE" x="441.96" y="210.82" size="1.778" layer="96" rot="R90"/>
</instance>
<instance part="SUPPLY1" gate="G$1" x="388.62" y="167.64" smashed="yes" rot="R270">
<attribute name="VALUE" x="385.445" y="167.513" size="1.778" layer="96" align="bottom-center"/>
</instance>
<instance part="SUPPLY5" gate="G$1" x="431.8" y="261.62" smashed="yes" rot="R180">
<attribute name="VALUE" x="431.673" y="264.795" size="1.778" layer="96" rot="R180" align="bottom-center"/>
</instance>
<instance part="SUPPLY8" gate="G$1" x="391.16" y="215.9" smashed="yes">
<attribute name="VALUE" x="391.287" y="216.662" size="1.778" layer="96" rot="MR0" align="bottom-center"/>
</instance>
<instance part="STM-1" gate="PC10" x="510.54" y="259.08" smashed="yes">
<attribute name="VALUE" x="509.27" y="260.35" size="1.778" layer="96"/>
<attribute name="NAME" x="513.08" y="258.318" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC11" x="513.08" y="256.54" smashed="yes">
<attribute name="NAME" x="515.62" y="255.778" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC12" x="510.54" y="254" smashed="yes">
<attribute name="NAME" x="513.08" y="253.238" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PD2" x="513.08" y="251.46" smashed="yes">
<attribute name="NAME" x="515.62" y="250.698" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="VDD" x="510.54" y="248.92" smashed="yes">
<attribute name="NAME" x="513.08" y="248.158" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="E5V" x="513.08" y="246.38" smashed="yes">
<attribute name="NAME" x="515.62" y="245.618" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="BOOT0" x="510.54" y="243.84" smashed="yes">
<attribute name="NAME" x="513.08" y="243.078" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="GND@1" x="513.08" y="241.3" smashed="yes">
<attribute name="NAME" x="515.62" y="240.538" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="NC@1" x="510.54" y="238.76" smashed="yes">
<attribute name="NAME" x="513.08" y="237.998" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="NC@2" x="513.08" y="236.22" smashed="yes">
<attribute name="NAME" x="515.62" y="235.458" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="NC@3" x="510.54" y="233.68" smashed="yes">
<attribute name="NAME" x="513.08" y="232.918" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="IOREF" x="513.08" y="231.14" smashed="yes">
<attribute name="NAME" x="515.62" y="230.378" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA13" x="510.54" y="228.6" smashed="yes">
<attribute name="NAME" x="513.08" y="227.838" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="RESET" x="513.08" y="226.06" smashed="yes">
<attribute name="NAME" x="515.62" y="225.298" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA14" x="510.54" y="223.52" smashed="yes">
<attribute name="NAME" x="513.08" y="222.758" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="+3V3" x="513.08" y="220.98" smashed="yes">
<attribute name="NAME" x="515.62" y="220.218" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA15" x="510.54" y="218.44" smashed="yes">
<attribute name="NAME" x="513.08" y="217.678" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="+5V" x="513.08" y="215.9" smashed="yes">
<attribute name="NAME" x="515.62" y="215.138" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="GND@2" x="510.54" y="213.36" smashed="yes">
<attribute name="NAME" x="513.08" y="212.598" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="GND@3" x="513.08" y="210.82" smashed="yes">
<attribute name="NAME" x="515.62" y="210.058" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB7" x="510.54" y="208.28" smashed="yes">
<attribute name="NAME" x="513.08" y="207.518" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="GND@4" x="513.08" y="205.74" smashed="yes">
<attribute name="NAME" x="515.62" y="204.978" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC13" x="510.54" y="203.2" smashed="yes">
<attribute name="NAME" x="513.08" y="202.438" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="VIN" x="513.08" y="200.66" smashed="yes">
<attribute name="NAME" x="515.62" y="199.898" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC14" x="510.54" y="198.12" smashed="yes">
<attribute name="NAME" x="513.08" y="197.358" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="NC@4" x="513.08" y="195.58" smashed="yes">
<attribute name="NAME" x="515.62" y="194.818" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC15" x="510.54" y="193.04" smashed="yes">
<attribute name="NAME" x="513.08" y="192.278" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA0" x="513.08" y="190.5" smashed="yes">
<attribute name="NAME" x="515.62" y="189.738" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PH0" x="510.54" y="187.96" smashed="yes">
<attribute name="NAME" x="513.08" y="187.198" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA1" x="513.08" y="185.42" smashed="yes">
<attribute name="NAME" x="515.62" y="184.658" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PH1" x="510.54" y="182.88" smashed="yes">
<attribute name="NAME" x="513.08" y="182.118" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA4" x="513.08" y="180.34" smashed="yes">
<attribute name="NAME" x="515.62" y="179.578" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="VBAT" x="510.54" y="177.8" smashed="yes">
<attribute name="NAME" x="513.08" y="177.038" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB0" x="513.08" y="175.26" smashed="yes">
<attribute name="NAME" x="515.62" y="174.498" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC2" x="510.54" y="172.72" smashed="yes">
<attribute name="NAME" x="513.08" y="171.958" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC1" x="513.08" y="170.18" smashed="yes">
<attribute name="NAME" x="515.62" y="169.418" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC3" x="510.54" y="167.64" smashed="yes">
<attribute name="NAME" x="513.08" y="166.878" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC0" x="513.08" y="165.1" smashed="yes">
<attribute name="NAME" x="515.62" y="164.338" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC9" x="558.8" y="259.08" smashed="yes">
<attribute name="NAME" x="561.34" y="258.318" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC8" x="561.34" y="256.54" smashed="yes">
<attribute name="NAME" x="563.88" y="255.778" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB8" x="558.8" y="254" smashed="yes">
<attribute name="NAME" x="561.34" y="253.238" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC6" x="561.34" y="251.46" smashed="yes">
<attribute name="NAME" x="563.88" y="250.698" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB9" x="558.8" y="248.92" smashed="yes">
<attribute name="NAME" x="561.34" y="248.158" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC5" x="561.34" y="246.38" smashed="yes">
<attribute name="NAME" x="563.88" y="245.618" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="AVDD" x="558.8" y="243.84" smashed="yes">
<attribute name="NAME" x="561.34" y="243.078" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="U5V" x="561.34" y="241.3" smashed="yes">
<attribute name="NAME" x="563.88" y="240.538" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="GND@5" x="558.8" y="238.76" smashed="yes">
<attribute name="NAME" x="561.34" y="237.998" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="NC@5" x="561.34" y="236.22" smashed="yes">
<attribute name="NAME" x="563.88" y="235.458" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA5" x="558.8" y="233.68" smashed="yes">
<attribute name="NAME" x="561.34" y="232.918" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA12" x="561.34" y="231.14" smashed="yes">
<attribute name="NAME" x="563.88" y="230.378" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA6" x="558.8" y="228.6" smashed="yes">
<attribute name="NAME" x="561.34" y="227.838" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA11" x="561.34" y="226.06" smashed="yes">
<attribute name="NAME" x="563.88" y="225.298" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA7" x="558.8" y="223.52" smashed="yes">
<attribute name="NAME" x="561.34" y="222.758" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB12" x="561.34" y="220.98" smashed="yes">
<attribute name="NAME" x="563.88" y="220.218" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB6" x="558.8" y="218.44" smashed="yes">
<attribute name="NAME" x="561.34" y="217.678" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="NC@6" x="561.34" y="215.9" smashed="yes">
<attribute name="NAME" x="563.88" y="215.138" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC7" x="558.8" y="213.36" smashed="yes">
<attribute name="NAME" x="561.34" y="212.598" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="GND@6" x="561.34" y="210.82" smashed="yes">
<attribute name="NAME" x="563.88" y="210.058" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA9" x="558.8" y="208.28" smashed="yes">
<attribute name="NAME" x="561.34" y="207.518" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB2" x="561.34" y="205.74" smashed="yes">
<attribute name="NAME" x="563.88" y="204.978" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA8" x="558.8" y="203.2" smashed="yes">
<attribute name="NAME" x="561.34" y="202.438" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB1" x="561.34" y="200.66" smashed="yes">
<attribute name="NAME" x="563.88" y="199.898" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB10" x="558.8" y="198.12" smashed="yes">
<attribute name="NAME" x="561.34" y="197.358" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB15" x="561.34" y="195.58" smashed="yes">
<attribute name="NAME" x="563.88" y="194.818" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB4" x="558.8" y="193.04" smashed="yes">
<attribute name="NAME" x="561.34" y="192.278" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB14" x="561.34" y="190.5" smashed="yes">
<attribute name="NAME" x="563.88" y="189.738" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB5" x="558.8" y="187.96" smashed="yes">
<attribute name="NAME" x="561.34" y="187.198" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB13" x="561.34" y="185.42" smashed="yes">
<attribute name="NAME" x="563.88" y="184.658" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PB3" x="558.8" y="182.88" smashed="yes">
<attribute name="NAME" x="561.34" y="182.118" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="AGND" x="561.34" y="180.34" smashed="yes">
<attribute name="NAME" x="563.88" y="179.578" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA10" x="558.8" y="177.8" smashed="yes">
<attribute name="NAME" x="561.34" y="177.038" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PC4" x="561.34" y="175.26" smashed="yes">
<attribute name="NAME" x="563.88" y="174.498" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA2" x="558.8" y="172.72" smashed="yes">
<attribute name="NAME" x="561.34" y="171.958" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="NC@7" x="561.34" y="170.18" smashed="yes">
<attribute name="NAME" x="563.88" y="169.418" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="PA3" x="558.8" y="167.64" smashed="yes">
<attribute name="NAME" x="561.34" y="166.878" size="1.524" layer="95"/>
</instance>
<instance part="STM-1" gate="NC@8" x="561.34" y="165.1" smashed="yes">
<attribute name="NAME" x="563.88" y="164.338" size="1.524" layer="95"/>
</instance>
<instance part="FRAME2" gate="G$1" x="365.76" y="114.3" smashed="yes">
<attribute name="DRAWING_NAME" x="582.93" y="129.54" size="2.54" layer="94"/>
<attribute name="LAST_DATE_TIME" x="582.93" y="124.46" size="2.286" layer="94"/>
<attribute name="SHEET" x="596.265" y="119.38" size="2.54" layer="94"/>
</instance>
<instance part="IC3" gate="G$1" x="462.28" y="238.76" smashed="yes">
<attribute name="NAME" x="462.28" y="251.46" size="1.778" layer="95" align="center"/>
<attribute name="VALUE" x="462.28" y="226.06" size="1.778" layer="96" align="center"/>
</instance>
<instance part="IC1" gate="G$1" x="467.36" y="175.26" smashed="yes">
<attribute name="NAME" x="467.36" y="187.96" size="1.778" layer="95" align="center"/>
<attribute name="VALUE" x="467.36" y="162.56" size="1.778" layer="96" align="center"/>
</instance>
<instance part="SUPPLY2" gate="G$1" x="467.36" y="205.74" smashed="yes" rot="R90">
<attribute name="VALUE" x="470.535" y="205.867" size="1.778" layer="96" rot="R90" align="bottom-center"/>
</instance>
<instance part="SUPPLY3" gate="G$1" x="500.38" y="213.36" smashed="yes" rot="R270">
<attribute name="VALUE" x="497.205" y="213.233" size="1.778" layer="96" rot="R270" align="bottom-center"/>
</instance>
<instance part="R13" gate="G$1" x="464.82" y="190.5" smashed="yes">
<attribute name="NAME" x="464.82" y="193.04" size="1.778" layer="95" align="center"/>
<attribute name="VALUE" x="464.82" y="187.96" size="1.778" layer="96" align="center"/>
</instance>
<instance part="R3" gate="G$1" x="431.8" y="248.92" smashed="yes" rot="R90">
<attribute name="NAME" x="429.26" y="248.92" size="1.778" layer="95" rot="R90" align="center"/>
<attribute name="VALUE" x="434.34" y="248.92" size="1.778" layer="96" rot="R90" align="center"/>
</instance>
<instance part="R1" gate="G$1" x="421.64" y="231.14" smashed="yes" rot="R90">
<attribute name="NAME" x="419.1" y="231.14" size="1.778" layer="95" rot="R90" align="center"/>
<attribute name="VALUE" x="424.18" y="231.14" size="1.778" layer="96" rot="R90" align="center"/>
</instance>
<instance part="R2" gate="G$1" x="431.8" y="228.6" smashed="yes" rot="R90">
<attribute name="NAME" x="429.26" y="228.6" size="1.778" layer="95" rot="R90" align="center"/>
<attribute name="VALUE" x="434.34" y="228.6" size="1.778" layer="96" rot="R90" align="center"/>
</instance>
<instance part="R5" gate="G$1" x="454.66" y="205.74" smashed="yes">
<attribute name="NAME" x="454.66" y="208.28" size="1.778" layer="95" align="center"/>
<attribute name="VALUE" x="454.66" y="203.2" size="1.778" layer="96" align="center"/>
</instance>
<instance part="R-SHUNT" gate="G$1" x="431.8" y="182.88" smashed="yes" rot="R90">
<attribute name="NAME" x="429.0314" y="182.88" size="1.778" layer="95" rot="R90" align="center"/>
<attribute name="VALUE" x="435.102" y="182.88" size="1.778" layer="96" rot="R90" align="center"/>
</instance>
<instance part="R10" gate="G$1" x="492.76" y="175.26" smashed="yes">
<attribute name="NAME" x="492.76" y="178.0286" size="1.778" layer="95" align="center"/>
<attribute name="VALUE" x="492.76" y="171.958" size="1.778" layer="96" align="center"/>
</instance>
<instance part="R8" gate="G$1" x="439.42" y="154.94" smashed="yes">
<attribute name="NAME" x="439.42" y="157.7086" size="1.778" layer="95" align="center"/>
<attribute name="VALUE" x="439.42" y="151.638" size="1.778" layer="96" align="center"/>
</instance>
<instance part="R6" gate="G$1" x="444.5" y="187.96" smashed="yes" rot="R90">
<attribute name="NAME" x="441.7314" y="187.96" size="1.778" layer="95" rot="R90" align="center"/>
<attribute name="VALUE" x="447.802" y="187.96" size="1.778" layer="96" rot="R90" align="center"/>
</instance>
<instance part="R7" gate="G$1" x="444.5" y="175.26" smashed="yes" rot="R90">
<attribute name="NAME" x="441.7314" y="175.26" size="1.778" layer="95" rot="R90" align="center"/>
<attribute name="VALUE" x="447.802" y="175.26" size="1.778" layer="96" rot="R90" align="center"/>
</instance>
<instance part="R11" gate="G$1" x="462.28" y="259.08" smashed="yes">
<attribute name="NAME" x="462.28" y="261.8486" size="1.778" layer="95" align="center"/>
<attribute name="VALUE" x="462.28" y="255.778" size="1.778" layer="96" align="center"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="15V" class="0">
<segment>
<pinref part="SUPPLY8" gate="G$1" pin="+V"/>
<wire x1="391.16" y1="213.36" x2="391.16" y2="205.74" width="0.1524" layer="91"/>
<pinref part="ALIMENTATION" gate="-1" pin="KL"/>
<wire x1="436.88" y1="205.74" x2="391.16" y2="205.74" width="0.1524" layer="91"/>
<pinref part="IRLZ34NPBF" gate="G$1" pin="D"/>
<junction x="391.16" y="205.74"/>
</segment>
</net>
<net name="GND" class="0">
<segment>
<wire x1="431.8" y1="254" x2="431.8" y2="256.54" width="0.1524" layer="91"/>
<pinref part="SUPPLY5" gate="G$1" pin="GND"/>
<pinref part="RES_THERMIQUE" gate="-1" pin="KL"/>
<wire x1="431.8" y1="256.54" x2="431.8" y2="259.08" width="0.1524" layer="91"/>
<wire x1="416.56" y1="256.54" x2="431.8" y2="256.54" width="0.1524" layer="91"/>
<pinref part="IC3" gate="G$1" pin="V-"/>
<wire x1="449.58" y1="231.14" x2="441.96" y2="231.14" width="0.1524" layer="91"/>
<wire x1="441.96" y1="231.14" x2="441.96" y2="256.54" width="0.1524" layer="91"/>
<wire x1="441.96" y1="256.54" x2="431.8" y2="256.54" width="0.1524" layer="91"/>
<pinref part="IC3" gate="G$1" pin="BYPASS"/>
<wire x1="474.98" y1="231.14" x2="474.98" y2="226.06" width="0.1524" layer="91"/>
<wire x1="474.98" y1="226.06" x2="441.96" y2="226.06" width="0.1524" layer="91"/>
<wire x1="441.96" y1="226.06" x2="441.96" y2="231.14" width="0.1524" layer="91"/>
<junction x="431.8" y="256.54"/>
<junction x="441.96" y="231.14"/>
<pinref part="R3" gate="G$1" pin="2"/>
</segment>
<segment>
<wire x1="459.74" y1="205.74" x2="464.82" y2="205.74" width="0.1524" layer="91"/>
<pinref part="SUPPLY2" gate="G$1" pin="GND"/>
<pinref part="R5" gate="G$1" pin="2"/>
</segment>
<segment>
<pinref part="SUPPLY1" gate="G$1" pin="GND"/>
<wire x1="391.16" y1="167.64" x2="398.78" y2="167.64" width="0.1524" layer="91"/>
<pinref part="RES_CHAUFFANTE" gate="-2" pin="KL"/>
<wire x1="414.02" y1="167.64" x2="398.78" y2="167.64" width="0.1524" layer="91"/>
<pinref part="IC1" gate="G$1" pin="V-"/>
<wire x1="454.66" y1="167.64" x2="444.5" y2="167.64" width="0.1524" layer="91"/>
<wire x1="444.5" y1="167.64" x2="444.5" y2="160.02" width="0.1524" layer="91"/>
<wire x1="444.5" y1="160.02" x2="480.06" y2="160.02" width="0.1524" layer="91"/>
<wire x1="480.06" y1="160.02" x2="480.06" y2="167.64" width="0.1524" layer="91"/>
<pinref part="IC1" gate="G$1" pin="BYPASS"/>
<wire x1="444.5" y1="160.02" x2="398.78" y2="160.02" width="0.1524" layer="91"/>
<wire x1="398.78" y1="160.02" x2="398.78" y2="167.64" width="0.1524" layer="91"/>
<wire x1="398.78" y1="200.66" x2="398.78" y2="167.64" width="0.1524" layer="91"/>
<wire x1="444.5" y1="170.18" x2="444.5" y2="167.64" width="0.1524" layer="91"/>
<pinref part="ALIMENTATION" gate="-2" pin="KL"/>
<wire x1="391.16" y1="200.66" x2="398.78" y2="200.66" width="0.1524" layer="91"/>
<junction x="398.78" y="167.64"/>
<junction x="444.5" y="167.64"/>
<junction x="444.5" y="160.02"/>
<pinref part="R7" gate="G$1" pin="1"/>
</segment>
<segment>
<pinref part="STM-1" gate="GND@2" pin="1"/>
<wire x1="508" y1="213.36" x2="502.92" y2="213.36" width="0.1524" layer="91"/>
<pinref part="SUPPLY3" gate="G$1" pin="GND"/>
</segment>
</net>
<net name="N$2" class="0">
<segment>
<wire x1="431.8" y1="195.58" x2="431.8" y2="187.96" width="0.1524" layer="91"/>
<pinref part="IRLZ34NPBF" gate="G$1" pin="S"/>
<wire x1="447.04" y1="195.58" x2="431.8" y2="195.58" width="0.1524" layer="91"/>
<wire x1="447.04" y1="205.74" x2="447.04" y2="195.58" width="0.1524" layer="91"/>
<junction x="447.04" y="195.58"/>
<wire x1="444.5" y1="193.04" x2="444.5" y2="195.58" width="0.1524" layer="91"/>
<wire x1="444.5" y1="195.58" x2="447.04" y2="195.58" width="0.1524" layer="91"/>
<pinref part="R-SHUNT" gate="G$1" pin="2"/>
<pinref part="R6" gate="G$1" pin="2"/>
</segment>
</net>
<net name="N$6" class="0">
<segment>
<pinref part="IRLZ34NPBF" gate="G$1" pin="G"/>
<wire x1="444.5" y1="200.66" x2="449.58" y2="200.66" width="0.1524" layer="91"/>
<wire x1="449.58" y1="205.74" x2="449.58" y2="200.66" width="0.1524" layer="91"/>
<wire x1="485.14" y1="200.66" x2="449.58" y2="200.66" width="0.1524" layer="91"/>
<pinref part="STM-1" gate="PB5" pin="1"/>
<wire x1="556.26" y1="187.96" x2="551.18" y2="187.96" width="0.1524" layer="91"/>
<wire x1="551.18" y1="187.96" x2="551.18" y2="160.02" width="0.1524" layer="91"/>
<wire x1="551.18" y1="160.02" x2="485.14" y2="160.02" width="0.1524" layer="91"/>
<wire x1="485.14" y1="160.02" x2="485.14" y2="200.66" width="0.1524" layer="91"/>
<junction x="449.58" y="200.66"/>
<pinref part="R5" gate="G$1" pin="1"/>
</segment>
</net>
<net name="N$11" class="0">
<segment>
<wire x1="431.8" y1="223.52" x2="431.8" y2="220.98" width="0.1524" layer="91"/>
<wire x1="421.64" y1="226.06" x2="421.64" y2="220.98" width="0.1524" layer="91"/>
<wire x1="421.64" y1="220.98" x2="431.8" y2="220.98" width="0.1524" layer="91"/>
<wire x1="431.8" y1="220.98" x2="490.22" y2="220.98" width="0.1524" layer="91"/>
<pinref part="IC3" gate="G$1" pin="V+"/>
<wire x1="474.98" y1="243.84" x2="490.22" y2="243.84" width="0.1524" layer="91"/>
<wire x1="490.22" y1="243.84" x2="490.22" y2="220.98" width="0.1524" layer="91"/>
<pinref part="STM-1" gate="+3V3" pin="1"/>
<wire x1="510.54" y1="220.98" x2="490.22" y2="220.98" width="0.1524" layer="91"/>
<pinref part="IC1" gate="G$1" pin="V+"/>
<wire x1="480.06" y1="180.34" x2="490.22" y2="180.34" width="0.1524" layer="91"/>
<wire x1="490.22" y1="180.34" x2="490.22" y2="220.98" width="0.1524" layer="91"/>
<junction x="431.8" y="220.98"/>
<junction x="490.22" y="220.98"/>
<pinref part="R1" gate="G$1" pin="1"/>
<pinref part="R2" gate="G$1" pin="1"/>
</segment>
</net>
<net name="N$10" class="0">
<segment>
<pinref part="RES_THERMIQUE" gate="-2" pin="KL"/>
<wire x1="416.56" y1="248.92" x2="421.64" y2="248.92" width="0.1524" layer="91"/>
<wire x1="421.64" y1="248.92" x2="421.64" y2="241.3" width="0.1524" layer="91"/>
<pinref part="IC3" gate="G$1" pin="-IN"/>
<wire x1="421.64" y1="241.3" x2="421.64" y2="236.22" width="0.1524" layer="91"/>
<wire x1="449.58" y1="241.3" x2="421.64" y2="241.3" width="0.1524" layer="91"/>
<junction x="421.64" y="241.3"/>
<pinref part="R1" gate="G$1" pin="2"/>
</segment>
</net>
<net name="N$12" class="0">
<segment>
<wire x1="431.8" y1="243.84" x2="431.8" y2="236.22" width="0.1524" layer="91"/>
<pinref part="IC3" gate="G$1" pin="+IN"/>
<wire x1="431.8" y1="236.22" x2="431.8" y2="233.68" width="0.1524" layer="91"/>
<wire x1="449.58" y1="236.22" x2="431.8" y2="236.22" width="0.1524" layer="91"/>
<junction x="431.8" y="236.22"/>
<pinref part="R3" gate="G$1" pin="1"/>
<pinref part="R2" gate="G$1" pin="2"/>
</segment>
</net>
<net name="N$7" class="0">
<segment>
<wire x1="474.98" y1="259.08" x2="467.36" y2="259.08" width="0.1524" layer="91"/>
<wire x1="474.98" y1="259.08" x2="474.98" y2="246.38" width="0.1524" layer="91"/>
<pinref part="IC3" gate="G$1" pin="RG2"/>
<pinref part="R11" gate="G$1" pin="2"/>
</segment>
</net>
<net name="N$13" class="0">
<segment>
<wire x1="457.2" y1="259.08" x2="449.58" y2="259.08" width="0.1524" layer="91"/>
<wire x1="449.58" y1="259.08" x2="449.58" y2="246.38" width="0.1524" layer="91"/>
<pinref part="IC3" gate="G$1" pin="RG1"/>
<pinref part="R11" gate="G$1" pin="1"/>
</segment>
</net>
<net name="N$3" class="0">
<segment>
<wire x1="469.9" y1="190.5" x2="480.06" y2="190.5" width="0.1524" layer="91"/>
<wire x1="480.06" y1="190.5" x2="480.06" y2="182.88" width="0.1524" layer="91"/>
<pinref part="IC1" gate="G$1" pin="RG2"/>
<pinref part="R13" gate="G$1" pin="2"/>
</segment>
</net>
<net name="N$4" class="0">
<segment>
<wire x1="459.74" y1="190.5" x2="452.12" y2="190.5" width="0.1524" layer="91"/>
<wire x1="452.12" y1="190.5" x2="452.12" y2="182.88" width="0.1524" layer="91"/>
<wire x1="452.12" y1="182.88" x2="454.66" y2="182.88" width="0.1524" layer="91"/>
<pinref part="IC1" gate="G$1" pin="RG1"/>
<pinref part="R13" gate="G$1" pin="1"/>
</segment>
</net>
<net name="N$8" class="0">
<segment>
<pinref part="STM-1" gate="PA0" pin="1"/>
<wire x1="510.54" y1="190.5" x2="500.38" y2="190.5" width="0.1524" layer="91"/>
<wire x1="500.38" y1="190.5" x2="500.38" y2="175.26" width="0.1524" layer="91"/>
<wire x1="497.84" y1="175.26" x2="500.38" y2="175.26" width="0.1524" layer="91"/>
<wire x1="497.84" y1="175.26" x2="497.84" y2="154.94" width="0.1524" layer="91"/>
<wire x1="444.5" y1="154.94" x2="452.12" y2="154.94" width="0.1524" layer="91"/>
<pinref part="IC1" gate="G$1" pin="-IN"/>
<wire x1="452.12" y1="154.94" x2="497.84" y2="154.94" width="0.1524" layer="91"/>
<wire x1="454.66" y1="177.8" x2="452.12" y2="177.8" width="0.1524" layer="91"/>
<wire x1="452.12" y1="177.8" x2="452.12" y2="154.94" width="0.1524" layer="91"/>
<junction x="452.12" y="154.94"/>
<pinref part="R8" gate="G$1" pin="2"/>
<pinref part="R10" gate="G$1" pin="2"/>
<junction x="497.84" y="175.26"/>
</segment>
</net>
<net name="N$16" class="0">
<segment>
<wire x1="485.14" y1="238.76" x2="482.6" y2="238.76" width="0.1524" layer="91"/>
<pinref part="IC3" gate="G$1" pin="OUT"/>
<pinref part="STM-1" gate="PB0" pin="1"/>
<wire x1="482.6" y1="238.76" x2="474.98" y2="238.76" width="0.1524" layer="91"/>
<wire x1="510.54" y1="175.26" x2="502.92" y2="175.26" width="0.1524" layer="91"/>
<wire x1="502.92" y1="175.26" x2="502.92" y2="238.76" width="0.1524" layer="91"/>
<wire x1="502.92" y1="238.76" x2="482.6" y2="238.76" width="0.1524" layer="91"/>
<junction x="482.6" y="238.76"/>
</segment>
</net>
<net name="N$14" class="0">
<segment>
<wire x1="487.68" y1="175.26" x2="480.06" y2="175.26" width="0.1524" layer="91"/>
<pinref part="IC1" gate="G$1" pin="OUT"/>
<pinref part="R10" gate="G$1" pin="1"/>
</segment>
</net>
<net name="N$15" class="0">
<segment>
<wire x1="444.5" y1="182.88" x2="444.5" y2="180.34" width="0.1524" layer="91"/>
<wire x1="444.5" y1="182.88" x2="449.58" y2="182.88" width="0.1524" layer="91"/>
<wire x1="449.58" y1="182.88" x2="449.58" y2="172.72" width="0.1524" layer="91"/>
<pinref part="IC1" gate="G$1" pin="+IN"/>
<wire x1="454.66" y1="172.72" x2="449.58" y2="172.72" width="0.1524" layer="91"/>
<pinref part="R6" gate="G$1" pin="1"/>
<junction x="444.5" y="182.88"/>
<pinref part="R7" gate="G$1" pin="2"/>
</segment>
</net>
<net name="N$1" class="0">
<segment>
<pinref part="RES_CHAUFFANTE" gate="-1" pin="KL"/>
<wire x1="431.8" y1="177.8" x2="431.8" y2="167.64" width="0.1524" layer="91"/>
<wire x1="431.8" y1="167.64" x2="421.64" y2="167.64" width="0.1524" layer="91"/>
<wire x1="431.8" y1="154.94" x2="431.8" y2="167.64" width="0.1524" layer="91"/>
<wire x1="434.34" y1="154.94" x2="431.8" y2="154.94" width="0.1524" layer="91"/>
<junction x="431.8" y="167.64"/>
<pinref part="R-SHUNT" gate="G$1" pin="1"/>
<pinref part="R8" gate="G$1" pin="1"/>
</segment>
</net>
</nets>
</sheet>
</sheets>
</schematic>
</drawing>
<compatibility>
<note version="8.2" severity="warning">
Since Version 8.2, EAGLE supports online libraries. The ids
of those online libraries will not be understood (or retained)
with this version.
</note>
<note version="8.3" severity="warning">
Since Version 8.3, EAGLE supports URNs for individual library
assets (packages, symbols, and devices). The URNs of those assets
will not be understood (or retained) with this version.
</note>
<note version="8.3" severity="warning">
Since Version 8.3, EAGLE supports the association of 3D packages
with devices in libraries, schematics, and board files. Those 3D
packages will not be understood (or retained) with this version.
</note>
<note version="8.4" severity="warning">
Since Version 8.4, EAGLE supports properties for SPICE simulation. 
Probes in schematics and SPICE mapping objects found in parts and library devices
will not be understood with this version. Update EAGLE to the latest version
for full support of SPICE simulation. 
</note>
</compatibility>
</eagle>
