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
        (fun(Target_N66290) -> (erlang:get({Target_N66290, '$class'})):removeAll(Target_N66290) end)(erlang:get({This, blankProfileActionScriptJPanel})),
        GenericProfileActionScriptJPanel = 'GenericProfileActionScriptJPanel':new(),
        (fun(Target_N66359) -> (erlang:get({Target_N66359, '$class'})):set(Target_N66359, GenericProfileActionScriptJPanel) end)('JTreeInterfaceFactory':getInstance()),
        (erlang:get({This, '$class'})):setGenericProfileActionScriptJPanel(This, GenericProfileActionScriptJPanel),
        (fun(Target_N66424) -> (erlang:get({Target_N66424, '$class'})):setGenericProfileActionScript(Target_N66424, (fun(Target_N66444) -> (erlang:get({Target_N66444, '$class'})):getGenericProfileActionScript(Target_N66444) end)((erlang:get({This, '$class'})):getGenericProfileAction(This))) end)((erlang:get({This, '$class'})):getGenericProfileActionScriptJPanel(This)),
        (fun(Target_N66469) -> (erlang:get({Target_N66469, '$class'})):updateJTree(Target_N66469) end)((erlang:get({This, '$class'})):getGenericProfileActionScriptJPanel(This)),
        Layout = (fun(Target_N66503) -> (erlang:get({Target_N66503, '$class'})):getLayout(Target_N66503) end)(erlang:get({This, blankProfileActionScriptJPanel})),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N66567) -> (erlang:get({Target_N66567, '$class'})):addComponent(Target_N66567, (erlang:get({This, '$class'})):getGenericProfileActionScriptJPanel(This), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N66574) -> (erlang:get({Target_N66574, '$class'})):addGap(Target_N66574, 0, 395, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66738) -> (erlang:get({Target_N66738, '$class'})):addComponent(Target_N66738, (erlang:get({This, '$class'})):getGenericProfileActionScriptJPanel(This), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N66745) -> (erlang:get({Target_N66745, '$class'})):addGap(Target_N66745, 0, 256, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (fun(Target_N66892) -> (erlang:get({Target_N66892, '$class'})):putF(Target_N66892, "Updated UI", This, "updateUI") end)(erlang:get({This, logUtil})).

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
        (fun(Target_N67458) -> (erlang:get({Target_N67458, '$class'})):setPreferredSize(Target_N67458, 'Dimension':new(474, 270)) end)(erlang:get({This, genericProfileActionScriptJScrollPane})),
        (fun(Target_N67507) -> (erlang:get({Target_N67507, '$class'})):setMinimumSize(Target_N67507, 'Dimension':new(400, 200)) end)(erlang:get({This, blankProfileActionScriptJPanel})),
        BlankProfileActionScriptJPanelLayout = 'GroupLayout':new(erlang:get({This, blankProfileActionScriptJPanel})),
        (fun(Target_N67609) -> (erlang:get({Target_N67609, '$class'})):setLayout(Target_N67609, BlankProfileActionScriptJPanelLayout) end)(erlang:get({This, blankProfileActionScriptJPanel})),
        (erlang:get({BlankProfileActionScriptJPanelLayout, '$class'})):setHorizontalGroup(BlankProfileActionScriptJPanelLayout, (fun(Target_N67660) -> (erlang:get({Target_N67660, '$class'})):addGap(Target_N67660, 0, 9996, 'Short':'MAX_VALUE'()) end)((erlang:get({BlankProfileActionScriptJPanelLayout, '$class'})):createParallelGroup(BlankProfileActionScriptJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({BlankProfileActionScriptJPanelLayout, '$class'})):setVerticalGroup(BlankProfileActionScriptJPanelLayout, (fun(Target_N67761) -> (erlang:get({Target_N67761, '$class'})):addGap(Target_N67761, 0, 9967, 'Short':'MAX_VALUE'()) end)((erlang:get({BlankProfileActionScriptJPanelLayout, '$class'})):createParallelGroup(BlankProfileActionScriptJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N67845) -> (erlang:get({Target_N67845, '$class'})):setViewportView(Target_N67845, erlang:get({This, blankProfileActionScriptJPanel})) end)(erlang:get({This, genericProfileActionScriptJScrollPane})),
        (fun(Target_N67882) -> (erlang:get({Target_N67882, '$class'})):setText(Target_N67882, "Conditions:") end)(erlang:get({This, ifJLabel})),
        (fun(Target_N67912) -> (erlang:get({Target_N67912, '$class'})):setText(Target_N67912, "Color Range At") end)(erlang:get({This, newColorAtJButton})),
        (fun(Target_N67942) -> (erlang:get({Target_N67942, '$class'})):addActionListener(Target_N67942, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, newColorAtJButton})),
        (fun(Target_N68051) -> (erlang:get({Target_N68051, '$class'})):setText(Target_N68051, "Time Interval") end)(erlang:get({This, newTimeIntervalJButton})),
        (fun(Target_N68081) -> (erlang:get({Target_N68081, '$class'})):addActionListener(Target_N68081, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, newTimeIntervalJButton})),
        (fun(Target_N68190) -> (erlang:get({Target_N68190, '$class'})):setText(Target_N68190, "Always On/Off") end)(erlang:get({This, newAlwaysJButton})),
        (fun(Target_N68220) -> (erlang:get({Target_N68220, '$class'})):addActionListener(Target_N68220, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, newAlwaysJButton})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68417) -> (erlang:get({Target_N68417, '$class'})):addComponent(Target_N68417, erlang:get({This, genericProfileActionScriptJScrollPane}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 440, 'Short':'MAX_VALUE'()) end)((fun(Target_N68424) -> (erlang:get({Target_N68424, '$class'})):addGroup(Target_N68424, (fun(Target_N68476) -> (erlang:get({Target_N68476, '$class'})):addContainerGap(Target_N68476, 61, 'Short':'MAX_VALUE'()) end)((fun(Target_N68483) -> (erlang:get({Target_N68483, '$class'})):addComponent(Target_N68483, erlang:get({This, newAlwaysJButton})) end)((fun(Target_N68490) -> (erlang:get({Target_N68490, '$class'})):addPreferredGap(Target_N68490, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68497) -> (erlang:get({Target_N68497, '$class'})):addComponent(Target_N68497, erlang:get({This, newTimeIntervalJButton})) end)((fun(Target_N68504) -> (erlang:get({Target_N68504, '$class'})):addPreferredGap(Target_N68504, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68511) -> (erlang:get({Target_N68511, '$class'})):addComponent(Target_N68511, erlang:get({This, newColorAtJButton})) end)((fun(Target_N68518) -> (erlang:get({Target_N68518, '$class'})):addPreferredGap(Target_N68518, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68525) -> (erlang:get({Target_N68525, '$class'})):addComponent(Target_N68525, erlang:get({This, ifJLabel})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N68777) -> (erlang:get({Target_N68777, '$class'})):addGroup(Target_N68777, (fun(Target_N68829) -> (erlang:get({Target_N68829, '$class'})):addComponent(Target_N68829, erlang:get({This, genericProfileActionScriptJScrollPane}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 246, 'Short':'MAX_VALUE'()) end)((fun(Target_N68836) -> (erlang:get({Target_N68836, '$class'})):addPreferredGap(Target_N68836, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68843) -> (erlang:get({Target_N68843, '$class'})):addGroup(Target_N68843, (fun(Target_N68868) -> (erlang:get({Target_N68868, '$class'})):addComponent(Target_N68868, erlang:get({This, newAlwaysJButton})) end)((fun(Target_N68875) -> (erlang:get({Target_N68875, '$class'})):addComponent(Target_N68875, erlang:get({This, newTimeIntervalJButton})) end)((fun(Target_N68882) -> (erlang:get({Target_N68882, '$class'})):addComponent(Target_N68882, erlang:get({This, newColorAtJButton})) end)((fun(Target_N68889) -> (erlang:get({Target_N68889, '$class'})):addComponent(Target_N68889, erlang:get({This, ifJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 14, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

newTimeIntervalJButtonActionPerformed(This, Evt) ->
        (fun(Target_N69138) -> (erlang:get({Target_N69138, '$class'})):putF(Target_N69138, "New Time Interval Action Condition", This, "newTimeIntervalJButtonActionPerformed") end)(erlang:get({This, logUtil})),
        (fun(Target_N69179) -> (erlang:get({Target_N69179, '$class'})):addCondition(Target_N69179, 'TimeIntervalActionScriptCondition':new()) end)((fun(Target_N69186) -> (erlang:get({Target_N69186, '$class'})):getGenericProfileActionScript(Target_N69186) end)((erlang:get({This, '$class'})):getGenericProfileAction(This))),
        (erlang:get({This, '$class'})):updateProfileActionUI(This).

newAlwaysJButtonActionPerformed(This, Evt) ->
        (fun(Target_N69315) -> (erlang:get({Target_N69315, '$class'})):putF(Target_N69315, "New EveryTime Action Condition", This, "newEveryTimeJButtonActionPerformed") end)(erlang:get({This, logUtil})),
        (fun(Target_N69356) -> (erlang:get({Target_N69356, '$class'})):addCondition(Target_N69356, 'AlwaysActionScriptCondition':new()) end)((fun(Target_N69363) -> (erlang:get({Target_N69363, '$class'})):getGenericProfileActionScript(Target_N69363) end)((erlang:get({This, '$class'})):getGenericProfileAction(This))),
        (erlang:get({This, '$class'})):updateProfileActionUI(This).

newColorAtJButtonActionPerformed(This, Evt) ->
        (fun(Target_N69492) -> (erlang:get({Target_N69492, '$class'})):putF(Target_N69492, "New Color At Action Condition", This, "newColorAtJButtonActionPerformed") end)(erlang:get({This, logUtil})),
        (fun(Target_N69533) -> (erlang:get({Target_N69533, '$class'})):addCondition(Target_N69533, 'ColorAtActionScriptCondition':new()) end)((fun(Target_N69540) -> (erlang:get({Target_N69540, '$class'})):getGenericProfileActionScript(Target_N69540) end)((erlang:get({This, '$class'})):getGenericProfileAction(This))),
        (erlang:get({This, '$class'})):updateProfileActionUI(This).

