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
% package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
% import java.awt.event.MouseEvent
% import javax.swing.JPopupMenu
% import javax.swing.JComponent
% import javax.swing.tree.DefaultMutableTreeNode
% import javax.swing.tree.DefaultTreeModel
% import javax.swing.tree.TreePath
% import org.allbinary.input.automation.actions.script.JTreeInterface
% import org.allbinary.input.automation.actions.script.condition.CustomTreeNodeInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.GridLayout
% import java.awt.event.MouseAdapter
% import javax.swing.JPanel
% import javax.swing.JScrollPane
% import javax.swing.JTree
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel.GenericProfileActionScriptJPanel_Anon_initComponents_1

-module('GenericProfileActionScriptJPanel').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile.actions.script').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements JTreeInterface
-allbinary_super(['JPanel']).
-allbinary_implements(['JTreeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, defaultMutableTreeNode}, 'DefaultMutableTreeNode':new("Root")),
    allbinary_java:init_field(This, genericProfileActionScript, undefined),
    allbinary_java:init_field(This, actionScriptJTree, undefined),
    allbinary_java:init_field(This, jScrollPane1, undefined),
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
        (fun(Target_N66307) -> (erlang:get({Target_N66307, '$class'})):putF(Target_N66307, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This).

updateJTree(This) ->
        DefaultTreeModel = 'DefaultTreeModel':new((erlang:get({This, '$class'})):getGenericProfileActionScript(This)),
        (fun(Target_N66468) -> (erlang:get({Target_N66468, '$class'})):setModel(Target_N66468, DefaultTreeModel) end)((erlang:get({This, '$class'})):getActionScriptJTree(This)),
        (erlang:get({This, '$class'})):repaint(This),
        (fun(Target_N66517) -> (erlang:get({Target_N66517, '$class'})):putF(Target_N66517, "Updated UI", This, "updateJTree") end)(erlang:get({This, logUtil})).

getGenericProfileActionScript(This) ->
        erlang:get({This, genericProfileActionScript}).

setGenericProfileActionScript(This, GenericProfileActionScript) ->
        erlang:put({This, genericProfileActionScript}, GenericProfileActionScript).

getActionScriptJTree(This) ->
        erlang:get({This, actionScriptJTree}).

setActionScriptJTree(This, ActionScriptJTree) ->
        erlang:put({This, actionScriptJTree}, ActionScriptJTree).

initComponents(This) ->
        erlang:put({This, jScrollPane1}, 'JScrollPane':new()),
        erlang:put({This, actionScriptJTree}, 'JTree':new()),
        (erlang:get({This, '$class'})):setLayout(This, 'GridLayout':new(1, 0)),
        (fun(Target_N66917) -> (erlang:get({Target_N66917, '$class'})):setPreferredSize(Target_N66917, 'Dimension':new(500, 500)) end)(erlang:get({This, actionScriptJTree})),
        (fun(Target_N66966) -> (erlang:get({Target_N66966, '$class'})):addMouseListener(Target_N66966, 'GenericProfileActionScriptJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, actionScriptJTree})),
        (fun(Target_N67007) -> (erlang:get({Target_N67007, '$class'})):setViewportView(Target_N67007, erlang:get({This, actionScriptJTree})) end)(erlang:get({This, jScrollPane1})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, jScrollPane1})).

actionScriptJTreeMouseReleased(This, Evt) ->
        Button = (erlang:get({Evt, '$class'})):getButton(Evt),
        case (Button =:= erlang:get(allbinary_java:static_key('MouseEvent', 'BUTTON3'))) of
            true ->
            TreePath = (fun(Target_N67187) -> (erlang:get({Target_N67187, '$class'})):getSelectionPath(Target_N67187) end)((erlang:get({This, '$class'})):getActionScriptJTree(This)),
            case (TreePath =/= undefined) of
                true ->
                AnyType = (erlang:get({TreePath, '$class'})):getLastPathComponent(TreePath),
                case allbinary_java:instance_of(AnyType, 'CustomTreeNodeInterface') of
                    true ->
                    CustomTreeNodeInterface = AnyType,
                    JPopupMenu = (erlang:get({CustomTreeNodeInterface, '$class'})):getJPopupMenu(CustomTreeNodeInterface),
                    (erlang:get({JPopupMenu, '$class'})):show(JPopupMenu, (erlang:get({Evt, '$class'})):getSource(Evt), (erlang:get({Evt, '$class'})):getX(Evt), (erlang:get({Evt, '$class'})):getY(Evt));
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end.

actionScriptJTreeMouseClicked(This, Evt) ->
        ok.

