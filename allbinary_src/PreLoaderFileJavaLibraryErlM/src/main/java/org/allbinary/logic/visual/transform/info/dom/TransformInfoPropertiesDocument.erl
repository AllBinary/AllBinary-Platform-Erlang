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
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, document, undefined),
    ok.


new(FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, FilePath),
    This.

'$init'(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
    init_fields(This),
        XmlFile = 'AbFile':createAbFile(FilePath),
        put({This, document}, 'DomDocumentFileHelper':createDocument(XmlFile)).

toTransformInfoPropertiesHashMap(This) ->
        try
        try
            TransformInfoPropertiesHashMap = (fun(Target_N66474) -> (get({Target_N66474, '$class'})):createHashMap(Target_N66474) end)('StdUtil':getInstance()),
            TransformInfosNode = (fun(Target_N66532) -> (get({Target_N66532, '$class'})):item(Target_N66532, 0) end)((get({get({This, document}), '$class'})):getElementsByTagName(get({This, document}), get({'TransformInfosData':getInstance(), 'NAME'}))),
            TransformInfosChildNodeList = (get({TransformInfosNode, '$class'})):getChildNodes(TransformInfosNode),
            TransformInfoNodeVector = 'DomSearchHelper':getAllNodes(get({'TransformInfoData':getInstance(), 'NAME'}), TransformInfosChildNodeList),
            case (fun(Target_N66751) -> (get({Target_N66751, '$class'})):contains(Target_N66751, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Size: ", (get({TransformInfoNodeVector, '$class'})):size(TransformInfoNodeVector)]), This, "toTransformInfoPropertiesHashMap()");
                false -> ok
            end,
            Size = (get({TransformInfoNodeVector, '$class'})):size(TransformInfoNodeVector),
            put({local, node}, undefined),
            put({local, transformInfoProperties}, undefined),
            lists:foreach(fun(Index) ->
                put({local, node}, (get({TransformInfoNodeVector, '$class'})):get(TransformInfoNodeVector, Index)),
                put({local, transformInfoProperties}, (fun(Target_N67047) -> (get({Target_N67047, '$class'})):getInstance(Target_N67047, get({local, node})) end)('TransformInfoPropertiesFactory':getInstance())),
                (get({TransformInfoPropertiesHashMap, '$class'})):put(TransformInfoPropertiesHashMap, (get({get({local, transformInfoProperties}), '$class'})):getName(get({local, transformInfoProperties})), get({local, transformInfoProperties}))
            end, lists:seq(0, Size - 1)),
            throw({'$return', TransformInfoPropertiesHashMap})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67228) -> (get({Target_N67228, '$class'})):contains(Target_N67228, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, "toTransformInfoPropertiesHashMap()", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

