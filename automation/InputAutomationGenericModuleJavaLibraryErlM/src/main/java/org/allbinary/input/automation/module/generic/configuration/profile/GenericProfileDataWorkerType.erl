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
    put({?MODULE, hashMap}, (fun(Target_N65833) -> (get({Target_N65833, '$class'})):createHashMap(Target_N65833) end)('StdUtil':getInstance())),
    put({?MODULE, 'SAVED_CAPTURE'}, get(allbinary_java:static_key('SavedCaptureGenericProfileDataWorkerType', 'SAVED_CAPTURE'))),
    put({?MODULE, 'SCREEN_CAPTURE'}, 'GenericProfileDataWorkerType':new(allbinary_java:string_concat(["Screen ", (fun(Target_N65962) -> (get({Target_N65962, '$class'})):getName(Target_N65962) end)(get(allbinary_java:static_key('InputImageType', 'CAPTURE')))]))),
    put({?MODULE, 'COMPARISON'}, 'GenericProfileDataWorkerType':new((fun(Target_N66036) -> (get({Target_N66036, '$class'})):getName(Target_N66036) end)(get(allbinary_java:static_key('InputImageType', 'COMPARISON'))))),
    put({?MODULE, 'MOTION'}, 'GenericProfileDataWorkerType':new((fun(Target_N66109) -> (get({Target_N66109, '$class'})):getName(Target_N66109) end)(get(allbinary_java:static_key('InputImageType', 'MOTION'))))),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        (get({This, '$class'})):setName(This, Name),
        (fun(Target_N66217) -> (get({Target_N66217, '$class'})):put(Target_N66217, (get({This, '$class'})):getName(This), This) end)(get(allbinary_java:static_key('GenericProfileDataWorkerType', hashMap))).

getName(This) ->
        get({This, name}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        put({This, name}, Name).

% throws Exception
toXmlNode(This, Document) ->
        Node = 'ModDomHelper':createTextNode(Document, get(allbinary_java:static_key('GenericProfileDataWorkerData', 'NAME')), get({This, name})),
        Node.

toString(This) ->
        allbinary_java:string_concat(["GenericProfileDataWorkerType: ", (get({This, '$class'})):getName(This)]).

getInstance(Node) ->
        Name = 'DomNodeHelper':getTextNodeValue(Node),
        (fun(Target_N66687) -> (get({Target_N66687, '$class'})):get(Target_N66687, Name) end)(get(allbinary_java:static_key('GenericProfileDataWorkerType', hashMap))).

