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
% import javax.swing.DefaultComboBoxModel
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JComboBox
% import javax.swing.JDialog
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.LayoutStyle

-module('AlwaysActionScriptConditionJPanel').
-allbinary_package('org.allbinary.input.automation.actions.script.condition').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, alwaysActionScriptConditionInterface, undefined),
    allbinary_java:init_field(This, alwaysActionJButton, undefined),
    allbinary_java:init_field(This, alwaysActionJDialog, undefined),
    allbinary_java:init_field(This, alwaysJComboBox, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, okJButton, undefined),
    allbinary_java:init_field(This, titleJLabel, undefined),
    ok.


new(AlwaysActionScriptConditionInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AlwaysActionScriptConditionInterface),
    This.

'$init'(This, AlwaysActionScriptConditionInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (fun(Target_N66044) -> (erlang:get({Target_N66044, '$class'})):putF(Target_N66044, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, alwaysActionScriptConditionInterface}, AlwaysActionScriptConditionInterface),
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        case (fun(Target_N66215) -> (erlang:get({Target_N66215, '$class'})):isIsOn(Target_N66215) end)(erlang:get({This, alwaysActionScriptConditionInterface})) of
            true ->
            (fun(Target_N66279) -> (erlang:get({Target_N66279, '$class'})):setSelectedIndex(Target_N66279, 0) end)(erlang:get({This, alwaysJComboBox}));
            false ->
            (fun(Target_N66242) -> (erlang:get({Target_N66242, '$class'})):setSelectedIndex(Target_N66242, 1) end)(erlang:get({This, alwaysJComboBox}))
        end,
        (fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):log(Target_N66312) end)(erlang:get({This, alwaysActionScriptConditionInterface})).

update(This) ->
        case ((fun(Target_N66364) -> (erlang:get({Target_N66364, '$class'})):getSelectedIndex(Target_N66364) end)(erlang:get({This, alwaysJComboBox})) =:= 0) of
            true ->
            (fun(Target_N66433) -> (erlang:get({Target_N66433, '$class'})):setIsOn(Target_N66433, true) end)(erlang:get({This, alwaysActionScriptConditionInterface}));
            false ->
            (fun(Target_N66396) -> (erlang:get({Target_N66396, '$class'})):setIsOn(Target_N66396, false) end)(erlang:get({This, alwaysActionScriptConditionInterface}))
        end,
        (fun(Target_N66466) -> (erlang:get({Target_N66466, '$class'})):log(Target_N66466) end)(erlang:get({This, alwaysActionScriptConditionInterface})).

getAlwaysActionJDialog(This) ->
        erlang:get({This, alwaysActionJDialog}).

setAlwaysActionJDialog(This, AlwaysActionJDialog) ->
        erlang:put({This, alwaysActionJDialog}, AlwaysActionJDialog).

initComponents(This) ->
        erlang:put({This, alwaysActionJDialog}, 'JDialog':new()),
        erlang:put({This, titleJLabel}, 'JLabel':new()),
        erlang:put({This, okJButton}, 'JButton':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        erlang:put({This, alwaysJComboBox}, 'JComboBox':new()),
        erlang:put({This, alwaysActionJButton}, 'JButton':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        (fun(Target_N66856) -> (erlang:get({Target_N66856, '$class'})):setMinimumSize(Target_N66856, 'Dimension':new(250, 150)) end)(erlang:get({This, alwaysActionJDialog})),
        (fun(Target_N66905) -> (erlang:get({Target_N66905, '$class'})):setText(Target_N66905, "Always Condition Options") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N66935) -> (erlang:get({Target_N66935, '$class'})):setText(Target_N66935, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N66965) -> (erlang:get({Target_N66965, '$class'})):addActionListener(Target_N66965, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, okJButton})),
        (fun(Target_N67074) -> (erlang:get({Target_N67074, '$class'})):setText(Target_N67074, "On:") end)(erlang:get({This, jLabel2})),
        (fun(Target_N67104) -> (erlang:get({Target_N67104, '$class'})):setModel(Target_N67104, 'DefaultComboBoxModel':new(array:from_list(["true", "false"]))) end)(erlang:get({This, alwaysJComboBox})),
        AlwaysActionJDialogLayout = 'GroupLayout':new((fun(Target_N67199) -> (erlang:get({Target_N67199, '$class'})):getContentPane(Target_N67199) end)(erlang:get({This, alwaysActionJDialog}))),
        (fun(Target_N67239) -> (erlang:get({Target_N67239, '$class'})):setLayout(Target_N67239, AlwaysActionJDialogLayout) end)((fun(Target_N67246) -> (erlang:get({Target_N67246, '$class'})):getContentPane(Target_N67246) end)(erlang:get({This, alwaysActionJDialog}))),
        (erlang:get({AlwaysActionJDialogLayout, '$class'})):setHorizontalGroup(AlwaysActionJDialogLayout, (fun(Target_N67298) -> (erlang:get({Target_N67298, '$class'})):addGroup(Target_N67298, (fun(Target_N67350) -> (erlang:get({Target_N67350, '$class'})):addContainerGap(Target_N67350, 45, 'Short':'MAX_VALUE'()) end)((fun(Target_N67357) -> (erlang:get({Target_N67357, '$class'})):addGroup(Target_N67357, (fun(Target_N67382) -> (erlang:get({Target_N67382, '$class'})):addGroup(Target_N67382, (fun(Target_N67765) -> (erlang:get({Target_N67765, '$class'})):addComponent(Target_N67765, erlang:get({This, okJButton})) end)((fun(Target_N67772) -> (erlang:get({Target_N67772, '$class'})):addGap(Target_N67772, 79, 79, 79) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout)))) end)((fun(Target_N67389) -> (erlang:get({Target_N67389, '$class'})):addGroup(Target_N67389, (fun(Target_N67441) -> (erlang:get({Target_N67441, '$class'})):addGroup(Target_N67441, (fun(Target_N67489) -> (erlang:get({Target_N67489, '$class'})):addComponent(Target_N67489, erlang:get({This, titleJLabel})) end)((fun(Target_N67496) -> (erlang:get({Target_N67496, '$class'})):addGroup(Target_N67496, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N67576) -> (erlang:get({Target_N67576, '$class'})):addComponent(Target_N67576, erlang:get({This, alwaysJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67583) -> (erlang:get({Target_N67583, '$class'})):addPreferredGap(Target_N67583, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N67590) -> (erlang:get({Target_N67590, '$class'})):addComponent(Target_N67590, erlang:get({This, jLabel2})) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout))))) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false)))) end)((fun(Target_N67448) -> (erlang:get({Target_N67448, '$class'})):addGap(Target_N67448, 47, 47, 47) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout)))) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout)))) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({AlwaysActionJDialogLayout, '$class'})):setVerticalGroup(AlwaysActionJDialogLayout, (fun(Target_N67876) -> (erlang:get({Target_N67876, '$class'})):addGroup(Target_N67876, (fun(Target_N67928) -> (erlang:get({Target_N67928, '$class'})):addContainerGap(Target_N67928) end)((fun(Target_N67935) -> (erlang:get({Target_N67935, '$class'})):addComponent(Target_N67935, erlang:get({This, okJButton})) end)((fun(Target_N67942) -> (erlang:get({Target_N67942, '$class'})):addGap(Target_N67942, 15, 15, 15) end)((fun(Target_N67949) -> (erlang:get({Target_N67949, '$class'})):addGroup(Target_N67949, (fun(Target_N68024) -> (erlang:get({Target_N68024, '$class'})):addComponent(Target_N68024, erlang:get({This, jLabel2})) end)((fun(Target_N68031) -> (erlang:get({Target_N68031, '$class'})):addComponent(Target_N68031, erlang:get({This, alwaysJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N67956) -> (erlang:get({Target_N67956, '$class'})):addGap(Target_N67956, 20, 20, 20) end)((fun(Target_N67963) -> (erlang:get({Target_N67963, '$class'})):addComponent(Target_N67963, erlang:get({This, titleJLabel})) end)((fun(Target_N67970) -> (erlang:get({Target_N67970, '$class'})):addContainerGap(Target_N67970) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout))))))))) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (fun(Target_N68230) -> (erlang:get({Target_N68230, '$class'})):setText(Target_N68230, "Edit") end)(erlang:get({This, alwaysActionJButton})),
        (fun(Target_N68260) -> (erlang:get({Target_N68260, '$class'})):addActionListener(Target_N68260, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, alwaysActionJButton})),
        (fun(Target_N68369) -> (erlang:get({Target_N68369, '$class'})):setText(Target_N68369, "Always:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68487) -> (erlang:get({Target_N68487, '$class'})):addGroup(Target_N68487, (fun(Target_N68539) -> (erlang:get({Target_N68539, '$class'})):addComponent(Target_N68539, erlang:get({This, alwaysActionJButton})) end)((fun(Target_N68546) -> (erlang:get({Target_N68546, '$class'})):addPreferredGap(Target_N68546, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 33, 'Short':'MAX_VALUE'()) end)((fun(Target_N68553) -> (erlang:get({Target_N68553, '$class'})):addComponent(Target_N68553, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N68673) -> (erlang:get({Target_N68673, '$class'})):addGroup(Target_N68673, (fun(Target_N68725) -> (erlang:get({Target_N68725, '$class'})):addComponent(Target_N68725, erlang:get({This, alwaysActionJButton})) end)((fun(Target_N68732) -> (erlang:get({Target_N68732, '$class'})):addComponent(Target_N68732, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

okJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):update(This),
        (fun(Target_N68862) -> (erlang:get({Target_N68862, '$class'})):setVisible(Target_N68862, false) end)((erlang:get({This, '$class'})):getAlwaysActionJDialog(This)).

alwaysActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N68955) -> (erlang:get({Target_N68955, '$class'})):setVisible(Target_N68955, true) end)((erlang:get({This, '$class'})):getAlwaysActionJDialog(This)).

