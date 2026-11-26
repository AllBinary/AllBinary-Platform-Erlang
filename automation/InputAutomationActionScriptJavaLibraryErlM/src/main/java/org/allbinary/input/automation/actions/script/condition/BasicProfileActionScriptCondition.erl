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
% import java.awt.event.ActionEvent
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.swing.JMenu
% import javax.swing.JMenuItem
% import javax.swing.tree.TreePath
% import org.allbinary.input.automation.actions.script.JTreeInterfaceFactory
% import org.allbinary.input.automation.actions.script.ProfileActionScriptItem
% import org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface
% import org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface
% import org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput
% import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput
% import org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory
% import org.allbinary.input.automation.module.actions.script.condition.processors.output.GenericProfileActionScriptOutputData
% import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput
% import org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('BasicProfileActionScriptCondition').
-allbinary_package('org.allbinary.input.automation.actions.script.condition').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ProfileActionScriptConditionInterface
-allbinary_super(['ProfileActionScriptItem']).
-allbinary_implements(['ProfileActionScriptConditionInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ProfileActionScriptItem', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, profileActionProcessorInterfaceVector, undefined),
    allbinary_java:init_field(This, profileActionConditionInterfaceVector, undefined),
    ok.


new(Label, Node) when (is_list(Label) orelse Label =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, Node),
    This.

'$init'(This, Label, Node) when (is_list(Label) orelse Label =:= undefined) ->
        'ProfileActionScriptItem':'$init'(This, Label, Node),
        init_fields(This),
        (erlang:get({This, '$class'})):init(This),
        NodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        lists:foreach(fun(Index) ->
            ActionItemNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            case ((erlang:get({ActionItemNode, '$class'})):getNodeType(ActionItemNode) =:= erlang:get(allbinary_java:static_key('Node', 'ELEMENT_NODE'))) of
                true ->
                case ((fun(Target_N66779) -> (erlang:get({Target_N66779, '$class'})):compareTo(Target_N66779, erlang:get(allbinary_java:static_key('GenericProfileActionScriptConditionData', 'NAME'))) end)((erlang:get({ActionItemNode, '$class'})):getNodeName(ActionItemNode)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):addCondition(This, 'ProfileActionScriptConditionFactory':getInstance(ActionItemNode));
                    false ->
                    case ((fun(Target_N66834) -> (erlang:get({Target_N66834, '$class'})):compareTo(Target_N66834, erlang:get(allbinary_java:static_key('GenericProfileActionScriptInputData', 'NAME'))) end)((erlang:get({ActionItemNode, '$class'})):getNodeName(ActionItemNode)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):addProcessor(This, 'ProfileActionScriptInputFactory':getInstance(ActionItemNode));
                    false ->
                    case ((fun(Target_N66889) -> (erlang:get({Target_N66889, '$class'})):compareTo(Target_N66889, erlang:get(allbinary_java:static_key('GenericProfileActionScriptOutputData', 'NAME'))) end)((erlang:get({ActionItemNode, '$class'})):getNodeName(ActionItemNode)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):addProcessor(This, 'ProfileActionScriptOutputFactory':getInstance(ActionItemNode));
                    false -> ok
                end
                end
                end;
                false -> ok
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)).

% throws Exception
addProcessorNodes(This, Node) ->
        NodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        lists:foreach(fun(Index) ->
            ProcessorActionItemNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            case ((fun(Target_N67359) -> (erlang:get({Target_N67359, '$class'})):compareTo(Target_N67359, erlang:get(allbinary_java:static_key('GenericProfileActionScriptInputData', 'NAME'))) end)((erlang:get({ProcessorActionItemNode, '$class'})):getNodeName(ProcessorActionItemNode)) =:= 0) of
                true ->
                (erlang:get({This, '$class'})):addProcessor(This, 'ProfileActionScriptInputFactory':getInstance(ProcessorActionItemNode));
                false ->
                case ((fun(Target_N67414) -> (erlang:get({Target_N67414, '$class'})):compareTo(Target_N67414, erlang:get(allbinary_java:static_key('GenericProfileActionScriptOutputData', 'NAME'))) end)((erlang:get({ProcessorActionItemNode, '$class'})):getNodeName(ProcessorActionItemNode)) =:= 0) of
                true ->
                (erlang:get({This, '$class'})):addProcessor(This, 'ProfileActionScriptOutputFactory':getInstance(ProcessorActionItemNode));
                false -> ok
            end
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)).

new(Label) when (is_list(Label) orelse Label =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label),
    This.

'$init'(This, Label) when (is_list(Label) orelse Label =:= undefined) ->
        'ProfileActionScriptItem':'$init'(This, Label),
        init_fields(This),
        (erlang:get({This, '$class'})):init(This).

init(This) ->
        (erlang:get({This, '$class'})):setProfileActionProcessorInterfaceVector(This, 'BasicArrayListD':new()),
        (erlang:get({This, '$class'})):setProfileActionConditionInterfaceVector(This, 'BasicArrayListD':new()),
        (fun(Target_N67838) -> (erlang:get({Target_N67838, '$class'})):add(Target_N67838, (erlang:get({This, '$class'})):getConditionJPopupMenu(This)) end)((erlang:get({This, '$class'})):getJPopupMenu(This)),
        (fun(Target_N67875) -> (erlang:get({Target_N67875, '$class'})):add(Target_N67875, (erlang:get({This, '$class'})):getInputJPopupMenu(This)) end)((erlang:get({This, '$class'})):getJPopupMenu(This)),
        (fun(Target_N67912) -> (erlang:get({Target_N67912, '$class'})):add(Target_N67912, (erlang:get({This, '$class'})):getOutputJPopupMenu(This)) end)((erlang:get({This, '$class'})):getJPopupMenu(This)).

getConditionJPopupMenu(This) ->
        JMenu = 'JMenu':new(erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_CONDITION'))),
        JMenuItemColorAt = 'JMenuItem':new(erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_COLOR_AT'))),
        JMenuItemAlways = 'JMenuItem':new(erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_ALWAYS'))),
        JMenuItemTimeInterval = 'JMenuItem':new(erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_TIME_INTERVAL'))),
        (erlang:get({JMenuItemColorAt, '$class'})):addActionListener(JMenuItemColorAt, This),
        (erlang:get({JMenuItemAlways, '$class'})):addActionListener(JMenuItemAlways, This),
        (erlang:get({JMenuItemTimeInterval, '$class'})):addActionListener(JMenuItemTimeInterval, This),
        (erlang:get({JMenu, '$class'})):add(JMenu, JMenuItemColorAt),
        (erlang:get({JMenu, '$class'})):add(JMenu, JMenuItemAlways),
        (erlang:get({JMenu, '$class'})):add(JMenu, JMenuItemTimeInterval),
        JMenu.

getInputJPopupMenu(This) ->
        JMenu = 'JMenu':new(erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_INPUT'))),
        JMenuItemKey = 'JMenuItem':new(erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_KEY_INPUT'))),
        JMenuItemMouse = 'JMenuItem':new(erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_MOUSE_INPUT'))),
        JMenuItemJoystick = 'JMenuItem':new(erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_JOYSTICK_INPUT'))),
        (erlang:get({JMenuItemKey, '$class'})):addActionListener(JMenuItemKey, This),
        (erlang:get({JMenuItemMouse, '$class'})):addActionListener(JMenuItemMouse, This),
        (erlang:get({JMenuItemJoystick, '$class'})):addActionListener(JMenuItemJoystick, This),
        (erlang:get({JMenu, '$class'})):add(JMenu, JMenuItemKey),
        (erlang:get({JMenu, '$class'})):add(JMenu, JMenuItemMouse),
        (erlang:get({JMenu, '$class'})):add(JMenu, JMenuItemJoystick),
        JMenu.

getOutputJPopupMenu(This) ->
        JMenu = 'JMenu':new(erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_OUTPUT'))),
        JMenuItemImage = 'JMenuItem':new(erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_IMAGE_OUTPUT'))),
        (erlang:get({JMenuItemImage, '$class'})):addActionListener(JMenuItemImage, This),
        (erlang:get({JMenu, '$class'})):add(JMenu, JMenuItemImage),
        JMenu.

addProcessor(This, ProfileActionProcessorInterface) ->
        (fun(Target_N68999) -> (erlang:get({Target_N68999, '$class'})):putF(Target_N68999, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "addInput") end)(erlang:get({This, logUtil})),
        (fun(Target_N69051) -> (erlang:get({Target_N69051, '$class'})):add(Target_N69051, ProfileActionProcessorInterface) end)((erlang:get({This, '$class'})):getProfileActionProcessorInterfaceVector(This)),
        (erlang:get({This, '$class'})):add(This, ProfileActionProcessorInterface).

removeProcessor(This, ProfileActionProcessorInterface) ->
        (fun(Target_N69156) -> (erlang:get({Target_N69156, '$class'})):putF(Target_N69156, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "removeInput") end)(erlang:get({This, logUtil})),
        (fun(Target_N69208) -> (erlang:get({Target_N69208, '$class'})):remove(Target_N69208, ProfileActionProcessorInterface) end)((erlang:get({This, '$class'})):getProfileActionProcessorInterfaceVector(This)),
        (erlang:get({This, '$class'})):remove(This, ProfileActionProcessorInterface).

removeCondition(This, ProfileActionScriptNodeInterface) ->
        (fun(Target_N69313) -> (erlang:get({Target_N69313, '$class'})):putF(Target_N69313, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "removeCondition") end)(erlang:get({This, logUtil})),
        (fun(Target_N69365) -> (erlang:get({Target_N69365, '$class'})):remove(Target_N69365, ProfileActionScriptNodeInterface) end)((erlang:get({This, '$class'})):getProfileActionConditionInterfaceVector(This)),
        (erlang:get({This, '$class'})):remove(This, ProfileActionScriptNodeInterface).

addCondition(This, ProfileActionScriptNodeInterface) ->
        (fun(Target_N69470) -> (erlang:get({Target_N69470, '$class'})):putF(Target_N69470, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "addCondition") end)(erlang:get({This, logUtil})),
        (fun(Target_N69522) -> (erlang:get({Target_N69522, '$class'})):add(Target_N69522, ProfileActionScriptNodeInterface) end)((erlang:get({This, '$class'})):getProfileActionConditionInterfaceVector(This)),
        (erlang:get({This, '$class'})):add(This, ProfileActionScriptNodeInterface).

% throws Exception
toXmlNode(This, Document) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('GenericProfileActionScriptConditionData', 'NAME'))),
        ProfileActionConditionInterfaceVector = (erlang:get({This, '$class'})):getProfileActionConditionInterfaceVector(This),
        Size = (erlang:get({ProfileActionConditionInterfaceVector, '$class'})):size(ProfileActionConditionInterfaceVector),
        lists:foreach(fun(Index) ->
            ProfileActionConditionInterface = (erlang:get({ProfileActionConditionInterfaceVector, '$class'})):get(ProfileActionConditionInterfaceVector, Index),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({ProfileActionConditionInterface, '$class'})):toXmlNode(ProfileActionConditionInterface, Document))
        end, lists:seq(0, Size - 1)),
        ProfileActionProcessorInterfaceVector = (erlang:get({This, '$class'})):getProfileActionProcessorInterfaceVector(This),
        Size2 = (erlang:get({ProfileActionProcessorInterfaceVector, '$class'})):size(ProfileActionProcessorInterfaceVector),
        lists:foreach(fun(Index) ->
            ProfileActionProcessorInterface = (erlang:get({ProfileActionProcessorInterfaceVector, '$class'})):get(ProfileActionProcessorInterfaceVector, Index),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({ProfileActionProcessorInterface, '$class'})):toXmlNode(ProfileActionProcessorInterface, Document))
        end, lists:seq(0, Size2 - 1)),
        Node.

getProfileActionConditionInterfaceVector(This) ->
        erlang:get({This, profileActionConditionInterfaceVector}).

setProfileActionConditionInterfaceVector(This, ProfileActionConditionInterfaceVector) ->
        erlang:put({This, profileActionConditionInterfaceVector}, ProfileActionConditionInterfaceVector).

actionPerformed(This, ActionEvent) ->
        try
            'ProfileActionScriptItem':actionPerformed(This, ActionEvent),
            case ((fun(Target_N70480) -> (erlang:get({Target_N70480, '$class'})):compareTo(Target_N70480, erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'DELETE'))) end)((erlang:get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                case allbinary_java:instance_of((erlang:get({This, '$class'})):getParent(This), 'ProfileActionScriptNodeInterface') of
                    true ->
                    ProfileActionScriptNodeInterface = (erlang:get({This, '$class'})):getParent(This),
                    (erlang:get({ProfileActionScriptNodeInterface, '$class'})):removeCondition(ProfileActionScriptNodeInterface, This),
                    (fun(Target_N71235) -> (erlang:get({Target_N71235, '$class'})):updateJTree(Target_N71235) end)((fun(Target_N71242) -> (erlang:get({Target_N71242, '$class'})):getJTreeInterface(Target_N71242) end)('JTreeInterfaceFactory':getInstance()));
                    false -> ok
                end;
                false ->
                case ((fun(Target_N70527) -> (erlang:get({Target_N70527, '$class'})):compareTo(Target_N70527, erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_COLOR_AT'))) end)((erlang:get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                (erlang:get({This, '$class'})):addCondition(This, 'ColorAtActionScriptCondition':new()),
                (erlang:get({This, '$class'})):updateTree(This);
                false ->
                case ((fun(Target_N70574) -> (erlang:get({Target_N70574, '$class'})):compareTo(Target_N70574, erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_ALWAYS'))) end)((erlang:get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                (erlang:get({This, '$class'})):addCondition(This, 'AlwaysActionScriptCondition':new()),
                (erlang:get({This, '$class'})):updateTree(This);
                false ->
                case ((fun(Target_N70621) -> (erlang:get({Target_N70621, '$class'})):compareTo(Target_N70621, erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_TIME_INTERVAL'))) end)((erlang:get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                (erlang:get({This, '$class'})):addCondition(This, 'TimeIntervalActionScriptCondition':new()),
                (erlang:get({This, '$class'})):updateTree(This);
                false ->
                case ((fun(Target_N70668) -> (erlang:get({Target_N70668, '$class'})):compareTo(Target_N70668, erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_KEY_INPUT'))) end)((erlang:get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                (erlang:get({This, '$class'})):addProcessor(This, 'KeyboardActionScriptInput':new()),
                (erlang:get({This, '$class'})):updateTree(This);
                false ->
                case ((fun(Target_N70715) -> (erlang:get({Target_N70715, '$class'})):compareTo(Target_N70715, erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_MOUSE_INPUT'))) end)((erlang:get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                (erlang:get({This, '$class'})):addProcessor(This, 'MouseActionScriptInput':new()),
                (erlang:get({This, '$class'})):updateTree(This);
                false ->
                case ((fun(Target_N70762) -> (erlang:get({Target_N70762, '$class'})):compareTo(Target_N70762, erlang:get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_IMAGE_OUTPUT'))) end)((erlang:get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                (erlang:get({This, '$class'})):addProcessor(This, 'ImageActionScriptOutput':new()),
                (erlang:get({This, '$class'})):updateTree(This);
                false -> ok
            end
            end
            end
            end
            end
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71289) -> (erlang:get({Target_N71289, '$class'})):put(Target_N71289, "Error", This, "actionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

getProfileActionProcessorInterfaceVector(This) ->
        erlang:get({This, profileActionProcessorInterfaceVector}).

setProfileActionProcessorInterfaceVector(This, ProfileActionProcessorInterfaceVector) ->
        erlang:put({This, profileActionProcessorInterfaceVector}, ProfileActionProcessorInterfaceVector).

updateTree(This) ->
        (fun(Target_N71519) -> (erlang:get({Target_N71519, '$class'})):updateJTree(Target_N71519) end)((fun(Target_N71526) -> (erlang:get({Target_N71526, '$class'})):getJTreeInterface(Target_N71526) end)('JTreeInterfaceFactory':getInstance())),
        TreePath = 'TreePath':new(This),
        (fun(Target_N71600) -> (erlang:get({Target_N71600, '$class'})):expandPath(Target_N71600, TreePath) end)((fun(Target_N71607) -> (erlang:get({Target_N71607, '$class'})):getActionScriptJTree(Target_N71607) end)((fun(Target_N71614) -> (erlang:get({Target_N71614, '$class'})):getJTreeInterface(Target_N71614) end)('JTreeInterfaceFactory':getInstance()))).

% throws Exception
shouldProcess(This, Frame) ->
        try
        ProfileActionConditionInterfaceVector = (erlang:get({This, '$class'})):getProfileActionConditionInterfaceVector(This),
        Size = (erlang:get({ProfileActionConditionInterfaceVector, '$class'})):size(ProfileActionConditionInterfaceVector),
        lists:foreach(fun(Index) ->
            ProfileActionScriptConditionInterface = (erlang:get({ProfileActionConditionInterfaceVector, '$class'})):get(ProfileActionConditionInterfaceVector, Index),
            case (not (erlang:get({ProfileActionScriptConditionInterface, '$class'})):shouldProcess(ProfileActionScriptConditionInterface, Frame)) of
                true ->
                throw({'$return', false});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
process(This, Frame) ->
        (fun(Target_N72027) -> (erlang:get({Target_N72027, '$class'})):putF(Target_N72027, (fun(Target_N72047) -> (erlang:get({Target_N72047, '$class'})):toString(Target_N72047) end)((fun(Target_N72054) -> (erlang:get({Target_N72054, '$class'})):append(Target_N72054, " inputs") end)((fun(Target_N72061) -> (erlang:get({Target_N72061, '$class'})):appendint(Target_N72061, (fun(Target_N72097) -> (erlang:get({Target_N72097, '$class'})):size(Target_N72097) end)((erlang:get({This, '$class'})):getProfileActionProcessorInterfaceVector(This))) end)((fun(Target_N72068) -> (erlang:get({Target_N72068, '$class'})):append(Target_N72068, "Start - Processing ") end)('StringMaker':new())))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        ProfileActionProcessorInterfaceVector = (erlang:get({This, '$class'})):getProfileActionProcessorInterfaceVector(This),
        Size = (erlang:get({ProfileActionProcessorInterfaceVector, '$class'})):size(ProfileActionProcessorInterfaceVector),
        lists:foreach(fun(Index) ->
            ProfileActionScriptProcessorInterface = (erlang:get({ProfileActionProcessorInterfaceVector, '$class'})):get(ProfileActionProcessorInterfaceVector, Index),
            (erlang:get({ProfileActionScriptProcessorInterface, '$class'})):process(ProfileActionScriptProcessorInterface, Frame)
        end, lists:seq(0, Size - 1)).

