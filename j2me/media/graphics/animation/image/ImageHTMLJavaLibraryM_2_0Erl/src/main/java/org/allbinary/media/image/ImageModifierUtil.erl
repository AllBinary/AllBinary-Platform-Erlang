% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.microemu.device.playn.PlaynImage
% import org.microemu.device.ResourceCallbackStrings
% import playn.core.Callback
% import playn.core.Canvas
% import playn.core.CoreImage
% import playn.core.ImageImpl
% import playn.html.HTMLPlaynUtil
% import org.allbinary.media.image.ImageModifierUtil.ImageCopyCallback

-module('ImageModifierUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, resourceCallbackStrings}, 'ResourceCallbackStrings':getInstance()),
    erlang:put({This, playnUtil}, 'HTMLPlaynUtil':getInstance()),
    allbinary_java:init_field(This, alphaArray, undefined),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstanceOrCreate() ->
        'ImageModifierUtil':new().

setColor(This, UnusedOriginalImage, Image, ImageIndex, BasicColor) when is_integer(ImageIndex) ->
        ok.

changeColor(This, UnusedOriginalImage, Image, ImageIndex, BasicColor) when is_integer(ImageIndex) ->
        ok.

setAlpha(This, OriginalImage, Image, ImageIndex, Alpha) when is_integer(ImageIndex), is_integer(Alpha) ->
        AlphaF = float(Alpha),
        AlphaFloat = (AlphaF / 255.0),
        (erlang:get({This, '$class'})):setAlphaF(This, OriginalImage, Image, ImageIndex, AlphaFloat).

setAlphaF(This, OriginalImage, Image, ImageIndex, Alpha) when is_integer(ImageIndex), is_number(Alpha) ->
        case array:get(ImageIndex, erlang:get({This, alphaArray})) of
            true ->
            erlang:put({This, alphaArray}, array:set(ImageIndex, false, erlang:get({This, alphaArray}))),
            (erlang:get({This, '$class'})):setAlpha2(This, OriginalImage, Image, ImageIndex, Alpha);
            false -> ok
        end.

setAlpha2(This, OriginalImage, Image, ImageIndex, Alpha) when is_integer(ImageIndex), is_number(Alpha) ->
        HtmlImage = Image,
        CanvasImage = (erlang:get({HtmlImage, '$class'})):getImage(HtmlImage),
        OriginalPlaynImage = (erlang:get({(OriginalImage), '$class'})):getImage((OriginalImage)),
        Canvas = (fun(Target_N67204) -> (erlang:get({Target_N67204, '$class'})):getCanvas(Target_N67204, CanvasImage) end)(erlang:get({This, playnUtil})),
        (erlang:get({Canvas, '$class'})):clear(Canvas),
        (erlang:get({Canvas, '$class'})):setAlpha(Canvas, Alpha),
        (erlang:get({Canvas, '$class'})):draw(Canvas, OriginalPlaynImage, 0, 0).

setAlpha3(This, Image, Alpha) when is_number(Alpha) ->
        AlphaF = Alpha,
        AlphaFloat = (AlphaF / 255.0),
        HtmlImage = Image,
        CanvasImage = (erlang:get({HtmlImage, '$class'})):getImage(HtmlImage),
        Canvas = (fun(Target_N67681) -> (erlang:get({Target_N67681, '$class'})):getCanvas(Target_N67681, CanvasImage) end)(erlang:get({This, playnUtil})),
        (erlang:get({Canvas, '$class'})):setAlpha(Canvas, AlphaFloat).

getImageArray(This, OriginalImageArray) when (is_tuple(OriginalImageArray) orelse OriginalImageArray =:= undefined) ->
        Size = array:size(OriginalImageArray),
        erlang:put({This, alphaArray}, array:new(Size, {default, false})),
        erlang:put({local, ?MODULE, 'N67823', imageArray}, array:new(Size, {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67823', imageArray}, array:set(Index, array:get(Index, OriginalImageArray), erlang:get({local, ?MODULE, 'N67823', imageArray}))),
            (erlang:get({This, '$class'})):handleImage(This, erlang:get({local, ?MODULE, 'N67823', imageArray}), Index, array:get(Index, OriginalImageArray))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N67823', imageArray}).

handleImage(This, ImageArray, Index, Image) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(Index) ->
        Image3 = (erlang:get({(Image), '$class'})):getImage((Image)),
        case (Image3 =/= undefined) of
            true ->
            case (((erlang:get({Image3, '$class'})):isReady(Image3) orelse (((erlang:get({Image3, '$class'})):width(Image3) + (erlang:get({Image3, '$class'})):height(Image3)) =< 0)) orelse ((erlang:get({Image, '$class'})):getName(Image) =:= erlang:get({erlang:get({This, resourceCallbackStrings}), 'FROM_DATA'}))) of
                true ->
                (erlang:get({This, '$class'})):copy(This, ImageArray, Index, Image, Image3);
                false ->
                Callback = 'ImageCopyCallback':new(This, This, ImageArray, Index, Image, Image3),
                (erlang:get({Image3, '$class'})):addCallback(Image3, Callback)
            end;
            false ->
            (fun(Target_N68351) -> (erlang:get({Target_N68351, '$class'})):putF(Target_N68351, (erlang:get({erlang:get({This, resourceCallbackStrings}), 'NULL'}) + (erlang:get({Image, '$class'})):isMutable(Image)), This, erlang:get({erlang:get({This, resourceCallbackStrings}), 'HANDLE_IMAGE'})) end)(erlang:get({This, logUtil}))
        end.

copy(This, ImageArray, Index, Image, Image3) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(Index) ->
        erlang:put({local, ?MODULE, 'N68842', imageArray}, ImageArray),
        try
        try
            Image2 = 'MidpImage':createImageWH(trunc((erlang:get({Image3, '$class'})):width(Image3)), trunc((erlang:get({Image3, '$class'})):height(Image3))),
            Graphics = (erlang:get({Image2, '$class'})):getGraphics(Image2),
            (erlang:get({Graphics, '$class'})):drawImage(Graphics, Image, 0, 0, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
            erlang:put({local, ?MODULE, 'N68842', imageArray}, array:set(Index, Image2, erlang:get({local, ?MODULE, 'N68842', imageArray})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69122) -> (erlang:get({Target_N69122, '$class'})):putF(Target_N69122, (erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}) + erlang:get({erlang:get({This, resourceCallbackStrings}), 'DONE'})), This, erlang:get({erlang:get({This, resourceCallbackStrings}), 'HANDLE_IMAGE'})) end)(erlang:get({This, logUtil}))
        end
        after
            allbinary_java:publish_array_update(ImageArray, erlang:get({local, ?MODULE, 'N68842', imageArray})),
            ok end.

reset(This) ->
        Size = array:size(erlang:get({This, alphaArray})),
        lists:foreach(fun(Index) ->
            erlang:put({This, alphaArray}, array:set(Index, true, erlang:get({This, alphaArray})))
        end, lists:seq(0, Size - 1)).

