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
% import org.allbinary.logic.java.bool.BooleanUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.w3c.dom.Node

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
        erlang:put({This, isEnabled}, (fun(Target_N66344) -> (erlang:get({Target_N66344, '$class'})):getFromString(Target_N66344, IsEnabledString) end)('BooleanUtil':getInstance())),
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
getTypeVector(This) ->
        LogKeyVector = 'BasicArrayListD':new(),
        LogKeyVector.

