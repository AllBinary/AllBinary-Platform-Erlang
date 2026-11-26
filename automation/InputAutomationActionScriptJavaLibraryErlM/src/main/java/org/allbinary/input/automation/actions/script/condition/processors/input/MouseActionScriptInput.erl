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
% package org.allbinary.input.automation.actions.script.condition.processors.input
% import java.awt.Point
% import java.awt.event.InputEvent
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.string.StringMaker
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('MouseActionScriptInput').
-allbinary_package('org.allbinary.input.automation.actions.script.condition.processors.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MouseActionScriptInputInterface
-allbinary_super(['BasicProfileActionScriptInput']).
-allbinary_implements(['MouseActionScriptInputInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicProfileActionScriptInput', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "Mouse"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, point, undefined),
    allbinary_java:init_field(This, buttons, 0),
    allbinary_java:init_field(This, mouseActionScriptInputJPanel, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
        'BasicProfileActionScriptInput':'$init'(This, erlang:get(allbinary_java:static_key('MouseActionScriptInput', 'NAME')), Node),
        init_fields(This),
        (fun(Target_N66209) -> (erlang:get({Target_N66209, '$class'})):putF(Target_N66209, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, point}, 'Point':new()),
        ActionNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('MouseActionScriptInputData', 'NAME')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        case (ActionNode =/= undefined) of
            true ->
            NodeList = (erlang:get({ActionNode, '$class'})):getChildNodes(ActionNode),
            lists:foreach(fun(Index) ->
                ChildNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
                case ((fun(Target_N66549) -> (erlang:get({Target_N66549, '$class'})):compareTo(Target_N66549, erlang:get(allbinary_java:static_key('MouseActionScriptInputData', 'BUTTONS'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    Buttons = 'DomNodeHelper':getTextNodeValue(ChildNode),
                    (erlang:get({This, '$class'})):setButtonClicks(This, (fun(Target_N67236) -> (erlang:get({Target_N67236, '$class'})):intValue(Target_N67236) end)(allbinary_java:to_string(Buttons)));
                    false ->
                    case ((fun(Target_N66604) -> (erlang:get({Target_N66604, '$class'})):compareTo(Target_N66604, erlang:get(allbinary_java:static_key('MouseActionScriptInputData', 'MOVE'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    MouseXNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('MouseActionScriptInputData', 'MOVE_X')), (erlang:get({ChildNode, '$class'})):getChildNodes(ChildNode)),
                    MouseXString = 'DomNodeHelper':getTextNodeValue(MouseXNode),
                    MouseXInteger = allbinary_java:to_string(MouseXString),
                    MouseYNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('MouseActionScriptInputData', 'MOVE_Y')), (erlang:get({ChildNode, '$class'})):getChildNodes(ChildNode)),
                    MouseYString = 'DomNodeHelper':getTextNodeValue(MouseYNode),
                    MouseYInteger = allbinary_java:to_string(MouseYString),
                    NewPoint = 'Point':new((erlang:get({MouseXInteger, '$class'})):intValue(MouseXInteger), (erlang:get({MouseYInteger, '$class'})):intValue(MouseYInteger)),
                    (erlang:get({This, '$class'})):setPoint(This, NewPoint);
                    false ->
                    erlang:error({'Exception', "Action Script Input Unknown Node"})
                end
                end
            end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1));
            false ->
            erlang:error({'Exception', "Action Script Input Node Null"})
        end,
        (erlang:get({This, '$class'})):setAllowsChildren(This, false),
        erlang:put({This, mouseActionScriptInputJPanel}, 'MouseActionScriptInputJPanel':new(This)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'BasicProfileActionScriptInput':'$init'(This, erlang:get(allbinary_java:static_key('MouseActionScriptInput', 'NAME'))),
        init_fields(This),
        erlang:put({This, point}, 'Point':new()),
        (erlang:get({This, '$class'})):setAllowsChildren(This, false),
        erlang:put({This, mouseActionScriptInputJPanel}, 'MouseActionScriptInputJPanel':new(This)).

setPoint(This, Point) ->
        erlang:put({This, point}, Point).

getPoint(This) ->
        erlang:get({This, point}).

getButtonClicks(This) ->
        erlang:get({This, buttons}).

setButtonClicks(This, Buttons) when is_integer(Buttons) ->
        erlang:put({This, buttons}, Buttons);
setButtonClicks(This, Argument1) ->
    'BasicProfileActionScriptInput':setButtonClicks(This, Argument1).

showDialog(This) ->
        (fun(Target_N67839) -> (erlang:get({Target_N67839, '$class'})):setVisible(Target_N67839, true) end)((fun(Target_N67846) -> (erlang:get({Target_N67846, '$class'})):getMouseActionJDialog(Target_N67846) end)(erlang:get({This, mouseActionScriptInputJPanel}))).

toHashMap(This) ->
        HashMap = (fun(Target_N67910) -> (erlang:get({Target_N67910, '$class'})):createHashMap(Target_N67910) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('MouseActionScriptInputData', 'BUTTONS')), allbinary_java:to_string((erlang:get({This, '$class'})):getButtonClicks(This))),
        (fun(Target_N68026) -> (erlang:get({Target_N68026, '$class'})):putF(Target_N68026, allbinary_java:string_concat(["HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toHashMap()") end)(erlang:get({This, logUtil})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'BasicProfileActionScriptInput':toXmlNode(This, Document),
        MouseNode = 'ModDomHelper':createNodeWithValueNodes(Document, erlang:get(allbinary_java:static_key('MouseActionScriptInputData', 'NAME')), (erlang:get({This, '$class'})):toHashMap(This)),
        (erlang:get({Node, '$class'})):appendChild(Node, MouseNode),
        HashMap = (fun(Target_N68295) -> (erlang:get({Target_N68295, '$class'})):createHashMap(Target_N68295) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('MouseActionScriptInputData', 'MOVE_X')), allbinary_java:to_string(erlang:get({(erlang:get({This, '$class'})):getPoint(This), x}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('MouseActionScriptInputData', 'MOVE_Y')), allbinary_java:to_string(erlang:get({(erlang:get({This, '$class'})):getPoint(This), y}))),
        (erlang:get({MouseNode, '$class'})):appendChild(MouseNode, 'ModDomHelper':createNodeWithValueNodes(Document, erlang:get(allbinary_java:static_key('MouseActionScriptInputData', 'MOVE')), HashMap)),
        Node.

% throws Exception
process(This, Frame) ->
        'MouseInputAutomationProcessor':process(This).

log(This) ->
        ButtonStringBuffer = 'StringMaker':new(),
        (erlang:get({ButtonStringBuffer, '$class'})):append(ButtonStringBuffer, "1: "),
        BooleanFactory = 'BooleanFactory':getInstance(),
        case ((((erlang:get({This, '$class'})):getButtonClicks(This) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) =/= 0) of
            true ->
            (erlang:get({ButtonStringBuffer, '$class'})):append(ButtonStringBuffer, erlang:get({BooleanFactory, 'TRUE_STRING'}));
            false ->
            (erlang:get({ButtonStringBuffer, '$class'})):append(ButtonStringBuffer, erlang:get({BooleanFactory, 'FALSE_STRING'}))
        end,
        (erlang:get({ButtonStringBuffer, '$class'})):append(ButtonStringBuffer, " 2: "),
        case ((((erlang:get({This, '$class'})):getButtonClicks(This) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) =/= 0) of
            true ->
            (erlang:get({ButtonStringBuffer, '$class'})):append(ButtonStringBuffer, erlang:get({BooleanFactory, 'TRUE_STRING'}));
            false ->
            (erlang:get({ButtonStringBuffer, '$class'})):append(ButtonStringBuffer, erlang:get({BooleanFactory, 'FALSE_STRING'}))
        end,
        (erlang:get({ButtonStringBuffer, '$class'})):append(ButtonStringBuffer, " 3: "),
        case ((((erlang:get({This, '$class'})):getButtonClicks(This) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON3_MASK')))) =/= 0) of
            true ->
            (erlang:get({ButtonStringBuffer, '$class'})):append(ButtonStringBuffer, erlang:get({BooleanFactory, 'TRUE_STRING'}));
            false ->
            (erlang:get({ButtonStringBuffer, '$class'})):append(ButtonStringBuffer, erlang:get({BooleanFactory, 'FALSE_STRING'}))
        end,
        (fun(Target_N69314) -> (erlang:get({Target_N69314, '$class'})):putF(Target_N69314, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Input Type: ", (fun(Target_N69358) -> (erlang:get({Target_N69358, '$class'})):getName(Target_N69358) end)((erlang:get({This, '$class'})):getInputRobotInterface(This))]), " Point: "]), (erlang:get({This, '$class'})):getPoint(This)]), " Buttons Clicked: "]), (erlang:get({ButtonStringBuffer, '$class'})):toString(ButtonStringBuffer)]), This, "log") end)(erlang:get({This, logUtil})).

