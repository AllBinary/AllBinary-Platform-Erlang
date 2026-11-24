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

-module('GenericProfileActionJPanel').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile.actions').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (get({This, '$class'})):initComponents(This).

updateProfileActionUI(This) ->
        (get({get({This, blankProfileActionScriptJPanel}), '$class'})):removeAll(get({This, blankProfileActionScriptJPanel})),
        GenericProfileActionScriptJPanel = 'GenericProfileActionScriptJPanel':new(),
        (fun(Target_N66359) -> (get({Target_N66359, '$class'})):set(Target_N66359, GenericProfileActionScriptJPanel) end)('JTreeInterfaceFactory':getInstance()),
        (get({This, '$class'})):setGenericProfileActionScriptJPanel(This, GenericProfileActionScriptJPanel),
        (fun(Target_N66424) -> (get({Target_N66424, '$class'})):setGenericProfileActionScript(Target_N66424, (fun(Target_N66444) -> (get({Target_N66444, '$class'})):getGenericProfileActionScript(Target_N66444) end)((get({This, '$class'})):getGenericProfileAction(This))) end)((get({This, '$class'})):getGenericProfileActionScriptJPanel(This)),
        (fun(Target_N66469) -> (get({Target_N66469, '$class'})):updateJTree(Target_N66469) end)((get({This, '$class'})):getGenericProfileActionScriptJPanel(This)),
        Layout = (get({get({This, blankProfileActionScriptJPanel}), '$class'})):getLayout(get({This, blankProfileActionScriptJPanel})),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N66567) -> (get({Target_N66567, '$class'})):addComponent(Target_N66567, (get({This, '$class'})):getGenericProfileActionScriptJPanel(This), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N66574) -> (get({Target_N66574, '$class'})):addGap(Target_N66574, 0, 395, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66738) -> (get({Target_N66738, '$class'})):addComponent(Target_N66738, (get({This, '$class'})):getGenericProfileActionScriptJPanel(This), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N66745) -> (get({Target_N66745, '$class'})):addGap(Target_N66745, 0, 256, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Updated UI", This, "updateUI").

getGenericProfileAction(This) ->
        get({This, genericProfileAction}).

setGenericProfileAction(This, GenericProfileAction) ->
        put({This, genericProfileAction}, GenericProfileAction).

getGenericProfileActionScriptJPanel(This) ->
        get({This, genericProfileActionScriptJPanel}).

setGenericProfileActionScriptJPanel(This, GenericProfileActionScriptJPanel) ->
        put({This, genericProfileActionScriptJPanel}, GenericProfileActionScriptJPanel).

initComponents(This) ->
        put({This, genericProfileActionScriptJScrollPane}, 'JScrollPane':new()),
        put({This, blankProfileActionScriptJPanel}, 'JPanel':new()),
        put({This, ifJLabel}, 'JLabel':new()),
        put({This, newColorAtJButton}, 'JButton':new()),
        put({This, newTimeIntervalJButton}, 'JButton':new()),
        put({This, newAlwaysJButton}, 'JButton':new()),
        (get({This, '$class'})):setMinimumSize(This, 'Dimension':new(440, 275)),
        (get({This, '$class'})):setPreferredSize(This, 'Dimension':new(440, 275)),
        (get({get({This, genericProfileActionScriptJScrollPane}), '$class'})):setPreferredSize(get({This, genericProfileActionScriptJScrollPane}), 'Dimension':new(474, 270)),
        (get({get({This, blankProfileActionScriptJPanel}), '$class'})):setMinimumSize(get({This, blankProfileActionScriptJPanel}), 'Dimension':new(400, 200)),
        BlankProfileActionScriptJPanelLayout = 'GroupLayout':new(get({This, blankProfileActionScriptJPanel})),
        (get({get({This, blankProfileActionScriptJPanel}), '$class'})):setLayout(get({This, blankProfileActionScriptJPanel}), BlankProfileActionScriptJPanelLayout),
        (get({BlankProfileActionScriptJPanelLayout, '$class'})):setHorizontalGroup(BlankProfileActionScriptJPanelLayout, (fun(Target_N67660) -> (get({Target_N67660, '$class'})):addGap(Target_N67660, 0, 9996, 'Short':'MAX_VALUE'()) end)((get({BlankProfileActionScriptJPanelLayout, '$class'})):createParallelGroup(BlankProfileActionScriptJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({BlankProfileActionScriptJPanelLayout, '$class'})):setVerticalGroup(BlankProfileActionScriptJPanelLayout, (fun(Target_N67761) -> (get({Target_N67761, '$class'})):addGap(Target_N67761, 0, 9967, 'Short':'MAX_VALUE'()) end)((get({BlankProfileActionScriptJPanelLayout, '$class'})):createParallelGroup(BlankProfileActionScriptJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({get({This, genericProfileActionScriptJScrollPane}), '$class'})):setViewportView(get({This, genericProfileActionScriptJScrollPane}), get({This, blankProfileActionScriptJPanel})),
        (get({get({This, ifJLabel}), '$class'})):setText(get({This, ifJLabel}), "Conditions:"),
        (get({get({This, newColorAtJButton}), '$class'})):setText(get({This, newColorAtJButton}), "Color Range At"),
        (get({get({This, newColorAtJButton}), '$class'})):addActionListener(get({This, newColorAtJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, newTimeIntervalJButton}), '$class'})):setText(get({This, newTimeIntervalJButton}), "Time Interval"),
        (get({get({This, newTimeIntervalJButton}), '$class'})):addActionListener(get({This, newTimeIntervalJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, newAlwaysJButton}), '$class'})):setText(get({This, newAlwaysJButton}), "Always On/Off"),
        (get({get({This, newAlwaysJButton}), '$class'})):addActionListener(get({This, newAlwaysJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68417) -> (get({Target_N68417, '$class'})):addComponent(Target_N68417, get({This, genericProfileActionScriptJScrollPane}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 440, 'Short':'MAX_VALUE'()) end)((fun(Target_N68424) -> (get({Target_N68424, '$class'})):addGroup(Target_N68424, (fun(Target_N68476) -> (get({Target_N68476, '$class'})):addContainerGap(Target_N68476, 61, 'Short':'MAX_VALUE'()) end)((fun(Target_N68483) -> (get({Target_N68483, '$class'})):addComponent(Target_N68483, get({This, newAlwaysJButton})) end)((fun(Target_N68490) -> (get({Target_N68490, '$class'})):addPreferredGap(Target_N68490, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68497) -> (get({Target_N68497, '$class'})):addComponent(Target_N68497, get({This, newTimeIntervalJButton})) end)((fun(Target_N68504) -> (get({Target_N68504, '$class'})):addPreferredGap(Target_N68504, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68511) -> (get({Target_N68511, '$class'})):addComponent(Target_N68511, get({This, newColorAtJButton})) end)((fun(Target_N68518) -> (get({Target_N68518, '$class'})):addPreferredGap(Target_N68518, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68525) -> (get({Target_N68525, '$class'})):addComponent(Target_N68525, get({This, ifJLabel})) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N68777) -> (get({Target_N68777, '$class'})):addGroup(Target_N68777, (fun(Target_N68829) -> (get({Target_N68829, '$class'})):addComponent(Target_N68829, get({This, genericProfileActionScriptJScrollPane}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 246, 'Short':'MAX_VALUE'()) end)((fun(Target_N68836) -> (get({Target_N68836, '$class'})):addPreferredGap(Target_N68836, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68843) -> (get({Target_N68843, '$class'})):addGroup(Target_N68843, (fun(Target_N68868) -> (get({Target_N68868, '$class'})):addComponent(Target_N68868, get({This, newAlwaysJButton})) end)((fun(Target_N68875) -> (get({Target_N68875, '$class'})):addComponent(Target_N68875, get({This, newTimeIntervalJButton})) end)((fun(Target_N68882) -> (get({Target_N68882, '$class'})):addComponent(Target_N68882, get({This, newColorAtJButton})) end)((fun(Target_N68889) -> (get({Target_N68889, '$class'})):addComponent(Target_N68889, get({This, ifJLabel}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 14, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

newTimeIntervalJButtonActionPerformed(This, Evt) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "New Time Interval Action Condition", This, "newTimeIntervalJButtonActionPerformed"),
        (fun(Target_N69179) -> (get({Target_N69179, '$class'})):addCondition(Target_N69179, 'TimeIntervalActionScriptCondition':new()) end)((fun(Target_N69186) -> (get({Target_N69186, '$class'})):getGenericProfileActionScript(Target_N69186) end)((get({This, '$class'})):getGenericProfileAction(This))),
        (get({This, '$class'})):updateProfileActionUI(This).

newAlwaysJButtonActionPerformed(This, Evt) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "New EveryTime Action Condition", This, "newEveryTimeJButtonActionPerformed"),
        (fun(Target_N69356) -> (get({Target_N69356, '$class'})):addCondition(Target_N69356, 'AlwaysActionScriptCondition':new()) end)((fun(Target_N69363) -> (get({Target_N69363, '$class'})):getGenericProfileActionScript(Target_N69363) end)((get({This, '$class'})):getGenericProfileAction(This))),
        (get({This, '$class'})):updateProfileActionUI(This).

newColorAtJButtonActionPerformed(This, Evt) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "New Color At Action Condition", This, "newColorAtJButtonActionPerformed"),
        (fun(Target_N69533) -> (get({Target_N69533, '$class'})):addCondition(Target_N69533, 'ColorAtActionScriptCondition':new()) end)((fun(Target_N69540) -> (get({Target_N69540, '$class'})):getGenericProfileActionScript(Target_N69540) end)((get({This, '$class'})):getGenericProfileAction(This))),
        (get({This, '$class'})):updateProfileActionUI(This).

