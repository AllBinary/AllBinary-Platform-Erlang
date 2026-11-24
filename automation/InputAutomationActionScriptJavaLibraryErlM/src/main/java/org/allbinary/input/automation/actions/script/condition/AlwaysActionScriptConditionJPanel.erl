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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, AlwaysActionScriptConditionInterface),
    This.

'$init'(This, AlwaysActionScriptConditionInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'})),
        (get({This, '$class'})):initComponents(This),
        put({This, alwaysActionScriptConditionInterface}, AlwaysActionScriptConditionInterface),
        (get({This, '$class'})):set(This).

set(This) ->
        case (get({get({This, alwaysActionScriptConditionInterface}), '$class'})):isIsOn(get({This, alwaysActionScriptConditionInterface})) of
            true ->
            (get({get({This, alwaysJComboBox}), '$class'})):setSelectedIndex(get({This, alwaysJComboBox}), 0);
            false ->
            (get({get({This, alwaysJComboBox}), '$class'})):setSelectedIndex(get({This, alwaysJComboBox}), 1)
        end,
        (get({get({This, alwaysActionScriptConditionInterface}), '$class'})):log(get({This, alwaysActionScriptConditionInterface})).

update(This) ->
        case ((get({get({This, alwaysJComboBox}), '$class'})):getSelectedIndex(get({This, alwaysJComboBox})) =:= 0) of
            true ->
            (get({get({This, alwaysActionScriptConditionInterface}), '$class'})):setIsOn(get({This, alwaysActionScriptConditionInterface}), true);
            false ->
            (get({get({This, alwaysActionScriptConditionInterface}), '$class'})):setIsOn(get({This, alwaysActionScriptConditionInterface}), false)
        end,
        (get({get({This, alwaysActionScriptConditionInterface}), '$class'})):log(get({This, alwaysActionScriptConditionInterface})).

getAlwaysActionJDialog(This) ->
        get({This, alwaysActionJDialog}).

setAlwaysActionJDialog(This, AlwaysActionJDialog) ->
        put({This, alwaysActionJDialog}, AlwaysActionJDialog).

initComponents(This) ->
        put({This, alwaysActionJDialog}, 'JDialog':new()),
        put({This, titleJLabel}, 'JLabel':new()),
        put({This, okJButton}, 'JButton':new()),
        put({This, jLabel2}, 'JLabel':new()),
        put({This, alwaysJComboBox}, 'JComboBox':new()),
        put({This, alwaysActionJButton}, 'JButton':new()),
        put({This, jLabel1}, 'JLabel':new()),
        (get({get({This, alwaysActionJDialog}), '$class'})):setMinimumSize(get({This, alwaysActionJDialog}), 'Dimension':new(250, 150)),
        (get({get({This, titleJLabel}), '$class'})):setText(get({This, titleJLabel}), "Always Condition Options"),
        (get({get({This, okJButton}), '$class'})):setText(get({This, okJButton}), "OK"),
        (get({get({This, okJButton}), '$class'})):addActionListener(get({This, okJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "On:"),
        (get({get({This, alwaysJComboBox}), '$class'})):setModel(get({This, alwaysJComboBox}), 'DefaultComboBoxModel':new(array:from_list(["true", "false"]))),
        AlwaysActionJDialogLayout = 'GroupLayout':new((get({get({This, alwaysActionJDialog}), '$class'})):getContentPane(get({This, alwaysActionJDialog}))),
        (fun(Target_N67239) -> (get({Target_N67239, '$class'})):setLayout(Target_N67239, AlwaysActionJDialogLayout) end)((get({get({This, alwaysActionJDialog}), '$class'})):getContentPane(get({This, alwaysActionJDialog}))),
        (get({AlwaysActionJDialogLayout, '$class'})):setHorizontalGroup(AlwaysActionJDialogLayout, (fun(Target_N67298) -> (get({Target_N67298, '$class'})):addGroup(Target_N67298, (fun(Target_N67350) -> (get({Target_N67350, '$class'})):addContainerGap(Target_N67350, 45, 'Short':'MAX_VALUE'()) end)((fun(Target_N67357) -> (get({Target_N67357, '$class'})):addGroup(Target_N67357, (fun(Target_N67382) -> (get({Target_N67382, '$class'})):addGroup(Target_N67382, (fun(Target_N67765) -> (get({Target_N67765, '$class'})):addComponent(Target_N67765, get({This, okJButton})) end)((fun(Target_N67772) -> (get({Target_N67772, '$class'})):addGap(Target_N67772, 79, 79, 79) end)((get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout)))) end)((fun(Target_N67389) -> (get({Target_N67389, '$class'})):addGroup(Target_N67389, (fun(Target_N67441) -> (get({Target_N67441, '$class'})):addGroup(Target_N67441, (fun(Target_N67489) -> (get({Target_N67489, '$class'})):addComponent(Target_N67489, get({This, titleJLabel})) end)((fun(Target_N67496) -> (get({Target_N67496, '$class'})):addGroup(Target_N67496, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N67576) -> (get({Target_N67576, '$class'})):addComponent(Target_N67576, get({This, alwaysJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67583) -> (get({Target_N67583, '$class'})):addPreferredGap(Target_N67583, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N67590) -> (get({Target_N67590, '$class'})):addComponent(Target_N67590, get({This, jLabel2})) end)((get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout))))) end)((get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false)))) end)((fun(Target_N67448) -> (get({Target_N67448, '$class'})):addGap(Target_N67448, 47, 47, 47) end)((get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout)))) end)((get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout)))) end)((get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({AlwaysActionJDialogLayout, '$class'})):setVerticalGroup(AlwaysActionJDialogLayout, (fun(Target_N67876) -> (get({Target_N67876, '$class'})):addGroup(Target_N67876, (fun(Target_N67928) -> (get({Target_N67928, '$class'})):addContainerGap(Target_N67928) end)((fun(Target_N67935) -> (get({Target_N67935, '$class'})):addComponent(Target_N67935, get({This, okJButton})) end)((fun(Target_N67942) -> (get({Target_N67942, '$class'})):addGap(Target_N67942, 15, 15, 15) end)((fun(Target_N67949) -> (get({Target_N67949, '$class'})):addGroup(Target_N67949, (fun(Target_N68024) -> (get({Target_N68024, '$class'})):addComponent(Target_N68024, get({This, jLabel2})) end)((fun(Target_N68031) -> (get({Target_N68031, '$class'})):addComponent(Target_N68031, get({This, alwaysJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N67956) -> (get({Target_N67956, '$class'})):addGap(Target_N67956, 20, 20, 20) end)((fun(Target_N67963) -> (get({Target_N67963, '$class'})):addComponent(Target_N67963, get({This, titleJLabel})) end)((fun(Target_N67970) -> (get({Target_N67970, '$class'})):addContainerGap(Target_N67970) end)((get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout))))))))) end)((get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (get({get({This, alwaysActionJButton}), '$class'})):setText(get({This, alwaysActionJButton}), "Edit"),
        (get({get({This, alwaysActionJButton}), '$class'})):addActionListener(get({This, alwaysActionJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Always:"),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68487) -> (get({Target_N68487, '$class'})):addGroup(Target_N68487, (fun(Target_N68539) -> (get({Target_N68539, '$class'})):addComponent(Target_N68539, get({This, alwaysActionJButton})) end)((fun(Target_N68546) -> (get({Target_N68546, '$class'})):addPreferredGap(Target_N68546, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 33, 'Short':'MAX_VALUE'()) end)((fun(Target_N68553) -> (get({Target_N68553, '$class'})):addComponent(Target_N68553, get({This, jLabel1})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N68673) -> (get({Target_N68673, '$class'})):addGroup(Target_N68673, (fun(Target_N68725) -> (get({Target_N68725, '$class'})):addComponent(Target_N68725, get({This, alwaysActionJButton})) end)((fun(Target_N68732) -> (get({Target_N68732, '$class'})):addComponent(Target_N68732, get({This, jLabel1})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

okJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):update(This),
        (fun(Target_N68862) -> (get({Target_N68862, '$class'})):setVisible(Target_N68862, false) end)((get({This, '$class'})):getAlwaysActionJDialog(This)).

alwaysActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N68955) -> (get({Target_N68955, '$class'})):setVisible(Target_N68955, true) end)((get({This, '$class'})):getAlwaysActionJDialog(This)).

