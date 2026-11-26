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
% package org.allbinary.logic.visual.transform.info.dom
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.document.DomDocumentFileHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoProperties
% import org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory
% import org.allbinary.logic.visual.transform.info.TransformInfosData
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoPropertiesDocument').
-allbinary_package('org.allbinary.logic.visual.transform.info.dom').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, document, undefined),
    ok.


new(FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FilePath),
    This.

'$init'(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
    init_fields(This),
        XmlFile = 'AbFile':createAbFile(FilePath),
        erlang:put({This, document}, 'DomDocumentFileHelper':createDocument(XmlFile)).

toTransformInfoPropertiesHashMap(This) ->
        try
        try
            TransformInfoPropertiesHashMap = (fun(Target_N66474) -> (erlang:get({Target_N66474, '$class'})):createHashMap(Target_N66474) end)('StdUtil':getInstance()),
            TransformInfosNode = (fun(Target_N66532) -> (erlang:get({Target_N66532, '$class'})):item(Target_N66532, 0) end)((fun(Target_N66539) -> (erlang:get({Target_N66539, '$class'})):getElementsByTagName(Target_N66539, erlang:get({'TransformInfosData':getInstance(), 'NAME'})) end)(erlang:get({This, document}))),
            TransformInfosChildNodeList = (erlang:get({TransformInfosNode, '$class'})):getChildNodes(TransformInfosNode),
            TransformInfoNodeVector = 'DomSearchHelper':getAllNodes(erlang:get({'TransformInfoData':getInstance(), 'NAME'}), TransformInfosChildNodeList),
            case (fun(Target_N66751) -> (erlang:get({Target_N66751, '$class'})):contains(Target_N66751, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66810) -> (erlang:get({Target_N66810, '$class'})):putF(Target_N66810, allbinary_java:string_concat(["Size: ", (erlang:get({TransformInfoNodeVector, '$class'})):size(TransformInfoNodeVector)]), This, "toTransformInfoPropertiesHashMap()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Size = (erlang:get({TransformInfoNodeVector, '$class'})):size(TransformInfoNodeVector),
            erlang:put({local, ?MODULE, 'N66440', node}, undefined),
            erlang:put({local, ?MODULE, 'N66440', transformInfoProperties}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66440', node}, (erlang:get({TransformInfoNodeVector, '$class'})):get(TransformInfoNodeVector, Index)),
                erlang:put({local, ?MODULE, 'N66440', transformInfoProperties}, (fun(Target_N67047) -> (erlang:get({Target_N67047, '$class'})):getInstance(Target_N67047, erlang:get({local, ?MODULE, 'N66440', node})) end)('TransformInfoPropertiesFactory':getInstance())),
                (erlang:get({TransformInfoPropertiesHashMap, '$class'})):put(TransformInfoPropertiesHashMap, (fun(Target_N67108) -> (erlang:get({Target_N67108, '$class'})):getName(Target_N67108) end)(erlang:get({local, ?MODULE, 'N66440', transformInfoProperties})), erlang:get({local, ?MODULE, 'N66440', transformInfoProperties}))
            end, lists:seq(0, Size - 1)),
            throw({'$return', TransformInfoPropertiesHashMap})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67228) -> (erlang:get({Target_N67228, '$class'})):contains(Target_N67228, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N67337) -> (erlang:get({Target_N67337, '$class'})):put(Target_N67337, erlang:get({CommonStrings, 'EXCEPTION'}), This, "toTransformInfoPropertiesHashMap()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

