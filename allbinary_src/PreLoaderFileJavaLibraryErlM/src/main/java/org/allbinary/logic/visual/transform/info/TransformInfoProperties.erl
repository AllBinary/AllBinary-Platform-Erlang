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
% package org.allbinary.logic.visual.transform.info

-module('TransformInfoProperties').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, label, undefined),
    allbinary_java:init_field(This, description, undefined),
    allbinary_java:init_field(This, objectFileName, undefined),
    allbinary_java:init_field(This, objectConfigFileName, undefined),
    allbinary_java:init_field(This, templateFileName, undefined),
    ok.


new(Name, Label, Description, ObjectFileName, ObjectConfigFileName, TemplateFileName) when (is_list(Name) orelse Name =:= undefined), (is_list(Label) orelse Label =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(ObjectFileName) orelse ObjectFileName =:= undefined), (is_list(ObjectConfigFileName) orelse ObjectConfigFileName =:= undefined), (is_list(TemplateFileName) orelse TemplateFileName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Label, Description, ObjectFileName, ObjectConfigFileName, TemplateFileName),
    This.

'$init'(This, Name, Label, Description, ObjectFileName, ObjectConfigFileName, TemplateFileName) when (is_list(Name) orelse Name =:= undefined), (is_list(Label) orelse Label =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(ObjectFileName) orelse ObjectFileName =:= undefined), (is_list(ObjectConfigFileName) orelse ObjectConfigFileName =:= undefined), (is_list(TemplateFileName) orelse TemplateFileName =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, label}, Label),
        erlang:put({This, description}, Description),
        erlang:put({This, objectFileName}, ObjectFileName),
        erlang:put({This, templateFileName}, TemplateFileName),
        erlang:put({This, objectConfigFileName}, ObjectConfigFileName).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, name}, Value).

setDescription(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, description}, Value).

setViewFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, objectFileName}, Value).

setTemplateFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, templateFileName}, Value).

setObjectConfigFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, objectConfigFileName}, Value).

getName(This) ->
        erlang:get({This, name}).

getLabel(This) ->
        erlang:get({This, label}).

getDescription(This) ->
        erlang:get({This, description}).

getViewFile(This) ->
        erlang:get({This, objectFileName}).

getTemplateFile(This) ->
        erlang:get({This, templateFileName}).

getObjectConfigFile(This) ->
        erlang:get({This, objectConfigFileName}).

