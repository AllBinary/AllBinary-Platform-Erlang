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
% package org.allbinary.business.user
% import java.util.HashMap
% import org.allbinary.business.entry.EntryData
% import org.allbinary.data.tables.TableMappingInterface
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.string.StringUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('UserDomNode').
-allbinary_package('org.allbinary.business.user').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, dataMappingInterface, undefined),
    ok.


new(DataMappingInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DataMappingInterface),
    This.

'$init'(This, DataMappingInterface) ->
    init_fields(This),
        erlang:put({This, dataMappingInterface}, DataMappingInterface).

% throws Exception
toXmlNode(This, Document) ->
        EMPTY_STRING = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        HashMap = (fun(Target_N66001) -> (erlang:get({Target_N66001, '$class'})):toHashMap(Target_N66001) end)(erlang:get({This, dataMappingInterface})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), EMPTY_STRING),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'EntryData':getInstance(), 'ENCRYPTION'}), EMPTY_STRING),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('UserData', 'PASSWORD')), EMPTY_STRING),
        'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('UserData', 'NAME')), HashMap).

% throws Exception
toXmlDoc(This) ->
        undefined.

% throws Exception
view(This) ->
        undefined.

