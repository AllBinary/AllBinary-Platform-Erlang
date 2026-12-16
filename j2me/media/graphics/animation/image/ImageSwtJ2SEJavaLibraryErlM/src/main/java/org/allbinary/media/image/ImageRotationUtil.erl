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
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.image.opengles.OpenGLESImage
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.eclipse.swt.graphics.GC
% import org.microemu.device.swt.SwtImmutableImage
% import org.microemu.device.swt.SwtMutableImage

-module('ImageRotationUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageRotationUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'imageSwtRotationUtil_pImageRotationUtil'}, 'ImageSwtRotationUtil':getInstance()),
    erlang:put({This, 'features_pImageRotationUtil'}, 'Features':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageRotationUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

rotateImage(This, OriginalImage, Image, TotalAngle) when is_integer(TotalAngle) ->
        try
        OriginalImage2 = OriginalImage,
        case (fun(Target_N66102) -> (erlang:get({Target_N66102, '$class'})):isFeature(Target_N66102, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})) end)(erlang:get({This, 'features_pImageRotationUtil'})) of
            true ->
            case ((erlang:get({Image, '$class'})):getType(Image) >= erlang:get(allbinary_java:static_key('OpenGLESImage', 'TYPE'))) of
                true ->
                OpenGLESImage = 'SwtOpenGLESImageBridge':getOpenGLESImage(Image),
                erlang:put({erlang:get({OpenGLESImage, openGLESImageProperties}), angle}, TotalAngle),
                throw({'$return', ok});
                false ->
                'PreLogUtil':put(allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["OpenGL but image is: ", Image]), " type: "]), (erlang:get({Image, '$class'})):getType(Image)]), This, "rotateImage")
            end;
            false -> ok
        end,
        OriginalSwtImage = ((erlang:get({OriginalImage2, '$class'})):getImage(OriginalImage2)),
        erlang:put({local, ?MODULE, 'N66055', gc}, undefined),
        erlang:put({local, ?MODULE, 'N66055', copySwtImage}, undefined),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            SwtImage = Image,
            erlang:put({local, ?MODULE, 'N66055', copySwtImage}, (erlang:get({SwtImage, '$class'})):getImage(SwtImage)),
            erlang:put({local, ?MODULE, 'N66055', gc}, (erlang:get({SwtImage, '$class'})):getGc(SwtImage)),
            (fun(Target_N66885) -> (erlang:get({Target_N66885, '$class'})):rotateImage(Target_N66885, OriginalSwtImage, erlang:get({local, ?MODULE, 'N66055', copySwtImage}), erlang:get({local, ?MODULE, 'N66055', gc}), TotalAngle) end)(erlang:get({This, 'imageSwtRotationUtil_pImageRotationUtil'}));
            false ->
            'PreLogUtil':put(allbinary_java:string_concat(["No rotation for: ", (erlang:get({Image, '$class'})):toString(Image)]), This, "rotateImage")
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createRotatedImage(This, OriginalImage, RotationInDegrees) when is_integer(RotationInDegrees) ->
        OriginalImage.

