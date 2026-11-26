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
% package org.allbinary.logic.communication.log.config
% import org.allbinary.business.entry.EntryData
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.globals.PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.config.type.LogConfigType
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeData
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import org.allbinary.logic.communication.log.config.type.LogConfigTypesData
% import org.allbinary.logic.io.AbFileLocalInputStream
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.java.bool.BooleanUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('LogConfig').
-allbinary_package('org.allbinary.logic.communication.log.config').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, isEnabled, false),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, description, undefined),
    allbinary_java:init_field(This, path, undefined),
    allbinary_java:init_field(This, fileName, undefined),
    ok.


new(AName, ADescription, APath, AFileName) when (is_list(AName) orelse AName =:= undefined), (is_list(ADescription) orelse ADescription =:= undefined), (is_list(APath) orelse APath =:= undefined), (is_list(AFileName) orelse AFileName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AName, ADescription, APath, AFileName),
    This.

'$init'(This, AName, ADescription, APath, AFileName) when (is_list(AName) orelse AName =:= undefined), (is_list(ADescription) orelse ADescription =:= undefined), (is_list(APath) orelse APath =:= undefined), (is_list(AFileName) orelse AFileName =:= undefined) ->
    init_fields(This),
        erlang:put({This, isEnabled}, false),
        erlang:put({This, name}, AName),
        erlang:put({This, description}, ADescription),
        erlang:put({This, path}, APath),
        erlang:put({This, fileName}, AFileName).

new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    init_fields(This),
        EnabledValueNode = 'DomSearchHelper':getNode(erlang:get({'EntryData':getInstance(), 'ENABLE'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        IsEnabledString = 'DomNodeHelper':getTextNodeValue(EnabledValueNode),
        erlang:put({This, isEnabled}, (fun(Target_N66759) -> (erlang:get({Target_N66759, '$class'})):getFromString(Target_N66759, IsEnabledString) end)('BooleanUtil':getInstance())),
        LogConfigData = 'LogConfigData':getInstance(),
        NameValueNode = 'DomSearchHelper':getNode(erlang:get({LogConfigData, 'NAME'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        erlang:put({This, name}, 'DomNodeHelper':getTextNodeValue(NameValueNode)),
        DescriptionValueNode = 'DomSearchHelper':getNode(erlang:get({LogConfigData, 'DESCRIPTION'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        erlang:put({This, description}, 'DomNodeHelper':getTextNodeValue(DescriptionValueNode)),
        FileValueNode = 'DomSearchHelper':getNode(erlang:get({LogConfigData, 'FILE'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        erlang:put({This, fileName}, 'DomNodeHelper':getTextNodeValue(FileValueNode)).

getName(This) ->
        erlang:get({This, name}).

isEnabled(This) ->
        erlang:get({This, isEnabled}).

enable(This) ->
        erlang:put({This, isEnabled}, true).

disable(This) ->
        erlang:put({This, isEnabled}, false).

getDescription(This) ->
        erlang:get({This, description}).

getFileName(This) ->
        erlang:get({This, fileName}).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, name}, Value).

setDescription(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, description}, Value).

setPath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, path}, Value).

setFileName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, fileName}, Value).

% throws Exception
getDoc(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PATH_GLOBALS':getInstance(), 'INIT_PATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getFileName(This)),
        File = 'AbFile':createAbFile((erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        Document = 'DomDocumentHelper':create('AbFileLocalInputStream':new(File)),
        Document.

% throws Exception
getTypeVector(This) ->
        LogKeyVector = 'BasicArrayListD':new(),
        Document = (erlang:get({This, '$class'})):getDoc(This),
        LogConfigTypesNodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get({'LogConfigTypesData':getInstance(), 'NAME'})),
        LogConfigTypesNode = (erlang:get({LogConfigTypesNodeList, '$class'})):item(LogConfigTypesNodeList, 0),
        LogConfigTypeNodeVector = 'DomSearchHelper':getAllNodes(erlang:get({'LogConfigTypeData':getInstance(), 'NAME'}), (erlang:get({LogConfigTypesNode, '$class'})):getChildNodes(LogConfigTypesNode)),
        Size = (erlang:get({LogConfigTypeNodeVector, '$class'})):size(LogConfigTypeNodeVector),
        lists:foreach(fun(I) ->
            Node = (erlang:get({LogConfigTypeNodeVector, '$class'})):get(LogConfigTypeNodeVector, I),
            LogType = 'LogConfigTypes':getInstance(Node),
            (erlang:get({LogKeyVector, '$class'})):add(LogKeyVector, LogType)
        end, lists:seq(0, Size - 1)),
        LogKeyVector.

