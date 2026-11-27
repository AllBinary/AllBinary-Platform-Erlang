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
% package org.allbinary.input.automation.actions.script.condition
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JDialog
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionInterface
% import org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel.TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1
% import org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel.TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2

-module('TimeIntervalActionScriptConditionJPanel').
-allbinary_package('org.allbinary.input.automation.actions.script.condition').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, timeIntervalActionScriptConditionInterface, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, okJButton, undefined),
    allbinary_java:init_field(This, timeIntervalActionJButton, undefined),
    allbinary_java:init_field(This, timeIntervalActionJDialog, undefined),
    allbinary_java:init_field(This, timeIntervalJTextField, undefined),
    allbinary_java:init_field(This, titleJLabel, undefined),
    ok.


new(TimeIntervalActionScriptConditionInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TimeIntervalActionScriptConditionInterface),
    This.

'$init'(This, TimeIntervalActionScriptConditionInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (fun(Target_N66114) -> (erlang:get({Target_N66114, '$class'})):putF(Target_N66114, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, timeIntervalActionScriptConditionInterface}, TimeIntervalActionScriptConditionInterface),
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        (fun(Target_N66285) -> (erlang:get({Target_N66285, '$class'})):setText(Target_N66285, allbinary_java:to_string(erlang:get({(fun(Target_N66329) -> (erlang:get({Target_N66329, '$class'})):getTimeDelayHelper(Target_N66329) end)(erlang:get({This, timeIntervalActionScriptConditionInterface})), delay}))) end)((erlang:get({This, '$class'})):getTimeIntervalJTextField(This)),
        (fun(Target_N66357) -> (erlang:get({Target_N66357, '$class'})):log(Target_N66357) end)(erlang:get({This, timeIntervalActionScriptConditionInterface})).

update(This) ->
        erlang:put({(fun(Target_N66416) -> (erlang:get({Target_N66416, '$class'})):getTimeDelayHelper(Target_N66416) end)(erlang:get({This, timeIntervalActionScriptConditionInterface})), delay}, allbinary_java:to_string((fun(Target_N66453) -> (erlang:get({Target_N66453, '$class'})):getText(Target_N66453) end)((erlang:get({This, '$class'})):getTimeIntervalJTextField(This)))),
        (fun(Target_N66479) -> (erlang:get({Target_N66479, '$class'})):log(Target_N66479) end)(erlang:get({This, timeIntervalActionScriptConditionInterface})).

getTimeIntervalJTextField(This) ->
        erlang:get({This, timeIntervalJTextField}).

setTimeIntervalJTextField(This, TimeIntervalJTextField) ->
        erlang:put({This, timeIntervalJTextField}, TimeIntervalJTextField).

getTimeIntervalActionJDialog(This) ->
        erlang:get({This, timeIntervalActionJDialog}).

setTimeIntervalActionJDialog(This, TimeIntervalActionJDialog) ->
        erlang:put({This, timeIntervalActionJDialog}, TimeIntervalActionJDialog).

initComponents(This) ->
        erlang:put({This, timeIntervalActionJDialog}, 'JDialog':new()),
        erlang:put({This, titleJLabel}, 'JLabel':new()),
        erlang:put({This, okJButton}, 'JButton':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        erlang:put({This, timeIntervalJTextField}, 'JTextField':new()),
        erlang:put({This, timeIntervalActionJButton}, 'JButton':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        (fun(Target_N66987) -> (erlang:get({Target_N66987, '$class'})):setMinimumSize(Target_N66987, 'Dimension':new(250, 150)) end)(erlang:get({This, timeIntervalActionJDialog})),
        (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):setText(Target_N67036, "Time Interval Condition Options") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N67066) -> (erlang:get({Target_N67066, '$class'})):setText(Target_N67066, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N67096) -> (erlang:get({Target_N67096, '$class'})):addActionListener(Target_N67096, 'TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, okJButton})),
        (fun(Target_N67137) -> (erlang:get({Target_N67137, '$class'})):setText(Target_N67137, "Time (ms):") end)(erlang:get({This, jLabel2})),
        TimeIntervalActionJDialogLayout = 'GroupLayout':new((fun(Target_N67188) -> (erlang:get({Target_N67188, '$class'})):getContentPane(Target_N67188) end)(erlang:get({This, timeIntervalActionJDialog}))),
        (fun(Target_N67228) -> (erlang:get({Target_N67228, '$class'})):setLayout(Target_N67228, TimeIntervalActionJDialogLayout) end)((fun(Target_N67235) -> (erlang:get({Target_N67235, '$class'})):getContentPane(Target_N67235) end)(erlang:get({This, timeIntervalActionJDialog}))),
        (erlang:get({TimeIntervalActionJDialogLayout, '$class'})):setHorizontalGroup(TimeIntervalActionJDialogLayout, (fun(Target_N67287) -> (erlang:get({Target_N67287, '$class'})):addGroup(Target_N67287, (fun(Target_N67339) -> (erlang:get({Target_N67339, '$class'})):addContainerGap(Target_N67339, 36, 'Short':'MAX_VALUE'()) end)((fun(Target_N67346) -> (erlang:get({Target_N67346, '$class'})):addGroup(Target_N67346, (fun(Target_N67371) -> (erlang:get({Target_N67371, '$class'})):addGroup(Target_N67371, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N67540) -> (erlang:get({Target_N67540, '$class'})):addGroup(Target_N67540, (fun(Target_N67588) -> (erlang:get({Target_N67588, '$class'})):addComponent(Target_N67588, erlang:get({This, titleJLabel})) end)((fun(Target_N67595) -> (erlang:get({Target_N67595, '$class'})):addGroup(Target_N67595, (fun(Target_N67647) -> (erlang:get({Target_N67647, '$class'})):addComponent(Target_N67647, erlang:get({This, timeIntervalJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 85, 'Short':'MAX_VALUE'()) end)((fun(Target_N67654) -> (erlang:get({Target_N67654, '$class'})):addGap(Target_N67654, 16, 16, 16) end)((fun(Target_N67661) -> (erlang:get({Target_N67661, '$class'})):addComponent(Target_N67661, erlang:get({This, jLabel2})) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout))))) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N67547) -> (erlang:get({Target_N67547, '$class'})):addGap(Target_N67547, 32, 32, 32) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout)))) end)((fun(Target_N67378) -> (erlang:get({Target_N67378, '$class'})):addGroup(Target_N67378, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N67454) -> (erlang:get({Target_N67454, '$class'})):addComponent(Target_N67454, erlang:get({This, okJButton})) end)((fun(Target_N67461) -> (erlang:get({Target_N67461, '$class'})):addGap(Target_N67461, 82, 82, 82) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout)))) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout)))) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({TimeIntervalActionJDialogLayout, '$class'})):setVerticalGroup(TimeIntervalActionJDialogLayout, (fun(Target_N67829) -> (erlang:get({Target_N67829, '$class'})):addGroup(Target_N67829, (fun(Target_N67881) -> (erlang:get({Target_N67881, '$class'})):addContainerGap(Target_N67881) end)((fun(Target_N67888) -> (erlang:get({Target_N67888, '$class'})):addComponent(Target_N67888, erlang:get({This, okJButton})) end)((fun(Target_N67895) -> (erlang:get({Target_N67895, '$class'})):addGap(Target_N67895, 15, 15, 15) end)((fun(Target_N67902) -> (erlang:get({Target_N67902, '$class'})):addGroup(Target_N67902, (fun(Target_N67977) -> (erlang:get({Target_N67977, '$class'})):addComponent(Target_N67977, erlang:get({This, timeIntervalJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67984) -> (erlang:get({Target_N67984, '$class'})):addComponent(Target_N67984, erlang:get({This, jLabel2})) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N67909) -> (erlang:get({Target_N67909, '$class'})):addGap(Target_N67909, 20, 20, 20) end)((fun(Target_N67916) -> (erlang:get({Target_N67916, '$class'})):addComponent(Target_N67916, erlang:get({This, titleJLabel})) end)((fun(Target_N67923) -> (erlang:get({Target_N67923, '$class'})):addContainerGap(Target_N67923) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout))))))))) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (fun(Target_N68183) -> (erlang:get({Target_N68183, '$class'})):setText(Target_N68183, "Edit") end)(erlang:get({This, timeIntervalActionJButton})),
        (fun(Target_N68213) -> (erlang:get({Target_N68213, '$class'})):addActionListener(Target_N68213, 'TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, timeIntervalActionJButton})),
        (fun(Target_N68254) -> (erlang:get({Target_N68254, '$class'})):setText(Target_N68254, "Time Interval:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68372) -> (erlang:get({Target_N68372, '$class'})):addGroup(Target_N68372, (fun(Target_N68424) -> (erlang:get({Target_N68424, '$class'})):addComponent(Target_N68424, erlang:get({This, timeIntervalActionJButton})) end)((fun(Target_N68431) -> (erlang:get({Target_N68431, '$class'})):addPreferredGap(Target_N68431, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N68438) -> (erlang:get({Target_N68438, '$class'})):addComponent(Target_N68438, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N68570) -> (erlang:get({Target_N68570, '$class'})):addGroup(Target_N68570, (fun(Target_N68622) -> (erlang:get({Target_N68622, '$class'})):addComponent(Target_N68622, erlang:get({This, timeIntervalActionJButton})) end)((fun(Target_N68629) -> (erlang:get({Target_N68629, '$class'})):addComponent(Target_N68629, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

okJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):update(This),
        (fun(Target_N68759) -> (erlang:get({Target_N68759, '$class'})):setVisible(Target_N68759, false) end)((erlang:get({This, '$class'})):getTimeIntervalActionJDialog(This)).

timeIntervalActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N68852) -> (erlang:get({Target_N68852, '$class'})):setVisible(Target_N68852, true) end)((erlang:get({This, '$class'})):getTimeIntervalActionJDialog(This)).

