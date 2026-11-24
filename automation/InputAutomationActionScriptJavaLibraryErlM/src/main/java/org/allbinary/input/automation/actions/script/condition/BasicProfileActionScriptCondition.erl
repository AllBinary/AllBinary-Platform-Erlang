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
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, profileActionProcessorInterfaceVector, undefined),
    allbinary_java:init_field(This, profileActionConditionInterfaceVector, undefined),
    ok.


new(Label, Node) when (is_list(Label) orelse Label =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Label, Node),
    This.

'$init'(This, Label, Node) when (is_list(Label) orelse Label =:= undefined) ->
        'ProfileActionScriptItem':'$init'(This, Label, Node),
        init_fields(This),
        (get({This, '$class'})):init(This),
        NodeList = (get({Node, '$class'})):getChildNodes(Node),
        lists:foreach(fun(Index) ->
            ActionItemNode = (get({NodeList, '$class'})):item(NodeList, Index),
            case ((get({ActionItemNode, '$class'})):getNodeType(ActionItemNode) =:= get(allbinary_java:static_key('Node', 'ELEMENT_NODE'))) of
                true ->
                case ((fun(Target_N66779) -> (get({Target_N66779, '$class'})):compareTo(Target_N66779, get(allbinary_java:static_key('GenericProfileActionScriptConditionData', 'NAME'))) end)((get({ActionItemNode, '$class'})):getNodeName(ActionItemNode)) =:= 0) of
                    true ->
                    (get({This, '$class'})):addCondition(This, 'ProfileActionScriptConditionFactory':getInstance(ActionItemNode));
                    false ->
                    case ((fun(Target_N66834) -> (get({Target_N66834, '$class'})):compareTo(Target_N66834, get(allbinary_java:static_key('GenericProfileActionScriptInputData', 'NAME'))) end)((get({ActionItemNode, '$class'})):getNodeName(ActionItemNode)) =:= 0) of
                    true ->
                    (get({This, '$class'})):addProcessor(This, 'ProfileActionScriptInputFactory':getInstance(ActionItemNode));
                    false ->
                    case ((fun(Target_N66889) -> (get({Target_N66889, '$class'})):compareTo(Target_N66889, get(allbinary_java:static_key('GenericProfileActionScriptOutputData', 'NAME'))) end)((get({ActionItemNode, '$class'})):getNodeName(ActionItemNode)) =:= 0) of
                    true ->
                    (get({This, '$class'})):addProcessor(This, 'ProfileActionScriptOutputFactory':getInstance(ActionItemNode));
                    false -> ok
                end
                end
                end;
                false -> ok
            end
        end, lists:seq(0, (get({NodeList, '$class'})):getLength(NodeList) - 1)).

% throws Exception
addProcessorNodes(This, Node) ->
        NodeList = (get({Node, '$class'})):getChildNodes(Node),
        lists:foreach(fun(Index) ->
            ProcessorActionItemNode = (get({NodeList, '$class'})):item(NodeList, Index),
            case ((fun(Target_N67359) -> (get({Target_N67359, '$class'})):compareTo(Target_N67359, get(allbinary_java:static_key('GenericProfileActionScriptInputData', 'NAME'))) end)((get({ProcessorActionItemNode, '$class'})):getNodeName(ProcessorActionItemNode)) =:= 0) of
                true ->
                (get({This, '$class'})):addProcessor(This, 'ProfileActionScriptInputFactory':getInstance(ProcessorActionItemNode));
                false ->
                case ((fun(Target_N67414) -> (get({Target_N67414, '$class'})):compareTo(Target_N67414, get(allbinary_java:static_key('GenericProfileActionScriptOutputData', 'NAME'))) end)((get({ProcessorActionItemNode, '$class'})):getNodeName(ProcessorActionItemNode)) =:= 0) of
                true ->
                (get({This, '$class'})):addProcessor(This, 'ProfileActionScriptOutputFactory':getInstance(ProcessorActionItemNode));
                false -> ok
            end
            end
        end, lists:seq(0, (get({NodeList, '$class'})):getLength(NodeList) - 1)).

new(Label) when (is_list(Label) orelse Label =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Label),
    This.

'$init'(This, Label) when (is_list(Label) orelse Label =:= undefined) ->
        'ProfileActionScriptItem':'$init'(This, Label),
        init_fields(This),
        (get({This, '$class'})):init(This).

init(This) ->
        (get({This, '$class'})):setProfileActionProcessorInterfaceVector(This, 'BasicArrayListD':new()),
        (get({This, '$class'})):setProfileActionConditionInterfaceVector(This, 'BasicArrayListD':new()),
        (fun(Target_N67838) -> (get({Target_N67838, '$class'})):add(Target_N67838, (get({This, '$class'})):getConditionJPopupMenu(This)) end)((get({This, '$class'})):getJPopupMenu(This)),
        (fun(Target_N67875) -> (get({Target_N67875, '$class'})):add(Target_N67875, (get({This, '$class'})):getInputJPopupMenu(This)) end)((get({This, '$class'})):getJPopupMenu(This)),
        (fun(Target_N67912) -> (get({Target_N67912, '$class'})):add(Target_N67912, (get({This, '$class'})):getOutputJPopupMenu(This)) end)((get({This, '$class'})):getJPopupMenu(This)).

getConditionJPopupMenu(This) ->
        JMenu = 'JMenu':new(get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_CONDITION'))),
        JMenuItemColorAt = 'JMenuItem':new(get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_COLOR_AT'))),
        JMenuItemAlways = 'JMenuItem':new(get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_ALWAYS'))),
        JMenuItemTimeInterval = 'JMenuItem':new(get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_TIME_INTERVAL'))),
        (get({JMenuItemColorAt, '$class'})):addActionListener(JMenuItemColorAt, This),
        (get({JMenuItemAlways, '$class'})):addActionListener(JMenuItemAlways, This),
        (get({JMenuItemTimeInterval, '$class'})):addActionListener(JMenuItemTimeInterval, This),
        (get({JMenu, '$class'})):add(JMenu, JMenuItemColorAt),
        (get({JMenu, '$class'})):add(JMenu, JMenuItemAlways),
        (get({JMenu, '$class'})):add(JMenu, JMenuItemTimeInterval),
        JMenu.

getInputJPopupMenu(This) ->
        JMenu = 'JMenu':new(get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_INPUT'))),
        JMenuItemKey = 'JMenuItem':new(get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_KEY_INPUT'))),
        JMenuItemMouse = 'JMenuItem':new(get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_MOUSE_INPUT'))),
        JMenuItemJoystick = 'JMenuItem':new(get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_JOYSTICK_INPUT'))),
        (get({JMenuItemKey, '$class'})):addActionListener(JMenuItemKey, This),
        (get({JMenuItemMouse, '$class'})):addActionListener(JMenuItemMouse, This),
        (get({JMenuItemJoystick, '$class'})):addActionListener(JMenuItemJoystick, This),
        (get({JMenu, '$class'})):add(JMenu, JMenuItemKey),
        (get({JMenu, '$class'})):add(JMenu, JMenuItemMouse),
        (get({JMenu, '$class'})):add(JMenu, JMenuItemJoystick),
        JMenu.

getOutputJPopupMenu(This) ->
        JMenu = 'JMenu':new(get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_OUTPUT'))),
        JMenuItemImage = 'JMenuItem':new(get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_IMAGE_OUTPUT'))),
        (get({JMenuItemImage, '$class'})):addActionListener(JMenuItemImage, This),
        (get({JMenu, '$class'})):add(JMenu, JMenuItemImage),
        JMenu.

addProcessor(This, ProfileActionProcessorInterface) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "addInput"),
        (fun(Target_N69051) -> (get({Target_N69051, '$class'})):add(Target_N69051, ProfileActionProcessorInterface) end)((get({This, '$class'})):getProfileActionProcessorInterfaceVector(This)),
        (get({This, '$class'})):add(This, ProfileActionProcessorInterface).

removeProcessor(This, ProfileActionProcessorInterface) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "removeInput"),
        (fun(Target_N69208) -> (get({Target_N69208, '$class'})):remove(Target_N69208, ProfileActionProcessorInterface) end)((get({This, '$class'})):getProfileActionProcessorInterfaceVector(This)),
        (get({This, '$class'})):remove(This, ProfileActionProcessorInterface).

removeCondition(This, ProfileActionScriptNodeInterface) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "removeCondition"),
        (fun(Target_N69365) -> (get({Target_N69365, '$class'})):remove(Target_N69365, ProfileActionScriptNodeInterface) end)((get({This, '$class'})):getProfileActionConditionInterfaceVector(This)),
        (get({This, '$class'})):remove(This, ProfileActionScriptNodeInterface).

addCondition(This, ProfileActionScriptNodeInterface) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "addCondition"),
        (fun(Target_N69522) -> (get({Target_N69522, '$class'})):add(Target_N69522, ProfileActionScriptNodeInterface) end)((get({This, '$class'})):getProfileActionConditionInterfaceVector(This)),
        (get({This, '$class'})):add(This, ProfileActionScriptNodeInterface).

% throws Exception
toXmlNode(This, Document) ->
        Node = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('GenericProfileActionScriptConditionData', 'NAME'))),
        ProfileActionConditionInterfaceVector = (get({This, '$class'})):getProfileActionConditionInterfaceVector(This),
        Size = (get({ProfileActionConditionInterfaceVector, '$class'})):size(ProfileActionConditionInterfaceVector),
        lists:foreach(fun(Index) ->
            ProfileActionConditionInterface = (get({ProfileActionConditionInterfaceVector, '$class'})):get(ProfileActionConditionInterfaceVector, Index),
            (get({Node, '$class'})):appendChild(Node, (get({ProfileActionConditionInterface, '$class'})):toXmlNode(ProfileActionConditionInterface, Document))
        end, lists:seq(0, Size - 1)),
        ProfileActionProcessorInterfaceVector = (get({This, '$class'})):getProfileActionProcessorInterfaceVector(This),
        Size2 = (get({ProfileActionProcessorInterfaceVector, '$class'})):size(ProfileActionProcessorInterfaceVector),
        lists:foreach(fun(Index) ->
            ProfileActionProcessorInterface = (get({ProfileActionProcessorInterfaceVector, '$class'})):get(ProfileActionProcessorInterfaceVector, Index),
            (get({Node, '$class'})):appendChild(Node, (get({ProfileActionProcessorInterface, '$class'})):toXmlNode(ProfileActionProcessorInterface, Document))
        end, lists:seq(0, Size2 - 1)),
        Node.

getProfileActionConditionInterfaceVector(This) ->
        get({This, profileActionConditionInterfaceVector}).

setProfileActionConditionInterfaceVector(This, ProfileActionConditionInterfaceVector) ->
        put({This, profileActionConditionInterfaceVector}, ProfileActionConditionInterfaceVector).

actionPerformed(This, ActionEvent) ->
        try
            'ProfileActionScriptItem':actionPerformed(This, ActionEvent),
            case ((fun(Target_N70480) -> (get({Target_N70480, '$class'})):compareTo(Target_N70480, get(allbinary_java:static_key('ProfileActionScriptItem', 'DELETE'))) end)((get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                case allbinary_java:instance_of((get({This, '$class'})):getParent(This), 'ProfileActionScriptNodeInterface') of
                    true ->
                    ProfileActionScriptNodeInterface = (get({This, '$class'})):getParent(This),
                    (get({ProfileActionScriptNodeInterface, '$class'})):removeCondition(ProfileActionScriptNodeInterface, This),
                    (fun(Target_N71235) -> (get({Target_N71235, '$class'})):updateJTree(Target_N71235) end)((fun(Target_N71242) -> (get({Target_N71242, '$class'})):getJTreeInterface(Target_N71242) end)('JTreeInterfaceFactory':getInstance()));
                    false -> ok
                end;
                false ->
                case ((fun(Target_N70527) -> (get({Target_N70527, '$class'})):compareTo(Target_N70527, get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_COLOR_AT'))) end)((get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                (get({This, '$class'})):addCondition(This, 'ColorAtActionScriptCondition':new()),
                (get({This, '$class'})):updateTree(This);
                false ->
                case ((fun(Target_N70574) -> (get({Target_N70574, '$class'})):compareTo(Target_N70574, get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_ALWAYS'))) end)((get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                (get({This, '$class'})):addCondition(This, 'AlwaysActionScriptCondition':new()),
                (get({This, '$class'})):updateTree(This);
                false ->
                case ((fun(Target_N70621) -> (get({Target_N70621, '$class'})):compareTo(Target_N70621, get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_TIME_INTERVAL'))) end)((get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                (get({This, '$class'})):addCondition(This, 'TimeIntervalActionScriptCondition':new()),
                (get({This, '$class'})):updateTree(This);
                false ->
                case ((fun(Target_N70668) -> (get({Target_N70668, '$class'})):compareTo(Target_N70668, get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_KEY_INPUT'))) end)((get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                (get({This, '$class'})):addProcessor(This, 'KeyboardActionScriptInput':new()),
                (get({This, '$class'})):updateTree(This);
                false ->
                case ((fun(Target_N70715) -> (get({Target_N70715, '$class'})):compareTo(Target_N70715, get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_MOUSE_INPUT'))) end)((get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                (get({This, '$class'})):addProcessor(This, 'MouseActionScriptInput':new()),
                (get({This, '$class'})):updateTree(This);
                false ->
                case ((fun(Target_N70762) -> (get({Target_N70762, '$class'})):compareTo(Target_N70762, get(allbinary_java:static_key('ProfileActionScriptItem', 'NEW_IMAGE_OUTPUT'))) end)((get({ActionEvent, '$class'})):getActionCommand(ActionEvent)) =:= 0) of
                true ->
                (get({This, '$class'})):addProcessor(This, 'ImageActionScriptOutput':new()),
                (get({This, '$class'})):updateTree(This);
                false -> ok
            end
            end
            end
            end
            end
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Error", This, "actionPerformed", E)
        end.

getProfileActionProcessorInterfaceVector(This) ->
        get({This, profileActionProcessorInterfaceVector}).

setProfileActionProcessorInterfaceVector(This, ProfileActionProcessorInterfaceVector) ->
        put({This, profileActionProcessorInterfaceVector}, ProfileActionProcessorInterfaceVector).

updateTree(This) ->
        (fun(Target_N71519) -> (get({Target_N71519, '$class'})):updateJTree(Target_N71519) end)((fun(Target_N71526) -> (get({Target_N71526, '$class'})):getJTreeInterface(Target_N71526) end)('JTreeInterfaceFactory':getInstance())),
        TreePath = 'TreePath':new(This),
        (fun(Target_N71600) -> (get({Target_N71600, '$class'})):expandPath(Target_N71600, TreePath) end)((fun(Target_N71607) -> (get({Target_N71607, '$class'})):getActionScriptJTree(Target_N71607) end)((fun(Target_N71614) -> (get({Target_N71614, '$class'})):getJTreeInterface(Target_N71614) end)('JTreeInterfaceFactory':getInstance()))).

% throws Exception
shouldProcess(This, Frame) ->
        try
        ProfileActionConditionInterfaceVector = (get({This, '$class'})):getProfileActionConditionInterfaceVector(This),
        Size = (get({ProfileActionConditionInterfaceVector, '$class'})):size(ProfileActionConditionInterfaceVector),
        lists:foreach(fun(Index) ->
            ProfileActionScriptConditionInterface = (get({ProfileActionConditionInterfaceVector, '$class'})):get(ProfileActionConditionInterfaceVector, Index),
            case (not (get({ProfileActionScriptConditionInterface, '$class'})):shouldProcess(ProfileActionScriptConditionInterface, Frame)) of
                true ->
                throw({'$return', false});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
process(This, Frame) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N72047) -> (get({Target_N72047, '$class'})):toString(Target_N72047) end)((fun(Target_N72054) -> (get({Target_N72054, '$class'})):append(Target_N72054, " inputs") end)((fun(Target_N72061) -> (get({Target_N72061, '$class'})):appendint(Target_N72061, (fun(Target_N72097) -> (get({Target_N72097, '$class'})):size(Target_N72097) end)((get({This, '$class'})):getProfileActionProcessorInterfaceVector(This))) end)((fun(Target_N72068) -> (get({Target_N72068, '$class'})):append(Target_N72068, "Start - Processing ") end)('StringMaker':new())))), This, get({get({This, commonStrings}), 'PROCESS'})),
        ProfileActionProcessorInterfaceVector = (get({This, '$class'})):getProfileActionProcessorInterfaceVector(This),
        Size = (get({ProfileActionProcessorInterfaceVector, '$class'})):size(ProfileActionProcessorInterfaceVector),
        lists:foreach(fun(Index) ->
            ProfileActionScriptProcessorInterface = (get({ProfileActionProcessorInterfaceVector, '$class'})):get(ProfileActionProcessorInterfaceVector, Index),
            (get({ProfileActionScriptProcessorInterface, '$class'})):process(ProfileActionScriptProcessorInterface, Frame)
        end, lists:seq(0, Size - 1)).

