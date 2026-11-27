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
% import android.graphics.Bitmap
% import android.graphics.Canvas
% import android.graphics.Color
% import android.graphics.Matrix
% import android.graphics.Paint
% import javax.microedition.lcdui.MidpImage
% import org.microemu.android.device.AndroidImageInterface

-module('AndroidImageUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AndroidImageUtil':new()),
    ok.

init_fields(This) ->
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
        erlang:get(allbinary_java:static_key('AndroidImageUtil', instance)).

paintBitmap(This, Bitmap, OriginalBitmap, Paint) ->
        (erlang:get({Bitmap, '$class'})):eraseColor(Bitmap, erlang:get(allbinary_java:static_key('Color', 'TRANSPARENT'))),
        Canvas = 'Canvas':new(),
        (erlang:get({Canvas, '$class'})):setBitmap(Canvas, Bitmap),
        (erlang:get({Canvas, '$class'})):drawBitmap(Canvas, OriginalBitmap, 0.0, 0.0, Paint).

paint(This, Image, OriginalImage, Paint) ->
        AndroidImage = Image,
        (fun(Target_N66179) -> (erlang:get({Target_N66179, '$class'})):eraseColor(Target_N66179, erlang:get(allbinary_java:static_key('Color', 'TRANSPARENT'))) end)((erlang:get({AndroidImage, '$class'})):getBitmap(AndroidImage)),
        Canvas = (erlang:get({AndroidImage, '$class'})):getCanvas(AndroidImage),
        OriginalAndroidImage = OriginalImage,
        (erlang:get({Canvas, '$class'})):drawBitmap(Canvas, (erlang:get({OriginalAndroidImage, '$class'})):getBitmap(OriginalAndroidImage), 0.0, 0.0, Paint).

rotate(This, Image, OriginalImage, Matrix, Paint) ->
        AndroidImage = Image,
        (fun(Target_N66541) -> (erlang:get({Target_N66541, '$class'})):eraseColor(Target_N66541, erlang:get(allbinary_java:static_key('Color', 'TRANSPARENT'))) end)((erlang:get({AndroidImage, '$class'})):getBitmap(AndroidImage)),
        Canvas = (erlang:get({AndroidImage, '$class'})):getCanvas(AndroidImage),
        (erlang:get({Canvas, '$class'})):concat(Canvas, Matrix),
        OriginalAndroidImage = OriginalImage,
        (erlang:get({Canvas, '$class'})):drawBitmap(Canvas, (erlang:get({OriginalAndroidImage, '$class'})):getBitmap(OriginalAndroidImage), 0.0, 0.0, Paint).

