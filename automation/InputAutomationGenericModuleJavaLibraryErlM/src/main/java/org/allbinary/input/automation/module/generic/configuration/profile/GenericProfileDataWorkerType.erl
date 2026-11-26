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
% package org.allbinary.input.automation.module.generic.configuration.profile
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.input.media.image.InputImageType
% import org.allbinary.logic.StdUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('GenericProfileDataWorkerType').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GenericProfileDataWorkerTypeInterface
-allbinary_implements(['GenericProfileDataWorkerTypeInterface']).

static_init() ->
    erlang:put({?MODULE, hashMap}, (fun(Target_N65833) -> (erlang:get({Target_N65833, '$class'})):createHashMap(Target_N65833) end)('StdUtil':getInstance())),
    erlang:put({?MODULE, 'SAVED_CAPTURE'}, erlang:get(allbinary_java:static_key('SavedCaptureGenericProfileDataWorkerType', 'SAVED_CAPTURE'))),
    erlang:put({?MODULE, 'SCREEN_CAPTURE'}, 'GenericProfileDataWorkerType':new(allbinary_java:string_concat(["Screen ", (fun(Target_N65962) -> (erlang:get({Target_N65962, '$class'})):getName(Target_N65962) end)(erlang:get(allbinary_java:static_key('InputImageType', 'CAPTURE')))]))),
    erlang:put({?MODULE, 'COMPARISON'}, 'GenericProfileDataWorkerType':new((fun(Target_N66036) -> (erlang:get({Target_N66036, '$class'})):getName(Target_N66036) end)(erlang:get(allbinary_java:static_key('InputImageType', 'COMPARISON'))))),
    erlang:put({?MODULE, 'MOTION'}, 'GenericProfileDataWorkerType':new((fun(Target_N66109) -> (erlang:get({Target_N66109, '$class'})):getName(Target_N66109) end)(erlang:get(allbinary_java:static_key('InputImageType', 'MOTION'))))),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, Name),
        (fun(Target_N66217) -> (erlang:get({Target_N66217, '$class'})):put(Target_N66217, (erlang:get({This, '$class'})):getName(This), This) end)(erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', hashMap))).

getName(This) ->
        erlang:get({This, name}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

% throws Exception
toXmlNode(This, Document) ->
        Node = 'ModDomHelper':createTextNode(Document, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerData', 'NAME')), erlang:get({This, name})),
        Node.

toString(This) ->
        allbinary_java:string_concat(["GenericProfileDataWorkerType: ", (erlang:get({This, '$class'})):getName(This)]).

getInstance(Node) ->
        Name = 'DomNodeHelper':getTextNodeValue(Node),
        (fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):get(Target_N66687, Name) end)(erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', hashMap))).

