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
% package org.allbinary.image
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.image.AnimationFactoryInitializationVisitor
% import org.allbinary.animation.image.BaseImageAnimationFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.ScaleProperties
% import org.allbinary.media.image.ImageJ2MEScaleUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings

-module('AnimationFactoryImageScaleUtil').
-allbinary_package('org.allbinary.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AnimationFactoryImageScaleUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, imageScaleUtil}, 'ImageJ2MEScaleUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('AnimationFactoryImageScaleUtil', instance)).

% throws Exception
createImage(This, Image, Width, Height, ScaleWidth, ScaleHeight) when is_integer(Width), is_integer(Height), is_integer(ScaleWidth), is_integer(ScaleHeight) ->
        erlang:put({local, ?MODULE, 'N66000', scaledImage}, undefined),
        case ((ScaleWidth =/= 0) andalso (ScaleHeight =/= 0)) of
            true ->
            ScaleX = ((float(ScaleWidth)) / (float(Width))),
            ScaleY = ((float(ScaleHeight)) / (float(Height))),
            case ((((ScaleX == 1.0) andalso (ScaleY == 1.0))) orelse (((ScaleX == 0.0) orelse (ScaleY == 0.0)))) of
                true ->
                erlang:put({local, ?MODULE, 'N66000', scaledImage}, Image);
                false ->
                ScaledWidth = trunc(((ScaleX * float(Width)))),
                ScaledHeight = trunc(((ScaleY * float(Height)))),
                erlang:put({local, ?MODULE, 'N66000', scaledImage}, (fun(Target_N66513) -> (erlang:get({Target_N66513, '$class'})):scale(Target_N66513, Image, ScaledWidth, ScaledHeight) end)(erlang:get({This, imageScaleUtil})))
            end;
            false ->
            erlang:put({local, ?MODULE, 'N66000', scaledImage}, Image)
        end,
        erlang:get({local, ?MODULE, 'N66000', scaledImage}).

% throws Exception
processAdjust(This, BaseImageAnimationFactory) ->
        ScaleProperties = (erlang:get({BaseImageAnimationFactory, '$class'})):getScalePropertiesP(BaseImageAnimationFactory),
        case ((erlang:get({ScaleProperties, scaleWidth}) =/= 0) andalso (erlang:get({ScaleProperties, scaleHeight}) =/= 0)) of
            true ->
            AnimationFactoryInitializationVisitor = (erlang:get({BaseImageAnimationFactory, '$class'})):getAnimationFactoryInitializationVisitorP(BaseImageAnimationFactory),
            ScaleX = ((float(erlang:get({ScaleProperties, scaleWidth}))) / (float(erlang:get({AnimationFactoryInitializationVisitor, width})))),
            ScaleY = ((float(erlang:get({ScaleProperties, scaleHeight}))) / (float(erlang:get({AnimationFactoryInitializationVisitor, height})))),
            case ((((ScaleX == 1.0) andalso (ScaleY == 1.0))) orelse (((ScaleX == 0.0) orelse (ScaleY == 0.0)))) of
                true ->
                ok;
                false ->
                erlang:put({AnimationFactoryInitializationVisitor, dx}, trunc(((erlang:get({AnimationFactoryInitializationVisitor, originalDx}) * ScaleX)))),
                erlang:put({AnimationFactoryInitializationVisitor, dy}, trunc(((erlang:get({AnimationFactoryInitializationVisitor, originalDy}) * ScaleY))))
            end;
            false ->
            ok
        end.

