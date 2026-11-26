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
% import javax.microedition.lcdui.Image
% import org.allbinary.logic.communication.log.LogUtil
% import org.microemu.device.playn.PlaynImmutableImage
% import org.microemu.device.playn.PlaynMutableImage
% import playn.core.CanvasImage
% import playn.core.CanvasSurface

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
        erlang:put({local, ?MODULE, 'N65923', scaledImages}, array:new(array:size(Images), {default, undefined})),
        erlang:put({local, ?MODULE, 'N65923', index}, array:size(Images)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N65923', index}, erlang:get({local, ?MODULE, 'N65923', index}) - 1), erlang:get({local, ?MODULE, 'N65923', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N65923', scaledImages}, array:set(erlang:get({local, ?MODULE, 'N65923', index}), (erlang:get({This, '$class'})):scale(This, array:get(erlang:get({local, ?MODULE, 'N65923', index}), Images), Width, Height), erlang:get({local, ?MODULE, 'N65923', scaledImages}))),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N65923', scaledImages}).

% throws Exception
scale(This, Image, Width, Height) when is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N66249', originalPlayNImage}, undefined),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            erlang:put({local, ?MODULE, 'N66249', originalHTMLImage}, Image),
            erlang:put({local, ?MODULE, 'N66249', originalPlayNImage}, (fun(Target_N66529) -> (erlang:get({Target_N66529, '$class'})):getImage(Target_N66529) end)(erlang:get({local, ?MODULE, 'N66249', originalHTMLImage})));
            false ->
            erlang:put({local, ?MODULE, 'N66249', originalHTMLImage}, Image),
            erlang:put({local, ?MODULE, 'N66249', originalPlayNImage}, (fun(Target_N66403) -> (erlang:get({Target_N66403, '$class'})):getImage(Target_N66403) end)(erlang:get({local, ?MODULE, 'N66249', originalHTMLImage})))
        end,
        ScaledImage = 'Image':createImage(Width, Height),
        HtmlImage = ScaledImage,
        CanvasImage = (erlang:get({HtmlImage, '$class'})):getImage(HtmlImage),
        CanvasSurface = (erlang:get({HtmlImage, '$class'})):getCanvasSurface(HtmlImage, CanvasImage),
        (erlang:get({CanvasSurface, '$class'})):drawImage(CanvasSurface, erlang:get({local, ?MODULE, 'N66249', originalPlayNImage}), 0, 0, (erlang:get({ScaledImage, '$class'})):getWidth(ScaledImage), (erlang:get({ScaledImage, '$class'})):getHeight(ScaledImage), 0, 0, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image)),
        ScaledImage.

