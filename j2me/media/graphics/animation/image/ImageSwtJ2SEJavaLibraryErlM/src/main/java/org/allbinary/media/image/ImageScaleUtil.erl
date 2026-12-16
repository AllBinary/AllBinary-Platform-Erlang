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
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.image.ImageCache
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('ImageScaleUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageScaleUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pImageScaleUtil'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'imageCopyUtil_pImageScaleUtil'}, 'ImageCopyUtil':getInstance()),
    erlang:put({This, 'gameFeatureFactory_pImageScaleUtil'}, 'GameFeatureFactory':getInstance()),
    erlang:put({This, 'features_pImageScaleUtil'}, 'Features':getInstance()),
    erlang:put({This, 'NO_COPY_pImageScaleUtil'}, "SWT should not copy images after initial loading as the alpha is not honored"),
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
        try
        case (not (fun(Target_N66465) -> (erlang:get({Target_N66465, '$class'})):isFeature(Target_N66465, erlang:get({erlang:get({This, 'gameFeatureFactory_pImageScaleUtil'}), 'POST_IMAGE_LOADING_MODIFICATION'})) end)(erlang:get({This, 'features_pImageScaleUtil'}))) of
            true ->
            (fun(Target_N66515) -> (erlang:get({Target_N66515, '$class'})):putF(Target_N66515, erlang:get({This, 'NO_COPY_pImageScaleUtil'}), This, erlang:get({erlang:get({This, 'commonStrings_pImageScaleUtil'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            throw({'$return', OriginalImage});
            false -> ok
        end,
        Width = (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage),
        Height = (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage),
        ScaleX = (ScaleNominatorX / ScaleDenominatorX),
        ScaleY = (ScaleNominatorY / ScaleDenominatorY),
        ScaledImage = (fun(Target_N66798) -> (erlang:get({Target_N66798, '$class'})):createImageWH(Target_N66798, OriginalImage, trunc(((ScaleX * float(Width)))), trunc(((ScaleY * float(Height)))), Mutable) end)(erlang:get({This, 'imageCopyUtil_pImageScaleUtil'})),
        ScaledImage
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
scale2(This, OriginalImage, OriginalImageArray, XimageToShowArray, Unused, ScaleX, ScaleY, MaxScaleX, MaxScaleY) when (is_tuple(OriginalImageArray) orelse OriginalImageArray =:= undefined), (is_tuple(XimageToShowArray) orelse XimageToShowArray =:= undefined), is_integer(Unused), is_number(ScaleX), is_number(ScaleY), is_number(MaxScaleX), is_number(MaxScaleY) ->
        erlang:put({local, ?MODULE, 'N67145', originalImageArray}, OriginalImageArray),
        begin OutArrayCall_N67156 = (erlang:get({This, '$class'})):scale(This, OriginalImage, erlang:get({local, ?MODULE, 'N67145', originalImageArray}), XimageToShowArray, Unused, ScaleX, ScaleY, MaxScaleX, MaxScaleY, true), erlang:put({local, ?MODULE, 'N67145', originalImageArray}, erlang:get({local, ?MODULE, 'N67455', originalImageArray})), OutArrayCall_N67156 end.

% throws Exception
scale(This, OriginalImage, OriginalImageArray, XimageToShowArray, Unused, ScaleX, ScaleY, MaxScaleX, MaxScaleY, Mutable) when (is_tuple(OriginalImageArray) orelse OriginalImageArray =:= undefined), (is_tuple(XimageToShowArray) orelse XimageToShowArray =:= undefined), is_integer(Unused), is_number(ScaleX), is_number(ScaleY), is_number(MaxScaleX), is_number(MaxScaleY), is_boolean(Mutable) ->
        erlang:put({local, ?MODULE, 'N67455', originalImageArray}, OriginalImageArray),
        try
        Width = (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage),
        Height = (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage),
        ScaledImage = (fun(Target_N67573) -> (erlang:get({Target_N67573, '$class'})):createImageWH(Target_N67573, OriginalImage, trunc(((ScaleX * float(Width)))), trunc(((ScaleY * float(Height)))), Mutable) end)(erlang:get({This, 'imageCopyUtil_pImageScaleUtil'})),
        erlang:put({local, ?MODULE, 'N67455', originalImageArray}, array:set(0, ScaledImage, erlang:get({local, ?MODULE, 'N67455', originalImageArray}))), erlang:put({'$out_array', 'scale', 9, 2}, erlang:get({local, ?MODULE, 'N67455', originalImageArray}))
        after
            case erlang:get({'$out_array_taking', 'scale', 9, 2}) of true -> ok; _ -> allbinary_java:publish_array_update(OriginalImageArray, erlang:get({local, ?MODULE, 'N67455', originalImageArray})) end,
            ok end.

