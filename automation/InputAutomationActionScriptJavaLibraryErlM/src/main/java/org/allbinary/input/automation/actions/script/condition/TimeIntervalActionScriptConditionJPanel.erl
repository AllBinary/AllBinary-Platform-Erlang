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
        (fun(Target_N66024) -> (erlang:get({Target_N66024, '$class'})):putF(Target_N66024, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, timeIntervalActionScriptConditionInterface}, TimeIntervalActionScriptConditionInterface),
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        (fun(Target_N66195) -> (erlang:get({Target_N66195, '$class'})):setText(Target_N66195, allbinary_java:to_string(erlang:get({(fun(Target_N66239) -> (erlang:get({Target_N66239, '$class'})):getTimeDelayHelper(Target_N66239) end)(erlang:get({This, timeIntervalActionScriptConditionInterface})), delay}))) end)((erlang:get({This, '$class'})):getTimeIntervalJTextField(This)),
        (fun(Target_N66267) -> (erlang:get({Target_N66267, '$class'})):log(Target_N66267) end)(erlang:get({This, timeIntervalActionScriptConditionInterface})).

update(This) ->
        erlang:put({(fun(Target_N66326) -> (erlang:get({Target_N66326, '$class'})):getTimeDelayHelper(Target_N66326) end)(erlang:get({This, timeIntervalActionScriptConditionInterface})), delay}, allbinary_java:to_string((fun(Target_N66363) -> (erlang:get({Target_N66363, '$class'})):getText(Target_N66363) end)((erlang:get({This, '$class'})):getTimeIntervalJTextField(This)))),
        (fun(Target_N66389) -> (erlang:get({Target_N66389, '$class'})):log(Target_N66389) end)(erlang:get({This, timeIntervalActionScriptConditionInterface})).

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
        (fun(Target_N66897) -> (erlang:get({Target_N66897, '$class'})):setMinimumSize(Target_N66897, 'Dimension':new(250, 150)) end)(erlang:get({This, timeIntervalActionJDialog})),
        (fun(Target_N66946) -> (erlang:get({Target_N66946, '$class'})):setText(Target_N66946, "Time Interval Condition Options") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N66976) -> (erlang:get({Target_N66976, '$class'})):setText(Target_N66976, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N67006) -> (erlang:get({Target_N67006, '$class'})):addActionListener(Target_N67006, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, okJButton})),
        (fun(Target_N67115) -> (erlang:get({Target_N67115, '$class'})):setText(Target_N67115, "Time (ms):") end)(erlang:get({This, jLabel2})),
        TimeIntervalActionJDialogLayout = 'GroupLayout':new((fun(Target_N67166) -> (erlang:get({Target_N67166, '$class'})):getContentPane(Target_N67166) end)(erlang:get({This, timeIntervalActionJDialog}))),
        (fun(Target_N67206) -> (erlang:get({Target_N67206, '$class'})):setLayout(Target_N67206, TimeIntervalActionJDialogLayout) end)((fun(Target_N67213) -> (erlang:get({Target_N67213, '$class'})):getContentPane(Target_N67213) end)(erlang:get({This, timeIntervalActionJDialog}))),
        (erlang:get({TimeIntervalActionJDialogLayout, '$class'})):setHorizontalGroup(TimeIntervalActionJDialogLayout, (fun(Target_N67265) -> (erlang:get({Target_N67265, '$class'})):addGroup(Target_N67265, (fun(Target_N67317) -> (erlang:get({Target_N67317, '$class'})):addContainerGap(Target_N67317, 36, 'Short':'MAX_VALUE'()) end)((fun(Target_N67324) -> (erlang:get({Target_N67324, '$class'})):addGroup(Target_N67324, (fun(Target_N67349) -> (erlang:get({Target_N67349, '$class'})):addGroup(Target_N67349, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N67518) -> (erlang:get({Target_N67518, '$class'})):addGroup(Target_N67518, (fun(Target_N67566) -> (erlang:get({Target_N67566, '$class'})):addComponent(Target_N67566, erlang:get({This, titleJLabel})) end)((fun(Target_N67573) -> (erlang:get({Target_N67573, '$class'})):addGroup(Target_N67573, (fun(Target_N67625) -> (erlang:get({Target_N67625, '$class'})):addComponent(Target_N67625, erlang:get({This, timeIntervalJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 85, 'Short':'MAX_VALUE'()) end)((fun(Target_N67632) -> (erlang:get({Target_N67632, '$class'})):addGap(Target_N67632, 16, 16, 16) end)((fun(Target_N67639) -> (erlang:get({Target_N67639, '$class'})):addComponent(Target_N67639, erlang:get({This, jLabel2})) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout))))) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N67525) -> (erlang:get({Target_N67525, '$class'})):addGap(Target_N67525, 32, 32, 32) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout)))) end)((fun(Target_N67356) -> (erlang:get({Target_N67356, '$class'})):addGroup(Target_N67356, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N67432) -> (erlang:get({Target_N67432, '$class'})):addComponent(Target_N67432, erlang:get({This, okJButton})) end)((fun(Target_N67439) -> (erlang:get({Target_N67439, '$class'})):addGap(Target_N67439, 82, 82, 82) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout)))) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout)))) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({TimeIntervalActionJDialogLayout, '$class'})):setVerticalGroup(TimeIntervalActionJDialogLayout, (fun(Target_N67807) -> (erlang:get({Target_N67807, '$class'})):addGroup(Target_N67807, (fun(Target_N67859) -> (erlang:get({Target_N67859, '$class'})):addContainerGap(Target_N67859) end)((fun(Target_N67866) -> (erlang:get({Target_N67866, '$class'})):addComponent(Target_N67866, erlang:get({This, okJButton})) end)((fun(Target_N67873) -> (erlang:get({Target_N67873, '$class'})):addGap(Target_N67873, 15, 15, 15) end)((fun(Target_N67880) -> (erlang:get({Target_N67880, '$class'})):addGroup(Target_N67880, (fun(Target_N67955) -> (erlang:get({Target_N67955, '$class'})):addComponent(Target_N67955, erlang:get({This, timeIntervalJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67962) -> (erlang:get({Target_N67962, '$class'})):addComponent(Target_N67962, erlang:get({This, jLabel2})) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N67887) -> (erlang:get({Target_N67887, '$class'})):addGap(Target_N67887, 20, 20, 20) end)((fun(Target_N67894) -> (erlang:get({Target_N67894, '$class'})):addComponent(Target_N67894, erlang:get({This, titleJLabel})) end)((fun(Target_N67901) -> (erlang:get({Target_N67901, '$class'})):addContainerGap(Target_N67901) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createSequentialGroup(TimeIntervalActionJDialogLayout))))))))) end)((erlang:get({TimeIntervalActionJDialogLayout, '$class'})):createParallelGroup(TimeIntervalActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (fun(Target_N68161) -> (erlang:get({Target_N68161, '$class'})):setText(Target_N68161, "Edit") end)(erlang:get({This, timeIntervalActionJButton})),
        (fun(Target_N68191) -> (erlang:get({Target_N68191, '$class'})):addActionListener(Target_N68191, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, timeIntervalActionJButton})),
        (fun(Target_N68300) -> (erlang:get({Target_N68300, '$class'})):setText(Target_N68300, "Time Interval:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68418) -> (erlang:get({Target_N68418, '$class'})):addGroup(Target_N68418, (fun(Target_N68470) -> (erlang:get({Target_N68470, '$class'})):addComponent(Target_N68470, erlang:get({This, timeIntervalActionJButton})) end)((fun(Target_N68477) -> (erlang:get({Target_N68477, '$class'})):addPreferredGap(Target_N68477, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N68484) -> (erlang:get({Target_N68484, '$class'})):addComponent(Target_N68484, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N68616) -> (erlang:get({Target_N68616, '$class'})):addGroup(Target_N68616, (fun(Target_N68668) -> (erlang:get({Target_N68668, '$class'})):addComponent(Target_N68668, erlang:get({This, timeIntervalActionJButton})) end)((fun(Target_N68675) -> (erlang:get({Target_N68675, '$class'})):addComponent(Target_N68675, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

okJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):update(This),
        (fun(Target_N68805) -> (erlang:get({Target_N68805, '$class'})):setVisible(Target_N68805, false) end)((erlang:get({This, '$class'})):getTimeIntervalActionJDialog(This)).

timeIntervalActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N68898) -> (erlang:get({Target_N68898, '$class'})):setVisible(Target_N68898, true) end)((erlang:get({This, '$class'})):getTimeIntervalActionJDialog(This)).

