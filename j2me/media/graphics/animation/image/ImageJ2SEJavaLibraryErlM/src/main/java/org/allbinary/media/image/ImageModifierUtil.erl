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
% import java.awt.image.BufferedImage
% import java.awt.image.ColorModel
% import java.awt.image.WritableRaster
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonStrings

-module('ImageModifierUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageModifierUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, imageUtil}, 'ImageUtil':getInstance()),
    erlang:put({This, colorArray}, array:new(1, {default, 0})),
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
        erlang:get(allbinary_java:static_key('ImageModifierUtil', instance)).

setBasicColorP(This, BasicColor) ->
        ok.

setColor(This, UnusedOriginalImage, Image, ImageIndex, BasicColor) when is_integer(ImageIndex) ->
        NewBufferedImage = (fun(Target_N66097) -> (erlang:get({Target_N66097, '$class'})):getBufferedImage(Target_N66097, Image) end)(erlang:get({This, imageUtil})),
        R = erlang:get({BasicColor, red}),
        G = erlang:get({BasicColor, green}),
        B = erlang:get({BasicColor, blue}),
        Width = (erlang:get({Image, '$class'})):getWidth(Image),
        Height = (erlang:get({Image, '$class'})):getHeight(Image),
        erlang:put({local, ?MODULE, 'N66071', colorModel}, undefined),
        erlang:put({local, ?MODULE, 'N66071', dataElements}, undefined),
        erlang:put({local, ?MODULE, 'N66071', ax}, 0),
        erlang:put({local, ?MODULE, 'N66071', rx}, 0),
        erlang:put({local, ?MODULE, 'N66071', gx}, 0),
        erlang:put({local, ?MODULE, 'N66071', bx}, 0),
        lists:foreach(fun(Index) ->
            lists:foreach(fun(Index2) ->
                erlang:put({local, ?MODULE, 'N66071', colorModel}, (erlang:get({NewBufferedImage, '$class'})):getColorModel(NewBufferedImage)),
                erlang:put({local, ?MODULE, 'N66071', dataElements}, (fun(Target_N66587) -> (erlang:get({Target_N66587, '$class'})):getDataElements(Target_N66587, Index, Index2, undefined) end)((erlang:get({NewBufferedImage, '$class'})):getRaster(NewBufferedImage))),
                erlang:put({local, ?MODULE, 'N66071', ax}, (fun(Target_N66650) -> (erlang:get({Target_N66650, '$class'})):getAlpha(Target_N66650, erlang:get({local, ?MODULE, 'N66071', dataElements})) end)(erlang:get({local, ?MODULE, 'N66071', colorModel}))),
                erlang:put({local, ?MODULE, 'N66071', rx}, (fun(Target_N66694) -> (erlang:get({Target_N66694, '$class'})):getRed(Target_N66694, erlang:get({local, ?MODULE, 'N66071', dataElements})) end)(erlang:get({local, ?MODULE, 'N66071', colorModel}))),
                erlang:put({local, ?MODULE, 'N66071', gx}, (fun(Target_N66738) -> (erlang:get({Target_N66738, '$class'})):getGreen(Target_N66738, erlang:get({local, ?MODULE, 'N66071', dataElements})) end)(erlang:get({local, ?MODULE, 'N66071', colorModel}))),
                erlang:put({local, ?MODULE, 'N66071', bx}, (fun(Target_N66782) -> (erlang:get({Target_N66782, '$class'})):getBlue(Target_N66782, erlang:get({local, ?MODULE, 'N66071', dataElements})) end)(erlang:get({local, ?MODULE, 'N66071', colorModel}))),
                case (((erlang:get({local, ?MODULE, 'N66071', rx}) =/= 0) orelse (erlang:get({local, ?MODULE, 'N66071', gx}) =/= 0)) orelse (erlang:get({local, ?MODULE, 'N66071', bx}) =/= 0)) of
                    true ->
                    (erlang:get({NewBufferedImage, '$class'})):setRGB(NewBufferedImage, Index, Index2, (((((erlang:get({local, ?MODULE, 'N66071', ax}) bsl 24)) bor ((R bsl 16))) bor ((G bsl 8))) bor (B)));
                    false -> ok
                end
            end, lists:seq(0, Height - 1))
        end, lists:seq(0, Width - 1)).

changeColor(This, UnusedOriginalImage, Image, ImageIndex, BasicColor) when is_integer(ImageIndex) ->
        NewBufferedImage = (fun(Target_N67284) -> (erlang:get({Target_N67284, '$class'})):getBufferedImage(Target_N67284, Image) end)(erlang:get({This, imageUtil})),
        MAX = 255.0,
        R = ((float(erlang:get({BasicColor, red}))) / MAX),
        G = ((float(erlang:get({BasicColor, green}))) / MAX),
        B = ((float(erlang:get({BasicColor, blue}))) / MAX),
        Width = (erlang:get({Image, '$class'})):getWidth(Image),
        Height = (erlang:get({Image, '$class'})):getHeight(Image),
        erlang:put({local, ?MODULE, 'N67258', colorModel}, undefined),
        erlang:put({local, ?MODULE, 'N67258', dataElements}, undefined),
        erlang:put({local, ?MODULE, 'N67258', ax}, 0),
        erlang:put({local, ?MODULE, 'N67258', rx}, 0),
        erlang:put({local, ?MODULE, 'N67258', gx}, 0),
        erlang:put({local, ?MODULE, 'N67258', bx}, 0),
        lists:foreach(fun(Index) ->
            lists:foreach(fun(Index2) ->
                erlang:put({local, ?MODULE, 'N67258', colorModel}, (erlang:get({NewBufferedImage, '$class'})):getColorModel(NewBufferedImage)),
                erlang:put({local, ?MODULE, 'N67258', dataElements}, (fun(Target_N67883) -> (erlang:get({Target_N67883, '$class'})):getDataElements(Target_N67883, Index, Index2, undefined) end)((erlang:get({NewBufferedImage, '$class'})):getRaster(NewBufferedImage))),
                erlang:put({local, ?MODULE, 'N67258', ax}, (fun(Target_N67946) -> (erlang:get({Target_N67946, '$class'})):getAlpha(Target_N67946, erlang:get({local, ?MODULE, 'N67258', dataElements})) end)(erlang:get({local, ?MODULE, 'N67258', colorModel}))),
                erlang:put({local, ?MODULE, 'N67258', rx}, (fun(Target_N67990) -> (erlang:get({Target_N67990, '$class'})):getRed(Target_N67990, erlang:get({local, ?MODULE, 'N67258', dataElements})) end)(erlang:get({local, ?MODULE, 'N67258', colorModel}))),
                erlang:put({local, ?MODULE, 'N67258', gx}, (fun(Target_N68034) -> (erlang:get({Target_N68034, '$class'})):getGreen(Target_N68034, erlang:get({local, ?MODULE, 'N67258', dataElements})) end)(erlang:get({local, ?MODULE, 'N67258', colorModel}))),
                erlang:put({local, ?MODULE, 'N67258', bx}, (fun(Target_N68078) -> (erlang:get({Target_N68078, '$class'})):getBlue(Target_N68078, erlang:get({local, ?MODULE, 'N67258', dataElements})) end)(erlang:get({local, ?MODULE, 'N67258', colorModel}))),
                erlang:put({local, ?MODULE, 'N67258', rx}, trunc((erlang:get({local, ?MODULE, 'N67258', rx}) * R))),
                erlang:put({local, ?MODULE, 'N67258', gx}, trunc((erlang:get({local, ?MODULE, 'N67258', gx}) * G))),
                erlang:put({local, ?MODULE, 'N67258', bx}, trunc((erlang:get({local, ?MODULE, 'N67258', bx}) * B))),
                (erlang:get({NewBufferedImage, '$class'})):setRGB(NewBufferedImage, Index, Index2, (((((erlang:get({local, ?MODULE, 'N67258', ax}) bsl 24)) bor ((erlang:get({local, ?MODULE, 'N67258', rx}) bsl 16))) bor ((erlang:get({local, ?MODULE, 'N67258', gx}) bsl 8))) bor (erlang:get({local, ?MODULE, 'N67258', bx}))))
            end, lists:seq(0, Height - 1))
        end, lists:seq(0, Width - 1)).

setAlpha(This, UnusedOriginalImage, Image, ImageIndex, AlphaInt) when is_integer(ImageIndex), is_integer(AlphaInt) ->
        Alpha = AlphaInt,
        NewBufferedImage = (fun(Target_N68626) -> (erlang:get({Target_N68626, '$class'})):getBufferedImage(Target_N68626, Image) end)(erlang:get({This, imageUtil})),
        Width = (erlang:get({Image, '$class'})):getWidth(Image),
        Height = (erlang:get({Image, '$class'})):getHeight(Image),
        Raster = (erlang:get({NewBufferedImage, '$class'})):getAlphaRaster(NewBufferedImage),
        lists:foreach(fun(Index) ->
            lists:foreach(fun(Index2) ->
                (erlang:get({Raster, '$class'})):getPixel(Raster, Index, Index2, erlang:get({This, colorArray})),
                erlang:put({This, colorArray}, array:set(0, (Alpha band array:get(0, erlang:get({This, colorArray}))), erlang:get({This, colorArray}))),
                (erlang:get({Raster, '$class'})):setPixel(Raster, Index, Index2, erlang:get({This, colorArray}))
            end, lists:seq(0, Height - 1))
        end, lists:seq(0, Width - 1)).

getImageArray(This, OriginalImageArray) when (is_tuple(OriginalImageArray) orelse OriginalImageArray =:= undefined) ->
        try
        try
            erlang:put({local, ?MODULE, 'N69240', newImageArray}, array:new(array:size(OriginalImageArray), {default, undefined})),
            Size = array:size(erlang:get({local, ?MODULE, 'N69240', newImageArray})),
            erlang:put({local, ?MODULE, 'N69240', originalImage}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N69240', originalImage}, array:get(Index, OriginalImageArray)),
                Image = (fun(Target_N69469) -> (erlang:get({Target_N69469, '$class'})):createImageWH(Target_N69469, (fun(Target_N69494) -> (erlang:get({Target_N69494, '$class'})):getWidth(Target_N69494) end)(erlang:get({local, ?MODULE, 'N69240', originalImage})), (fun(Target_N69510) -> (erlang:get({Target_N69510, '$class'})):getHeight(Target_N69510) end)(erlang:get({local, ?MODULE, 'N69240', originalImage}))) end)('ImageCreationUtil':getInstance()),
                (fun(Target_N69548) -> (erlang:get({Target_N69548, '$class'})):drawImage(Target_N69548, erlang:get({local, ?MODULE, 'N69240', originalImage}), 0, 0, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))) end)((erlang:get({Image, '$class'})):getGraphics(Image)),
                erlang:put({local, ?MODULE, 'N69240', newImageArray}, array:set(Index, Image, erlang:get({local, ?MODULE, 'N69240', newImageArray})))
            end, lists:seq(0, Size - 1)),
            throw({'$return', erlang:get({local, ?MODULE, 'N69240', newImageArray})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putOE(erlang:get({CommonStrings, 'EXCEPTION'}), This, "getImageArray", E),
            throw({'$return', OriginalImageArray})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

handleImage(This, ImageArray, Index, Image) when (is_tuple(ImageArray) orelse ImageArray =:= undefined), is_integer(Index) ->
        ok.

reset(This) ->
        ok.

