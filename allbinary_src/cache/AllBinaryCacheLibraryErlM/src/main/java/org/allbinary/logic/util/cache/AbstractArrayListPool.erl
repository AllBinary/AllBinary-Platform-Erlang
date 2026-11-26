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
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('AbstractArrayListPool').
-allbinary_package('org.allbinary.logic.util.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PoolInterface
-allbinary_implements(['PoolInterface']).

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, buffers}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, cacheableInterfaceFactoryInterface, undefined),
    ok.


new(CacheableInterfaceFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CacheableInterfaceFactoryInterface),
    This.

'$init'(This, CacheableInterfaceFactoryInterface) ->
    init_fields(This),
        erlang:put({This, cacheableInterfaceFactoryInterface}, CacheableInterfaceFactoryInterface).

% throws Exception
clear(This) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
remove(This, Key) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
add(This, CacheableInterface) ->
        (fun(Target_N66076) -> (erlang:get({Target_N66076, '$class'})):add(Target_N66076, CacheableInterface) end)(erlang:get({This, buffers})).

% throws Exception
addArray(This, CacheableInterfaces) when (is_tuple(CacheableInterfaces) orelse CacheableInterfaces =:= undefined) ->
        lists:foreach(fun(Index) ->
            (fun(Target_N66189) -> (erlang:get({Target_N66189, '$class'})):add(Target_N66189, array:get(Index, CacheableInterfaces)) end)(erlang:get({This, buffers}))
        end, lists:seq(0, array:size(CacheableInterfaces) - 1)).

