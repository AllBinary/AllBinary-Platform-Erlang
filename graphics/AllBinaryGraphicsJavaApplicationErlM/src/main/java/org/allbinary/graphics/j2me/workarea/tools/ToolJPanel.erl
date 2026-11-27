%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.graphics.j2me.workarea.tools
% import java.awt.Font
% import java.awt.GridLayout
% import java.awt.event.MouseAdapter
% import java.awt.event.MouseEvent
% import javax.swing.JButton
% import javax.swing.JList
% import javax.swing.JPanel
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_1
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_2
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_3
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_4
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_5
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_6
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_7
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_8
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_9
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_10
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_11
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_12
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_13
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_14
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_15
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel.ToolJPanel_Anon_initComponents_16
% import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem
% import org.allbinary.graphics.j2me.workarea.tools.ToolFactory

-module('ToolJPanel').
-allbinary_package('org.allbinary.graphics.j2me.workarea.tools').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, arcJButton, undefined),
    allbinary_java:init_field(This, charJButton, undefined),
    allbinary_java:init_field(This, colorJList, undefined),
    allbinary_java:init_field(This, colorJPanel, undefined),
    allbinary_java:init_field(This, dottedArcJButton, undefined),
    allbinary_java:init_field(This, dottedFillArcJButton, undefined),
    allbinary_java:init_field(This, dottedFillRectJButton, undefined),
    allbinary_java:init_field(This, dottedFillRountRectJButton, undefined),
    allbinary_java:init_field(This, dottedLineJButton, undefined),
    allbinary_java:init_field(This, dottedRectButton, undefined),
    allbinary_java:init_field(This, fillArcJButton, undefined),
    allbinary_java:init_field(This, fillRectJButton, undefined),
    allbinary_java:init_field(This, fillRoundRectJButton, undefined),
    allbinary_java:init_field(This, imageJButton, undefined),
    allbinary_java:init_field(This, lineJButton, undefined),
    allbinary_java:init_field(This, rectJButton, undefined),
    allbinary_java:init_field(This, roundRectJButton, undefined),
    allbinary_java:init_field(This, stringJButton, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This).

initComponents(This) ->
        erlang:put({This, lineJButton}, 'JButton':new()),
        erlang:put({This, rectJButton}, 'JButton':new()),
        erlang:put({This, arcJButton}, 'JButton':new()),
        erlang:put({This, stringJButton}, 'JButton':new()),
        erlang:put({This, charJButton}, 'JButton':new()),
        erlang:put({This, roundRectJButton}, 'JButton':new()),
        erlang:put({This, imageJButton}, 'JButton':new()),
        erlang:put({This, fillArcJButton}, 'JButton':new()),
        erlang:put({This, fillRectJButton}, 'JButton':new()),
        erlang:put({This, fillRoundRectJButton}, 'JButton':new()),
        erlang:put({This, dottedLineJButton}, 'JButton':new()),
        erlang:put({This, dottedRectButton}, 'JButton':new()),
        erlang:put({This, dottedArcJButton}, 'JButton':new()),
        erlang:put({This, dottedFillRectJButton}, 'JButton':new()),
        erlang:put({This, dottedFillArcJButton}, 'JButton':new()),
        erlang:put({This, dottedFillRountRectJButton}, 'JButton':new()),
        erlang:put({This, colorJPanel}, 'JPanel':new()),
        erlang:put({This, colorJList}, 'JList':new()),
        (erlang:get({This, '$class'})):setLayout(This, 'GridLayout':new(17, 1)),
        (fun(Target_N66914) -> (erlang:get({Target_N66914, '$class'})):setFont(Target_N66914, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, lineJButton})),
        (fun(Target_N66968) -> (erlang:get({Target_N66968, '$class'})):setText(Target_N66968, 'LinesGraphicItem':getStaticName()) end)(erlang:get({This, lineJButton})),
        (fun(Target_N67007) -> (erlang:get({Target_N67007, '$class'})):addMouseListener(Target_N67007, 'ToolJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, lineJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, lineJButton})),
        (fun(Target_N67071) -> (erlang:get({Target_N67071, '$class'})):setFont(Target_N67071, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, rectJButton})),
        (fun(Target_N67124) -> (erlang:get({Target_N67124, '$class'})):setText(Target_N67124, "Rect") end)(erlang:get({This, rectJButton})),
        (fun(Target_N67154) -> (erlang:get({Target_N67154, '$class'})):addMouseListener(Target_N67154, 'ToolJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, rectJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, rectJButton})),
        (fun(Target_N67221) -> (erlang:get({Target_N67221, '$class'})):setFont(Target_N67221, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, arcJButton})),
        (fun(Target_N67274) -> (erlang:get({Target_N67274, '$class'})):setText(Target_N67274, "Arc") end)(erlang:get({This, arcJButton})),
        (fun(Target_N67304) -> (erlang:get({Target_N67304, '$class'})):addMouseListener(Target_N67304, 'ToolJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, arcJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, arcJButton})),
        (fun(Target_N67371) -> (erlang:get({Target_N67371, '$class'})):setFont(Target_N67371, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, stringJButton})),
        (fun(Target_N67424) -> (erlang:get({Target_N67424, '$class'})):setText(Target_N67424, "String") end)(erlang:get({This, stringJButton})),
        (fun(Target_N67454) -> (erlang:get({Target_N67454, '$class'})):addMouseListener(Target_N67454, 'ToolJPanel_Anon_initComponents_4':new(This)) end)(erlang:get({This, stringJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, stringJButton})),
        (fun(Target_N67521) -> (erlang:get({Target_N67521, '$class'})):setFont(Target_N67521, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, charJButton})),
        (fun(Target_N67574) -> (erlang:get({Target_N67574, '$class'})):setText(Target_N67574, "Char") end)(erlang:get({This, charJButton})),
        (fun(Target_N67604) -> (erlang:get({Target_N67604, '$class'})):addMouseListener(Target_N67604, 'ToolJPanel_Anon_initComponents_5':new(This)) end)(erlang:get({This, charJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, charJButton})),
        (fun(Target_N67671) -> (erlang:get({Target_N67671, '$class'})):setFont(Target_N67671, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, roundRectJButton})),
        (fun(Target_N67724) -> (erlang:get({Target_N67724, '$class'})):setText(Target_N67724, "Round Rect") end)(erlang:get({This, roundRectJButton})),
        (fun(Target_N67754) -> (erlang:get({Target_N67754, '$class'})):addMouseListener(Target_N67754, 'ToolJPanel_Anon_initComponents_6':new(This)) end)(erlang:get({This, roundRectJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, roundRectJButton})),
        (fun(Target_N67821) -> (erlang:get({Target_N67821, '$class'})):setFont(Target_N67821, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, imageJButton})),
        (fun(Target_N67874) -> (erlang:get({Target_N67874, '$class'})):setText(Target_N67874, "Image") end)(erlang:get({This, imageJButton})),
        (fun(Target_N67904) -> (erlang:get({Target_N67904, '$class'})):addMouseListener(Target_N67904, 'ToolJPanel_Anon_initComponents_7':new(This)) end)(erlang:get({This, imageJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, imageJButton})),
        (fun(Target_N67971) -> (erlang:get({Target_N67971, '$class'})):setFont(Target_N67971, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, fillArcJButton})),
        (fun(Target_N68024) -> (erlang:get({Target_N68024, '$class'})):setText(Target_N68024, "Fill Arc") end)(erlang:get({This, fillArcJButton})),
        (fun(Target_N68054) -> (erlang:get({Target_N68054, '$class'})):addMouseListener(Target_N68054, 'ToolJPanel_Anon_initComponents_8':new(This)) end)(erlang:get({This, fillArcJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, fillArcJButton})),
        (fun(Target_N68121) -> (erlang:get({Target_N68121, '$class'})):setFont(Target_N68121, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, fillRectJButton})),
        (fun(Target_N68174) -> (erlang:get({Target_N68174, '$class'})):setText(Target_N68174, "Fill Rect") end)(erlang:get({This, fillRectJButton})),
        (fun(Target_N68204) -> (erlang:get({Target_N68204, '$class'})):addMouseListener(Target_N68204, 'ToolJPanel_Anon_initComponents_9':new(This)) end)(erlang:get({This, fillRectJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, fillRectJButton})),
        (fun(Target_N68271) -> (erlang:get({Target_N68271, '$class'})):setFont(Target_N68271, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, fillRoundRectJButton})),
        (fun(Target_N68324) -> (erlang:get({Target_N68324, '$class'})):setText(Target_N68324, "Fill Rnd Rect") end)(erlang:get({This, fillRoundRectJButton})),
        (fun(Target_N68354) -> (erlang:get({Target_N68354, '$class'})):addMouseListener(Target_N68354, 'ToolJPanel_Anon_initComponents_10':new(This)) end)(erlang:get({This, fillRoundRectJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, fillRoundRectJButton})),
        (fun(Target_N68421) -> (erlang:get({Target_N68421, '$class'})):setFont(Target_N68421, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, dottedLineJButton})),
        (fun(Target_N68474) -> (erlang:get({Target_N68474, '$class'})):setText(Target_N68474, "Dot Line") end)(erlang:get({This, dottedLineJButton})),
        (fun(Target_N68504) -> (erlang:get({Target_N68504, '$class'})):addMouseListener(Target_N68504, 'ToolJPanel_Anon_initComponents_11':new(This)) end)(erlang:get({This, dottedLineJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, dottedLineJButton})),
        (fun(Target_N68571) -> (erlang:get({Target_N68571, '$class'})):setFont(Target_N68571, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, dottedRectButton})),
        (fun(Target_N68624) -> (erlang:get({Target_N68624, '$class'})):setText(Target_N68624, "Dot Rect") end)(erlang:get({This, dottedRectButton})),
        (fun(Target_N68654) -> (erlang:get({Target_N68654, '$class'})):addMouseListener(Target_N68654, 'ToolJPanel_Anon_initComponents_12':new(This)) end)(erlang:get({This, dottedRectButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, dottedRectButton})),
        (fun(Target_N68721) -> (erlang:get({Target_N68721, '$class'})):setFont(Target_N68721, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, dottedArcJButton})),
        (fun(Target_N68774) -> (erlang:get({Target_N68774, '$class'})):setText(Target_N68774, "Dot Arc") end)(erlang:get({This, dottedArcJButton})),
        (fun(Target_N68804) -> (erlang:get({Target_N68804, '$class'})):addMouseListener(Target_N68804, 'ToolJPanel_Anon_initComponents_13':new(This)) end)(erlang:get({This, dottedArcJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, dottedArcJButton})),
        (fun(Target_N68871) -> (erlang:get({Target_N68871, '$class'})):setFont(Target_N68871, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, dottedFillRectJButton})),
        (fun(Target_N68924) -> (erlang:get({Target_N68924, '$class'})):setText(Target_N68924, "Dot Fill Rect") end)(erlang:get({This, dottedFillRectJButton})),
        (fun(Target_N68954) -> (erlang:get({Target_N68954, '$class'})):addMouseListener(Target_N68954, 'ToolJPanel_Anon_initComponents_14':new(This)) end)(erlang:get({This, dottedFillRectJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, dottedFillRectJButton})),
        (fun(Target_N69021) -> (erlang:get({Target_N69021, '$class'})):setFont(Target_N69021, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, dottedFillArcJButton})),
        (fun(Target_N69074) -> (erlang:get({Target_N69074, '$class'})):setText(Target_N69074, "Dot Fill Arc") end)(erlang:get({This, dottedFillArcJButton})),
        (fun(Target_N69104) -> (erlang:get({Target_N69104, '$class'})):addMouseListener(Target_N69104, 'ToolJPanel_Anon_initComponents_15':new(This)) end)(erlang:get({This, dottedFillArcJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, dottedFillArcJButton})),
        (fun(Target_N69171) -> (erlang:get({Target_N69171, '$class'})):setFont(Target_N69171, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, dottedFillRountRectJButton})),
        (fun(Target_N69224) -> (erlang:get({Target_N69224, '$class'})):setText(Target_N69224, "Dot Fill Rnd Rect") end)(erlang:get({This, dottedFillRountRectJButton})),
        (fun(Target_N69254) -> (erlang:get({Target_N69254, '$class'})):addMouseListener(Target_N69254, 'ToolJPanel_Anon_initComponents_16':new(This)) end)(erlang:get({This, dottedFillRountRectJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, dottedFillRountRectJButton})),
        (fun(Target_N69321) -> (erlang:get({Target_N69321, '$class'})):setLayout(Target_N69321, 'GridLayout':new(1, 1)) end)(erlang:get({This, colorJPanel})),
        (fun(Target_N69370) -> (erlang:get({Target_N69370, '$class'})):add(Target_N69370, erlang:get({This, colorJList})) end)(erlang:get({This, colorJPanel})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, colorJPanel})).

dottedFillRountRectJButtonMousePressed(This, Evt) ->
        (fun(Target_N69462) -> (erlang:get({Target_N69462, '$class'})):setSelectedTool(Target_N69462, (fun(Target_N69487) -> (erlang:get({Target_N69487, '$class'})):getText(Target_N69487) end)(erlang:get({This, dottedFillRountRectJButton}))) end)('ToolFactory':getInstance()).

dottedFillArcJButtonMousePressed(This, Evt) ->
        (fun(Target_N69579) -> (erlang:get({Target_N69579, '$class'})):setSelectedTool(Target_N69579, (fun(Target_N69604) -> (erlang:get({Target_N69604, '$class'})):getText(Target_N69604) end)(erlang:get({This, dottedFillArcJButton}))) end)('ToolFactory':getInstance()).

dottedFillRectJButtonMousePressed(This, Evt) ->
        (fun(Target_N69696) -> (erlang:get({Target_N69696, '$class'})):setSelectedTool(Target_N69696, (fun(Target_N69721) -> (erlang:get({Target_N69721, '$class'})):getText(Target_N69721) end)(erlang:get({This, dottedFillRectJButton}))) end)('ToolFactory':getInstance()).

dottedArcJButtonMousePressed(This, Evt) ->
        (fun(Target_N69813) -> (erlang:get({Target_N69813, '$class'})):setSelectedTool(Target_N69813, (fun(Target_N69838) -> (erlang:get({Target_N69838, '$class'})):getText(Target_N69838) end)(erlang:get({This, dottedArcJButton}))) end)('ToolFactory':getInstance()).

dottedRectButtonMousePressed(This, Evt) ->
        (fun(Target_N69930) -> (erlang:get({Target_N69930, '$class'})):setSelectedTool(Target_N69930, (fun(Target_N69955) -> (erlang:get({Target_N69955, '$class'})):getText(Target_N69955) end)(erlang:get({This, dottedRectButton}))) end)('ToolFactory':getInstance()).

dottedLineJButtonMousePressed(This, Evt) ->
        (fun(Target_N70047) -> (erlang:get({Target_N70047, '$class'})):setSelectedTool(Target_N70047, (fun(Target_N70072) -> (erlang:get({Target_N70072, '$class'})):getText(Target_N70072) end)(erlang:get({This, dottedLineJButton}))) end)('ToolFactory':getInstance()).

fillRoundRectJButtonMousePressed(This, Evt) ->
        (fun(Target_N70164) -> (erlang:get({Target_N70164, '$class'})):setSelectedTool(Target_N70164, (fun(Target_N70189) -> (erlang:get({Target_N70189, '$class'})):getText(Target_N70189) end)(erlang:get({This, fillRoundRectJButton}))) end)('ToolFactory':getInstance()).

fillRectJButtonMousePressed(This, Evt) ->
        (fun(Target_N70281) -> (erlang:get({Target_N70281, '$class'})):setSelectedTool(Target_N70281, (fun(Target_N70306) -> (erlang:get({Target_N70306, '$class'})):getText(Target_N70306) end)(erlang:get({This, fillRectJButton}))) end)('ToolFactory':getInstance()).

fillArcJButtonMousePressed(This, Evt) ->
        (fun(Target_N70398) -> (erlang:get({Target_N70398, '$class'})):setSelectedTool(Target_N70398, (fun(Target_N70423) -> (erlang:get({Target_N70423, '$class'})):getText(Target_N70423) end)(erlang:get({This, fillArcJButton}))) end)('ToolFactory':getInstance()).

imageJButtonMousePressed(This, Evt) ->
        (fun(Target_N70515) -> (erlang:get({Target_N70515, '$class'})):setSelectedTool(Target_N70515, (fun(Target_N70540) -> (erlang:get({Target_N70540, '$class'})):getText(Target_N70540) end)(erlang:get({This, imageJButton}))) end)('ToolFactory':getInstance()).

roundRectJButtonMousePressed(This, Evt) ->
        (fun(Target_N70632) -> (erlang:get({Target_N70632, '$class'})):setSelectedTool(Target_N70632, (fun(Target_N70657) -> (erlang:get({Target_N70657, '$class'})):getText(Target_N70657) end)(erlang:get({This, roundRectJButton}))) end)('ToolFactory':getInstance()).

charJButtonMousePressed(This, Evt) ->
        (fun(Target_N70749) -> (erlang:get({Target_N70749, '$class'})):setSelectedTool(Target_N70749, (fun(Target_N70774) -> (erlang:get({Target_N70774, '$class'})):getText(Target_N70774) end)(erlang:get({This, charJButton}))) end)('ToolFactory':getInstance()).

stringJButtonMousePressed(This, Evt) ->
        (fun(Target_N70866) -> (erlang:get({Target_N70866, '$class'})):setSelectedTool(Target_N70866, (fun(Target_N70891) -> (erlang:get({Target_N70891, '$class'})):getText(Target_N70891) end)(erlang:get({This, stringJButton}))) end)('ToolFactory':getInstance()).

arcJButtonMousePressed(This, Evt) ->
        (fun(Target_N70983) -> (erlang:get({Target_N70983, '$class'})):setSelectedTool(Target_N70983, (fun(Target_N71008) -> (erlang:get({Target_N71008, '$class'})):getText(Target_N71008) end)(erlang:get({This, arcJButton}))) end)('ToolFactory':getInstance()).

rectJButtonMouseClicked(This, Evt) ->
        (fun(Target_N71100) -> (erlang:get({Target_N71100, '$class'})):setSelectedTool(Target_N71100, (fun(Target_N71125) -> (erlang:get({Target_N71125, '$class'})):getText(Target_N71125) end)(erlang:get({This, rectJButton}))) end)('ToolFactory':getInstance()).

lineJButtonMouseClicked(This, Evt) ->
        (fun(Target_N71217) -> (erlang:get({Target_N71217, '$class'})):setSelectedTool(Target_N71217, (fun(Target_N71242) -> (erlang:get({Target_N71242, '$class'})):getText(Target_N71242) end)(erlang:get({This, lineJButton}))) end)('ToolFactory':getInstance()).

