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
% package org.allbinary.logic.visual.dhtml.style
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.dhtml.style.css.CssElementData
% import org.allbinary.logic.visual.dhtml.style.css.CssElementsValidationFactory
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StylesValidationFactory').
-allbinary_package('org.allbinary.logic.visual.dhtml.style').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'StylesValidationFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('StylesValidationFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getInstance(This, Document) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        NodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get({'StylesData':getInstance(), 'NAME'})),
        case (fun(Target_N66400) -> (erlang:get({Target_N66400, '$class'})):contains(Target_N66400, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66459) -> (erlang:get({Target_N66459, '$class'})):putF(Target_N66459, allbinary_java:string_concat(["Style Present: ", 'XmlDocumentHelper':toString(Document)]), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        case (fun(Target_N66543) -> (erlang:get({Target_N66543, '$class'})):contains(Target_N66543, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66602) -> (erlang:get({Target_N66602, '$class'})):putF(Target_N66602, allbinary_java:string_concat(["Styles Present: ", (erlang:get({NodeList, '$class'})):getLength(NodeList)]), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        lists:foreach(fun(Index) ->
            StylesNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            StyleNodeList = 'DomSearchHelper':getAllNodes(erlang:get({'StyleData':getInstance(), 'NAME'}), (erlang:get({StylesNode, '$class'})):getChildNodes(StylesNode)),
            case (fun(Target_N66827) -> (erlang:get({Target_N66827, '$class'})):contains(Target_N66827, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66886) -> (erlang:get({Target_N66886, '$class'})):putF(Target_N66886, allbinary_java:string_concat(["Number Of Style Nodes Present: ", (erlang:get({StyleNodeList, '$class'})):size(StyleNodeList)]), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            lists:foreach(fun(StyleNodesIndex) ->
                StyleNode = (erlang:get({StyleNodeList, '$class'})):get(StyleNodeList, StyleNodesIndex),
                CssElementStyleNodeList = 'DomSearchHelper':getAllNodes(erlang:get({'CssElementData':getInstance(), 'NAME'}), (erlang:get({StyleNode, '$class'})):getChildNodes(StyleNode)),
                case (fun(Target_N67127) -> (erlang:get({Target_N67127, '$class'})):contains(Target_N67127, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67186) -> (erlang:get({Target_N67186, '$class'})):putF(Target_N67186, allbinary_java:string_concat(["Number Of Element Nodes Present: ", (erlang:get({CssElementStyleNodeList, '$class'})):size(CssElementStyleNodeList)]), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', 'CssElementsValidationFactory':getInstance__LBasicArrayList_2(CssElementStyleNodeList)})
            end, lists:seq(0, (erlang:get({StyleNodeList, '$class'})):size(StyleNodeList) - 1))
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)),
        case (fun(Target_N67438) -> (erlang:get({Target_N67438, '$class'})):contains(Target_N67438, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67497) -> (erlang:get({Target_N67497, '$class'})):putF(Target_N67497, "No Style Present", This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        'BasicArrayListD':new()
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getInstance(HashMap) ->
        StylesDocument = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('NameSpaceRequestParamData', 'DOCUMENT'))),
        (fun(Target_N67704) -> (erlang:get({Target_N67704, '$class'})):getInstance(Target_N67704, StylesDocument) end)('StylesValidationFactory':getInstance()).

