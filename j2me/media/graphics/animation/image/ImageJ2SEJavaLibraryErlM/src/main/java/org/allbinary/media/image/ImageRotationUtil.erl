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
% import java.awt.image.BufferedImage
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.microemu.device.j2se.J2SEImmutableImage
% import org.microemu.device.j2se.J2SEMutableImage

-module('ImageRotationUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageRotationUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, imageJ2SERotationUtil}, 'ImageJ2SERotationUtil':getInstance()),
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
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            J2seImage = Image,
            NewBufferedImage = (erlang:get({J2seImage, '$class'})):getImage(J2seImage),
            erlang:put({local, ?MODULE, 'N65905', originalAwtImage}, undefined),
            case (erlang:get({OriginalImage, '$class'})):isMutable(OriginalImage) of
                true ->
                erlang:put({local, ?MODULE, 'N65905', originalJ2SEImage}, OriginalImage),
                erlang:put({local, ?MODULE, 'N65905', originalAwtImage}, (fun(Target_N66379) -> (erlang:get({Target_N66379, '$class'})):getImage(Target_N66379) end)(erlang:get({local, ?MODULE, 'N65905', originalJ2SEImage})));
                false ->
                erlang:put({local, ?MODULE, 'N65905', originalJ2SEImage}, OriginalImage),
                erlang:put({local, ?MODULE, 'N65905', originalAwtImage}, (fun(Target_N66260) -> (erlang:get({Target_N66260, '$class'})):getImage(Target_N66260) end)(erlang:get({local, ?MODULE, 'N65905', originalJ2SEImage})))
            end,
            (fun(Target_N66428) -> (erlang:get({Target_N66428, '$class'})):rotateImage(Target_N66428, erlang:get({local, ?MODULE, 'N65905', originalAwtImage}), NewBufferedImage, TotalAngle) end)(erlang:get({This, imageJ2SERotationUtil}));
            false ->
            'PreLogUtil':putOE("Not Mutable", This, "getRotatedImage", {'Exception'})
        end.

% throws Exception
createRotatedImage(This, OriginalImage, RotationInDegrees) when is_integer(RotationInDegrees) ->
        try
        Image = (fun(Target_N66594) -> (erlang:get({Target_N66594, '$class'})):createImageWH(Target_N66594, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage), (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)) end)('ImageCreationUtil':getInstance()),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            erlang:put({local, ?MODULE, 'N66568', originalAwtImage}, undefined),
            case (erlang:get({OriginalImage, '$class'})):isMutable(OriginalImage) of
                true ->
                erlang:put({local, ?MODULE, 'N66568', originalJ2SEImage}, OriginalImage),
                erlang:put({local, ?MODULE, 'N66568', originalAwtImage}, (fun(Target_N66986) -> (erlang:get({Target_N66986, '$class'})):getImage(Target_N66986) end)(erlang:get({local, ?MODULE, 'N66568', originalJ2SEImage})));
                false ->
                erlang:put({local, ?MODULE, 'N66568', originalJ2SEImage}, OriginalImage),
                erlang:put({local, ?MODULE, 'N66568', originalAwtImage}, (fun(Target_N66867) -> (erlang:get({Target_N66867, '$class'})):getImage(Target_N66867) end)(erlang:get({local, ?MODULE, 'N66568', originalJ2SEImage})))
            end,
            J2seImage = Image,
            NewBufferedImage = (erlang:get({J2seImage, '$class'})):getImage(J2seImage),
            BufferedImage = (fun(Target_N67145) -> (erlang:get({Target_N67145, '$class'})):createRotatedImage(Target_N67145, erlang:get({local, ?MODULE, 'N66568', originalAwtImage}), NewBufferedImage, RotationInDegrees) end)(erlang:get({This, imageJ2SERotationUtil})),
            throw({'$return', Image});
            false ->
            erlang:error({'Exception', "Not Mutable"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

