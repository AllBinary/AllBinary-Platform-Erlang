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
% package org.allbinary.input.automation.actions.script
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.JPopupMenu
% import javax.swing.JMenuItem
% import javax.swing.tree.DefaultMutableTreeNode
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Node

-module('ProfileActionScriptItem').
-allbinary_package('org.allbinary.input.automation.actions.script').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ProfileActionScriptItemInterface
% implements ActionListener
-allbinary_super(['DefaultMutableTreeNode']).
-allbinary_implements(['ProfileActionScriptItemInterface', 'ActionListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('DefaultMutableTreeNode', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'EDIT'}, "Edit"),
    erlang:put({?MODULE, 'DELETE'}, "Delete"),
    erlang:put({?MODULE, 'NEW_CONDITION'}, "New Condition"),
    erlang:put({?MODULE, 'NEW_INPUT'}, "New Input"),
    erlang:put({?MODULE, 'NEW_OUTPUT'}, "New Output"),
    erlang:put({?MODULE, 'NEW_COLOR_AT'}, "Color At"),
    erlang:put({?MODULE, 'NEW_TIME_INTERVAL'}, "Time Interval"),
    erlang:put({?MODULE, 'NEW_ALWAYS'}, "Always On/Off"),
    erlang:put({?MODULE, 'NEW_KEY_INPUT'}, "Key"),
    erlang:put({?MODULE, 'NEW_MOUSE_INPUT'}, "Mouse"),
    erlang:put({?MODULE, 'NEW_JOYSTICK_INPUT'}, "Joystick"),
    erlang:put({?MODULE, 'NEW_IMAGE_OUTPUT'}, "Image"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, jPopupMenu, undefined),
    ok.


new(Label, Node) when (is_list(Label) orelse Label =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, Node),
    This.

'$init'(This, Label, Node) when (is_list(Label) orelse Label =:= undefined) ->
        'DefaultMutableTreeNode':'$init'(This, Label),
        init_fields(This),
        (erlang:get({This, '$class'})):init(This),
        (fun(Target_N66490) -> (erlang:get({Target_N66490, '$class'})):putF(Target_N66490, allbinary_java:string_concat(["Label: ", Label]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

new(Label) when (is_list(Label) orelse Label =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label),
    This.

'$init'(This, Label) when (is_list(Label) orelse Label =:= undefined) ->
        'DefaultMutableTreeNode':'$init'(This, Label),
        init_fields(This),
        (erlang:get({This, '$class'})):init(This),
        (fun(Target_N66645) -> (erlang:get({Target_N66645, '$class'})):putF(Target_N66645, allbinary_java:string_concat(["Label: ", Label]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

init(This) ->
        (erlang:get({This, '$class'})):setJPopupMenu(This, 'JPopupMenu':new()),
        JMenuItemEdit = 'JMenuItem':new(erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'EDIT'))),
        JMenuItemDelete = 'JMenuItem':new(erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'DELETE'))),
        (erlang:get({JMenuItemEdit, '$class'})):addActionListener(JMenuItemEdit, This),
        (erlang:get({JMenuItemDelete, '$class'})):addActionListener(JMenuItemDelete, This),
        (fun(Target_N66938) -> (erlang:get({Target_N66938, '$class'})):add(Target_N66938, JMenuItemEdit) end)((erlang:get({This, '$class'})):getJPopupMenu(This)),
        (fun(Target_N66972) -> (erlang:get({Target_N66972, '$class'})):add(Target_N66972, JMenuItemDelete) end)((erlang:get({This, '$class'})):getJPopupMenu(This)).

% throws Exception
process(This, Frame) ->
        erlang:error({'RuntimeException'}).

getJPopupMenu(This) ->
        erlang:get({This, jPopupMenu}).

showDialog(This) ->
        erlang:error({'RuntimeException'}).

actionPerformed(This, ActionEvent) ->
        case ((fun(Target_N67193) -> (erlang:get({Target_N67193, '$class'})):compareTo(Target_N67193, erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'EDIT'))) end)((erlang:get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
            true ->
            (erlang:get({This, '$class'})):showDialog(This);
            false -> ok
        end.

setJPopupMenu(This, JPopupMenu) ->
        erlang:put({This, jPopupMenu}, JPopupMenu).

