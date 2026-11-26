% 
% AllBinary Open License Version 1 
% Copyright (c) 2007 AllBinary 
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

-module('PoolType').
-allbinary_package('org.allbinary.logic.util.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, cacheType, undefined),
    ok.


new(CacheType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CacheType),
    This.

'$init'(This, CacheType) ->
    init_fields(This),
        erlang:put({This, cacheType}, CacheType).

getCacheType(This) ->
        erlang:get({This, cacheType}).

toString(This) ->
        POOL_TYPE = "PoolType: ",
        allbinary_java:string_concat([POOL_TYPE, (fun(Target_N65795) -> (erlang:get({Target_N65795, '$class'})):toString(Target_N65795) end)((erlang:get({This, '$class'})):getCacheType(This))]).

