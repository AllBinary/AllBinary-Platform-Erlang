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
% package org.allbinary.graphics.j2me.workarea.properties
% import javax.swing
% import java.awt.Font
% import java.awt.GridLayout
% import javax.swing.JButton
% import javax.swing.JPanel
% import javax.swing.JTextField

-module('PropertiesJPanel').
-allbinary_package('org.allbinary.graphics.j2me.workarea.properties').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, rotateJButton, undefined),
    allbinary_java:init_field(This, copyVerticalJButton, undefined),
    allbinary_java:init_field(This, leftJButton, undefined),
    allbinary_java:init_field(This, rotateJPanel, undefined),
    allbinary_java:init_field(This, angleJTextField, undefined),
    allbinary_java:init_field(This, workAreaPropertiesJPanel, undefined),
    allbinary_java:init_field(This, modifierJPanel, undefined),
    allbinary_java:init_field(This, upJButton, undefined),
    allbinary_java:init_field(This, jPanel8, undefined),
    allbinary_java:init_field(This, downJButton, undefined),
    allbinary_java:init_field(This, jPanel7, undefined),
    allbinary_java:init_field(This, rightJButton, undefined),
    allbinary_java:init_field(This, copyHorizontalJButton, undefined),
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

set(This, Panel) ->
        (fun(Target_N65780) -> (erlang:get({Target_N65780, '$class'})):add(Target_N65780, Panel) end)(erlang:get({This, workAreaPropertiesJPanel})),
        (erlang:get({This, '$class'})):repaint(This).

initComponents(This) ->
        erlang:put({This, workAreaPropertiesJPanel}, 'JPanel':new()),
        erlang:put({This, modifierJPanel}, 'JPanel':new()),
        erlang:put({This, copyVerticalJButton}, 'JButton':new()),
        erlang:put({This, copyHorizontalJButton}, 'JButton':new()),
        erlang:put({This, rotateJPanel}, 'JPanel':new()),
        erlang:put({This, rotateJButton}, 'JButton':new()),
        erlang:put({This, angleJTextField}, 'JTextField':new()),
        erlang:put({This, jPanel7}, 'JPanel':new()),
        erlang:put({This, upJButton}, 'JButton':new()),
        erlang:put({This, downJButton}, 'JButton':new()),
        erlang:put({This, jPanel8}, 'JPanel':new()),
        erlang:put({This, leftJButton}, 'JButton':new()),
        erlang:put({This, rightJButton}, 'JButton':new()),
        (erlang:get({This, '$class'})):setLayout(This, 'GridLayout':new(2, 1)),
        (fun(Target_N66328) -> (erlang:get({Target_N66328, '$class'})):setLayout(Target_N66328, 'GridLayout':new()) end)(erlang:get({This, workAreaPropertiesJPanel})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, workAreaPropertiesJPanel})),
        (fun(Target_N66392) -> (erlang:get({Target_N66392, '$class'})):setLayout(Target_N66392, 'GridLayout':new(6, 0)) end)(erlang:get({This, modifierJPanel})),
        (fun(Target_N66441) -> (erlang:get({Target_N66441, '$class'})):setFont(Target_N66441, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, copyVerticalJButton})),
        (fun(Target_N66494) -> (erlang:get({Target_N66494, '$class'})):setText(Target_N66494, "Copy Vertical") end)(erlang:get({This, copyVerticalJButton})),
        (fun(Target_N66524) -> (erlang:get({Target_N66524, '$class'})):add(Target_N66524, erlang:get({This, copyVerticalJButton})) end)(erlang:get({This, modifierJPanel})),
        (fun(Target_N66561) -> (erlang:get({Target_N66561, '$class'})):setFont(Target_N66561, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, copyHorizontalJButton})),
        (fun(Target_N66614) -> (erlang:get({Target_N66614, '$class'})):setText(Target_N66614, "Copy Horizontal") end)(erlang:get({This, copyHorizontalJButton})),
        (fun(Target_N66644) -> (erlang:get({Target_N66644, '$class'})):add(Target_N66644, erlang:get({This, copyHorizontalJButton})) end)(erlang:get({This, modifierJPanel})),
        (fun(Target_N66681) -> (erlang:get({Target_N66681, '$class'})):setLayout(Target_N66681, 'GridLayout':new(1, 2)) end)(erlang:get({This, rotateJPanel})),
        (fun(Target_N66730) -> (erlang:get({Target_N66730, '$class'})):setFont(Target_N66730, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, rotateJButton})),
        (fun(Target_N66783) -> (erlang:get({Target_N66783, '$class'})):setText(Target_N66783, "Rotate") end)(erlang:get({This, rotateJButton})),
        (fun(Target_N66813) -> (erlang:get({Target_N66813, '$class'})):add(Target_N66813, erlang:get({This, rotateJButton})) end)(erlang:get({This, rotateJPanel})),
        (fun(Target_N66850) -> (erlang:get({Target_N66850, '$class'})):setText(Target_N66850, "Angle") end)(erlang:get({This, angleJTextField})),
        (fun(Target_N66880) -> (erlang:get({Target_N66880, '$class'})):add(Target_N66880, erlang:get({This, angleJTextField})) end)(erlang:get({This, rotateJPanel})),
        (fun(Target_N66917) -> (erlang:get({Target_N66917, '$class'})):add(Target_N66917, erlang:get({This, rotateJPanel})) end)(erlang:get({This, modifierJPanel})),
        (fun(Target_N66954) -> (erlang:get({Target_N66954, '$class'})):setLayout(Target_N66954, 'GridLayout':new(1, 2)) end)(erlang:get({This, jPanel7})),
        (fun(Target_N67003) -> (erlang:get({Target_N67003, '$class'})):setFont(Target_N67003, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, upJButton})),
        (fun(Target_N67056) -> (erlang:get({Target_N67056, '$class'})):setText(Target_N67056, "Up") end)(erlang:get({This, upJButton})),
        (fun(Target_N67086) -> (erlang:get({Target_N67086, '$class'})):add(Target_N67086, erlang:get({This, upJButton})) end)(erlang:get({This, jPanel7})),
        (fun(Target_N67123) -> (erlang:get({Target_N67123, '$class'})):setFont(Target_N67123, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, downJButton})),
        (fun(Target_N67176) -> (erlang:get({Target_N67176, '$class'})):setText(Target_N67176, "Down") end)(erlang:get({This, downJButton})),
        (fun(Target_N67206) -> (erlang:get({Target_N67206, '$class'})):add(Target_N67206, erlang:get({This, downJButton})) end)(erlang:get({This, jPanel7})),
        (fun(Target_N67243) -> (erlang:get({Target_N67243, '$class'})):add(Target_N67243, erlang:get({This, jPanel7})) end)(erlang:get({This, modifierJPanel})),
        (fun(Target_N67280) -> (erlang:get({Target_N67280, '$class'})):setLayout(Target_N67280, 'GridLayout':new(1, 2)) end)(erlang:get({This, jPanel8})),
        (fun(Target_N67329) -> (erlang:get({Target_N67329, '$class'})):setFont(Target_N67329, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, leftJButton})),
        (fun(Target_N67382) -> (erlang:get({Target_N67382, '$class'})):setText(Target_N67382, "Left") end)(erlang:get({This, leftJButton})),
        (fun(Target_N67412) -> (erlang:get({Target_N67412, '$class'})):add(Target_N67412, erlang:get({This, leftJButton})) end)(erlang:get({This, jPanel8})),
        (fun(Target_N67449) -> (erlang:get({Target_N67449, '$class'})):setFont(Target_N67449, 'Font':new("Dialog", 0, 10)) end)(erlang:get({This, rightJButton})),
        (fun(Target_N67502) -> (erlang:get({Target_N67502, '$class'})):setText(Target_N67502, "Right") end)(erlang:get({This, rightJButton})),
        (fun(Target_N67532) -> (erlang:get({Target_N67532, '$class'})):add(Target_N67532, erlang:get({This, rightJButton})) end)(erlang:get({This, jPanel8})),
        (fun(Target_N67569) -> (erlang:get({Target_N67569, '$class'})):add(Target_N67569, erlang:get({This, jPanel8})) end)(erlang:get({This, modifierJPanel})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, modifierJPanel})).

