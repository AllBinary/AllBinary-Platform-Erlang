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
% import android.graphics.Matrix
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.NullImage
% import org.allbinary.graphics.Anchor
% import org.allbinary.image.ImageCache
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.microemu.android.device.AndroidImageInterface

-module('ImageScaleUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageScaleUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    erlang:put({This, imageBasicArrayList}, 'BasicArrayListD':new()),
    erlang:put({This, scaledImageBasicArrayList}, 'BasicArrayListD':new()),
    erlang:put({This, scaleXBasicArrayList}, 'BasicArrayListD':new()),
    erlang:put({This, scaleYBasicArrayList}, 'BasicArrayListD':new()),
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
        ScaleX = (ScaleNominatorX / ScaleDenominatorX),
        ScaleY = (ScaleNominatorY / ScaleDenominatorY),
        (erlang:get({This, '$class'})):createImage(This, ImageCache, OriginalImage, ScaleX, ScaleY, Cached).

% throws Exception
createImage(This, ImageCache, OriginalImage, ScaleX, ScaleY, Cached) when is_number(ScaleX), is_number(ScaleY), is_boolean(Cached) ->
        try
        OriginalAndroidImage = OriginalImage,
        OriginalBitmap = (erlang:get({OriginalAndroidImage, '$class'})):getBitmap(OriginalAndroidImage),
        Width = trunc((((erlang:get({OriginalBitmap, '$class'})):getWidth(OriginalBitmap) * ScaleX))),
        Height = trunc((((erlang:get({OriginalBitmap, '$class'})):getHeight(OriginalBitmap) * ScaleY))),
        Index = (fun(Target_N67248) -> (erlang:get({Target_N67248, '$class'})):indexOf(Target_N67248, OriginalImage) end)(erlang:get({This, imageBasicArrayList})),
        erlang:put({local, ?MODULE, 'N66972', alreadyAvailable}, false),
        case (Index >= 0) of
            true ->
            ScaleX2Float = (fun(Target_N67367) -> (erlang:get({Target_N67367, '$class'})):get(Target_N67367, Index) end)(erlang:get({This, scaleXBasicArrayList})),
            ScaleX2 = (erlang:get({ScaleX2Float, '$class'})):floatValue(ScaleX2Float),
            ScaleY2Float = (fun(Target_N67489) -> (erlang:get({Target_N67489, '$class'})):get(Target_N67489, Index) end)(erlang:get({This, scaleYBasicArrayList})),
            ScaleY2 = (erlang:get({ScaleY2Float, '$class'})):floatValue(ScaleY2Float),
            case ((ScaleX2 == ScaleX) andalso (ScaleY2 == ScaleY)) of
                true ->
                erlang:put({local, ?MODULE, 'N66972', alreadyAvailable}, true);
                false -> ok
            end;
            false -> ok
        end,
        case erlang:get({local, ?MODULE, 'N66972', alreadyAvailable}) of
            true ->
            throw({'$return', (fun(Target_N67954) -> (erlang:get({Target_N67954, '$class'})):get(Target_N67954, Index) end)(erlang:get({This, scaledImageBasicArrayList}))});
            false ->
            ScaledImage = (erlang:get({This, '$class'})):getScaledImage(This, ImageCache, OriginalImage, ScaleX, ScaleY, Width, Height, Cached),
            (fun(Target_N67796) -> (erlang:get({Target_N67796, '$class'})):add(Target_N67796, OriginalImage) end)(erlang:get({This, imageBasicArrayList})),
            (fun(Target_N67830) -> (erlang:get({Target_N67830, '$class'})):add(Target_N67830, ScaledImage) end)(erlang:get({This, scaledImageBasicArrayList})),
            (fun(Target_N67864) -> (erlang:get({Target_N67864, '$class'})):add(Target_N67864, ScaleX) end)(erlang:get({This, scaleXBasicArrayList})),
            (fun(Target_N67898) -> (erlang:get({Target_N67898, '$class'})):add(Target_N67898, ScaleY) end)(erlang:get({This, scaleYBasicArrayList})),
            throw({'$return', ScaledImage})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getScaledImage(This, ImageCache, OriginalImage, ScaleX, ScaleY, Width, Height, Cached) when is_number(ScaleX), is_number(ScaleY), is_integer(Width), is_integer(Height), is_boolean(Cached) ->
        try
        erlang:put({local, ?MODULE, 'N68148', image}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))),
        case Cached of
            true ->
            erlang:put({local, ?MODULE, 'N68148', image}, (erlang:get({ImageCache, '$class'})):get(ImageCache, 'Class':getName(erlang:get({This, '$class'})), Width, Height));
            false ->
            erlang:put({local, ?MODULE, 'N68148', image}, (erlang:get({ImageCache, '$class'})):get(ImageCache, erlang:get({erlang:get({This, commonStrings}), 'CREATE_IMAGE'}), Width, Height))
        end,
        case (fun(Target_N68375) -> (erlang:get({Target_N68375, '$class'})):isMutable(Target_N68375) end)(erlang:get({local, ?MODULE, 'N68148', image})) of
            true ->
            Matrix = 'Matrix':new(),
            (erlang:get({This, '$class'})):scale(This, erlang:get({local, ?MODULE, 'N68148', image}), Matrix, ScaleX, ScaleY),
            (fun(Target_N68525) -> (erlang:get({Target_N68525, '$class'})):drawImage(Target_N68525, OriginalImage, 0, 0, erlang:get({This, anchor})) end)((fun(Target_N68532) -> (erlang:get({Target_N68532, '$class'})):getGraphics(Target_N68532) end)(erlang:get({local, ?MODULE, 'N68148', image}))),
            throw({'$return', erlang:get({local, ?MODULE, 'N68148', image})});
            false ->
            erlang:error({'Exception', "Not Mutable"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

scale(This, Image, Matrix, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        (erlang:get({Matrix, '$class'})):setScale(Matrix, ScaleX, ScaleY),
        Canvas = (erlang:get({(Image), '$class'})):getCanvas((Image)),
        (erlang:get({Canvas, '$class'})):concat(Canvas, Matrix).

