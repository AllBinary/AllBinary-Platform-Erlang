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
% import java.awt.event.KeyEvent
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.input.KeySingletonFactory
% import org.allbinary.input.KeyUtil
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('KeyboardActionScriptInput').
-allbinary_package('org.allbinary.input.automation.actions.script.condition.processors.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements KeyboardActionScriptInputInterface
-allbinary_super(['BasicProfileActionScriptInput']).
-allbinary_implements(['KeyboardActionScriptInputInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicProfileActionScriptInput', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "Keyboard"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, keyArray}, array:from_list(['KeySingletonFactory':getInstance(erlang:get(allbinary_java:static_key('AwtKeyConstants', 'VK_0')))])),
    allbinary_java:init_field(This, keyboardActionScriptInputJPanel, undefined),
    allbinary_java:init_field(This, press, false),
    allbinary_java:init_field(This, release, false),
    allbinary_java:init_field(This, delayBetweenKeys, 0),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
        'BasicProfileActionScriptInput':'$init'(This, erlang:get(allbinary_java:static_key('KeyboardActionScriptInput', 'NAME')), Node),
        init_fields(This),
        (fun(Target_N66382) -> (erlang:get({Target_N66382, '$class'})):putF(Target_N66382, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        ActionNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('KeyboardActionScriptInputData', 'NAME')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        case (ActionNode =/= undefined) of
            true ->
            NodeList = (erlang:get({ActionNode, '$class'})):getChildNodes(ActionNode),
            Vector = 'BasicArrayListD':new(),
            lists:foreach(fun(Index) ->
                ChildNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
                case (fun(Target_N66725) -> (erlang:get({Target_N66725, '$class'})):startsWith(Target_N66725, erlang:get(allbinary_java:static_key('KeyboardActionScriptInputData', 'KEY'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) of
                    true ->
                    KeyString = 'DomNodeHelper':getTextNodeValue(ChildNode),
                    (erlang:get({Vector, '$class'})):add(Vector, allbinary_java:to_string(KeyString));
                    false ->
                    case ((fun(Target_N66775) -> (erlang:get({Target_N66775, '$class'})):compareTo(Target_N66775, erlang:get(allbinary_java:static_key('KeyboardActionScriptInputData', 'DELAY_BETWEEN_KEYS'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    Time = 'DomNodeHelper':getTextNodeValue(ChildNode),
                    (erlang:get({This, '$class'})):setDelayBetweenKeys(This, (fun(Target_N67251) -> (erlang:get({Target_N67251, '$class'})):intValue(Target_N67251) end)(allbinary_java:to_string(Time)));
                    false ->
                    case ((fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):compareTo(Target_N66830, erlang:get(allbinary_java:static_key('KeyboardActionScriptInputData', 'PRESS'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66347', value}, 'DomNodeHelper':getTextNodeValue(ChildNode)),
                    (erlang:get({This, '$class'})):setPress(This, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66347', value})));
                    false ->
                    case ((fun(Target_N66885) -> (erlang:get({Target_N66885, '$class'})):compareTo(Target_N66885, erlang:get(allbinary_java:static_key('KeyboardActionScriptInputData', 'RELEASE'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66347', value}, 'DomNodeHelper':getTextNodeValue(ChildNode)),
                    (erlang:get({This, '$class'})):setRelease(This, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66347', value})));
                    false ->
                    erlang:error({'Exception', "Action Script Input Unknown Node"})
                end
                end
                end
                end
            end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)),
            (erlang:get({This, '$class'})):setKeyArray(This, (erlang:get({Vector, '$class'})):toArrayType(Vector, array:new((erlang:get({Vector, '$class'})):size(Vector), {default, undefined})));
            false ->
            erlang:error({'Exception', "Action Script Input Node Null"})
        end,
        (erlang:get({This, '$class'})):setAllowsChildren(This, false),
        case ((not (erlang:get({This, '$class'})):isPress(This)) andalso (not (erlang:get({This, '$class'})):isRelease(This))) of
            true ->
            (erlang:get({This, '$class'})):setNormal(This);
            false -> ok
        end,
        erlang:put({This, keyboardActionScriptInputJPanel}, 'KeyboardActionScriptInputJPanel':new(This)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'BasicProfileActionScriptInput':'$init'(This, erlang:get(allbinary_java:static_key('KeyboardActionScriptInput', 'NAME'))),
        init_fields(This),
        case ((not (erlang:get({This, '$class'})):isPress(This)) andalso (not (erlang:get({This, '$class'})):isRelease(This))) of
            true ->
            (erlang:get({This, '$class'})):setNormal(This);
            false -> ok
        end,
        (erlang:get({This, '$class'})):setAllowsChildren(This, false),
        (erlang:get({This, '$class'})):setTime(This, 120),
        erlang:put({This, keyboardActionScriptInputJPanel}, 'KeyboardActionScriptInputJPanel':new(This)).

getDelayBetweenKeys(This) ->
        erlang:get({This, delayBetweenKeys}).

setDelayBetweenKeys(This, DelayBetweenKeys) when is_integer(DelayBetweenKeys) ->
        erlang:put({This, delayBetweenKeys}, DelayBetweenKeys);
setDelayBetweenKeys(This, Argument1) ->
    'BasicProfileActionScriptInput':setDelayBetweenKeys(This, Argument1).

isPress(This) ->
        erlang:get({This, press}).

setPress(This, Press) when is_boolean(Press) ->
        erlang:put({This, press}, Press);
setPress(This, Argument1) ->
    'BasicProfileActionScriptInput':setPress(This, Argument1).

isRelease(This) ->
        erlang:get({This, release}).

setRelease(This, Release) when is_boolean(Release) ->
        erlang:put({This, release}, Release);
setRelease(This, Argument1) ->
    'BasicProfileActionScriptInput':setRelease(This, Argument1).

isNormal(This) ->
        ((erlang:get({This, '$class'})):isRelease(This) andalso (erlang:get({This, '$class'})):isPress(This)).

setNormal(This) ->
        (erlang:get({This, '$class'})):setPress(This, true),
        (erlang:get({This, '$class'})):setRelease(This, true).

getKeyArray(This) ->
        erlang:get({This, keyArray}).

setKeyArray(This, KeyArray) when (is_tuple(KeyArray) orelse KeyArray =:= undefined) ->
        case (KeyArray =/= undefined) of
            true ->
            (fun(Target_N68468) -> (erlang:get({Target_N68468, '$class'})):putF(Target_N68468, (erlang:get({'CommonLabels':getInstance(), 'START'}) + array:size(KeyArray)), This, "setKeyArray") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, keyArray}, KeyArray);
setKeyArray(This, Argument1) ->
    'BasicProfileActionScriptInput':setKeyArray(This, Argument1).

showDialog(This) ->
        (fun(Target_N68625) -> (erlang:get({Target_N68625, '$class'})):setVisible(Target_N68625, true) end)((fun(Target_N68632) -> (erlang:get({Target_N68632, '$class'})):getKeyActionJDialog(Target_N68632) end)(erlang:get({This, keyboardActionScriptInputJPanel}))).

getText(IntegerArray) when (is_tuple(IntegerArray) orelse IntegerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68931', index}, 0),
        StringBuffer = 'StringMaker':new(),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N68931', index}) < array:size(IntegerArray)) of true ->
            NextInteger = array:get(erlang:get({local, ?MODULE, 'N68931', index}), IntegerArray),
            case 'KeyUtil':isNormallyDisplayed(NextInteger) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'KeyEvent':getKeyText(NextInteger));
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["&#", NextInteger]), ";"]))
            end,
            erlang:put({local, ?MODULE, 'N68931', index}, erlang:get({local, ?MODULE, 'N68931', index}) + 1),
            Loop();
        false -> ok end end)(),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer);
getText(This) ->
        (erlang:get({This, '$class'})):getText(This, (erlang:get({This, '$class'})):getKeyArray(This)).

setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        (fun(Target_N68747) -> (erlang:get({Target_N68747, '$class'})):putF(Target_N68747, allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'START'}), Text]), This, "setText") end)(erlang:get({This, logUtil})),
        IntegerArray = (erlang:get({This, '$class'})):integerArrayValue(This, Text),
        (erlang:get({This, '$class'})):setKeyArray(This, IntegerArray);
setText(This, Argument1) ->
    'BasicProfileActionScriptInput':setText(This, Argument1).


integerArrayValue(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        (fun(Target_N69335) -> (erlang:get({Target_N69335, '$class'})):putF(Target_N69335, allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'START'}), Text]), This, "integerArrayValue") end)(erlang:get({This, logUtil})),
        Vector = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N69324', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N69324', index}) < string:length(Text)) of true ->
            try
            AChar = lists:nth((erlang:get({local, ?MODULE, 'N69324', index})) + 1, Text),
            case (AChar =:= $&) of
                true ->
                case (lists:nth(((erlang:get({local, ?MODULE, 'N69324', index}) + 1)) + 1, Text) =:= $#) of
                    true ->
                    EndIndex = (erlang:get({Text, '$class'})):indexOf(Text, $;, (erlang:get({local, ?MODULE, 'N69324', index}) + 1)),
                    case (EndIndex =/= (-1)) of
                        true ->
                        NextCharString = string:slice(Text, (erlang:get({local, ?MODULE, 'N69324', index}) + 2), (EndIndex) - ((erlang:get({local, ?MODULE, 'N69324', index}) + 2))),
                        (fun(Target_N69771) -> (erlang:get({Target_N69771, '$class'})):putF(Target_N69771, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'NEXT'}), " Char String: "]), NextCharString]), This, "integerArrayValue") end)(erlang:get({This, logUtil})),
                        (erlang:get({Vector, '$class'})):add(Vector, allbinary_java:to_string(string:slice(NextCharString, erlang:get({local, ?MODULE, 'N69324', index}), (string:length(NextCharString)) - (erlang:get({local, ?MODULE, 'N69324', index}))))),
                        erlang:put({local, ?MODULE, 'N69324', index}, ((erlang:get({local, ?MODULE, 'N69324', index}) + string:length(NextCharString)) + 3)),
                        throw('$continue');
                        false -> ok
                    end;
                    false -> ok
                end;
                false -> ok
            end,
            (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N70019) -> (erlang:get({Target_N70019, '$class'})):get(Target_N70019, allbinary_java:to_string(AChar)) end)('KeySingletonFactory':getHashtable())),
            erlang:put({local, ?MODULE, 'N69324', index}, erlang:get({local, ?MODULE, 'N69324', index}) + 1)
            catch throw:'$continue' -> ok end,
            Loop();
        false -> ok end end)(),
        IntegerArray = (erlang:get({Vector, '$class'})):toArrayType(Vector, array:new((erlang:get({Vector, '$class'})):size(Vector), {default, undefined})),
        IntegerArray;
integerArrayValue(This, Argument1) ->
    'BasicProfileActionScriptInput':integerArrayValue(This, Argument1).

toHashMap(This) ->
        HashMap = (fun(Target_N70306) -> (erlang:get({Target_N70306, '$class'})):createHashMap(Target_N70306) end)('StdUtil':getInstance()),
        lists:foreach(fun(Index) ->
            (erlang:get({HashMap, '$class'})):put(HashMap, (erlang:get(allbinary_java:static_key('KeyboardActionScriptInputData', 'KEY')) + Index), allbinary_java:to_string(array:get(Index, (erlang:get({This, '$class'})):getKeyArray(This))))
        end, lists:seq(0, array:size((erlang:get({This, '$class'})):getKeyArray(This)) - 1)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('KeyboardActionScriptInputData', 'DELAY_BETWEEN_KEYS')), allbinary_java:to_string((erlang:get({This, '$class'})):getDelayBetweenKeys(This))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('KeyboardActionScriptInputData', 'PRESS')), allbinary_java:to_string((erlang:get({This, '$class'})):isPress(This))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('KeyboardActionScriptInputData', 'RELEASE')), allbinary_java:to_string((erlang:get({This, '$class'})):isRelease(This))),
        (fun(Target_N70739) -> (erlang:get({Target_N70739, '$class'})):putF(Target_N70739, allbinary_java:string_concat(["HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toHashMap()") end)(erlang:get({This, logUtil})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'BasicProfileActionScriptInput':toXmlNode(This, Document),
        (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNodeWithValueNodes(Document, erlang:get(allbinary_java:static_key('KeyboardActionScriptInputData', 'NAME')), (erlang:get({This, '$class'})):toHashMap(This))),
        Node.

% throws Exception
process(This, Frame) ->
        'KeyboardInputAutomationProcessor':process(This).

log(This) ->
        (fun(Target_N71120) -> (erlang:get({Target_N71120, '$class'})):putF(Target_N71120, (erlang:get({This, '$class'})):toString(This), This, "log") end)(erlang:get({This, logUtil})).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'BasicProfileActionScriptInput':toString(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Text: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getText(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isPress: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isPress(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isRelease: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isRelease(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Between Key Delay: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getDelayBetweenKeys(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

