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
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel.GenericProfileActionsJPanel_Anon_initComponents_1
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel.GenericProfileActionsJPanel_Anon_initComponents_2
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel.GenericProfileActionsJPanel_Anon_initComponents_3
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel.GenericProfileActionsJPanel_Anon_initComponents_4
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel.GenericProfileActionsJPanel_Anon_initComponents_5
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction

-module('GenericProfileActionsJPanel').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile.actions').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This).

initComponents(This) ->
        erlang:put({This, newProfileActionJDialog}, 'JDialog':new()),
        erlang:put({This, newProfileActionJLabel}, 'JLabel':new()),
        erlang:put({This, okNewProfileActionJButton}, 'JButton':new()),
        erlang:put({This, newProfileActionJTextField}, 'JTextField':new()),
        erlang:put({This, genericProfileActionsJPanel}, 'JPanel':new()),
        erlang:put({This, genericProfileActionsJScrollPane}, 'JScrollPane':new()),
        erlang:put({This, genericProfileActionsJList}, 'JList':new()),
        erlang:put({This, newActionJButton}, 'JButton':new()),
        erlang:put({This, deleteActionJButton}, 'JButton':new()),
        erlang:put({This, saveJButton}, 'JButton':new()),
        erlang:put({This, blankGenericProfileActionJPanel}, 'JPanel':new()),
        (fun(Target_N66880) -> (erlang:get({Target_N66880, '$class'})):setMinimumSize(Target_N66880, 'Dimension':new(250, 150)) end)(erlang:get({This, newProfileActionJDialog})),
        (fun(Target_N66929) -> (erlang:get({Target_N66929, '$class'})):setResizable(Target_N66929, false) end)(erlang:get({This, newProfileActionJDialog})),
        (fun(Target_N66959) -> (erlang:get({Target_N66959, '$class'})):setText(Target_N66959, "New Action Name") end)(erlang:get({This, newProfileActionJLabel})),
        (fun(Target_N66989) -> (erlang:get({Target_N66989, '$class'})):setText(Target_N66989, "Ok") end)(erlang:get({This, okNewProfileActionJButton})),
        (fun(Target_N67019) -> (erlang:get({Target_N67019, '$class'})):addActionListener(Target_N67019, 'GenericProfileActionsJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, okNewProfileActionJButton})),
        NewProfileActionJDialogLayout = 'GroupLayout':new((fun(Target_N67081) -> (erlang:get({Target_N67081, '$class'})):getContentPane(Target_N67081) end)(erlang:get({This, newProfileActionJDialog}))),
        (fun(Target_N67121) -> (erlang:get({Target_N67121, '$class'})):setLayout(Target_N67121, NewProfileActionJDialogLayout) end)((fun(Target_N67128) -> (erlang:get({Target_N67128, '$class'})):getContentPane(Target_N67128) end)(erlang:get({This, newProfileActionJDialog}))),
        (erlang:get({NewProfileActionJDialogLayout, '$class'})):setHorizontalGroup(NewProfileActionJDialogLayout, (fun(Target_N67180) -> (erlang:get({Target_N67180, '$class'})):addGroup(Target_N67180, (fun(Target_N67232) -> (erlang:get({Target_N67232, '$class'})):addContainerGap(Target_N67232, 34, 'Short':'MAX_VALUE'()) end)((fun(Target_N67239) -> (erlang:get({Target_N67239, '$class'})):addGroup(Target_N67239, (fun(Target_N67264) -> (erlang:get({Target_N67264, '$class'})):addGroup(Target_N67264, (fun(Target_N67454) -> (erlang:get({Target_N67454, '$class'})):addComponent(Target_N67454, erlang:get({This, newProfileActionJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 178, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67461) -> (erlang:get({Target_N67461, '$class'})):addGap(Target_N67461, 29, 29, 29) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout)))) end)((fun(Target_N67271) -> (erlang:get({Target_N67271, '$class'})):addGroup(Target_N67271, (fun(Target_N67392) -> (erlang:get({Target_N67392, '$class'})):addComponent(Target_N67392, erlang:get({This, newProfileActionJLabel})) end)((fun(Target_N67399) -> (erlang:get({Target_N67399, '$class'})):addGap(Target_N67399, 75, 75, 75) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout)))) end)((fun(Target_N67278) -> (erlang:get({Target_N67278, '$class'})):addGroup(Target_N67278, (fun(Target_N67330) -> (erlang:get({Target_N67330, '$class'})):addComponent(Target_N67330, erlang:get({This, okNewProfileActionJButton})) end)((fun(Target_N67337) -> (erlang:get({Target_N67337, '$class'})):addGap(Target_N67337, 93, 93, 93) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout)))) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createParallelGroup(NewProfileActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout)))) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createParallelGroup(NewProfileActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({NewProfileActionJDialogLayout, '$class'})):setVerticalGroup(NewProfileActionJDialogLayout, (fun(Target_N67601) -> (erlang:get({Target_N67601, '$class'})):addGroup(Target_N67601, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N67677) -> (erlang:get({Target_N67677, '$class'})):addContainerGap(Target_N67677) end)((fun(Target_N67684) -> (erlang:get({Target_N67684, '$class'})):addComponent(Target_N67684, erlang:get({This, okNewProfileActionJButton})) end)((fun(Target_N67691) -> (erlang:get({Target_N67691, '$class'})):addPreferredGap(Target_N67691, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 20, 'Short':'MAX_VALUE'()) end)((fun(Target_N67698) -> (erlang:get({Target_N67698, '$class'})):addComponent(Target_N67698, erlang:get({This, newProfileActionJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67705) -> (erlang:get({Target_N67705, '$class'})):addGap(Target_N67705, 21, 21, 21) end)((fun(Target_N67712) -> (erlang:get({Target_N67712, '$class'})):addComponent(Target_N67712, erlang:get({This, newProfileActionJLabel})) end)((fun(Target_N67719) -> (erlang:get({Target_N67719, '$class'})):addContainerGap(Target_N67719) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout))))))))) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createParallelGroup(NewProfileActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N67900) -> (erlang:get({Target_N67900, '$class'})):setPreferredSize(Target_N67900, 'Dimension':new(10000, 10000)) end)(erlang:get({This, genericProfileActionsJPanel})),
        (fun(Target_N67949) -> (erlang:get({Target_N67949, '$class'})):addListSelectionListener(Target_N67949, 'GenericProfileActionsJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, genericProfileActionsJList})),
        (fun(Target_N67990) -> (erlang:get({Target_N67990, '$class'})):setViewportView(Target_N67990, erlang:get({This, genericProfileActionsJList})) end)(erlang:get({This, genericProfileActionsJScrollPane})),
        (fun(Target_N68027) -> (erlang:get({Target_N68027, '$class'})):setText(Target_N68027, "New") end)(erlang:get({This, newActionJButton})),
        (fun(Target_N68057) -> (erlang:get({Target_N68057, '$class'})):addActionListener(Target_N68057, 'GenericProfileActionsJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, newActionJButton})),
        (fun(Target_N68098) -> (erlang:get({Target_N68098, '$class'})):setText(Target_N68098, "Delete") end)(erlang:get({This, deleteActionJButton})),
        (fun(Target_N68128) -> (erlang:get({Target_N68128, '$class'})):addActionListener(Target_N68128, 'GenericProfileActionsJPanel_Anon_initComponents_4':new(This)) end)(erlang:get({This, deleteActionJButton})),
        (fun(Target_N68169) -> (erlang:get({Target_N68169, '$class'})):setText(Target_N68169, "Save") end)(erlang:get({This, saveJButton})),
        (fun(Target_N68199) -> (erlang:get({Target_N68199, '$class'})):addActionListener(Target_N68199, 'GenericProfileActionsJPanel_Anon_initComponents_5':new(This)) end)(erlang:get({This, saveJButton})),
        (fun(Target_N68240) -> (erlang:get({Target_N68240, '$class'})):setMinimumSize(Target_N68240, 'Dimension':new(500, 300)) end)(erlang:get({This, blankGenericProfileActionJPanel})),
        BlankGenericProfileActionJPanelLayout = 'GroupLayout':new(erlang:get({This, blankGenericProfileActionJPanel})),
        (fun(Target_N68342) -> (erlang:get({Target_N68342, '$class'})):setLayout(Target_N68342, BlankGenericProfileActionJPanelLayout) end)(erlang:get({This, blankGenericProfileActionJPanel})),
        (erlang:get({BlankGenericProfileActionJPanelLayout, '$class'})):setHorizontalGroup(BlankGenericProfileActionJPanelLayout, (fun(Target_N68393) -> (erlang:get({Target_N68393, '$class'})):addGap(Target_N68393, 0, 500, 'Short':'MAX_VALUE'()) end)((erlang:get({BlankGenericProfileActionJPanelLayout, '$class'})):createParallelGroup(BlankGenericProfileActionJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({BlankGenericProfileActionJPanelLayout, '$class'})):setVerticalGroup(BlankGenericProfileActionJPanelLayout, (fun(Target_N68494) -> (erlang:get({Target_N68494, '$class'})):addGap(Target_N68494, 0, 296, 'Short':'MAX_VALUE'()) end)((erlang:get({BlankGenericProfileActionJPanelLayout, '$class'})):createParallelGroup(BlankGenericProfileActionJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        GenericProfileActionsJPanelLayout = 'GroupLayout':new(erlang:get({This, genericProfileActionsJPanel})),
        (fun(Target_N68631) -> (erlang:get({Target_N68631, '$class'})):setLayout(Target_N68631, GenericProfileActionsJPanelLayout) end)(erlang:get({This, genericProfileActionsJPanel})),
        (erlang:get({GenericProfileActionsJPanelLayout, '$class'})):setHorizontalGroup(GenericProfileActionsJPanelLayout, (fun(Target_N68682) -> (erlang:get({Target_N68682, '$class'})):addGroup(Target_N68682, (fun(Target_N68918) -> (erlang:get({Target_N68918, '$class'})):addContainerGap(Target_N68918) end)((fun(Target_N68925) -> (erlang:get({Target_N68925, '$class'})):addComponent(Target_N68925, erlang:get({This, saveJButton})) end)((fun(Target_N68932) -> (erlang:get({Target_N68932, '$class'})):addPreferredGap(Target_N68932, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68939) -> (erlang:get({Target_N68939, '$class'})):addComponent(Target_N68939, erlang:get({This, deleteActionJButton})) end)((fun(Target_N68946) -> (erlang:get({Target_N68946, '$class'})):addPreferredGap(Target_N68946, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68953) -> (erlang:get({Target_N68953, '$class'})):addComponent(Target_N68953, erlang:get({This, newActionJButton})) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createSequentialGroup(GenericProfileActionsJPanelLayout)))))))) end)((fun(Target_N68689) -> (erlang:get({Target_N68689, '$class'})):addGroup(Target_N68689, (fun(Target_N68741) -> (erlang:get({Target_N68741, '$class'})):addComponent(Target_N68741, erlang:get({This, blankGenericProfileActionJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N68748) -> (erlang:get({Target_N68748, '$class'})):addPreferredGap(Target_N68748, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68755) -> (erlang:get({Target_N68755, '$class'})):addComponent(Target_N68755, erlang:get({This, genericProfileActionsJScrollPane}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 95, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createSequentialGroup(GenericProfileActionsJPanelLayout))))) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(GenericProfileActionsJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({GenericProfileActionsJPanelLayout, '$class'})):setVerticalGroup(GenericProfileActionsJPanelLayout, (fun(Target_N69094) -> (erlang:get({Target_N69094, '$class'})):addGroup(Target_N69094, (fun(Target_N69146) -> (erlang:get({Target_N69146, '$class'})):addContainerGap(Target_N69146, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69153) -> (erlang:get({Target_N69153, '$class'})):addGroup(Target_N69153, (fun(Target_N69324) -> (erlang:get({Target_N69324, '$class'})):addComponent(Target_N69324, erlang:get({This, genericProfileActionsJScrollPane}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 296, 'Short':'MAX_VALUE'()) end)((fun(Target_N69331) -> (erlang:get({Target_N69331, '$class'})):addComponent(Target_N69331, erlang:get({This, blankGenericProfileActionJPanel}), 0, 296, 'Short':'MAX_VALUE'()) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(GenericProfileActionsJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false)))) end)((fun(Target_N69160) -> (erlang:get({Target_N69160, '$class'})):addPreferredGap(Target_N69160, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69167) -> (erlang:get({Target_N69167, '$class'})):addGroup(Target_N69167, (fun(Target_N69192) -> (erlang:get({Target_N69192, '$class'})):addComponent(Target_N69192, erlang:get({This, saveJButton})) end)((fun(Target_N69199) -> (erlang:get({Target_N69199, '$class'})):addComponent(Target_N69199, erlang:get({This, deleteActionJButton})) end)((fun(Target_N69206) -> (erlang:get({Target_N69206, '$class'})):addComponent(Target_N69206, erlang:get({This, newActionJButton})) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(GenericProfileActionsJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createSequentialGroup(GenericProfileActionsJPanelLayout)))))) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(GenericProfileActionsJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N69603) -> (erlang:get({Target_N69603, '$class'})):addGroup(Target_N69603, (fun(Target_N69655) -> (erlang:get({Target_N69655, '$class'})):addContainerGap(Target_N69655, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69662) -> (erlang:get({Target_N69662, '$class'})):addComponent(Target_N69662, erlang:get({This, genericProfileActionsJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 596, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N69794) -> (erlang:get({Target_N69794, '$class'})):addComponent(Target_N69794, erlang:get({This, genericProfileActionsJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 336, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

setModel(This) ->
        DefaultListModelHelper = (fun(Target_N69935) -> (erlang:get({Target_N69935, '$class'})):getDefaultListModelHelper(Target_N69935) end)((erlang:get({This, '$class'})):getGenericProfileActions(This)),
        case ((fun(Target_N69977) -> (erlang:get({Target_N69977, '$class'})):getSize(Target_N69977) end)((erlang:get({DefaultListModelHelper, '$class'})):getListModel(DefaultListModelHelper)) > 0) of
            true ->
            (fun(Target_N70014) -> (erlang:get({Target_N70014, '$class'})):setModel(Target_N70014, (erlang:get({DefaultListModelHelper, '$class'})):getListModel(DefaultListModelHelper)) end)(erlang:get({This, genericProfileActionsJList}));
            false -> ok
        end.

saveJButtonActionPerformed(This, Evt) ->
        try
            (fun(Target_N70096) -> (erlang:get({Target_N70096, '$class'})):save(Target_N70096) end)((erlang:get({This, '$class'})):getGenericProfileActions(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70135) -> (erlang:get({Target_N70135, '$class'})):put(Target_N70135, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "saveJButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

updateProfileActionUI(This, ProfileActionNameString) when (is_list(ProfileActionNameString) orelse ProfileActionNameString =:= undefined) ->
        (fun(Target_N70276) -> (erlang:get({Target_N70276, '$class'})):removeAll(Target_N70276) end)(erlang:get({This, blankGenericProfileActionJPanel})),
        case (ProfileActionNameString =/= undefined) of
            true ->
            GenericProfileAction = (fun(Target_N70331) -> (erlang:get({Target_N70331, '$class'})):getAction(Target_N70331, ProfileActionNameString) end)((erlang:get({This, '$class'})):getGenericProfileActions(This)),
            (erlang:get({This, '$class'})):setGenericProfileActionJPanel(This, 'GenericProfileActionJPanel':new()),
            (fun(Target_N70410) -> (erlang:get({Target_N70410, '$class'})):setGenericProfileAction(Target_N70410, GenericProfileAction) end)((erlang:get({This, '$class'})):getGenericProfileActionJPanel(This)),
            (fun(Target_N70444) -> (erlang:get({Target_N70444, '$class'})):updateProfileActionUI(Target_N70444) end)((erlang:get({This, '$class'})):getGenericProfileActionJPanel(This)),
            Layout = (fun(Target_N70478) -> (erlang:get({Target_N70478, '$class'})):getLayout(Target_N70478) end)(erlang:get({This, blankGenericProfileActionJPanel})),
            (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70542) -> (erlang:get({Target_N70542, '$class'})):addComponent(Target_N70542, (erlang:get({This, '$class'})):getGenericProfileActionJPanel(This), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70549) -> (erlang:get({Target_N70549, '$class'})):addGap(Target_N70549, 0, 395, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
            (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N70713) -> (erlang:get({Target_N70713, '$class'})):addComponent(Target_N70713, (erlang:get({This, '$class'})):getGenericProfileActionJPanel(This), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70720) -> (erlang:get({Target_N70720, '$class'})):addGap(Target_N70720, 0, 256, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
            (fun(Target_N70867) -> (erlang:get({Target_N70867, '$class'})):putF(Target_N70867, "Setting Configuration Profile Actions JPanel", This, "genericProfileActionsJListValueChanged") end)(erlang:get({This, logUtil}));
            false -> ok
        end;
updateProfileActionUI(This, Argument1) ->
    'JPanel':updateProfileActionUI(This, Argument1).

genericProfileActionsJListValueChanged(This, Evt) ->
        try
            ProfileActionNameString = (fun(Target_N70975) -> (erlang:get({Target_N70975, '$class'})):getSelectedValue(Target_N70975) end)(erlang:get({This, genericProfileActionsJList})),
            (erlang:get({This, '$class'})):updateProfileActionUI(This, ProfileActionNameString)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71064) -> (erlang:get({Target_N71064, '$class'})):put(Target_N71064, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "genericProfileActionsJListValueChanged", E) end)(erlang:get({This, logUtil}))
        end.

okNewProfileActionJButtonActionPerformed(This, Evt) ->
        try
            NewActionName = (fun(Target_N71221) -> (erlang:get({Target_N71221, '$class'})):getText(Target_N71221) end)(erlang:get({This, newProfileActionJTextField})),
            (fun(Target_N71259) -> (erlang:get({Target_N71259, '$class'})):add(Target_N71259, NewActionName) end)((erlang:get({This, '$class'})):getGenericProfileActions(This)),
            (erlang:get({This, '$class'})):setModel(This),
            (fun(Target_N71308) -> (erlang:get({Target_N71308, '$class'})):setSelectedValue(Target_N71308, NewActionName, true) end)(erlang:get({This, genericProfileActionsJList})),
            (fun(Target_N71346) -> (erlang:get({Target_N71346, '$class'})):setVisible(Target_N71346, false) end)(erlang:get({This, newProfileActionJDialog})),
            (erlang:get({This, '$class'})):updateProfileActionUI(This, NewActionName)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71418) -> (erlang:get({Target_N71418, '$class'})):put(Target_N71418, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "okNewProfileActionJButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

deleteActionJButtonActionPerformed(This, Evt) ->
        try
            AnyType = (fun(Target_N71579) -> (erlang:get({Target_N71579, '$class'})):getSelectedValues(Target_N71579) end)(erlang:get({This, genericProfileActionsJList})),
            lists:foreach(fun(Index) ->
                NextSelectedValueString = array:get(Index, AnyType),
                (fun(Target_N71689) -> (erlang:get({Target_N71689, '$class'})):remove(Target_N71689, NextSelectedValueString) end)((erlang:get({This, '$class'})):getGenericProfileActions(This))
            end, lists:seq(0, array:size(AnyType) - 1)),
            (erlang:get({This, '$class'})):selectFirstElement(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71828) -> (erlang:get({Target_N71828, '$class'})):put(Target_N71828, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "deleteActionJButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
selectFirstElement(This) ->
        (erlang:get({This, '$class'})):setModel(This),
        case ((fun(Target_N71992) -> (erlang:get({Target_N71992, '$class'})):getSize(Target_N71992) end)((fun(Target_N71999) -> (erlang:get({Target_N71999, '$class'})):getModel(Target_N71999) end)(erlang:get({This, genericProfileActionsJList}))) > 0) of
            true ->
            (fun(Target_N72089) -> (erlang:get({Target_N72089, '$class'})):setSelectedValue(Target_N72089, (fun(Target_N72109) -> (erlang:get({Target_N72109, '$class'})):getElementAt(Target_N72109, 0) end)((fun(Target_N72116) -> (erlang:get({Target_N72116, '$class'})):getModel(Target_N72116) end)(erlang:get({This, genericProfileActionsJList}))), true) end)(erlang:get({This, genericProfileActionsJList})),
            (erlang:get({This, '$class'})):updateProfileActionUI(This, (fun(Target_N72168) -> (erlang:get({Target_N72168, '$class'})):getElementAt(Target_N72168, 0) end)((fun(Target_N72175) -> (erlang:get({Target_N72175, '$class'})):getModel(Target_N72175) end)(erlang:get({This, genericProfileActionsJList}))));
            false ->
            (fun(Target_N72032) -> (erlang:get({Target_N72032, '$class'})):removeAll(Target_N72032) end)(erlang:get({This, blankGenericProfileActionJPanel})),
            (fun(Target_N72059) -> (erlang:get({Target_N72059, '$class'})):repaint(Target_N72059) end)(erlang:get({This, blankGenericProfileActionJPanel}))
        end.

getGenericProfileActionJPanel(This) ->
        erlang:get({This, genericProfileActionJPanel}).

setGenericProfileActionJPanel(This, GenericProfileActionJPanel) ->
        erlang:put({This, genericProfileActionJPanel}, GenericProfileActionJPanel).

getGenericProfileActions(This) ->
        erlang:get({This, genericProfileActions}).

setGenericProfileActions(This, GenericProfileActions) ->
        erlang:put({This, genericProfileActions}, GenericProfileActions).

newActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N72496) -> (erlang:get({Target_N72496, '$class'})):setVisible(Target_N72496, true) end)(erlang:get({This, newProfileActionJDialog})).

