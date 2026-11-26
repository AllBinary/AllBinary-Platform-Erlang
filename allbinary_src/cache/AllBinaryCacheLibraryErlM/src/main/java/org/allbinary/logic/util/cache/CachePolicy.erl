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
% package org.allbinary.logic.util.cache

-module('CachePolicy').
-allbinary_package('org.allbinary.logic.util.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, maxTime, 0),
    allbinary_java:init_field(This, maxSize, 0),
    ok.


new(Name, MaxTime, MaxSize) when (is_list(Name) orelse Name =:= undefined), is_integer(MaxTime), is_integer(MaxSize) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, MaxTime, MaxSize),
    This.

'$init'(This, Name, MaxTime, MaxSize) when (is_list(Name) orelse Name =:= undefined), is_integer(MaxTime), is_integer(MaxSize) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        (erlang:get({This, '$class'})):setMaxTime(This, MaxTime),
        (erlang:get({This, '$class'})):setMaxSize(This, MaxSize).

getMaxTime(This) ->
        erlang:get({This, maxTime}).

setMaxTime(This, MaxTime) when is_integer(MaxTime) ->
        erlang:put({This, maxTime}, MaxTime).

getMaxSize(This) ->
        erlang:get({This, maxSize}).

setMaxSize(This, MaxSize) when is_integer(MaxSize) ->
        erlang:put({This, maxSize}, MaxSize).

getName(This) ->
        erlang:get({This, name}).

