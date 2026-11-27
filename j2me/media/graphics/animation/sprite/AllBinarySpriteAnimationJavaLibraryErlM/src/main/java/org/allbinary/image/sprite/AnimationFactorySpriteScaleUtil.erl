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
% package org.allbinary.image.sprite
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.game.Sprite
% import org.allbinary.game.layer.SpriteFactory
% import org.allbinary.graphics.opengles.OpenGLUtil
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.image.opengles.OpenGLESImageExclusionUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.J2SEMath
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.image.ImageScaleUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings

-module('AnimationFactorySpriteScaleUtil').
-allbinary_package('org.allbinary.image.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AnimationFactorySpriteScaleUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, imageCache}, 'ImageCacheFactory':getInstance()),
    erlang:put({This, imageScaleUtil}, 'ImageScaleUtil':getInstance()),
    erlang:put({This, openGLUtil}, 'OpenGLUtil':getInstance()),
    erlang:put({This, j2seMath}, 'J2SEMath':getInstance()),
    erlang:put({This, openGLESImageExclusionUtil}, 'OpenGLESImageExclusionUtil':getInstance()),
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
        erlang:get(allbinary_java:static_key('AnimationFactorySpriteScaleUtil', instance)).

% throws Exception
createImage(This, Image, Width, Height, ScaleWidth, ScaleHeight) when is_integer(Width), is_integer(Height), is_integer(ScaleWidth), is_integer(ScaleHeight) ->
        SpriteFactory = 'SpriteFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N66324', sprite}, undefined),
        erlang:put({local, ?MODULE, 'N66324', scaledImage}, undefined),
        case ((ScaleWidth =/= 0) andalso (ScaleHeight =/= 0)) of
            true ->
            erlang:put({local, ?MODULE, 'N66324', scaleX}, ((float(ScaleWidth)) / (float(Width)))),
            erlang:put({local, ?MODULE, 'N66324', scaleY}, ((float(ScaleHeight)) / (float(Height)))),
            case ((((erlang:get({local, ?MODULE, 'N66324', scaleX}) == 1.0) andalso (erlang:get({local, ?MODULE, 'N66324', scaleY}) == 1.0))) orelse (((erlang:get({local, ?MODULE, 'N66324', scaleX}) == 0.0) orelse (erlang:get({local, ?MODULE, 'N66324', scaleY}) == 0.0)))) of
                true ->
                erlang:put({local, ?MODULE, 'N66324', scaledImage}, (fun(Target_N67690) -> (erlang:get({Target_N67690, '$class'})):addImage(Target_N67690, Image) end)(erlang:get({This, openGLUtil}))),
                erlang:put({local, ?MODULE, 'N66324', sprite}, (erlang:get({SpriteFactory, '$class'})):createSprite(SpriteFactory, erlang:get({local, ?MODULE, 'N66324', scaledImage}), Width, Height));
                false ->
                case (fun(Target_N66844) -> (erlang:get({Target_N66844, '$class'})):isCustomScaling(Target_N66844, Image) end)(erlang:get({This, openGLESImageExclusionUtil})) of
                    true ->
                    Width2 = (fun(Target_N66897) -> (erlang:get({Target_N66897, '$class'})):round(Target_N66897, (float((ScaleWidth)) - 0.5)) end)(erlang:get({This, j2seMath})),
                    Height2 = (fun(Target_N66974) -> (erlang:get({Target_N66974, '$class'})):round(Target_N66974, (float((ScaleHeight)) - 0.5)) end)(erlang:get({This, j2seMath})),
                    MultiplesOf16Width = (Width2 div 16),
                    By16Width = (MultiplesOf16Width * 16),
                    erlang:put({local, ?MODULE, 'N66324', scaleX}, ((float(By16Width)) / float(Width))),
                    MultiplesOf16Height = (Height2 div 16),
                    By16Height = (MultiplesOf16Height * 16),
                    erlang:put({local, ?MODULE, 'N66324', scaleY}, ((float(By16Height)) / float(Height))),
                    case (ScaleWidth < Width) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66324', scaleX}, (erlang:get({local, ?MODULE, 'N66324', scaleX}) * 2.35));
                        false -> ok
                    end,
                    case (ScaleHeight < Height) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66324', scaleY}, (erlang:get({local, ?MODULE, 'N66324', scaleY}) * 2.35));
                        false -> ok
                    end;
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66324', scaledImage}, (fun(Target_N67483) -> (erlang:get({Target_N67483, '$class'})):createImage2(Target_N67483, erlang:get({This, imageCache}), Image, erlang:get({local, ?MODULE, 'N66324', scaleX}), 1.0, erlang:get({local, ?MODULE, 'N66324', scaleY}), 1.0, true) end)(erlang:get({This, imageScaleUtil}))),
                erlang:put({local, ?MODULE, 'N66324', sprite}, (erlang:get({SpriteFactory, '$class'})):createSprite(SpriteFactory, erlang:get({local, ?MODULE, 'N66324', scaledImage}), trunc(((float(Width) * erlang:get({local, ?MODULE, 'N66324', scaleX})))), trunc(((float(Height) * erlang:get({local, ?MODULE, 'N66324', scaleY}))))))
            end;
            false ->
            erlang:put({local, ?MODULE, 'N66324', scaledImage}, (fun(Target_N66503) -> (erlang:get({Target_N66503, '$class'})):addImage(Target_N66503, Image) end)(erlang:get({This, openGLUtil}))),
            erlang:put({local, ?MODULE, 'N66324', sprite}, (erlang:get({SpriteFactory, '$class'})):createSprite(SpriteFactory, erlang:get({local, ?MODULE, 'N66324', scaledImage}), Width, Height))
        end,
        erlang:get({local, ?MODULE, 'N66324', sprite}).

