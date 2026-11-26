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
% import java.awt.Color
% import java.awt.Point
% import java.awt.image.BufferedImage
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.graphics.color.ColorCacheFactory
% import org.allbinary.graphics.color.ColorCacheable
% import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.cache.AutomaticCacheInterface
% import org.allbinary.media.image.analysis.ColorRange
% import org.allbinary.media.image.analysis.ColorRangeInterface
% import org.allbinary.media.image.cache.BufferedImageFrameCacheable
% import org.allbinary.string.CommonSeps
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('ColorAtActionScriptCondition').
-allbinary_package('org.allbinary.input.automation.actions.script.condition').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ColorAtActionScriptConditionInterface
-allbinary_super(['BasicProfileActionScriptCondition']).
-allbinary_implements(['ColorAtActionScriptConditionInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicProfileActionScriptCondition', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "If Color At"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, colorAtActionScriptConditionJPanel, undefined),
    allbinary_java:init_field(This, point, undefined),
    erlang:put({This, colorRangeInterface}, 'ColorRange':new()),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
        'BasicProfileActionScriptCondition':'$init'(This, erlang:get(allbinary_java:static_key('ColorAtActionScriptCondition', 'NAME')), Node),
        init_fields(This),
        erlang:put({This, point}, 'Point':new(0, 0)),
        ActionNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'NAME')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        case (ActionNode =/= undefined) of
            true ->
            NodeList = (erlang:get({ActionNode, '$class'})):getChildNodes(ActionNode),
            lists:foreach(fun(Index) ->
                ChildNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
                case ((fun(Target_N66773) -> (erlang:get({Target_N66773, '$class'})):compareTo(Target_N66773, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'LOCATION_X'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    LocationX = 'DomNodeHelper':getTextNodeValue(ChildNode),
                    erlang:put({erlang:get({This, point}), x}, allbinary_java:to_string(LocationX));
                    false ->
                    case ((fun(Target_N66828) -> (erlang:get({Target_N66828, '$class'})):compareTo(Target_N66828, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'LOCATION_Y'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    LocationY = 'DomNodeHelper':getTextNodeValue(ChildNode),
                    erlang:put({erlang:get({This, point}), y}, allbinary_java:to_string(LocationY));
                    false ->
                    case ((fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):compareTo(Target_N66883, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'MIN_RED'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66446', string}, 'DomNodeHelper':getTextNodeValue(ChildNode)),
                    (fun(Target_N67843) -> (erlang:get({Target_N67843, '$class'})):setMinRed(Target_N67843, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66446', string}))) end)((erlang:get({This, '$class'})):getColorRangeInterface(This));
                    false ->
                    case ((fun(Target_N66938) -> (erlang:get({Target_N66938, '$class'})):compareTo(Target_N66938, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'MAX_RED'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66446', string}, 'DomNodeHelper':getTextNodeValue(ChildNode)),
                    (fun(Target_N67728) -> (erlang:get({Target_N67728, '$class'})):setMaxRed(Target_N67728, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66446', string}))) end)((erlang:get({This, '$class'})):getColorRangeInterface(This));
                    false ->
                    case ((fun(Target_N66993) -> (erlang:get({Target_N66993, '$class'})):compareTo(Target_N66993, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'MIN_GREEN'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66446', string}, 'DomNodeHelper':getTextNodeValue(ChildNode)),
                    (fun(Target_N67613) -> (erlang:get({Target_N67613, '$class'})):setMinGreen(Target_N67613, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66446', string}))) end)((erlang:get({This, '$class'})):getColorRangeInterface(This));
                    false ->
                    case ((fun(Target_N67048) -> (erlang:get({Target_N67048, '$class'})):compareTo(Target_N67048, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'MAX_GREEN'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66446', string}, 'DomNodeHelper':getTextNodeValue(ChildNode)),
                    (fun(Target_N67498) -> (erlang:get({Target_N67498, '$class'})):setMaxGreen(Target_N67498, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66446', string}))) end)((erlang:get({This, '$class'})):getColorRangeInterface(This));
                    false ->
                    case ((fun(Target_N67103) -> (erlang:get({Target_N67103, '$class'})):compareTo(Target_N67103, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'MIN_BLUE'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66446', string}, 'DomNodeHelper':getTextNodeValue(ChildNode)),
                    (fun(Target_N67383) -> (erlang:get({Target_N67383, '$class'})):setMinBlue(Target_N67383, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66446', string}))) end)((erlang:get({This, '$class'})):getColorRangeInterface(This));
                    false ->
                    case ((fun(Target_N67158) -> (erlang:get({Target_N67158, '$class'})):compareTo(Target_N67158, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'MAX_BLUE'))) end)((erlang:get({ChildNode, '$class'})):getNodeName(ChildNode)) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66446', string}, 'DomNodeHelper':getTextNodeValue(ChildNode)),
                    (fun(Target_N67268) -> (erlang:get({Target_N67268, '$class'})):setMaxBlue(Target_N67268, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66446', string}))) end)((erlang:get({This, '$class'})):getColorRangeInterface(This));
                    false -> ok
                end
                end
                end
                end
                end
                end
                end
                end
            end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1));
            false ->
            erlang:error({'Exception', "Color At Action Script Condition Node Null"})
        end,
        (erlang:get({This, '$class'})):init(This).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'BasicProfileActionScriptCondition':'$init'(This, erlang:get(allbinary_java:static_key('ColorAtActionScriptCondition', 'NAME'))),
        init_fields(This),
        erlang:put({This, point}, 'Point':new(0, 0)),
        (erlang:get({This, '$class'})):init(This).

init(This) ->
        erlang:put({This, colorAtActionScriptConditionJPanel}, 'ColorAtActionScriptConditionJPanel':new(This)).

getPoint(This) ->
        erlang:get({This, point}).

setPoint(This, Point) ->
        erlang:put({This, point}, Point).

showDialog(This) ->
        (fun(Target_N68563) -> (erlang:get({Target_N68563, '$class'})):setVisible(Target_N68563, true) end)((fun(Target_N68570) -> (erlang:get({Target_N68570, '$class'})):getColorAtActionJDialog(Target_N68570) end)(erlang:get({This, colorAtActionScriptConditionJPanel}))).

toHashMap(This) ->
        HashMap = (fun(Target_N68634) -> (erlang:get({Target_N68634, '$class'})):createHashMap(Target_N68634) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'LOCATION_X')), allbinary_java:to_string(erlang:get({(erlang:get({This, '$class'})):getPoint(This), x}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'LOCATION_Y')), allbinary_java:to_string(erlang:get({(erlang:get({This, '$class'})):getPoint(This), y}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'MIN_RED')), allbinary_java:to_string((fun(Target_N68881) -> (erlang:get({Target_N68881, '$class'})):getMinRed(Target_N68881) end)((erlang:get({This, '$class'})):getColorRangeInterface(This)))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'MAX_RED')), allbinary_java:to_string((fun(Target_N68958) -> (erlang:get({Target_N68958, '$class'})):getMaxRed(Target_N68958) end)((erlang:get({This, '$class'})):getColorRangeInterface(This)))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'MIN_GREEN')), allbinary_java:to_string((fun(Target_N69035) -> (erlang:get({Target_N69035, '$class'})):getMinGreen(Target_N69035) end)((erlang:get({This, '$class'})):getColorRangeInterface(This)))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'MAX_GREEN')), allbinary_java:to_string((fun(Target_N69112) -> (erlang:get({Target_N69112, '$class'})):getMaxGreen(Target_N69112) end)((erlang:get({This, '$class'})):getColorRangeInterface(This)))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'MIN_BLUE')), allbinary_java:to_string((fun(Target_N69189) -> (erlang:get({Target_N69189, '$class'})):getMinBlue(Target_N69189) end)((erlang:get({This, '$class'})):getColorRangeInterface(This)))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'MAX_BLUE')), allbinary_java:to_string((fun(Target_N69266) -> (erlang:get({Target_N69266, '$class'})):getMaxBlue(Target_N69266) end)((erlang:get({This, '$class'})):getColorRangeInterface(This)))),
        (fun(Target_N69293) -> (erlang:get({Target_N69293, '$class'})):putF(Target_N69293, allbinary_java:string_concat(["HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toHashMap()") end)(erlang:get({This, logUtil})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'BasicProfileActionScriptCondition':toXmlNode(This, Document),
        (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNodeWithValueNodes(Document, erlang:get(allbinary_java:static_key('ColorAtActionScriptConditionData', 'NAME')), (erlang:get({This, '$class'})):toHashMap(This))),
        Node.

% throws Exception
shouldProcess(This, Frame) when is_integer(Frame) ->
        try
        CapturedBufferedImageCacheable = (fun(Target_N69603) -> (erlang:get({Target_N69603, '$class'})):get(Target_N69603, allbinary_java:to_string(Frame)) end)(('CapturedBufferedImagesCacheSingleton':getInstance())),
        BufferedImage = (erlang:get({CapturedBufferedImageCacheable, '$class'})):getBufferedImage(CapturedBufferedImageCacheable),
        AutomaticCacheInterface = 'ColorCacheFactory':getInstance(),
        ColorInteger = allbinary_java:to_string((erlang:get({BufferedImage, '$class'})):getRGB(BufferedImage, erlang:get({(erlang:get({This, '$class'})):getPoint(This), x}), erlang:get({(erlang:get({This, '$class'})):getPoint(This), y}))),
        ColorCacheable = (erlang:get({AutomaticCacheInterface, '$class'})):get(AutomaticCacheInterface, ColorInteger),
        Color = (erlang:get({ColorCacheable, '$class'})):getColor(ColorCacheable),
        case (fun(Target_N69999) -> (erlang:get({Target_N69999, '$class'})):isInRange(Target_N69999, Color) end)(erlang:get({This, colorRangeInterface})) of
            true ->
            throw({'$return', 'BasicProfileActionScriptCondition':shouldProcess(This, Frame)});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
shouldProcess(This, Argument1) ->
    'BasicProfileActionScriptCondition':shouldProcess(This, Argument1).

log(This) ->
        Message = (fun(Target_N70146) -> (erlang:get({Target_N70146, '$class'})):toString(Target_N70146) end)((fun(Target_N70153) -> (erlang:get({Target_N70153, '$class'})):append(Target_N70153, (fun(Target_N70254) -> (erlang:get({Target_N70254, '$class'})):toString(Target_N70254) end)((erlang:get({This, '$class'})):getColorRangeInterface(This))) end)((fun(Target_N70160) -> (erlang:get({Target_N70160, '$class'})):append(Target_N70160, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})) end)((fun(Target_N70167) -> (erlang:get({Target_N70167, '$class'})):append(Target_N70167, (fun(Target_N70203) -> (erlang:get({Target_N70203, '$class'})):toString(Target_N70203) end)((erlang:get({This, '$class'})):getPoint(This))) end)((fun(Target_N70174) -> (erlang:get({Target_N70174, '$class'})):append(Target_N70174, "getPoint(): ") end)('StringMaker':new()))))),
        (fun(Target_N70295) -> (erlang:get({Target_N70295, '$class'})):putF(Target_N70295, Message, This, "log") end)(erlang:get({This, logUtil})).

getColorRangeInterface(This) ->
        erlang:get({This, colorRangeInterface}).

setColorRangeInterface(This, ColorRangeInterface) ->
        erlang:put({This, colorRangeInterface}, ColorRangeInterface).

