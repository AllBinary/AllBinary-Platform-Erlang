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
        (fun(Target_N66593) -> (erlang:get({Target_N66593, '$class'})):setMinimumSize(Target_N66593, 'Dimension':new(250, 150)) end)(erlang:get({This, newProfileActionJDialog})),
        (fun(Target_N66642) -> (erlang:get({Target_N66642, '$class'})):setResizable(Target_N66642, false) end)(erlang:get({This, newProfileActionJDialog})),
        (fun(Target_N66672) -> (erlang:get({Target_N66672, '$class'})):setText(Target_N66672, "New Action Name") end)(erlang:get({This, newProfileActionJLabel})),
        (fun(Target_N66702) -> (erlang:get({Target_N66702, '$class'})):setText(Target_N66702, "Ok") end)(erlang:get({This, okNewProfileActionJButton})),
        (fun(Target_N66732) -> (erlang:get({Target_N66732, '$class'})):addActionListener(Target_N66732, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, okNewProfileActionJButton})),
        NewProfileActionJDialogLayout = 'GroupLayout':new((fun(Target_N66862) -> (erlang:get({Target_N66862, '$class'})):getContentPane(Target_N66862) end)(erlang:get({This, newProfileActionJDialog}))),
        (fun(Target_N66902) -> (erlang:get({Target_N66902, '$class'})):setLayout(Target_N66902, NewProfileActionJDialogLayout) end)((fun(Target_N66909) -> (erlang:get({Target_N66909, '$class'})):getContentPane(Target_N66909) end)(erlang:get({This, newProfileActionJDialog}))),
        (erlang:get({NewProfileActionJDialogLayout, '$class'})):setHorizontalGroup(NewProfileActionJDialogLayout, (fun(Target_N66961) -> (erlang:get({Target_N66961, '$class'})):addGroup(Target_N66961, (fun(Target_N67013) -> (erlang:get({Target_N67013, '$class'})):addContainerGap(Target_N67013, 34, 'Short':'MAX_VALUE'()) end)((fun(Target_N67020) -> (erlang:get({Target_N67020, '$class'})):addGroup(Target_N67020, (fun(Target_N67045) -> (erlang:get({Target_N67045, '$class'})):addGroup(Target_N67045, (fun(Target_N67235) -> (erlang:get({Target_N67235, '$class'})):addComponent(Target_N67235, erlang:get({This, newProfileActionJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 178, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67242) -> (erlang:get({Target_N67242, '$class'})):addGap(Target_N67242, 29, 29, 29) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout)))) end)((fun(Target_N67052) -> (erlang:get({Target_N67052, '$class'})):addGroup(Target_N67052, (fun(Target_N67173) -> (erlang:get({Target_N67173, '$class'})):addComponent(Target_N67173, erlang:get({This, newProfileActionJLabel})) end)((fun(Target_N67180) -> (erlang:get({Target_N67180, '$class'})):addGap(Target_N67180, 75, 75, 75) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout)))) end)((fun(Target_N67059) -> (erlang:get({Target_N67059, '$class'})):addGroup(Target_N67059, (fun(Target_N67111) -> (erlang:get({Target_N67111, '$class'})):addComponent(Target_N67111, erlang:get({This, okNewProfileActionJButton})) end)((fun(Target_N67118) -> (erlang:get({Target_N67118, '$class'})):addGap(Target_N67118, 93, 93, 93) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout)))) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createParallelGroup(NewProfileActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout)))) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createParallelGroup(NewProfileActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({NewProfileActionJDialogLayout, '$class'})):setVerticalGroup(NewProfileActionJDialogLayout, (fun(Target_N67382) -> (erlang:get({Target_N67382, '$class'})):addGroup(Target_N67382, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N67458) -> (erlang:get({Target_N67458, '$class'})):addContainerGap(Target_N67458) end)((fun(Target_N67465) -> (erlang:get({Target_N67465, '$class'})):addComponent(Target_N67465, erlang:get({This, okNewProfileActionJButton})) end)((fun(Target_N67472) -> (erlang:get({Target_N67472, '$class'})):addPreferredGap(Target_N67472, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 20, 'Short':'MAX_VALUE'()) end)((fun(Target_N67479) -> (erlang:get({Target_N67479, '$class'})):addComponent(Target_N67479, erlang:get({This, newProfileActionJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67486) -> (erlang:get({Target_N67486, '$class'})):addGap(Target_N67486, 21, 21, 21) end)((fun(Target_N67493) -> (erlang:get({Target_N67493, '$class'})):addComponent(Target_N67493, erlang:get({This, newProfileActionJLabel})) end)((fun(Target_N67500) -> (erlang:get({Target_N67500, '$class'})):addContainerGap(Target_N67500) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createSequentialGroup(NewProfileActionJDialogLayout))))))))) end)((erlang:get({NewProfileActionJDialogLayout, '$class'})):createParallelGroup(NewProfileActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N67681) -> (erlang:get({Target_N67681, '$class'})):setPreferredSize(Target_N67681, 'Dimension':new(10000, 10000)) end)(erlang:get({This, genericProfileActionsJPanel})),
        (fun(Target_N67730) -> (erlang:get({Target_N67730, '$class'})):addListSelectionListener(Target_N67730, 'ListSelectionListener':new() % Java anonymous class body: implement it as a module
%             ok % valueChanged
) end)(erlang:get({This, genericProfileActionsJList})),
        (fun(Target_N67839) -> (erlang:get({Target_N67839, '$class'})):setViewportView(Target_N67839, erlang:get({This, genericProfileActionsJList})) end)(erlang:get({This, genericProfileActionsJScrollPane})),
        (fun(Target_N67876) -> (erlang:get({Target_N67876, '$class'})):setText(Target_N67876, "New") end)(erlang:get({This, newActionJButton})),
        (fun(Target_N67906) -> (erlang:get({Target_N67906, '$class'})):addActionListener(Target_N67906, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, newActionJButton})),
        (fun(Target_N68015) -> (erlang:get({Target_N68015, '$class'})):setText(Target_N68015, "Delete") end)(erlang:get({This, deleteActionJButton})),
        (fun(Target_N68045) -> (erlang:get({Target_N68045, '$class'})):addActionListener(Target_N68045, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, deleteActionJButton})),
        (fun(Target_N68154) -> (erlang:get({Target_N68154, '$class'})):setText(Target_N68154, "Save") end)(erlang:get({This, saveJButton})),
        (fun(Target_N68184) -> (erlang:get({Target_N68184, '$class'})):addActionListener(Target_N68184, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, saveJButton})),
        (fun(Target_N68293) -> (erlang:get({Target_N68293, '$class'})):setMinimumSize(Target_N68293, 'Dimension':new(500, 300)) end)(erlang:get({This, blankGenericProfileActionJPanel})),
        BlankGenericProfileActionJPanelLayout = 'GroupLayout':new(erlang:get({This, blankGenericProfileActionJPanel})),
        (fun(Target_N68395) -> (erlang:get({Target_N68395, '$class'})):setLayout(Target_N68395, BlankGenericProfileActionJPanelLayout) end)(erlang:get({This, blankGenericProfileActionJPanel})),
        (erlang:get({BlankGenericProfileActionJPanelLayout, '$class'})):setHorizontalGroup(BlankGenericProfileActionJPanelLayout, (fun(Target_N68446) -> (erlang:get({Target_N68446, '$class'})):addGap(Target_N68446, 0, 500, 'Short':'MAX_VALUE'()) end)((erlang:get({BlankGenericProfileActionJPanelLayout, '$class'})):createParallelGroup(BlankGenericProfileActionJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({BlankGenericProfileActionJPanelLayout, '$class'})):setVerticalGroup(BlankGenericProfileActionJPanelLayout, (fun(Target_N68547) -> (erlang:get({Target_N68547, '$class'})):addGap(Target_N68547, 0, 296, 'Short':'MAX_VALUE'()) end)((erlang:get({BlankGenericProfileActionJPanelLayout, '$class'})):createParallelGroup(BlankGenericProfileActionJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        GenericProfileActionsJPanelLayout = 'GroupLayout':new(erlang:get({This, genericProfileActionsJPanel})),
        (fun(Target_N68684) -> (erlang:get({Target_N68684, '$class'})):setLayout(Target_N68684, GenericProfileActionsJPanelLayout) end)(erlang:get({This, genericProfileActionsJPanel})),
        (erlang:get({GenericProfileActionsJPanelLayout, '$class'})):setHorizontalGroup(GenericProfileActionsJPanelLayout, (fun(Target_N68735) -> (erlang:get({Target_N68735, '$class'})):addGroup(Target_N68735, (fun(Target_N68971) -> (erlang:get({Target_N68971, '$class'})):addContainerGap(Target_N68971) end)((fun(Target_N68978) -> (erlang:get({Target_N68978, '$class'})):addComponent(Target_N68978, erlang:get({This, saveJButton})) end)((fun(Target_N68985) -> (erlang:get({Target_N68985, '$class'})):addPreferredGap(Target_N68985, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68992) -> (erlang:get({Target_N68992, '$class'})):addComponent(Target_N68992, erlang:get({This, deleteActionJButton})) end)((fun(Target_N68999) -> (erlang:get({Target_N68999, '$class'})):addPreferredGap(Target_N68999, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69006) -> (erlang:get({Target_N69006, '$class'})):addComponent(Target_N69006, erlang:get({This, newActionJButton})) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createSequentialGroup(GenericProfileActionsJPanelLayout)))))))) end)((fun(Target_N68742) -> (erlang:get({Target_N68742, '$class'})):addGroup(Target_N68742, (fun(Target_N68794) -> (erlang:get({Target_N68794, '$class'})):addComponent(Target_N68794, erlang:get({This, blankGenericProfileActionJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N68801) -> (erlang:get({Target_N68801, '$class'})):addPreferredGap(Target_N68801, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68808) -> (erlang:get({Target_N68808, '$class'})):addComponent(Target_N68808, erlang:get({This, genericProfileActionsJScrollPane}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 95, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createSequentialGroup(GenericProfileActionsJPanelLayout))))) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(GenericProfileActionsJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({GenericProfileActionsJPanelLayout, '$class'})):setVerticalGroup(GenericProfileActionsJPanelLayout, (fun(Target_N69147) -> (erlang:get({Target_N69147, '$class'})):addGroup(Target_N69147, (fun(Target_N69199) -> (erlang:get({Target_N69199, '$class'})):addContainerGap(Target_N69199, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69206) -> (erlang:get({Target_N69206, '$class'})):addGroup(Target_N69206, (fun(Target_N69377) -> (erlang:get({Target_N69377, '$class'})):addComponent(Target_N69377, erlang:get({This, genericProfileActionsJScrollPane}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 296, 'Short':'MAX_VALUE'()) end)((fun(Target_N69384) -> (erlang:get({Target_N69384, '$class'})):addComponent(Target_N69384, erlang:get({This, blankGenericProfileActionJPanel}), 0, 296, 'Short':'MAX_VALUE'()) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(GenericProfileActionsJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false)))) end)((fun(Target_N69213) -> (erlang:get({Target_N69213, '$class'})):addPreferredGap(Target_N69213, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69220) -> (erlang:get({Target_N69220, '$class'})):addGroup(Target_N69220, (fun(Target_N69245) -> (erlang:get({Target_N69245, '$class'})):addComponent(Target_N69245, erlang:get({This, saveJButton})) end)((fun(Target_N69252) -> (erlang:get({Target_N69252, '$class'})):addComponent(Target_N69252, erlang:get({This, deleteActionJButton})) end)((fun(Target_N69259) -> (erlang:get({Target_N69259, '$class'})):addComponent(Target_N69259, erlang:get({This, newActionJButton})) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(GenericProfileActionsJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createSequentialGroup(GenericProfileActionsJPanelLayout)))))) end)((erlang:get({GenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(GenericProfileActionsJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N69656) -> (erlang:get({Target_N69656, '$class'})):addGroup(Target_N69656, (fun(Target_N69708) -> (erlang:get({Target_N69708, '$class'})):addContainerGap(Target_N69708, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69715) -> (erlang:get({Target_N69715, '$class'})):addComponent(Target_N69715, erlang:get({This, genericProfileActionsJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 596, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N69847) -> (erlang:get({Target_N69847, '$class'})):addComponent(Target_N69847, erlang:get({This, genericProfileActionsJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 336, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

setModel(This) ->
        DefaultListModelHelper = (fun(Target_N69988) -> (erlang:get({Target_N69988, '$class'})):getDefaultListModelHelper(Target_N69988) end)((erlang:get({This, '$class'})):getGenericProfileActions(This)),
        case ((fun(Target_N70030) -> (erlang:get({Target_N70030, '$class'})):getSize(Target_N70030) end)((erlang:get({DefaultListModelHelper, '$class'})):getListModel(DefaultListModelHelper)) > 0) of
            true ->
            (fun(Target_N70067) -> (erlang:get({Target_N70067, '$class'})):setModel(Target_N70067, (erlang:get({DefaultListModelHelper, '$class'})):getListModel(DefaultListModelHelper)) end)(erlang:get({This, genericProfileActionsJList}));
            false -> ok
        end.

saveJButtonActionPerformed(This, Evt) ->
        try
            (fun(Target_N70149) -> (erlang:get({Target_N70149, '$class'})):save(Target_N70149) end)((erlang:get({This, '$class'})):getGenericProfileActions(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70188) -> (erlang:get({Target_N70188, '$class'})):put(Target_N70188, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "saveJButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

updateProfileActionUI(This, ProfileActionNameString) when (is_list(ProfileActionNameString) orelse ProfileActionNameString =:= undefined) ->
        (fun(Target_N70329) -> (erlang:get({Target_N70329, '$class'})):removeAll(Target_N70329) end)(erlang:get({This, blankGenericProfileActionJPanel})),
        case (ProfileActionNameString =/= undefined) of
            true ->
            GenericProfileAction = (fun(Target_N70384) -> (erlang:get({Target_N70384, '$class'})):getAction(Target_N70384, ProfileActionNameString) end)((erlang:get({This, '$class'})):getGenericProfileActions(This)),
            (erlang:get({This, '$class'})):setGenericProfileActionJPanel(This, 'GenericProfileActionJPanel':new()),
            (fun(Target_N70463) -> (erlang:get({Target_N70463, '$class'})):setGenericProfileAction(Target_N70463, GenericProfileAction) end)((erlang:get({This, '$class'})):getGenericProfileActionJPanel(This)),
            (fun(Target_N70497) -> (erlang:get({Target_N70497, '$class'})):updateProfileActionUI(Target_N70497) end)((erlang:get({This, '$class'})):getGenericProfileActionJPanel(This)),
            Layout = (fun(Target_N70531) -> (erlang:get({Target_N70531, '$class'})):getLayout(Target_N70531) end)(erlang:get({This, blankGenericProfileActionJPanel})),
            (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70595) -> (erlang:get({Target_N70595, '$class'})):addComponent(Target_N70595, (erlang:get({This, '$class'})):getGenericProfileActionJPanel(This), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70602) -> (erlang:get({Target_N70602, '$class'})):addGap(Target_N70602, 0, 395, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
            (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N70766) -> (erlang:get({Target_N70766, '$class'})):addComponent(Target_N70766, (erlang:get({This, '$class'})):getGenericProfileActionJPanel(This), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70773) -> (erlang:get({Target_N70773, '$class'})):addGap(Target_N70773, 0, 256, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
            (fun(Target_N70920) -> (erlang:get({Target_N70920, '$class'})):putF(Target_N70920, "Setting Configuration Profile Actions JPanel", This, "genericProfileActionsJListValueChanged") end)(erlang:get({This, logUtil}));
            false -> ok
        end;
updateProfileActionUI(This, Argument1) ->
    'JPanel':updateProfileActionUI(This, Argument1).

genericProfileActionsJListValueChanged(This, Evt) ->
        try
            ProfileActionNameString = (fun(Target_N71028) -> (erlang:get({Target_N71028, '$class'})):getSelectedValue(Target_N71028) end)(erlang:get({This, genericProfileActionsJList})),
            (erlang:get({This, '$class'})):updateProfileActionUI(This, ProfileActionNameString)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71117) -> (erlang:get({Target_N71117, '$class'})):put(Target_N71117, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "genericProfileActionsJListValueChanged", E) end)(erlang:get({This, logUtil}))
        end.

okNewProfileActionJButtonActionPerformed(This, Evt) ->
        try
            NewActionName = (fun(Target_N71274) -> (erlang:get({Target_N71274, '$class'})):getText(Target_N71274) end)(erlang:get({This, newProfileActionJTextField})),
            (fun(Target_N71312) -> (erlang:get({Target_N71312, '$class'})):add(Target_N71312, NewActionName) end)((erlang:get({This, '$class'})):getGenericProfileActions(This)),
            (erlang:get({This, '$class'})):setModel(This),
            (fun(Target_N71361) -> (erlang:get({Target_N71361, '$class'})):setSelectedValue(Target_N71361, NewActionName, true) end)(erlang:get({This, genericProfileActionsJList})),
            (fun(Target_N71399) -> (erlang:get({Target_N71399, '$class'})):setVisible(Target_N71399, false) end)(erlang:get({This, newProfileActionJDialog})),
            (erlang:get({This, '$class'})):updateProfileActionUI(This, NewActionName)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71471) -> (erlang:get({Target_N71471, '$class'})):put(Target_N71471, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "okNewProfileActionJButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

deleteActionJButtonActionPerformed(This, Evt) ->
        try
            AnyType = (fun(Target_N71632) -> (erlang:get({Target_N71632, '$class'})):getSelectedValues(Target_N71632) end)(erlang:get({This, genericProfileActionsJList})),
            lists:foreach(fun(Index) ->
                NextSelectedValueString = array:get(Index, AnyType),
                (fun(Target_N71742) -> (erlang:get({Target_N71742, '$class'})):remove(Target_N71742, NextSelectedValueString) end)((erlang:get({This, '$class'})):getGenericProfileActions(This))
            end, lists:seq(0, array:size(AnyType) - 1)),
            (erlang:get({This, '$class'})):selectFirstElement(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71881) -> (erlang:get({Target_N71881, '$class'})):put(Target_N71881, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "deleteActionJButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
selectFirstElement(This) ->
        (erlang:get({This, '$class'})):setModel(This),
        case ((fun(Target_N72045) -> (erlang:get({Target_N72045, '$class'})):getSize(Target_N72045) end)((fun(Target_N72052) -> (erlang:get({Target_N72052, '$class'})):getModel(Target_N72052) end)(erlang:get({This, genericProfileActionsJList}))) > 0) of
            true ->
            (fun(Target_N72142) -> (erlang:get({Target_N72142, '$class'})):setSelectedValue(Target_N72142, (fun(Target_N72162) -> (erlang:get({Target_N72162, '$class'})):getElementAt(Target_N72162, 0) end)((fun(Target_N72169) -> (erlang:get({Target_N72169, '$class'})):getModel(Target_N72169) end)(erlang:get({This, genericProfileActionsJList}))), true) end)(erlang:get({This, genericProfileActionsJList})),
            (erlang:get({This, '$class'})):updateProfileActionUI(This, (fun(Target_N72221) -> (erlang:get({Target_N72221, '$class'})):getElementAt(Target_N72221, 0) end)((fun(Target_N72228) -> (erlang:get({Target_N72228, '$class'})):getModel(Target_N72228) end)(erlang:get({This, genericProfileActionsJList}))));
            false ->
            (fun(Target_N72085) -> (erlang:get({Target_N72085, '$class'})):removeAll(Target_N72085) end)(erlang:get({This, blankGenericProfileActionJPanel})),
            (fun(Target_N72112) -> (erlang:get({Target_N72112, '$class'})):repaint(Target_N72112) end)(erlang:get({This, blankGenericProfileActionJPanel}))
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
        (fun(Target_N72549) -> (erlang:get({Target_N72549, '$class'})):setVisible(Target_N72549, true) end)(erlang:get({This, newProfileActionJDialog})).

