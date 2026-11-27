%
% AllBinary Open License Version 1
% Copyright (c) 2023 AllBinary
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
% package org.allbinary.media.image
% import javax.microedition.lcdui.MidpImage

-module('ImageJ2MEScaleUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageJ2MEScaleUtil':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageJ2MEScaleUtil', instance)).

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
scaleArray(This, Images, Width, Height) when (is_tuple(Images) orelse Images =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N65739', scaledImages}, array:new(array:size(Images), {default, undefined})),
        erlang:put({local, ?MODULE, 'N65739', index}, array:size(Images)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N65739', index}, erlang:get({local, ?MODULE, 'N65739', index}) - 1), erlang:get({local, ?MODULE, 'N65739', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N65739', scaledImages}, array:set(erlang:get({local, ?MODULE, 'N65739', index}), (erlang:get({This, '$class'})):scale(This, array:get(erlang:get({local, ?MODULE, 'N65739', index}), Images), Width, Height), erlang:get({local, ?MODULE, 'N65739', scaledImages}))),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N65739', scaledImages}).

% throws Exception
scale(This, Image, Width, Height) when is_integer(Width), is_integer(Height) ->
        SourceWidth = (erlang:get({Image, '$class'})):getWidth(Image),
        SourceHeight = (erlang:get({Image, '$class'})):getHeight(Image),
        OriginalData = array:new(((erlang:get({Image, '$class'})):getWidth(Image) * (erlang:get({Image, '$class'})):getHeight(Image)), {default, 0}),
        (erlang:get({Image, '$class'})):getRGB(Image, OriginalData, 0, (erlang:get({Image, '$class'})):getWidth(Image), 0, 0, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image)),
        erlang:put({local, ?MODULE, 'N66097', scaledData}, array:new((Width * Height), {default, 0})),
        HeightRatioFactor = (((8 * SourceHeight)) div Height),
        WidthRatioFactor = (((8 * SourceWidth)) div Width),
        erlang:put({local, ?MODULE, 'N66097', scaledIndex}, (array:size(erlang:get({local, ?MODULE, 'N66097', scaledData})) - 1)),
        erlang:put({local, ?MODULE, 'N66097', dx}, 0),
        erlang:put({local, ?MODULE, 'N66097', dy}, 0),
        erlang:put({local, ?MODULE, 'N66097', index}, Height),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66097', index}, erlang:get({local, ?MODULE, 'N66097', index}) - 1), erlang:get({local, ?MODULE, 'N66097', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66097', dy}, (((erlang:get({local, ?MODULE, 'N66097', index}) * HeightRatioFactor)) bsr 3)),
            erlang:put({local, ?MODULE, 'N66097', index2}, Width),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66097', index2}, erlang:get({local, ?MODULE, 'N66097', index2}) - 1), erlang:get({local, ?MODULE, 'N66097', index2}) end >= 0) of true ->
                erlang:put({local, ?MODULE, 'N66097', dx}, (((erlang:get({local, ?MODULE, 'N66097', index2}) * WidthRatioFactor)) bsr 3)),
                erlang:put({local, ?MODULE, 'N66097', scaledData}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N66097', scaledIndex}), erlang:put({local, ?MODULE, 'N66097', scaledIndex}, erlang:get({local, ?MODULE, 'N66097', scaledIndex}) - 1)), array:get((((SourceWidth * erlang:get({local, ?MODULE, 'N66097', dy}))) + erlang:get({local, ?MODULE, 'N66097', dx})), OriginalData), erlang:get({local, ?MODULE, 'N66097', scaledData}))),
                Loop();
            false -> ok end end)(),
            Loop();
        false -> ok end end)(),
        ScaledImage = 'MidpImage':createRGBImage(erlang:get({local, ?MODULE, 'N66097', scaledData}), Width, Height, true),
        ScaledImage.

