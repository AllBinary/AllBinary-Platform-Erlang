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
% package org.allbinary.media.image
% import java.awt.Graphics2D
% import java.awt.geom.AffineTransform
% import java.awt.image.BufferedImage
% import javax.microedition.lcdui.Image
% import org.allbinary.image.ImageCache

-module('ImageScaleUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageScaleUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, imageUtil}, 'ImageUtil':getInstance()),
    erlang:put({This, imageJ2SEUtil}, 'ImageJ2SEUtil':getInstance()),
    erlang:put({This, imageCreationUtil}, 'ImageCreationUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageScaleUtil', instance)).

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
createImage2(This, ImageCache, OriginalImage, ScaleNominatorX, ScaleDenominatorX, ScaleNominatorY, ScaleDenominatorY, Cached) when is_number(ScaleNominatorX), is_number(ScaleDenominatorX), is_number(ScaleNominatorY), is_number(ScaleDenominatorY), is_boolean(Cached) ->
        (erlang:get({This, '$class'})):createImage3(This, ImageCache, OriginalImage, ScaleNominatorX, ScaleDenominatorX, ScaleNominatorY, ScaleDenominatorY, Cached, true).

% throws Exception
createImage3(This, ImageCache, OriginalImage, ScaleNominatorX, ScaleDenominatorX, ScaleNominatorY, ScaleDenominatorY, Cached, Mutable) when is_number(ScaleNominatorX), is_number(ScaleDenominatorX), is_number(ScaleNominatorY), is_number(ScaleDenominatorY), is_boolean(Cached), is_boolean(Mutable) ->
        Width = (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage),
        Height = (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage),
        ScaleX = (ScaleNominatorX / ScaleDenominatorX),
        ScaleY = (ScaleNominatorY / ScaleDenominatorY),
        erlang:put({local, ?MODULE, 'N66253', image}, undefined),
        case Cached of
            true ->
            erlang:put({local, ?MODULE, 'N66253', image}, (erlang:get({ImageCache, '$class'})):get(ImageCache, atom_to_list(erlang:get({This, '$class'})), trunc(((float(Width) * ScaleX))), trunc(((float(Height) * ScaleY)))));
            false ->
            erlang:put({local, ?MODULE, 'N66253', image}, (erlang:get({ImageCache, '$class'})):get(ImageCache, "createImage", trunc(((float(Width) * ScaleX))), trunc(((float(Height) * ScaleY)))))
        end,
        (erlang:get({This, '$class'})):scale(This, OriginalImage, erlang:get({local, ?MODULE, 'N66253', image}), ScaleX, ScaleY, true),
        erlang:get({local, ?MODULE, 'N66253', image}).

% throws Exception
scale2(This, OriginalImage, OriginalImageArray, XimageToShowArray, Unused, ScaleX, ScaleY, MaxScaleX, MaxScaleY) when (is_tuple(OriginalImageArray) orelse OriginalImageArray =:= undefined), (is_tuple(XimageToShowArray) orelse XimageToShowArray =:= undefined), is_integer(Unused), is_number(ScaleX), is_number(ScaleY), is_number(MaxScaleX), is_number(MaxScaleY) ->
        erlang:put({local, ?MODULE, 'N67013', originalImageArray}, OriginalImageArray),
        case (((MaxScaleX * (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage)) > (fun(Target_N67061) -> (erlang:get({Target_N67061, '$class'})):getWidth(Target_N67061) end)(array:get(0, erlang:get({local, ?MODULE, 'N67013', originalImageArray})))) orelse ((MaxScaleY * (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)) > (fun(Target_N67119) -> (erlang:get({Target_N67119, '$class'})):getHeight(Target_N67119) end)(array:get(0, erlang:get({local, ?MODULE, 'N67013', originalImageArray}))))) of
            true ->
            erlang:put({local, ?MODULE, 'N67013', originalImageArray}, array:set(0, (fun(Target_N67173) -> (erlang:get({Target_N67173, '$class'})):createImage(Target_N67173, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage), (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage), MaxScaleX, MaxScaleY) end)(erlang:get({This, imageCreationUtil})), erlang:get({local, ?MODULE, 'N67013', originalImageArray})));
            false -> ok
        end,
        (erlang:get({This, '$class'})):scale(This, OriginalImage, array:get(0, erlang:get({local, ?MODULE, 'N67013', originalImageArray})), ScaleX, ScaleY, false).

scale(This, OriginalImage, NewMaxSizeImage, ScaleX, ScaleY, Clear) when is_number(ScaleX), is_number(ScaleY), is_boolean(Clear) ->
        BufferedImage = (fun(Target_N67561) -> (erlang:get({Target_N67561, '$class'})):getBufferedImage(Target_N67561, OriginalImage) end)(erlang:get({This, imageUtil})),
        NewBufferedImage = (fun(Target_N67625) -> (erlang:get({Target_N67625, '$class'})):getBufferedImage(Target_N67625, NewMaxSizeImage) end)(erlang:get({This, imageUtil})),
        At = 'AffineTransform':getScaleInstance(ScaleX, ScaleY),
        G = (erlang:get({NewBufferedImage, '$class'})):createGraphics(NewBufferedImage),
        case Clear of
            true ->
            (erlang:get({G, '$class'})):setBackground(G, erlang:get({erlang:get({This, imageJ2SEUtil}), 'TRANSPARENT_COLOR'})),
            (erlang:get({G, '$class'})):clearRect(G, 0, 0, (erlang:get({NewBufferedImage, '$class'})):getWidth(NewBufferedImage), (erlang:get({NewBufferedImage, '$class'})):getHeight(NewBufferedImage));
            false -> ok
        end,
        (erlang:get({G, '$class'})):drawRenderedImage(G, BufferedImage, At),
        (erlang:get({G, '$class'})):dispose(G).

