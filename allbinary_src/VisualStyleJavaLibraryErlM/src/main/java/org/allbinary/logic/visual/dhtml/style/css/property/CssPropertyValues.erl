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
% package org.allbinary.logic.visual.dhtml.style.css.property
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomData
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CssPropertyValues').
-allbinary_package('org.allbinary.logic.visual.dhtml.style.css.property').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, propertyValueVector, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, propertyValueVector}, 'BasicArrayListD':new()).

new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    init_fields(This),
        IndexPropertyValueHashMap = (fun(Target_N66267) -> (erlang:get({Target_N66267, '$class'})):createHashMap(Target_N66267) end)('StdUtil':getInstance()),
        erlang:put({This, propertyValueVector}, 'BasicArrayListD':new()),
        CssPropertyNodeVector = 'DomSearchHelper':getAllNodes(erlang:get({'CssPropertyValueData':getInstance(), 'NAME'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        case (fun(Target_N66432) -> (erlang:get({Target_N66432, '$class'})):contains(Target_N66432, erlang:get({'LogConfigTypeFactory':getInstance(), 'STYLE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66491) -> (erlang:get({Target_N66491, '$class'})):putF(Target_N66491, allbinary_java:string_concat(["Number Of Properties: ", (erlang:get({CssPropertyNodeVector, '$class'})):size(CssPropertyNodeVector)]), This, "CssProperties()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Size = (erlang:get({CssPropertyNodeVector, '$class'})):size(CssPropertyNodeVector),
        lists:foreach(fun(Index) ->
            CssPropertyValueNode = (erlang:get({CssPropertyNodeVector, '$class'})):get(CssPropertyNodeVector, Index),
            ValueNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('DomData', 'VALUE')), (erlang:get({CssPropertyValueNode, '$class'})):getChildNodes(CssPropertyValueNode)),
            erlang:put({local, ?MODULE, 'N66248', propertyValue}, 'DomNodeHelper':getTextNodeValue(ValueNode)),
            case (fun(Target_N66804) -> (erlang:get({Target_N66804, '$class'})):contains(Target_N66804, erlang:get({'LogConfigTypeFactory':getInstance(), 'STYLE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66863) -> (erlang:get({Target_N66863, '$class'})):putF(Target_N66863, allbinary_java:string_concat(["Property Value: ", erlang:get({local, ?MODULE, 'N66248', propertyValue})]), This, "CssProperties()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            IndexNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('DomData', 'INDEX')), (erlang:get({CssPropertyValueNode, '$class'})):getChildNodes(CssPropertyValueNode)),
            IndexValue = 'DomNodeHelper':getTextNodeValue(IndexNode),
            (erlang:get({IndexPropertyValueHashMap, '$class'})):put(IndexPropertyValueHashMap, IndexValue, erlang:get({local, ?MODULE, 'N66248', propertyValue}))
        end, lists:seq(0, Size - 1)),
        Size2 = (fun(Target_N67168) -> (erlang:get({Target_N67168, '$class'})):size(Target_N67168) end)((erlang:get({IndexPropertyValueHashMap, '$class'})):keySet(IndexPropertyValueHashMap)),
        lists:foreach(fun(Index) ->
            IndexInt = Index,
            erlang:put({local, ?MODULE, 'N66248', propertyValue}, (erlang:get({IndexPropertyValueHashMap, '$class'})):get(IndexPropertyValueHashMap, (erlang:get({IndexInt, '$class'})):toString(IndexInt))),
            (fun(Target_N67339) -> (erlang:get({Target_N67339, '$class'})):add(Target_N67339, erlang:get({local, ?MODULE, 'N66248', propertyValue})) end)(erlang:get({This, propertyValueVector}))
        end, lists:seq(0, Size2 - 1)).

toHashMap(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        CssPropertyValueData = 'CssPropertyValueData':getInstance(),
        HashMap = (fun(Target_N67607) -> (erlang:get({Target_N67607, '$class'})):createHashMap(Target_N67607) end)('StdUtil':getInstance()),
        StringBuffer = 'StringMaker':new(),
        Size = (fun(Target_N67711) -> (erlang:get({Target_N67711, '$class'})):size(Target_N67711) end)(erlang:get({This, propertyValueVector})),
        erlang:put({local, ?MODULE, 'N67481', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67481', index}) < Size) of true ->
            Value = (fun(Target_N67764) -> (erlang:get({Target_N67764, '$class'})):get(Target_N67764, erlang:get({local, ?MODULE, 'N67481', index})) end)(erlang:get({This, propertyValueVector})),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CssPropertyValueData, 'NAME'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'BRACKET_OPEN'})),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({local, ?MODULE, 'N67481', index})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'BRACKET_CLOSE'})),
            (erlang:get({HashMap, '$class'})):put(HashMap, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), Value),
            erlang:put({local, ?MODULE, 'N67481', index}, erlang:get({local, ?MODULE, 'N67481', index}) + 1),
            erlang:put({local, ?MODULE, 'N67481', index}, erlang:get({local, ?MODULE, 'N67481', index}) + 1),
            Loop();
        false -> ok end end)(),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        case (fun(Target_N68189) -> (erlang:get({Target_N68189, '$class'})):contains(Target_N68189, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            HashMap = (erlang:get({This, '$class'})):toHashMap(This),
            (fun(Target_N68286) -> (erlang:get({Target_N68286, '$class'})):putF(Target_N68286, allbinary_java:string_concat(["CssPropertyValues HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toXmlNode()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        'ModDomHelper':createNameValueIndexNodes(Document, erlang:get({'CssPropertyData':getInstance(), 'VALUES'}), erlang:get({'CssPropertyValueData':getInstance(), 'NAME'}), erlang:get({This, propertyValueVector})).

