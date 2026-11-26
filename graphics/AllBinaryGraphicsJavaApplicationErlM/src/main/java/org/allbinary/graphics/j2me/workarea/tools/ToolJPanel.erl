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
        (fun(Target_N66416) -> (erlang:get({Target_N66416, '$class'})):setFont(Target_N66416, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, lineJButton})),
        (fun(Target_N66470) -> (erlang:get({Target_N66470, '$class'})):setText(Target_N66470, 'LinesGraphicItem':getStaticName()) end)(erlang:get({This, lineJButton})),
        (fun(Target_N66509) -> (erlang:get({Target_N66509, '$class'})):addMouseListener(Target_N66509, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mouseClicked
) end)(erlang:get({This, lineJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, lineJButton})),
        (fun(Target_N66641) -> (erlang:get({Target_N66641, '$class'})):setFont(Target_N66641, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, rectJButton})),
        (fun(Target_N66694) -> (erlang:get({Target_N66694, '$class'})):setText(Target_N66694, "Rect") end)(erlang:get({This, rectJButton})),
        (fun(Target_N66724) -> (erlang:get({Target_N66724, '$class'})):addMouseListener(Target_N66724, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mouseClicked
) end)(erlang:get({This, rectJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, rectJButton})),
        (fun(Target_N66859) -> (erlang:get({Target_N66859, '$class'})):setFont(Target_N66859, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, arcJButton})),
        (fun(Target_N66912) -> (erlang:get({Target_N66912, '$class'})):setText(Target_N66912, "Arc") end)(erlang:get({This, arcJButton})),
        (fun(Target_N66942) -> (erlang:get({Target_N66942, '$class'})):addMouseListener(Target_N66942, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, arcJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, arcJButton})),
        (fun(Target_N67077) -> (erlang:get({Target_N67077, '$class'})):setFont(Target_N67077, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, stringJButton})),
        (fun(Target_N67130) -> (erlang:get({Target_N67130, '$class'})):setText(Target_N67130, "String") end)(erlang:get({This, stringJButton})),
        (fun(Target_N67160) -> (erlang:get({Target_N67160, '$class'})):addMouseListener(Target_N67160, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, stringJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, stringJButton})),
        (fun(Target_N67295) -> (erlang:get({Target_N67295, '$class'})):setFont(Target_N67295, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, charJButton})),
        (fun(Target_N67348) -> (erlang:get({Target_N67348, '$class'})):setText(Target_N67348, "Char") end)(erlang:get({This, charJButton})),
        (fun(Target_N67378) -> (erlang:get({Target_N67378, '$class'})):addMouseListener(Target_N67378, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, charJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, charJButton})),
        (fun(Target_N67513) -> (erlang:get({Target_N67513, '$class'})):setFont(Target_N67513, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, roundRectJButton})),
        (fun(Target_N67566) -> (erlang:get({Target_N67566, '$class'})):setText(Target_N67566, "Round Rect") end)(erlang:get({This, roundRectJButton})),
        (fun(Target_N67596) -> (erlang:get({Target_N67596, '$class'})):addMouseListener(Target_N67596, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, roundRectJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, roundRectJButton})),
        (fun(Target_N67731) -> (erlang:get({Target_N67731, '$class'})):setFont(Target_N67731, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, imageJButton})),
        (fun(Target_N67784) -> (erlang:get({Target_N67784, '$class'})):setText(Target_N67784, "Image") end)(erlang:get({This, imageJButton})),
        (fun(Target_N67814) -> (erlang:get({Target_N67814, '$class'})):addMouseListener(Target_N67814, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, imageJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, imageJButton})),
        (fun(Target_N67949) -> (erlang:get({Target_N67949, '$class'})):setFont(Target_N67949, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, fillArcJButton})),
        (fun(Target_N68002) -> (erlang:get({Target_N68002, '$class'})):setText(Target_N68002, "Fill Arc") end)(erlang:get({This, fillArcJButton})),
        (fun(Target_N68032) -> (erlang:get({Target_N68032, '$class'})):addMouseListener(Target_N68032, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, fillArcJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, fillArcJButton})),
        (fun(Target_N68167) -> (erlang:get({Target_N68167, '$class'})):setFont(Target_N68167, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, fillRectJButton})),
        (fun(Target_N68220) -> (erlang:get({Target_N68220, '$class'})):setText(Target_N68220, "Fill Rect") end)(erlang:get({This, fillRectJButton})),
        (fun(Target_N68250) -> (erlang:get({Target_N68250, '$class'})):addMouseListener(Target_N68250, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, fillRectJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, fillRectJButton})),
        (fun(Target_N68385) -> (erlang:get({Target_N68385, '$class'})):setFont(Target_N68385, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, fillRoundRectJButton})),
        (fun(Target_N68438) -> (erlang:get({Target_N68438, '$class'})):setText(Target_N68438, "Fill Rnd Rect") end)(erlang:get({This, fillRoundRectJButton})),
        (fun(Target_N68468) -> (erlang:get({Target_N68468, '$class'})):addMouseListener(Target_N68468, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, fillRoundRectJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, fillRoundRectJButton})),
        (fun(Target_N68603) -> (erlang:get({Target_N68603, '$class'})):setFont(Target_N68603, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, dottedLineJButton})),
        (fun(Target_N68656) -> (erlang:get({Target_N68656, '$class'})):setText(Target_N68656, "Dot Line") end)(erlang:get({This, dottedLineJButton})),
        (fun(Target_N68686) -> (erlang:get({Target_N68686, '$class'})):addMouseListener(Target_N68686, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, dottedLineJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, dottedLineJButton})),
        (fun(Target_N68821) -> (erlang:get({Target_N68821, '$class'})):setFont(Target_N68821, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, dottedRectButton})),
        (fun(Target_N68874) -> (erlang:get({Target_N68874, '$class'})):setText(Target_N68874, "Dot Rect") end)(erlang:get({This, dottedRectButton})),
        (fun(Target_N68904) -> (erlang:get({Target_N68904, '$class'})):addMouseListener(Target_N68904, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, dottedRectButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, dottedRectButton})),
        (fun(Target_N69039) -> (erlang:get({Target_N69039, '$class'})):setFont(Target_N69039, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, dottedArcJButton})),
        (fun(Target_N69092) -> (erlang:get({Target_N69092, '$class'})):setText(Target_N69092, "Dot Arc") end)(erlang:get({This, dottedArcJButton})),
        (fun(Target_N69122) -> (erlang:get({Target_N69122, '$class'})):addMouseListener(Target_N69122, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, dottedArcJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, dottedArcJButton})),
        (fun(Target_N69257) -> (erlang:get({Target_N69257, '$class'})):setFont(Target_N69257, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, dottedFillRectJButton})),
        (fun(Target_N69310) -> (erlang:get({Target_N69310, '$class'})):setText(Target_N69310, "Dot Fill Rect") end)(erlang:get({This, dottedFillRectJButton})),
        (fun(Target_N69340) -> (erlang:get({Target_N69340, '$class'})):addMouseListener(Target_N69340, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, dottedFillRectJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, dottedFillRectJButton})),
        (fun(Target_N69475) -> (erlang:get({Target_N69475, '$class'})):setFont(Target_N69475, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, dottedFillArcJButton})),
        (fun(Target_N69528) -> (erlang:get({Target_N69528, '$class'})):setText(Target_N69528, "Dot Fill Arc") end)(erlang:get({This, dottedFillArcJButton})),
        (fun(Target_N69558) -> (erlang:get({Target_N69558, '$class'})):addMouseListener(Target_N69558, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, dottedFillArcJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, dottedFillArcJButton})),
        (fun(Target_N69693) -> (erlang:get({Target_N69693, '$class'})):setFont(Target_N69693, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, dottedFillRountRectJButton})),
        (fun(Target_N69746) -> (erlang:get({Target_N69746, '$class'})):setText(Target_N69746, "Dot Fill Rnd Rect") end)(erlang:get({This, dottedFillRountRectJButton})),
        (fun(Target_N69776) -> (erlang:get({Target_N69776, '$class'})):addMouseListener(Target_N69776, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, dottedFillRountRectJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, dottedFillRountRectJButton})),
        (fun(Target_N69911) -> (erlang:get({Target_N69911, '$class'})):setLayout(Target_N69911, 'GridLayout':new(1, 1)) end)(erlang:get({This, colorJPanel})),
        (fun(Target_N69960) -> (erlang:get({Target_N69960, '$class'})):add(Target_N69960, erlang:get({This, colorJList})) end)(erlang:get({This, colorJPanel})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, colorJPanel})).

dottedFillRountRectJButtonMousePressed(This, Evt) ->
        (fun(Target_N70052) -> (erlang:get({Target_N70052, '$class'})):setSelectedTool(Target_N70052, (fun(Target_N70077) -> (erlang:get({Target_N70077, '$class'})):getText(Target_N70077) end)(erlang:get({This, dottedFillRountRectJButton}))) end)('ToolFactory':getInstance()).

dottedFillArcJButtonMousePressed(This, Evt) ->
        (fun(Target_N70169) -> (erlang:get({Target_N70169, '$class'})):setSelectedTool(Target_N70169, (fun(Target_N70194) -> (erlang:get({Target_N70194, '$class'})):getText(Target_N70194) end)(erlang:get({This, dottedFillArcJButton}))) end)('ToolFactory':getInstance()).

dottedFillRectJButtonMousePressed(This, Evt) ->
        (fun(Target_N70286) -> (erlang:get({Target_N70286, '$class'})):setSelectedTool(Target_N70286, (fun(Target_N70311) -> (erlang:get({Target_N70311, '$class'})):getText(Target_N70311) end)(erlang:get({This, dottedFillRectJButton}))) end)('ToolFactory':getInstance()).

dottedArcJButtonMousePressed(This, Evt) ->
        (fun(Target_N70403) -> (erlang:get({Target_N70403, '$class'})):setSelectedTool(Target_N70403, (fun(Target_N70428) -> (erlang:get({Target_N70428, '$class'})):getText(Target_N70428) end)(erlang:get({This, dottedArcJButton}))) end)('ToolFactory':getInstance()).

dottedRectButtonMousePressed(This, Evt) ->
        (fun(Target_N70520) -> (erlang:get({Target_N70520, '$class'})):setSelectedTool(Target_N70520, (fun(Target_N70545) -> (erlang:get({Target_N70545, '$class'})):getText(Target_N70545) end)(erlang:get({This, dottedRectButton}))) end)('ToolFactory':getInstance()).

dottedLineJButtonMousePressed(This, Evt) ->
        (fun(Target_N70637) -> (erlang:get({Target_N70637, '$class'})):setSelectedTool(Target_N70637, (fun(Target_N70662) -> (erlang:get({Target_N70662, '$class'})):getText(Target_N70662) end)(erlang:get({This, dottedLineJButton}))) end)('ToolFactory':getInstance()).

fillRoundRectJButtonMousePressed(This, Evt) ->
        (fun(Target_N70754) -> (erlang:get({Target_N70754, '$class'})):setSelectedTool(Target_N70754, (fun(Target_N70779) -> (erlang:get({Target_N70779, '$class'})):getText(Target_N70779) end)(erlang:get({This, fillRoundRectJButton}))) end)('ToolFactory':getInstance()).

fillRectJButtonMousePressed(This, Evt) ->
        (fun(Target_N70871) -> (erlang:get({Target_N70871, '$class'})):setSelectedTool(Target_N70871, (fun(Target_N70896) -> (erlang:get({Target_N70896, '$class'})):getText(Target_N70896) end)(erlang:get({This, fillRectJButton}))) end)('ToolFactory':getInstance()).

fillArcJButtonMousePressed(This, Evt) ->
        (fun(Target_N70988) -> (erlang:get({Target_N70988, '$class'})):setSelectedTool(Target_N70988, (fun(Target_N71013) -> (erlang:get({Target_N71013, '$class'})):getText(Target_N71013) end)(erlang:get({This, fillArcJButton}))) end)('ToolFactory':getInstance()).

imageJButtonMousePressed(This, Evt) ->
        (fun(Target_N71105) -> (erlang:get({Target_N71105, '$class'})):setSelectedTool(Target_N71105, (fun(Target_N71130) -> (erlang:get({Target_N71130, '$class'})):getText(Target_N71130) end)(erlang:get({This, imageJButton}))) end)('ToolFactory':getInstance()).

roundRectJButtonMousePressed(This, Evt) ->
        (fun(Target_N71222) -> (erlang:get({Target_N71222, '$class'})):setSelectedTool(Target_N71222, (fun(Target_N71247) -> (erlang:get({Target_N71247, '$class'})):getText(Target_N71247) end)(erlang:get({This, roundRectJButton}))) end)('ToolFactory':getInstance()).

charJButtonMousePressed(This, Evt) ->
        (fun(Target_N71339) -> (erlang:get({Target_N71339, '$class'})):setSelectedTool(Target_N71339, (fun(Target_N71364) -> (erlang:get({Target_N71364, '$class'})):getText(Target_N71364) end)(erlang:get({This, charJButton}))) end)('ToolFactory':getInstance()).

stringJButtonMousePressed(This, Evt) ->
        (fun(Target_N71456) -> (erlang:get({Target_N71456, '$class'})):setSelectedTool(Target_N71456, (fun(Target_N71481) -> (erlang:get({Target_N71481, '$class'})):getText(Target_N71481) end)(erlang:get({This, stringJButton}))) end)('ToolFactory':getInstance()).

arcJButtonMousePressed(This, Evt) ->
        (fun(Target_N71573) -> (erlang:get({Target_N71573, '$class'})):setSelectedTool(Target_N71573, (fun(Target_N71598) -> (erlang:get({Target_N71598, '$class'})):getText(Target_N71598) end)(erlang:get({This, arcJButton}))) end)('ToolFactory':getInstance()).

rectJButtonMouseClicked(This, Evt) ->
        (fun(Target_N71690) -> (erlang:get({Target_N71690, '$class'})):setSelectedTool(Target_N71690, (fun(Target_N71715) -> (erlang:get({Target_N71715, '$class'})):getText(Target_N71715) end)(erlang:get({This, rectJButton}))) end)('ToolFactory':getInstance()).

lineJButtonMouseClicked(This, Evt) ->
        (fun(Target_N71807) -> (erlang:get({Target_N71807, '$class'})):setSelectedTool(Target_N71807, (fun(Target_N71832) -> (erlang:get({Target_N71832, '$class'})):getText(Target_N71832) end)(erlang:get({This, lineJButton}))) end)('ToolFactory':getInstance()).

