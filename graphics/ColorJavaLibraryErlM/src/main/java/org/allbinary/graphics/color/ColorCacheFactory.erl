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
% package org.allbinary.graphics.color
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.cache.AutomaticCacheInterface
% import org.allbinary.logic.util.cache.AutomaticCacheInterfaceFactory
% import org.allbinary.logic.util.cache.CachePolicyFactory
% import org.allbinary.logic.util.cache.CacheTypeFactory
% import org.allbinary.string.CommonStrings

-module('ColorCacheFactory').
-allbinary_package('org.allbinary.graphics.color').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, cacheInterface}, undefined),
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        STATIC_BLOCK = "Static Block",
        try
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, erlang:get({CommonStrings, 'START'}), 'ColorCacheFactory', STATIC_BLOCK),
            erlang:put(allbinary_java:static_key('ColorCacheFactory', cacheInterface), 'AutomaticCacheInterfaceFactory':getInstance('ColorCacheableFactory':new(), erlang:get({'CacheTypeFactory':getInstance(), 'CACHE'}), erlang:get({'CachePolicyFactory':getInstance(), 'THIRTY_MINUTES_TEN_THOUSAND_MAX'}))),
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, erlang:get({CommonStrings, 'END'}), 'ColorCacheFactory', STATIC_BLOCK)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), 'ColorCacheFactory', STATIC_BLOCK, E)
        end,
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance() ->
        erlang:get(allbinary_java:static_key('ColorCacheFactory', cacheInterface)).

