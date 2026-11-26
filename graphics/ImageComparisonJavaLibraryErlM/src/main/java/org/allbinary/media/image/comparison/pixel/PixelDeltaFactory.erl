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
% package org.allbinary.media.image.comparison.pixel
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.cache.AutomaticCacheInterface
% import org.allbinary.logic.util.cache.CacheInterfaceFactory
% import org.allbinary.logic.util.cache.CachePolicyFactory
% import org.allbinary.logic.util.cache.CacheTypeFactory
% import org.allbinary.media.image.comparison.color.ColorDelta
% import org.allbinary.media.image.comparison.color.ColorDeltaFactory
% import org.allbinary.string.CommonStrings

-module('PixelDeltaFactory').
-allbinary_package('org.allbinary.media.image.comparison.pixel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, cacheInterface}, undefined),
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        STATIC_BLOCK = "Static Block",
        Instance = "PixelDeltaFactory",
        try
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, erlang:get({CommonStrings, 'START'}), Instance, STATIC_BLOCK),
            erlang:put(allbinary_java:static_key('PixelDeltaFactory', cacheInterface), 'CacheInterfaceFactory':getInstance(erlang:get({'CacheTypeFactory':getInstance(), 'CACHE'}), erlang:get({'CachePolicyFactory':getInstance(), 'THIRTY_MINUTES_TEN_THOUSAND_MAX'}))),
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, erlang:get({CommonStrings, 'END'}), Instance, STATIC_BLOCK)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), Instance, STATIC_BLOCK, E)
        end,
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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

% throws Exception
getInstance(X, Y, Rgb1, Rgb2) when is_integer(X), is_integer(Y), is_integer(Rgb1), is_integer(Rgb2) ->
        Point = (fun(Target_N66554) -> (erlang:get({Target_N66554, '$class'})):createXY(Target_N66554, X, Y) end)('PointFactory':getInstance()),
        ColorDelta = 'ColorDeltaFactory':getInstance(Rgb1, Rgb2),
        erlang:put({local, ?MODULE, 'N66535', pixelDelta}, (fun(Target_N66689) -> (erlang:get({Target_N66689, '$class'})):get(Target_N66689, 'PixelDelta':getKey(Point, ColorDelta)) end)(erlang:get(allbinary_java:static_key('PixelDeltaFactory', cacheInterface)))),
        case (erlang:get({local, ?MODULE, 'N66535', pixelDelta}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66535', pixelDelta}, 'PixelDelta':new(Point, ColorDelta));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66535', pixelDelta}).

