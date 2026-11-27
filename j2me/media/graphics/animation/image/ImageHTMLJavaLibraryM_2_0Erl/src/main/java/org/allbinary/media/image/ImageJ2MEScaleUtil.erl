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
% import org.allbinary.logic.communication.log.LogUtil
% import org.microemu.device.playn.PlaynImmutableImage
% import org.microemu.device.playn.PlaynMutableImage
% import playn.core.Canvas
% import playn.core.CoreImage
% import playn.core.ImageImpl
% import playn.core.PlayN
% import playn.html.HtmlGraphics
% import playn.html.HtmlImage

-module('ImageJ2MEScaleUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageJ2MEScaleUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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
        erlang:put({local, ?MODULE, 'N66004', scaledImages}, array:new(array:size(Images), {default, undefined})),
        erlang:put({local, ?MODULE, 'N66004', index}, array:size(Images)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66004', index}, erlang:get({local, ?MODULE, 'N66004', index}) - 1), erlang:get({local, ?MODULE, 'N66004', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66004', scaledImages}, array:set(erlang:get({local, ?MODULE, 'N66004', index}), (erlang:get({This, '$class'})):scale(This, array:get(erlang:get({local, ?MODULE, 'N66004', index}), Images), Width, Height), erlang:get({local, ?MODULE, 'N66004', scaledImages}))),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N66004', scaledImages}).

% throws Exception
scale(This, Image, Width, Height) when is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N66334', originalPlayNImage}, undefined),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            erlang:put({local, ?MODULE, 'N66334', originalHTMLImage}, Image),
            erlang:put({local, ?MODULE, 'N66334', originalPlayNImage}, (fun(Target_N66582) -> (erlang:get({Target_N66582, '$class'})):getImage(Target_N66582) end)(erlang:get({local, ?MODULE, 'N66334', originalHTMLImage})));
            false ->
            erlang:put({local, ?MODULE, 'N66334', originalHTMLImage}, Image),
            erlang:put({local, ?MODULE, 'N66334', originalPlayNImage}, (fun(Target_N66472) -> (erlang:get({Target_N66472, '$class'})):getImage(Target_N66472) end)(erlang:get({local, ?MODULE, 'N66334', originalHTMLImage})))
        end,
        ScaledImage = 'MidpImage':createImageWH(Width, Height),
        HtmlImage = ScaledImage,
        ScaledPlayNImage = (erlang:get({HtmlImage, '$class'})):getImage(HtmlImage),
        Canvas = (fun(Target_N66817) -> (erlang:get({Target_N66817, '$class'})):get(Target_N66817, ScaledPlayNImage) end)(((fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):graphics(Target_N66830) end)('PlayN':getInstance()))),
        (erlang:get({Canvas, '$class'})):drawScale(Canvas, erlang:get({local, ?MODULE, 'N66334', originalPlayNImage}), 0, 0, (erlang:get({ScaledImage, '$class'})):getWidth(ScaledImage), (erlang:get({ScaledImage, '$class'})):getHeight(ScaledImage), 0, 0, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image)),
        ScaledImage.

