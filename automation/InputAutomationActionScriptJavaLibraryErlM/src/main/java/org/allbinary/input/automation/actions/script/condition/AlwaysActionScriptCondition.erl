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
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('AlwaysActionScriptCondition').
-allbinary_package('org.allbinary.input.automation.actions.script.condition').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AlwaysActionScriptConditionInterface
-allbinary_super(['BasicProfileActionScriptCondition']).
-allbinary_implements(['AlwaysActionScriptConditionInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicProfileActionScriptCondition', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "Always On/Off"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, alwaysActionScriptConditionJPanel, undefined),
    allbinary_java:init_field(This, isOn, false),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
        'BasicProfileActionScriptCondition':'$init'(This, erlang:get(allbinary_java:static_key('AlwaysActionScriptCondition', 'NAME')), Node),
        init_fields(This),
        ActionNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('AlwaysActionScriptConditionData', 'NAME')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        case (ActionNode =/= undefined) of
            true ->
            NodeList = (erlang:get({ActionNode, '$class'})):getChildNodes(ActionNode),
            lists:foreach(fun(Index) ->
                ChildNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
                case ((fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):compareTo(Target_N66312, erlang:get(allbinary_java:static_key('AlwaysActionScriptConditionData', 'IS_ON'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    BooleanString = 'DomNodeHelper':getTextNodeValue(ChildNode),
                    (erlang:get({This, '$class'})):setIsOn(This, (erlang:get({BooleanString, '$class'})):booleanValue(BooleanString));
                    false ->
                    erlang:error({'Exception', "Action Script Condition Unknown Node"})
                end
            end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1));
            false ->
            erlang:error({'Exception', "Action Script Condition Node Null"})
        end,
        (erlang:get({This, '$class'})):init(This).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'BasicProfileActionScriptCondition':'$init'(This, erlang:get(allbinary_java:static_key('AlwaysActionScriptCondition', 'NAME'))),
        init_fields(This),
        (erlang:get({This, '$class'})):init(This).

init(This) ->
        erlang:put({This, alwaysActionScriptConditionJPanel}, 'AlwaysActionScriptConditionJPanel':new(This)).

isIsOn(This) ->
        erlang:get({This, isOn}).

setIsOn(This, IsOn) when is_boolean(IsOn) ->
        erlang:put({This, isOn}, IsOn);
setIsOn(This, Argument1) ->
    'BasicProfileActionScriptCondition':setIsOn(This, Argument1).

showDialog(This) ->
        (fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):setVisible(Target_N66883, true) end)((fun(Target_N66890) -> (erlang:get({Target_N66890, '$class'})):getAlwaysActionJDialog(Target_N66890) end)(erlang:get({This, alwaysActionScriptConditionJPanel}))).

toHashMap(This) ->
        HashMap = (fun(Target_N66954) -> (erlang:get({Target_N66954, '$class'})):createHashMap(Target_N66954) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('AlwaysActionScriptConditionData', 'IS_ON')), allbinary_java:to_string((erlang:get({This, '$class'})):isIsOn(This))),
        (fun(Target_N67066) -> (erlang:get({Target_N67066, '$class'})):putF(Target_N67066, allbinary_java:string_concat(["HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toHashMap()") end)(erlang:get({This, logUtil})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'BasicProfileActionScriptCondition':toXmlNode(This, Document),
        (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNodeWithValueNodes(Document, erlang:get(allbinary_java:static_key('AlwaysActionScriptConditionData', 'NAME')), (erlang:get({This, '$class'})):toHashMap(This))),
        Node.

% throws Exception
shouldProcess(This, Frame) ->
        try
        case (erlang:get({This, '$class'})):isIsOn(This) of
            true ->
            throw({'$return', 'BasicProfileActionScriptCondition':shouldProcess(This, Frame)});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

log(This) ->
        (fun(Target_N67478) -> (erlang:get({Target_N67478, '$class'})):putF(Target_N67478, allbinary_java:string_concat(["Is On: ", (erlang:get({This, '$class'})):isIsOn(This)]), This, "log") end)(erlang:get({This, logUtil})).

