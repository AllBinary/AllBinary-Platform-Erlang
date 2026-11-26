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
% import org.allbinary.TsUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.cache.CacheableInterface
% import org.allbinary.media.image.comparison.color.ColorDelta
% import org.allbinary.string.CommonSeps

-module('PixelDelta').
-allbinary_package('org.allbinary.media.image.comparison.pixel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CacheableInterface
-allbinary_implements(['CacheableInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, point, undefined),
    allbinary_java:init_field(This, colorDelta, undefined),
    allbinary_java:init_field(This, key, undefined),
    ok.


new(Point, ColorDelta) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Point, ColorDelta),
    This.

'$init'(This, Point, ColorDelta) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setPoint(This, Point),
        (erlang:get({This, '$class'})):setColorDelta(This, ColorDelta),
        erlang:put({This, key}, 'PixelDelta':getKey((erlang:get({This, '$class'})):getPoint(This), (erlang:get({This, '$class'})):getColorDelta(This))).

getKey(This) ->
        erlang:get({This, key}).

getKey(Point, ColorDelta) ->
        (fun(Target_N66097) -> (erlang:get({Target_N66097, '$class'})):toString(Target_N66097) end)((fun(Target_N66104) -> (erlang:get({Target_N66104, '$class'})):append(Target_N66104, (fun(Target_N66206) -> (erlang:get({Target_N66206, '$class'})):toString(Target_N66206) end)((erlang:get({ColorDelta, '$class'})):getKey(ColorDelta))) end)((fun(Target_N66111) -> (erlang:get({Target_N66111, '$class'})):append(Target_N66111, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((fun(Target_N66118) -> (erlang:get({Target_N66118, '$class'})):appendint(Target_N66118, trunc((fun(Target_N66139) -> (erlang:get({Target_N66139, '$class'})):hashCode(Target_N66139, Point) end)('TsUtil':getInstance()))) end)('StringMaker':new())))).

getPoint(This) ->
        erlang:get({This, point}).

setPoint(This, Point) ->
        erlang:put({This, point}, Point).

getColorDelta(This) ->
        erlang:get({This, colorDelta}).

setColorDelta(This, ColorDelta) ->
        erlang:put({This, colorDelta}, ColorDelta).

toString(This) ->
        (fun(Target_N66544) -> (erlang:get({Target_N66544, '$class'})):toString(Target_N66544) end)((fun(Target_N66551) -> (erlang:get({Target_N66551, '$class'})):append(Target_N66551, (fun(Target_N66652) -> (erlang:get({Target_N66652, '$class'})):toString(Target_N66652) end)(erlang:get({This, colorDelta}))) end)((fun(Target_N66558) -> (erlang:get({Target_N66558, '$class'})):append(Target_N66558, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N66565) -> (erlang:get({Target_N66565, '$class'})):append(Target_N66565, (fun(Target_N66601) -> (erlang:get({Target_N66601, '$class'})):toString(Target_N66601) end)(erlang:get({This, point}))) end)((fun(Target_N66572) -> (erlang:get({Target_N66572, '$class'})):append(Target_N66572, "PixelDelta: Point: ") end)('StringMaker':new()))))).

