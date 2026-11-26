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
% import org.allbinary.time.TimeDelayHelper
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('TimeIntervalActionScriptCondition').
-allbinary_package('org.allbinary.input.automation.actions.script.condition').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TimeIntervalActionScriptConditionInterface
-allbinary_super(['BasicProfileActionScriptCondition']).
-allbinary_implements(['TimeIntervalActionScriptConditionInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicProfileActionScriptCondition', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "Time Interval"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, timeIntervalActionScriptConditionJPanel, undefined),
    allbinary_java:init_field(This, timeHelper, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
        'BasicProfileActionScriptCondition':'$init'(This, erlang:get(allbinary_java:static_key('TimeIntervalActionScriptCondition', 'NAME')), Node),
        init_fields(This),
        ActionNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('TimeIntervalActionScriptConditionData', 'NAME')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        case (ActionNode =/= undefined) of
            true ->
            NodeList = (erlang:get({ActionNode, '$class'})):getChildNodes(ActionNode),
            lists:foreach(fun(Index) ->
                ChildNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
                case ((fun(Target_N66341) -> (erlang:get({Target_N66341, '$class'})):compareTo(Target_N66341, erlang:get(allbinary_java:static_key('TimeIntervalActionScriptConditionData', 'TIME'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    Interval = 'DomNodeHelper':getTextNodeValue(ChildNode),
                    (erlang:get({This, '$class'})):setTimeDelayHelper(This, 'TimeDelayHelper':new(allbinary_java:to_string(Interval)));
                    false ->
                    erlang:error({'Exception', "Time Interval Action Script Condition Unknown Node"})
                end
            end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1));
            false ->
            erlang:error({'Exception', "Time Interval Action Script Condition Node Null"})
        end,
        (erlang:get({This, '$class'})):init(This).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'BasicProfileActionScriptCondition':'$init'(This, erlang:get(allbinary_java:static_key('TimeIntervalActionScriptCondition', 'NAME'))),
        init_fields(This),
        (erlang:get({This, '$class'})):setTimeDelayHelper(This, 'TimeDelayHelper':new(0)),
        (erlang:get({This, '$class'})):init(This).

init(This) ->
        erlang:put({This, timeIntervalActionScriptConditionJPanel}, 'TimeIntervalActionScriptConditionJPanel':new(This)).

showDialog(This) ->
        (fun(Target_N66850) -> (erlang:get({Target_N66850, '$class'})):setVisible(Target_N66850, true) end)((fun(Target_N66857) -> (erlang:get({Target_N66857, '$class'})):getTimeIntervalActionJDialog(Target_N66857) end)(erlang:get({This, timeIntervalActionScriptConditionJPanel}))).

toHashMap(This) ->
        HashMap = (fun(Target_N66921) -> (erlang:get({Target_N66921, '$class'})):createHashMap(Target_N66921) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('TimeIntervalActionScriptConditionData', 'TIME')), allbinary_java:to_string(erlang:get({erlang:get({This, timeHelper}), delay}))),
        (fun(Target_N67041) -> (erlang:get({Target_N67041, '$class'})):putF(Target_N67041, allbinary_java:string_concat(["HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toHashMap()") end)(erlang:get({This, logUtil})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'BasicProfileActionScriptCondition':toXmlNode(This, Document),
        (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNodeWithValueNodes(Document, erlang:get(allbinary_java:static_key('TimeIntervalActionScriptConditionData', 'NAME')), (erlang:get({This, '$class'})):toHashMap(This))),
        Node.

log(This) ->
        (fun(Target_N67340) -> (erlang:get({Target_N67340, '$class'})):putF(Target_N67340, allbinary_java:string_concat(["Time Interval: ", erlang:get({erlang:get({This, timeHelper}), delay})]), This, "log") end)(erlang:get({This, logUtil})).

getTimeDelayHelper(This) ->
        erlang:get({This, timeHelper}).

setTimeDelayHelper(This, TimeHelper) ->
        erlang:put({This, timeHelper}, TimeHelper).

% throws Exception
shouldProcess(This, Frame) ->
        try
        TimeHelper = (erlang:get({This, '$class'})):getTimeDelayHelper(This),
        case (erlang:get({TimeHelper, '$class'})):isTimeTNT(TimeHelper) of
            true ->
            (erlang:get({TimeHelper, '$class'})):setStartTimeTNT(TimeHelper),
            throw({'$return', 'BasicProfileActionScriptCondition':shouldProcess(This, Frame)});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

