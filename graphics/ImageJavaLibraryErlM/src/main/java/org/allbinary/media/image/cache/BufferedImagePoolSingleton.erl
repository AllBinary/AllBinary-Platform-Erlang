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
% package org.allbinary.media.image.cache
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.cache.CachePolicyFactory
% import org.allbinary.logic.util.cache.PoolInterface
% import org.allbinary.logic.util.cache.PoolInterfaceFactory
% import org.allbinary.logic.util.cache.PoolTypeFactory
% import org.allbinary.string.CommonStrings

-module('BufferedImagePoolSingleton').
-allbinary_package('org.allbinary.media.image.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, poolInterface}, undefined),
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        STATIC_BLOCK = "Static Block",
        Instance = "BufferedImagePoolSingleton",
        try
            (get({LogUtil, '$class'})):putF(LogUtil, get({CommonStrings, 'START'}), Instance, STATIC_BLOCK),
            put(allbinary_java:static_key('BufferedImagePoolSingleton', poolInterface), 'PoolInterfaceFactory':getInstance('BufferedImageCacheableFactory':new(), get({'PoolTypeFactory':getInstance(), 'VECTOR_POOL'}), get({'CachePolicyFactory':getInstance(), 'MAX_TIME_THOUSAND_MAX'}))),
            (get({LogUtil, '$class'})):putF(LogUtil, get({CommonStrings, 'END'}), Instance, STATIC_BLOCK)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({LogUtil, '$class'})):put(LogUtil, get({CommonStrings, 'EXCEPTION'}), Instance, STATIC_BLOCK, E)
        end,
    ok.

init_fields(This) ->
    ok.



new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance() ->
        get(allbinary_java:static_key('BufferedImagePoolSingleton', poolInterface)).

