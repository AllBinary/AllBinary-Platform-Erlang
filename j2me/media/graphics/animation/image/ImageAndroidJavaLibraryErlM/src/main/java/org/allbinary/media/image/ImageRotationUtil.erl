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
% import org.allbinary.graphics.Anchor
% import android.graphics.Bitmap
% import android.graphics.Canvas
% import android.graphics.Matrix
% import org.microemu.android.device.AndroidImageInterface

-module('ImageRotationUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageRotationUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, matrix}, 'Matrix':new()),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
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

% throws Exception
createRotatedImage(This, OriginalImage, RotationInDegrees) when is_integer(RotationInDegrees) ->
        try
        Image = (fun(Target_N65960) -> (erlang:get({Target_N65960, '$class'})):createImageWH(Target_N65960, (erlang:get({OriginalImage, '$class'})):getWidth(OriginalImage), (erlang:get({OriginalImage, '$class'})):getHeight(OriginalImage)) end)('ImageCreationUtil':getInstance()),
        case (erlang:get({Image, '$class'})):isMutable(Image) of
            true ->
            Bitmap = (erlang:get({(Image), '$class'})):getBitmap((Image)),
            Width = (erlang:get({Bitmap, '$class'})):getWidth(Bitmap),
            Height = (erlang:get({Bitmap, '$class'})):getHeight(Bitmap),
            (fun(Target_N66255) -> (erlang:get({Target_N66255, '$class'})):setRotate(Target_N66255, float(RotationInDegrees), float(((Width bsr 1))), float(((Height bsr 1)))) end)(erlang:get({This, matrix})),
            Canvas = (erlang:get({(Image), '$class'})):getCanvas((Image)),
            (erlang:get({Canvas, '$class'})):concat(Canvas, erlang:get({This, matrix})),
            (fun(Target_N66463) -> (erlang:get({Target_N66463, '$class'})):drawImage(Target_N66463, OriginalImage, 0, 0, erlang:get({This, anchor})) end)((erlang:get({Image, '$class'})):getGraphics(Image)),
            throw({'$return', Image});
            false ->
            erlang:error({'Exception', "Not Mutable"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

