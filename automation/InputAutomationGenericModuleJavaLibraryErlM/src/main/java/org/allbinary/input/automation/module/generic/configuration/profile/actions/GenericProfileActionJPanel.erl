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
% package org.allbinary.input.automation.module.generic.configuration.profile.actions
% import org.allbinary.input.automation.actions.script.JTreeInterfaceFactory
% import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition
% import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition
% import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface
% import org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel
% import org.allbinary.logic.communication.log.LogUtil
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JScrollPane
% import javax.swing.LayoutStyle
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel.GenericProfileActionJPanel_Anon_initComponents_1
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel.GenericProfileActionJPanel_Anon_initComponents_2
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel.GenericProfileActionJPanel_Anon_initComponents_3

-module('GenericProfileActionJPanel').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile.actions').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, genericProfileAction, undefined),
    allbinary_java:init_field(This, genericProfileActionScriptJPanel, undefined),
    allbinary_java:init_field(This, blankProfileActionScriptJPanel, undefined),
    allbinary_java:init_field(This, genericProfileActionScriptJScrollPane, undefined),
    allbinary_java:init_field(This, ifJLabel, undefined),
    allbinary_java:init_field(This, newAlwaysJButton, undefined),
    allbinary_java:init_field(This, newColorAtJButton, undefined),
    allbinary_java:init_field(This, newTimeIntervalJButton, undefined),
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

updateProfileActionUI(This) ->
        (fun(Target_N66435) -> (erlang:get({Target_N66435, '$class'})):removeAll(Target_N66435) end)(erlang:get({This, blankProfileActionScriptJPanel})),
        GenericProfileActionScriptJPanel = 'GenericProfileActionScriptJPanel':new(),
        (fun(Target_N66504) -> (erlang:get({Target_N66504, '$class'})):set(Target_N66504, GenericProfileActionScriptJPanel) end)('JTreeInterfaceFactory':getInstance()),
        (erlang:get({This, '$class'})):setGenericProfileActionScriptJPanel(This, GenericProfileActionScriptJPanel),
        (fun(Target_N66569) -> (erlang:get({Target_N66569, '$class'})):setGenericProfileActionScript(Target_N66569, (fun(Target_N66589) -> (erlang:get({Target_N66589, '$class'})):getGenericProfileActionScript(Target_N66589) end)((erlang:get({This, '$class'})):getGenericProfileAction(This))) end)((erlang:get({This, '$class'})):getGenericProfileActionScriptJPanel(This)),
        (fun(Target_N66614) -> (erlang:get({Target_N66614, '$class'})):updateJTree(Target_N66614) end)((erlang:get({This, '$class'})):getGenericProfileActionScriptJPanel(This)),
        Layout = (fun(Target_N66648) -> (erlang:get({Target_N66648, '$class'})):getLayout(Target_N66648) end)(erlang:get({This, blankProfileActionScriptJPanel})),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N66712) -> (erlang:get({Target_N66712, '$class'})):addComponent(Target_N66712, (erlang:get({This, '$class'})):getGenericProfileActionScriptJPanel(This), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N66719) -> (erlang:get({Target_N66719, '$class'})):addGap(Target_N66719, 0, 395, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):addComponent(Target_N66883, (erlang:get({This, '$class'})):getGenericProfileActionScriptJPanel(This), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N66890) -> (erlang:get({Target_N66890, '$class'})):addGap(Target_N66890, 0, 256, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (fun(Target_N67037) -> (erlang:get({Target_N67037, '$class'})):putF(Target_N67037, "Updated UI", This, "updateUI") end)(erlang:get({This, logUtil})).

getGenericProfileAction(This) ->
        erlang:get({This, genericProfileAction}).

setGenericProfileAction(This, GenericProfileAction) ->
        erlang:put({This, genericProfileAction}, GenericProfileAction).

getGenericProfileActionScriptJPanel(This) ->
        erlang:get({This, genericProfileActionScriptJPanel}).

setGenericProfileActionScriptJPanel(This, GenericProfileActionScriptJPanel) ->
        erlang:put({This, genericProfileActionScriptJPanel}, GenericProfileActionScriptJPanel).

initComponents(This) ->
        erlang:put({This, genericProfileActionScriptJScrollPane}, 'JScrollPane':new()),
        erlang:put({This, blankProfileActionScriptJPanel}, 'JPanel':new()),
        erlang:put({This, ifJLabel}, 'JLabel':new()),
        erlang:put({This, newColorAtJButton}, 'JButton':new()),
        erlang:put({This, newTimeIntervalJButton}, 'JButton':new()),
        erlang:put({This, newAlwaysJButton}, 'JButton':new()),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(440, 275)),
        (erlang:get({This, '$class'})):setPreferredSize(This, 'Dimension':new(440, 275)),
        (fun(Target_N67603) -> (erlang:get({Target_N67603, '$class'})):setPreferredSize(Target_N67603, 'Dimension':new(474, 270)) end)(erlang:get({This, genericProfileActionScriptJScrollPane})),
        (fun(Target_N67652) -> (erlang:get({Target_N67652, '$class'})):setMinimumSize(Target_N67652, 'Dimension':new(400, 200)) end)(erlang:get({This, blankProfileActionScriptJPanel})),
        BlankProfileActionScriptJPanelLayout = 'GroupLayout':new(erlang:get({This, blankProfileActionScriptJPanel})),
        (fun(Target_N67754) -> (erlang:get({Target_N67754, '$class'})):setLayout(Target_N67754, BlankProfileActionScriptJPanelLayout) end)(erlang:get({This, blankProfileActionScriptJPanel})),
        (erlang:get({BlankProfileActionScriptJPanelLayout, '$class'})):setHorizontalGroup(BlankProfileActionScriptJPanelLayout, (fun(Target_N67805) -> (erlang:get({Target_N67805, '$class'})):addGap(Target_N67805, 0, 9996, 'Short':'MAX_VALUE'()) end)((erlang:get({BlankProfileActionScriptJPanelLayout, '$class'})):createParallelGroup(BlankProfileActionScriptJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({BlankProfileActionScriptJPanelLayout, '$class'})):setVerticalGroup(BlankProfileActionScriptJPanelLayout, (fun(Target_N67906) -> (erlang:get({Target_N67906, '$class'})):addGap(Target_N67906, 0, 9967, 'Short':'MAX_VALUE'()) end)((erlang:get({BlankProfileActionScriptJPanelLayout, '$class'})):createParallelGroup(BlankProfileActionScriptJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N67990) -> (erlang:get({Target_N67990, '$class'})):setViewportView(Target_N67990, erlang:get({This, blankProfileActionScriptJPanel})) end)(erlang:get({This, genericProfileActionScriptJScrollPane})),
        (fun(Target_N68027) -> (erlang:get({Target_N68027, '$class'})):setText(Target_N68027, "Conditions:") end)(erlang:get({This, ifJLabel})),
        (fun(Target_N68057) -> (erlang:get({Target_N68057, '$class'})):setText(Target_N68057, "Color Range At") end)(erlang:get({This, newColorAtJButton})),
        (fun(Target_N68087) -> (erlang:get({Target_N68087, '$class'})):addActionListener(Target_N68087, 'GenericProfileActionJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, newColorAtJButton})),
        (fun(Target_N68128) -> (erlang:get({Target_N68128, '$class'})):setText(Target_N68128, "Time Interval") end)(erlang:get({This, newTimeIntervalJButton})),
        (fun(Target_N68158) -> (erlang:get({Target_N68158, '$class'})):addActionListener(Target_N68158, 'GenericProfileActionJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, newTimeIntervalJButton})),
        (fun(Target_N68199) -> (erlang:get({Target_N68199, '$class'})):setText(Target_N68199, "Always On/Off") end)(erlang:get({This, newAlwaysJButton})),
        (fun(Target_N68229) -> (erlang:get({Target_N68229, '$class'})):addActionListener(Target_N68229, 'GenericProfileActionJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, newAlwaysJButton})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68358) -> (erlang:get({Target_N68358, '$class'})):addComponent(Target_N68358, erlang:get({This, genericProfileActionScriptJScrollPane}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 440, 'Short':'MAX_VALUE'()) end)((fun(Target_N68365) -> (erlang:get({Target_N68365, '$class'})):addGroup(Target_N68365, (fun(Target_N68417) -> (erlang:get({Target_N68417, '$class'})):addContainerGap(Target_N68417, 61, 'Short':'MAX_VALUE'()) end)((fun(Target_N68424) -> (erlang:get({Target_N68424, '$class'})):addComponent(Target_N68424, erlang:get({This, newAlwaysJButton})) end)((fun(Target_N68431) -> (erlang:get({Target_N68431, '$class'})):addPreferredGap(Target_N68431, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68438) -> (erlang:get({Target_N68438, '$class'})):addComponent(Target_N68438, erlang:get({This, newTimeIntervalJButton})) end)((fun(Target_N68445) -> (erlang:get({Target_N68445, '$class'})):addPreferredGap(Target_N68445, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68452) -> (erlang:get({Target_N68452, '$class'})):addComponent(Target_N68452, erlang:get({This, newColorAtJButton})) end)((fun(Target_N68459) -> (erlang:get({Target_N68459, '$class'})):addPreferredGap(Target_N68459, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68466) -> (erlang:get({Target_N68466, '$class'})):addComponent(Target_N68466, erlang:get({This, ifJLabel})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N68718) -> (erlang:get({Target_N68718, '$class'})):addGroup(Target_N68718, (fun(Target_N68770) -> (erlang:get({Target_N68770, '$class'})):addComponent(Target_N68770, erlang:get({This, genericProfileActionScriptJScrollPane}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 246, 'Short':'MAX_VALUE'()) end)((fun(Target_N68777) -> (erlang:get({Target_N68777, '$class'})):addPreferredGap(Target_N68777, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68784) -> (erlang:get({Target_N68784, '$class'})):addGroup(Target_N68784, (fun(Target_N68809) -> (erlang:get({Target_N68809, '$class'})):addComponent(Target_N68809, erlang:get({This, newAlwaysJButton})) end)((fun(Target_N68816) -> (erlang:get({Target_N68816, '$class'})):addComponent(Target_N68816, erlang:get({This, newTimeIntervalJButton})) end)((fun(Target_N68823) -> (erlang:get({Target_N68823, '$class'})):addComponent(Target_N68823, erlang:get({This, newColorAtJButton})) end)((fun(Target_N68830) -> (erlang:get({Target_N68830, '$class'})):addComponent(Target_N68830, erlang:get({This, ifJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 14, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

newTimeIntervalJButtonActionPerformed(This, Evt) ->
        (fun(Target_N69079) -> (erlang:get({Target_N69079, '$class'})):putF(Target_N69079, "New Time Interval Action Condition", This, "newTimeIntervalJButtonActionPerformed") end)(erlang:get({This, logUtil})),
        (fun(Target_N69120) -> (erlang:get({Target_N69120, '$class'})):addCondition(Target_N69120, 'TimeIntervalActionScriptCondition':new()) end)((fun(Target_N69127) -> (erlang:get({Target_N69127, '$class'})):getGenericProfileActionScript(Target_N69127) end)((erlang:get({This, '$class'})):getGenericProfileAction(This))),
        (erlang:get({This, '$class'})):updateProfileActionUI(This).

newAlwaysJButtonActionPerformed(This, Evt) ->
        (fun(Target_N69256) -> (erlang:get({Target_N69256, '$class'})):putF(Target_N69256, "New EveryTime Action Condition", This, "newEveryTimeJButtonActionPerformed") end)(erlang:get({This, logUtil})),
        (fun(Target_N69297) -> (erlang:get({Target_N69297, '$class'})):addCondition(Target_N69297, 'AlwaysActionScriptCondition':new()) end)((fun(Target_N69304) -> (erlang:get({Target_N69304, '$class'})):getGenericProfileActionScript(Target_N69304) end)((erlang:get({This, '$class'})):getGenericProfileAction(This))),
        (erlang:get({This, '$class'})):updateProfileActionUI(This).

newColorAtJButtonActionPerformed(This, Evt) ->
        (fun(Target_N69433) -> (erlang:get({Target_N69433, '$class'})):putF(Target_N69433, "New Color At Action Condition", This, "newColorAtJButtonActionPerformed") end)(erlang:get({This, logUtil})),
        (fun(Target_N69474) -> (erlang:get({Target_N69474, '$class'})):addCondition(Target_N69474, 'ColorAtActionScriptCondition':new()) end)((fun(Target_N69481) -> (erlang:get({Target_N69481, '$class'})):getGenericProfileActionScript(Target_N69481) end)((erlang:get({This, '$class'})):getGenericProfileAction(This))),
        (erlang:get({This, '$class'})):updateProfileActionUI(This).

