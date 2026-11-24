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

-module('TimeIntervalActionScriptConditionJPanel').
-allbinary_package('org.allbinary.input.automation.actions.script.condition').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, TimeIntervalActionScriptConditionInterface),
    This.

'$init'(This, TimeIntervalActionScriptConditionInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'})),
        (get({This, '$class'})):initComponents(This),
        put({This, timeIntervalActionScriptConditionInterface}, TimeIntervalActionScriptConditionInterface),
        (get({This, '$class'})):set(This).

set(This) ->
        (fun(Target_N66195) -> (get({Target_N66195, '$class'})):setText(Target_N66195, allbinary_java:to_string(get({(get({get({This, timeIntervalActionScriptConditionInterface}), '$class'})):getTimeDelayHelper(get({This, timeIntervalActionScriptConditionInterface})), delay}))) end)((get({This, '$class'})):getTimeIntervalJTextField(This)),
        (get({get({This, timeIntervalActionScriptConditionInterface}), '$class'})):log(get({This, timeIntervalActionScriptConditionInterface})).

update(This) ->
        put({(get({get({This, timeIntervalActionScriptConditionInterface}), '$class'})):getTimeDelayHelper(get({This, timeIntervalActionScriptConditionInterface})), delay}, allbinary_java:to_string((fun(Target_N66363) -> (get({Target_N66363, '$class'})):getText(Target_N66363) end)((get({This, '$class'})):getTimeIntervalJTextField(This)))),
        (get({get({This, timeIntervalActionScriptConditionInterface}), '$class'})):log(get({This, timeIntervalActionScriptConditionInterface})).

getTimeIntervalJTextField(This) ->
        get({This, timeIntervalJTextField}).

setTimeIntervalJTextField(This, TimeIntervalJTextField) ->
        put({This, timeIntervalJTextField}, TimeIntervalJTextField).

getTimeIntervalActionJDialog(This) ->
        get({This, timeIntervalActionJDialog}).

setTimeIntervalActionJDialog(This, TimeIntervalActionJDialog) ->
        put({This, timeIntervalActionJDialog}, TimeIntervalActionJDialog).

initComponents(This) ->
        put({This, timeIntervalActionJDialog}, 'JDialog':new()),
        put({This, titleJLabel}, 'JLabel':new()),
        put({This, okJButton}, 'JButton':new()),
        put({This, jLabel2}, 'JLabel':new()),
        put({This, timeIntervalJTextField}, 'JTextField':new()),
        put({This, timeIntervalActionJButton}, 'JButton':new()),
        put({This, jLabel1}, 'JLabel':new()),
        (get({get({This, timeIntervalActionJDialog}), '$class'})):setMinimumSize(get({This, timeIntervalActionJDialog}), 'Dimension':new(250, 150)),
        (get({get({This, titleJLabel}), '$class'})):setText(get({This, titleJLabel}), "Time Interval Condition Options"),
        (get({get({This, okJButton}), '$class'})):setText(get({This, okJButton}), "OK"),
        (get({get({This, okJButton}), '$class'})):addActionListener(get({This, okJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "Time (ms):"),
        TimeIntervalActionJDialogLayout = 'GroupLayout':new((get({get({This, timeIntervalActionJDialog}), '$class'})):getContentPane(get({This, timeIntervalActionJDialog}))),
        (fun(Target_N67206) -> (get({Target_N67206, '$class'})):setLayout(Target_N67206, TimeIntervalActionJDialogLayout) end)((get({get({This, timeIntervalActionJDialog}), '$class'})):getContentPane(get({This, timeIntervalActionJDialog}))),
        (get({TimeIntervalActionJDialogLayout, '$class'})):setHorizontalGroup(TimeIntervalActionJDialogLayout, (fun(Target_N67265) -> (get({Target_N67265, '$class'})):addGroup(Target_N67265, (fun(Target_N67317) -> (get({Target_N67317, '$class'})):addContainerGap(Target_N67317, 36, 'Short':'MAX_VALUE'()) end)((fun(Target_N67324) -> (get({Target_N67324, '$class'})):addGroup(Target_N67324, (fun(Target_N67349) -> (get({Target_N67349, '$class'})):addGroup(Target_N67349, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N67518) -> (get({Target_N67518, '$class'})):addGroup(Target_N67518, (fun(Target_N67566) -> (get({Target_N67566, '$class'})):addComponent(Target_N67566, get({This, titleJLabel})) end)((fun(Target_N67573) -> (get({Target_N67573, '$class'})):addGroup(Target_N67573, (fun(Target_N67625) -> (get({Target_N67625, '$class'})):addComponent(Target_N67625, get({This, timeIntervalJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 85, 'Short':'MAX_VALUE'()) end)((fun(Target_N67632) -> (get({Target_N67632, '$class'})):addGap(Target_N67632, 16, 16, 16) end)((fun(Target_N67639) -> (get({Target_N67639, '$class'})):addComponent(Target_N67639, get({This, jLabel2})) end)((get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout))))) end)((get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N67525) -> (get({Target_N67525, '$class'})):addGap(Target_N67525, 32, 32, 32) end)((get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout)))) end)((fun(Target_N67356) -> (get({Target_N67356, '$class'})):addGroup(Target_N67356, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N67432) -> (get({Target_N67432, '$class'})):addComponent(Target_N67432, get({This, okJButton})) end)((fun(Target_N67439) -> (get({Target_N67439, '$class'})):addGap(Target_N67439, 82, 82, 82) end)((get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout)))) end)((get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))) end)((get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout)))) end)((get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({TimeIntervalActionJDialogLayout, '$class'})):setVerticalGroup(TimeIntervalActionJDialogLayout, (fun(Target_N67807) -> (get({Target_N67807, '$class'})):addGroup(Target_N67807, (fun(Target_N67859) -> (get({Target_N67859, '$class'})):addContainerGap(Target_N67859) end)((fun(Target_N67866) -> (get({Target_N67866, '$class'})):addComponent(Target_N67866, get({This, okJButton})) end)((fun(Target_N67873) -> (get({Target_N67873, '$class'})):addGap(Target_N67873, 15, 15, 15) end)((fun(Target_N67880) -> (get({Target_N67880, '$class'})):addGroup(Target_N67880, (fun(Target_N67955) -> (get({Target_N67955, '$class'})):addComponent(Target_N67955, get({This, timeIntervalJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67962) -> (get({Target_N67962, '$class'})):addComponent(Target_N67962, get({This, jLabel2})) end)((get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N67887) -> (get({Target_N67887, '$class'})):addGap(Target_N67887, 20, 20, 20) end)((fun(Target_N67894) -> (get({Target_N67894, '$class'})):addComponent(Target_N67894, get({This, titleJLabel})) end)((fun(Target_N67901) -> (get({Target_N67901, '$class'})):addContainerGap(Target_N67901) end)((get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout))))))))) end)((get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (get({get({This, timeIntervalActionJButton}), '$class'})):setText(get({This, timeIntervalActionJButton}), "Edit"),
        (get({get({This, timeIntervalActionJButton}), '$class'})):addActionListener(get({This, timeIntervalActionJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Time Interval:"),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68418) -> (get({Target_N68418, '$class'})):addGroup(Target_N68418, (fun(Target_N68470) -> (get({Target_N68470, '$class'})):addComponent(Target_N68470, get({This, timeIntervalActionJButton})) end)((fun(Target_N68477) -> (get({Target_N68477, '$class'})):addPreferredGap(Target_N68477, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N68484) -> (get({Target_N68484, '$class'})):addComponent(Target_N68484, get({This, jLabel1})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N68616) -> (get({Target_N68616, '$class'})):addGroup(Target_N68616, (fun(Target_N68668) -> (get({Target_N68668, '$class'})):addComponent(Target_N68668, get({This, timeIntervalActionJButton})) end)((fun(Target_N68675) -> (get({Target_N68675, '$class'})):addComponent(Target_N68675, get({This, jLabel1})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

okJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):update(This),
        (fun(Target_N68805) -> (get({Target_N68805, '$class'})):setVisible(Target_N68805, false) end)((get({This, '$class'})):getTimeIntervalActionJDialog(This)).

timeIntervalActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N68898) -> (get({Target_N68898, '$class'})):setVisible(Target_N68898, true) end)((get({This, '$class'})):getTimeIntervalActionJDialog(This)).

