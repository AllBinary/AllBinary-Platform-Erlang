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
% import org.allbinary.input.automation.module.DefaultListModelHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JDialog
% import javax.swing.JLabel
% import javax.swing.JList
% import javax.swing.JPanel
% import javax.swing.JScrollPane
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import javax.swing.event.ListSelectionEvent
% import javax.swing.event.ListSelectionListener

-module('GenericProfileActionsJPanel').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile.actions').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, genericProfileActions, undefined),
    allbinary_java:init_field(This, genericProfileActionJPanel, undefined),
    allbinary_java:init_field(This, blankGenericProfileActionJPanel, undefined),
    allbinary_java:init_field(This, deleteActionJButton, undefined),
    allbinary_java:init_field(This, genericProfileActionsJList, undefined),
    allbinary_java:init_field(This, genericProfileActionsJPanel, undefined),
    allbinary_java:init_field(This, genericProfileActionsJScrollPane, undefined),
    allbinary_java:init_field(This, newActionJButton, undefined),
    allbinary_java:init_field(This, newProfileActionJDialog, undefined),
    allbinary_java:init_field(This, newProfileActionJLabel, undefined),
    allbinary_java:init_field(This, newProfileActionJTextField, undefined),
    allbinary_java:init_field(This, okNewProfileActionJButton, undefined),
    allbinary_java:init_field(This, saveJButton, undefined),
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

initComponents(This) ->
        put({This, newProfileActionJDialog}, 'JDialog':new()),
        put({This, newProfileActionJLabel}, 'JLabel':new()),
        put({This, okNewProfileActionJButton}, 'JButton':new()),
        put({This, newProfileActionJTextField}, 'JTextField':new()),
        put({This, genericProfileActionsJPanel}, 'JPanel':new()),
        put({This, genericProfileActionsJScrollPane}, 'JScrollPane':new()),
        put({This, genericProfileActionsJList}, 'JList':new()),
        put({This, newActionJButton}, 'JButton':new()),
        put({This, deleteActionJButton}, 'JButton':new()),
        put({This, saveJButton}, 'JButton':new()),
        put({This, blankGenericProfileActionJPanel}, 'JPanel':new()),
        (get({get({This, newProfileActionJDialog}), '$class'})):setMinimumSize(get({This, newProfileActionJDialog}), 'Dimension':new(250, 150)),
        (get({get({This, newProfileActionJDialog}), '$class'})):setResizable(get({This, newProfileActionJDialog}), false),
        (get({get({This, newProfileActionJLabel}), '$class'})):setText(get({This, newProfileActionJLabel}), "New Action Name"),
        (get({get({This, okNewProfileActionJButton}), '$class'})):setText(get({This, okNewProfileActionJButton}), "Ok"),
        (get({get({This, okNewProfileActionJButton}), '$class'})):addActionListener(get({This, okNewProfileActionJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        NewProfileActionJDialogLayout = 'GroupLayout':new((get({get({This, newProfileActionJDialog}), '$class'})):getContentPane(get({This, newProfileActionJDialog}))),
        (fun(Target_N66902) -> (get({Target_N66902, '$class'})):setLayout(Target_N66902, NewProfileActionJDialogLayout) end)((get({get({This, newProfileActionJDialog}), '$class'})):getContentPane(get({This, newProfileActionJDialog}))),
        (get({NewProfileActionJDialogLayout, '$class'})):setHorizontalGroup(NewProfileActionJDialogLayout, (fun(Target_N66961) -> (get({Target_N66961, '$class'})):addGroup(Target_N66961, (fun(Target_N67013) -> (get({Target_N67013, '$class'})):addContainerGap(Target_N67013, 34, 'Short':'MAX_VALUE'()) end)((fun(Target_N67020) -> (get({Target_N67020, '$class'})):addGroup(Target_N67020, (fun(Target_N67045) -> (get({Target_N67045, '$class'})):addGroup(Target_N67045, (fun(Target_N67235) -> (get({Target_N67235, '$class'})):addComponent(Target_N67235, get({This, newProfileActionJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 178, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67242) -> (get({Target_N67242, '$class'})):addGap(Target_N67242, 29, 29, 29) end)((get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout)))) end)((fun(Target_N67052) -> (get({Target_N67052, '$class'})):addGroup(Target_N67052, (fun(Target_N67173) -> (get({Target_N67173, '$class'})):addComponent(Target_N67173, get({This, newProfileActionJLabel})) end)((fun(Target_N67180) -> (get({Target_N67180, '$class'})):addGap(Target_N67180, 75, 75, 75) end)((get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout)))) end)((fun(Target_N67059) -> (get({Target_N67059, '$class'})):addGroup(Target_N67059, (fun(Target_N67111) -> (get({Target_N67111, '$class'})):addComponent(Target_N67111, get({This, okNewProfileActionJButton})) end)((fun(Target_N67118) -> (get({Target_N67118, '$class'})):addGap(Target_N67118, 93, 93, 93) end)((get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout)))) end)((get({NewProfileActionJDialogLayout, '$class'})):createParallelGroup(NewProfileActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout)))) end)((get({NewProfileActionJDialogLayout, '$class'})):createParallelGroup(NewProfileActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({NewProfileActionJDialogLayout, '$class'})):setVerticalGroup(NewProfileActionJDialogLayout, (fun(Target_N67382) -> (get({Target_N67382, '$class'})):addGroup(Target_N67382, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N67458) -> (get({Target_N67458, '$class'})):addContainerGap(Target_N67458) end)((fun(Target_N67465) -> (get({Target_N67465, '$class'})):addComponent(Target_N67465, get({This, okNewProfileActionJButton})) end)((fun(Target_N67472) -> (get({Target_N67472, '$class'})):addPreferredGap(Target_N67472, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 20, 'Short':'MAX_VALUE'()) end)((fun(Target_N67479) -> (get({Target_N67479, '$class'})):addComponent(Target_N67479, get({This, newProfileActionJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67486) -> (get({Target_N67486, '$class'})):addGap(Target_N67486, 21, 21, 21) end)((fun(Target_N67493) -> (get({Target_N67493, '$class'})):addComponent(Target_N67493, get({This, newProfileActionJLabel})) end)((fun(Target_N67500) -> (get({Target_N67500, '$class'})):addContainerGap(Target_N67500) end)((get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout))))))))) end)((get({NewProfileActionJDialogLayout, '$class'})):createParallelGroup(NewProfileActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({get({This, genericProfileActionsJPanel}), '$class'})):setPreferredSize(get({This, genericProfileActionsJPanel}), 'Dimension':new(10000, 10000)),
        (get({get({This, genericProfileActionsJList}), '$class'})):addListSelectionListener(get({This, genericProfileActionsJList}), 'ListSelectionListener':new() % Java anonymous class body: implement it as a module
%             ok % valueChanged
),
        (get({get({This, genericProfileActionsJScrollPane}), '$class'})):setViewportView(get({This, genericProfileActionsJScrollPane}), get({This, genericProfileActionsJList})),
        (get({get({This, newActionJButton}), '$class'})):setText(get({This, newActionJButton}), "New"),
        (get({get({This, newActionJButton}), '$class'})):addActionListener(get({This, newActionJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, deleteActionJButton}), '$class'})):setText(get({This, deleteActionJButton}), "Delete"),
        (get({get({This, deleteActionJButton}), '$class'})):addActionListener(get({This, deleteActionJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, saveJButton}), '$class'})):setText(get({This, saveJButton}), "Save"),
        (get({get({This, saveJButton}), '$class'})):addActionListener(get({This, saveJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, blankGenericProfileActionJPanel}), '$class'})):setMinimumSize(get({This, blankGenericProfileActionJPanel}), 'Dimension':new(500, 300)),
        BlankGenericProfileActionJPanelLayout = 'GroupLayout':new(get({This, blankGenericProfileActionJPanel})),
        (get({get({This, blankGenericProfileActionJPanel}), '$class'})):setLayout(get({This, blankGenericProfileActionJPanel}), BlankGenericProfileActionJPanelLayout),
        (get({BlankGenericProfileActionJPanelLayout, '$class'})):setHorizontalGroup(BlankGenericProfileActionJPanelLayout, (fun(Target_N68446) -> (get({Target_N68446, '$class'})):addGap(Target_N68446, 0, 500, 'Short':'MAX_VALUE'()) end)((get({BlankGenericProfileActionJPanelLayout, '$class'})):createParallelGroup(BlankGenericProfileActionJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({BlankGenericProfileActionJPanelLayout, '$class'})):setVerticalGroup(BlankGenericProfileActionJPanelLayout, (fun(Target_N68547) -> (get({Target_N68547, '$class'})):addGap(Target_N68547, 0, 296, 'Short':'MAX_VALUE'()) end)((get({BlankGenericProfileActionJPanelLayout, '$class'})):createParallelGroup(BlankGenericProfileActionJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        GenericProfileActionsJPanelLayout = 'GroupLayout':new(get({This, genericProfileActionsJPanel})),
        (get({get({This, genericProfileActionsJPanel}), '$class'})):setLayout(get({This, genericProfileActionsJPanel}), GenericProfileActionsJPanelLayout),
        (get({GenericProfileActionsJPanelLayout, '$class'})):setHorizontalGroup(GenericProfileActionsJPanelLayout, (fun(Target_N68735) -> (get({Target_N68735, '$class'})):addGroup(Target_N68735, (fun(Target_N68971) -> (get({Target_N68971, '$class'})):addContainerGap(Target_N68971) end)((fun(Target_N68978) -> (get({Target_N68978, '$class'})):addComponent(Target_N68978, get({This, saveJButton})) end)((fun(Target_N68985) -> (get({Target_N68985, '$class'})):addPreferredGap(Target_N68985, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68992) -> (get({Target_N68992, '$class'})):addComponent(Target_N68992, get({This, deleteActionJButton})) end)((fun(Target_N68999) -> (get({Target_N68999, '$class'})):addPreferredGap(Target_N68999, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69006) -> (get({Target_N69006, '$class'})):addComponent(Target_N69006, get({This, newActionJButton})) end)((get({GenericProfileActionsJPanelLayout, '$class'})):createSequentialGroup(GenericProfileActionsJPanelLayout)))))))) end)((fun(Target_N68742) -> (get({Target_N68742, '$class'})):addGroup(Target_N68742, (fun(Target_N68794) -> (get({Target_N68794, '$class'})):addComponent(Target_N68794, get({This, blankGenericProfileActionJPanel}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N68801) -> (get({Target_N68801, '$class'})):addPreferredGap(Target_N68801, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68808) -> (get({Target_N68808, '$class'})):addComponent(Target_N68808, get({This, genericProfileActionsJScrollPane}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 95, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({GenericProfileActionsJPanelLayout, '$class'})):createSequentialGroup(GenericProfileActionsJPanelLayout))))) end)((get({GenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(GenericProfileActionsJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (get({GenericProfileActionsJPanelLayout, '$class'})):setVerticalGroup(GenericProfileActionsJPanelLayout, (fun(Target_N69147) -> (get({Target_N69147, '$class'})):addGroup(Target_N69147, (fun(Target_N69199) -> (get({Target_N69199, '$class'})):addContainerGap(Target_N69199, get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69206) -> (get({Target_N69206, '$class'})):addGroup(Target_N69206, (fun(Target_N69377) -> (get({Target_N69377, '$class'})):addComponent(Target_N69377, get({This, genericProfileActionsJScrollPane}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 296, 'Short':'MAX_VALUE'()) end)((fun(Target_N69384) -> (get({Target_N69384, '$class'})):addComponent(Target_N69384, get({This, blankGenericProfileActionJPanel}), 0, 296, 'Short':'MAX_VALUE'()) end)((get({GenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(GenericProfileActionsJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false)))) end)((fun(Target_N69213) -> (get({Target_N69213, '$class'})):addPreferredGap(Target_N69213, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69220) -> (get({Target_N69220, '$class'})):addGroup(Target_N69220, (fun(Target_N69245) -> (get({Target_N69245, '$class'})):addComponent(Target_N69245, get({This, saveJButton})) end)((fun(Target_N69252) -> (get({Target_N69252, '$class'})):addComponent(Target_N69252, get({This, deleteActionJButton})) end)((fun(Target_N69259) -> (get({Target_N69259, '$class'})):addComponent(Target_N69259, get({This, newActionJButton})) end)((get({GenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(GenericProfileActionsJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((get({GenericProfileActionsJPanelLayout, '$class'})):createSequentialGroup(GenericProfileActionsJPanelLayout)))))) end)((get({GenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(GenericProfileActionsJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N69656) -> (get({Target_N69656, '$class'})):addGroup(Target_N69656, (fun(Target_N69708) -> (get({Target_N69708, '$class'})):addContainerGap(Target_N69708, get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69715) -> (get({Target_N69715, '$class'})):addComponent(Target_N69715, get({This, genericProfileActionsJPanel}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 596, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N69847) -> (get({Target_N69847, '$class'})):addComponent(Target_N69847, get({This, genericProfileActionsJPanel}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 336, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

setModel(This) ->
        DefaultListModelHelper = (fun(Target_N69988) -> (get({Target_N69988, '$class'})):getDefaultListModelHelper(Target_N69988) end)((get({This, '$class'})):getGenericProfileActions(This)),
        case ((fun(Target_N70030) -> (get({Target_N70030, '$class'})):getSize(Target_N70030) end)((get({DefaultListModelHelper, '$class'})):getListModel(DefaultListModelHelper)) > 0) of
            true ->
            (get({get({This, genericProfileActionsJList}), '$class'})):setModel(get({This, genericProfileActionsJList}), (get({DefaultListModelHelper, '$class'})):getListModel(DefaultListModelHelper));
            false -> ok
        end.

saveJButtonActionPerformed(This, Evt) ->
        try
            (fun(Target_N70149) -> (get({Target_N70149, '$class'})):save(Target_N70149) end)((get({This, '$class'})):getGenericProfileActions(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "saveJButtonActionPerformed", E)
        end.

updateProfileActionUI(This, ProfileActionNameString) when (is_list(ProfileActionNameString) orelse ProfileActionNameString =:= undefined) ->
        (get({get({This, blankGenericProfileActionJPanel}), '$class'})):removeAll(get({This, blankGenericProfileActionJPanel})),
        case (ProfileActionNameString =/= undefined) of
            true ->
            GenericProfileAction = (fun(Target_N70384) -> (get({Target_N70384, '$class'})):getAction(Target_N70384, ProfileActionNameString) end)((get({This, '$class'})):getGenericProfileActions(This)),
            (get({This, '$class'})):setGenericProfileActionJPanel(This, 'GenericProfileActionJPanel':new()),
            (fun(Target_N70463) -> (get({Target_N70463, '$class'})):setGenericProfileAction(Target_N70463, GenericProfileAction) end)((get({This, '$class'})):getGenericProfileActionJPanel(This)),
            (fun(Target_N70497) -> (get({Target_N70497, '$class'})):updateProfileActionUI(Target_N70497) end)((get({This, '$class'})):getGenericProfileActionJPanel(This)),
            Layout = (get({get({This, blankGenericProfileActionJPanel}), '$class'})):getLayout(get({This, blankGenericProfileActionJPanel})),
            (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70595) -> (get({Target_N70595, '$class'})):addComponent(Target_N70595, (get({This, '$class'})):getGenericProfileActionJPanel(This), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70602) -> (get({Target_N70602, '$class'})):addGap(Target_N70602, 0, 395, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
            (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N70766) -> (get({Target_N70766, '$class'})):addComponent(Target_N70766, (get({This, '$class'})):getGenericProfileActionJPanel(This), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70773) -> (get({Target_N70773, '$class'})):addGap(Target_N70773, 0, 256, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Setting Configuration Profile Actions JPanel", This, "genericProfileActionsJListValueChanged");
            false -> ok
        end;
updateProfileActionUI(This, Argument1) ->
    'JPanel':updateProfileActionUI(This, Argument1).

genericProfileActionsJListValueChanged(This, Evt) ->
        try
            ProfileActionNameString = (get({get({This, genericProfileActionsJList}), '$class'})):getSelectedValue(get({This, genericProfileActionsJList})),
            (get({This, '$class'})):updateProfileActionUI(This, ProfileActionNameString)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "genericProfileActionsJListValueChanged", E)
        end.

okNewProfileActionJButtonActionPerformed(This, Evt) ->
        try
            NewActionName = (get({get({This, newProfileActionJTextField}), '$class'})):getText(get({This, newProfileActionJTextField})),
            (fun(Target_N71312) -> (get({Target_N71312, '$class'})):add(Target_N71312, NewActionName) end)((get({This, '$class'})):getGenericProfileActions(This)),
            (get({This, '$class'})):setModel(This),
            (get({get({This, genericProfileActionsJList}), '$class'})):setSelectedValue(get({This, genericProfileActionsJList}), NewActionName, true),
            (get({get({This, newProfileActionJDialog}), '$class'})):setVisible(get({This, newProfileActionJDialog}), false),
            (get({This, '$class'})):updateProfileActionUI(This, NewActionName)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "okNewProfileActionJButtonActionPerformed", E)
        end.

deleteActionJButtonActionPerformed(This, Evt) ->
        try
            AnyType = (get({get({This, genericProfileActionsJList}), '$class'})):getSelectedValues(get({This, genericProfileActionsJList})),
            lists:foreach(fun(Index) ->
                NextSelectedValueString = array:get(Index, AnyType),
                (fun(Target_N71742) -> (get({Target_N71742, '$class'})):remove(Target_N71742, NextSelectedValueString) end)((get({This, '$class'})):getGenericProfileActions(This))
            end, lists:seq(0, array:size(AnyType) - 1)),
            (get({This, '$class'})):selectFirstElement(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "deleteActionJButtonActionPerformed", E)
        end.

% throws Exception
selectFirstElement(This) ->
        (get({This, '$class'})):setModel(This),
        case ((fun(Target_N72045) -> (get({Target_N72045, '$class'})):getSize(Target_N72045) end)((get({get({This, genericProfileActionsJList}), '$class'})):getModel(get({This, genericProfileActionsJList}))) > 0) of
            true ->
            (get({get({This, genericProfileActionsJList}), '$class'})):setSelectedValue(get({This, genericProfileActionsJList}), (fun(Target_N72162) -> (get({Target_N72162, '$class'})):getElementAt(Target_N72162, 0) end)((get({get({This, genericProfileActionsJList}), '$class'})):getModel(get({This, genericProfileActionsJList}))), true),
            (get({This, '$class'})):updateProfileActionUI(This, (fun(Target_N72221) -> (get({Target_N72221, '$class'})):getElementAt(Target_N72221, 0) end)((get({get({This, genericProfileActionsJList}), '$class'})):getModel(get({This, genericProfileActionsJList}))));
            false ->
            (get({get({This, blankGenericProfileActionJPanel}), '$class'})):removeAll(get({This, blankGenericProfileActionJPanel})),
            (get({get({This, blankGenericProfileActionJPanel}), '$class'})):repaint(get({This, blankGenericProfileActionJPanel}))
        end.

getGenericProfileActionJPanel(This) ->
        get({This, genericProfileActionJPanel}).

setGenericProfileActionJPanel(This, GenericProfileActionJPanel) ->
        put({This, genericProfileActionJPanel}, GenericProfileActionJPanel).

getGenericProfileActions(This) ->
        get({This, genericProfileActions}).

setGenericProfileActions(This, GenericProfileActions) ->
        put({This, genericProfileActions}, GenericProfileActions).

newActionJButtonActionPerformed(This, Evt) ->
        (get({get({This, newProfileActionJDialog}), '$class'})):setVisible(get({This, newProfileActionJDialog}), true).

