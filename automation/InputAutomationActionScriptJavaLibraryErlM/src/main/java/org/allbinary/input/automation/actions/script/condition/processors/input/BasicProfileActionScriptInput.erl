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
% import java.util.HashMap
% import java.util.Iterator
% import java.util.Set
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor
% import org.allbinary.input.automation.robot.InputRobotFactory
% import org.allbinary.input.automation.robot.InputRobotInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.ABHashtable
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('BasicProfileActionScriptInput').
-allbinary_package('org.allbinary.input.automation.actions.script.condition.processors.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ProfileActionScriptInputInterface
-allbinary_super(['BasicProfileActionScriptProcessor']).
-allbinary_implements(['ProfileActionScriptInputInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicProfileActionScriptProcessor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, inputRobotInterface, undefined),
    allbinary_java:init_field(This, time, 0),
    ok.


new(Label, Node) when (is_list(Label) orelse Label =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, Node),
    This.

'$init'(This, Label, Node) when (is_list(Label) orelse Label =:= undefined) ->
        'BasicProfileActionScriptProcessor':'$init'(This, Label, Node),
        init_fields(This),
        (fun(Target_N66251) -> (erlang:get({Target_N66251, '$class'})):putF(Target_N66251, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'START'}), Label]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        ActionNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('GenericProfileActionScriptInputData', 'TYPE')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        InputTypeString = 'DomNodeHelper':getTextNodeValue(ActionNode),
        TimeNode = 'DomSearchHelper':getNodeNoThrow(erlang:get(allbinary_java:static_key('GenericProfileActionScriptInputData', 'DELAY')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        case (TimeNode =/= undefined) of
            true ->
            DelayString = 'DomNodeHelper':getTextNodeValue(TimeNode),
            (erlang:get({This, '$class'})):setTime(This, (fun(Target_N66688) -> (erlang:get({Target_N66688, '$class'})):intValue(Target_N66688) end)(allbinary_java:to_string(DelayString)));
            false ->
            (erlang:get({This, '$class'})):setTime(This, 0)
        end,
        (erlang:get({This, '$class'})):setInputRobotInterface(This, (fun(Target_N66744) -> (erlang:get({Target_N66744, '$class'})):get(Target_N66744, InputTypeString) end)('InputRobotFactory':getInstance())).

new(Label) when (is_list(Label) orelse Label =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label),
    This.

'$init'(This, Label) when (is_list(Label) orelse Label =:= undefined) ->
        'BasicProfileActionScriptProcessor':'$init'(This, Label),
        init_fields(This),
        (fun(Target_N66885) -> (erlang:get({Target_N66885, '$class'})):putF(Target_N66885, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'START'}), Label]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        InputRobotFactory = 'InputRobotFactory':getInstance(),
        Hashtable = (erlang:get({InputRobotFactory, '$class'})):get(InputRobotFactory),
        Set = (erlang:get({Hashtable, '$class'})):keySet(Hashtable),
        Iterator = (erlang:get({Set, '$class'})):iterator(Set),
        (erlang:get({This, '$class'})):setInputRobotInterface(This, (erlang:get({InputRobotFactory, '$class'})):get(InputRobotFactory, (erlang:get({Iterator, '$class'})):next(Iterator))),
        (erlang:get({This, '$class'})):setTime(This, 0).

getTime(This) ->
        erlang:get({This, time}).

setTime(This, Time) when is_integer(Time) ->
        erlang:put({This, time}, Time);
setTime(This, Argument1) ->
    'BasicProfileActionScriptProcessor':setTime(This, Argument1).

'BasicProfileActionScriptInput_toHashMap'(This) ->
        HashMap = (fun(Target_N67480) -> (erlang:get({Target_N67480, '$class'})):createHashMap(Target_N67480) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('GenericProfileActionScriptInputData', 'TYPE')), (fun(Target_N67556) -> (erlang:get({Target_N67556, '$class'})):getName(Target_N67556) end)((erlang:get({This, '$class'})):getInputRobotInterface(This))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('GenericProfileActionScriptInputData', 'DELAY')), allbinary_java:to_string((erlang:get({This, '$class'})):getTime(This))),
        (fun(Target_N67650) -> (erlang:get({Target_N67650, '$class'})):putF(Target_N67650, allbinary_java:string_concat(["HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toHashMap()") end)(erlang:get({This, logUtil})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'ModDomHelper':createNodeWithValueNodes(Document, erlang:get(allbinary_java:static_key('GenericProfileActionScriptInputData', 'NAME')), (erlang:get({This, '$class'})):'BasicProfileActionScriptInput_toHashMap'(This)),
        Node.

setInputRobotInterface(This, InputRobotInterface) ->
        erlang:put({This, inputRobotInterface}, InputRobotInterface).

getInputRobotInterface(This) ->
        erlang:get({This, inputRobotInterface}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'BasicProfileActionScriptProcessor':toString(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Input Type: "),
        case ((erlang:get({This, '$class'})):getInputRobotInterface(This) =/= undefined) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68224) -> (erlang:get({Target_N68224, '$class'})):getName(Target_N68224) end)((erlang:get({This, '$class'})):getInputRobotInterface(This)));
            false ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}))
        end,
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Time: "),
        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, (erlang:get({This, '$class'})):getTime(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

