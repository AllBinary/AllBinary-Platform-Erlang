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
% package org.allbinary.input.automation.module.actions.script.condition.processors.output
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('ImageActionScriptOutput').
-allbinary_package('org.allbinary.input.automation.module.actions.script.condition.processors.output').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageActionScriptOutputInterface
-allbinary_super(['BasicProfileActionScriptOutput']).
-allbinary_implements(['ImageActionScriptOutputInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicProfileActionScriptOutput', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "Captures"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, saved}, false),
    erlang:put({This, display}, false),
    allbinary_java:init_field(This, imageTypes, undefined),
    allbinary_java:init_field(This, actionScriptOutputJPanel, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
        'BasicProfileActionScriptOutput':'$init'(This, erlang:get(allbinary_java:static_key('ImageActionScriptOutput', 'NAME')), Node),
        init_fields(This),
        (fun(Target_N66172) -> (erlang:get({Target_N66172, '$class'})):putF(Target_N66172, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        ActionNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('ImageActionScriptOutputData', 'NAME')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        case (ActionNode =/= undefined) of
            true ->
            NodeList = (erlang:get({ActionNode, '$class'})):getChildNodes(ActionNode),
            lists:foreach(fun(Index) ->
                ChildNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
                case ((fun(Target_N66480) -> (erlang:get({Target_N66480, '$class'})):compareTo(Target_N66480, erlang:get(allbinary_java:static_key('ImageActionScriptOutputData', 'SAVE'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66137', booleanString}, 'DomNodeHelper':getTextNodeValue(ChildNode)),
                    (erlang:get({This, '$class'})):setSaved(This, (fun(Target_N66902) -> (erlang:get({Target_N66902, '$class'})):booleanValue(Target_N66902) end)(erlang:get({local, ?MODULE, 'N66137', booleanString})));
                    false ->
                    case ((fun(Target_N66535) -> (erlang:get({Target_N66535, '$class'})):compareTo(Target_N66535, erlang:get(allbinary_java:static_key('ImageActionScriptOutputData', 'DISPLAY'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66137', booleanString}, 'DomNodeHelper':getTextNodeValue(ChildNode)),
                    (erlang:get({This, '$class'})):setSaved(This, (fun(Target_N66791) -> (erlang:get({Target_N66791, '$class'})):booleanValue(Target_N66791) end)(erlang:get({local, ?MODULE, 'N66137', booleanString})));
                    false ->
                    case ((fun(Target_N66590) -> (erlang:get({Target_N66590, '$class'})):compareTo(Target_N66590, erlang:get(allbinary_java:static_key('ImageActionScriptOutputData', 'TYPES'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):setImageTypes(This, 'ImageTypes':new(ChildNode));
                    false ->
                    erlang:error({'Exception', "Action Script Output Unknown Node"})
                end
                end
                end
            end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1));
            false ->
            erlang:error({'Exception', "Action Script Output Node Null"})
        end,
        (erlang:get({This, '$class'})):setAllowsChildren(This, false),
        erlang:put({This, actionScriptOutputJPanel}, 'ImageActionScriptOutputJPanel':new(This)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'BasicProfileActionScriptOutput':'$init'(This, erlang:get(allbinary_java:static_key('ImageActionScriptOutput', 'NAME'))),
        init_fields(This),
        (erlang:get({This, '$class'})):setImageTypes(This, 'ImageTypes':new()),
        (erlang:get({This, '$class'})):setAllowsChildren(This, false),
        erlang:put({This, actionScriptOutputJPanel}, 'ImageActionScriptOutputJPanel':new(This)).

getActionScriptOutputJPanel(This) ->
        erlang:get({This, actionScriptOutputJPanel}).

toHashMap(This) ->
        HashMap = (fun(Target_N67324) -> (erlang:get({Target_N67324, '$class'})):createHashMap(Target_N67324) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ImageActionScriptOutputData', 'DISPLAY')), allbinary_java:to_string((erlang:get({This, '$class'})):isDisplay(This))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ImageActionScriptOutputData', 'SAVE')), allbinary_java:to_string((erlang:get({This, '$class'})):isSaved(This))),
        (fun(Target_N67505) -> (erlang:get({Target_N67505, '$class'})):putF(Target_N67505, allbinary_java:string_concat(["HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toHashMap()") end)(erlang:get({This, logUtil})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'BasicProfileActionScriptOutput':toXmlNode(This, Document),
        NewNode = 'ModDomHelper':createNodeWithValueNodes(Document, erlang:get(allbinary_java:static_key('ImageActionScriptOutputData', 'NAME')), (erlang:get({This, '$class'})):toHashMap(This)),
        (erlang:get({NewNode, '$class'})):appendChild(NewNode, (fun(Target_N67752) -> (erlang:get({Target_N67752, '$class'})):toXmlNode(Target_N67752, Document) end)((erlang:get({This, '$class'})):getImageTypes(This))),
        (erlang:get({Node, '$class'})):appendChild(Node, NewNode),
        Node.

% throws Exception
process(This, Frame) ->
        'ImageActionScriptOutputProcessor':process(This, Frame).

showDialog(This) ->
        (fun(Target_N67986) -> (erlang:get({Target_N67986, '$class'})):setVisible(Target_N67986, true) end)((fun(Target_N67993) -> (erlang:get({Target_N67993, '$class'})):getCapturedImageActionJDialog(Target_N67993) end)(erlang:get({This, actionScriptOutputJPanel}))).

isSaved(This) ->
        erlang:get({This, saved}).

setSaved(This, Saved) when is_boolean(Saved) ->
        erlang:put({This, saved}, Saved);
setSaved(This, Argument1) ->
    'BasicProfileActionScriptOutput':setSaved(This, Argument1).

isDisplay(This) ->
        erlang:get({This, display}).

setDisplay(This, Display) when is_boolean(Display) ->
        erlang:put({This, display}, Display);
setDisplay(This, Argument1) ->
    'BasicProfileActionScriptOutput':setDisplay(This, Argument1).

future_toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Is Save: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isSaved(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Is Display: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isDisplay(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68474) -> (erlang:get({Target_N68474, '$class'})):toString(Target_N68474) end)((erlang:get({This, '$class'})):getImageTypes(This))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

log(This) ->
        (fun(Target_N68549) -> (erlang:get({Target_N68549, '$class'})):putF(Target_N68549, (erlang:get({This, '$class'})):future_toString(This), This, "log") end)(erlang:get({This, logUtil})).

getImageTypes(This) ->
        erlang:get({This, imageTypes}).

setImageTypes(This, ImageTypes) ->
        erlang:put({This, imageTypes}, ImageTypes).

