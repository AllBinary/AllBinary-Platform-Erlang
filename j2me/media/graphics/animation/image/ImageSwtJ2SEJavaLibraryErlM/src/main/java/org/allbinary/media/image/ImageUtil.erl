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
% import org.eclipse.swt.SWT
% import org.eclipse.swt.widgets.Canvas
% import org.eclipse.swt.widgets.Composite
% import org.eclipse.swt.graphics.GC
% import org.eclipse.swt.graphics.ImageData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.eclipse.swt.events.PaintEvent
% import org.eclipse.swt.events.PaintListener
% import org.eclipse.swt.graphics.Transform
% import org.eclipse.swt.widgets.Display
% import org.microemu.app.BareMain
% import org.eclipse.swt.graphics.Image
% import org.allbinary.media.image.ImageUtil_.ImageUtil_Anon_drawTransformedImage_1

-module('ImageUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pImageUtil'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'commonSeps_pImageUtil'}, 'CommonSeps':getInstance()),
    erlang:put({This, 'IIOIMAGE_POOL_NAME_pImageUtil'}, "IIOIMAGE_POOL_NAME"),
    erlang:put({This, 'CREATE_BUFFERED_IMAGE_pImageUtil'}, "createBufferedImage"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        try
            (fun(Target_N66418) -> (erlang:get({Target_N66418, '$class'})):putF(Target_N66418, erlang:get({erlang:get({This, 'commonStrings_pImageUtil'}), 'START'}), This, erlang:get({erlang:get({This, 'commonStrings_pImageUtil'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66497) -> (erlang:get({Target_N66497, '$class'})):put(Target_N66497, erlang:get({erlang:get({This, 'commonStrings_pImageUtil'}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, 'commonStrings_pImageUtil'}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

create(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        Display = (fun(Target_N66631) -> (erlang:get({Target_N66631, '$class'})):getDisplay(Target_N66631) end)(erlang:get(allbinary_java:static_key('BareMain', shell))),
        'Image':new(Display, Width, Height).

% throws Exception
createBufferedImage(This, BufferedImageArray, Percent, Scale) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined), is_integer(Percent), is_boolean(Scale) ->
        Size = array:size(BufferedImageArray),
        erlang:put({local, ?MODULE, 'N66779', scaledBufferedImageArray}, array:new(Size, {default, undefined})),
        erlang:put({local, ?MODULE, 'N66779', bufferedImage}, undefined),
        erlang:put({local, ?MODULE, 'N66779', imageData}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66779', bufferedImage}, array:get(Index, BufferedImageArray)),
            erlang:put({local, ?MODULE, 'N66779', imageData}, (fun(Target_N67013) -> (erlang:get({Target_N67013, '$class'})):getImageData(Target_N67013) end)(erlang:get({local, ?MODULE, 'N66779', bufferedImage}))),
            NewWidth = trunc((allbinary_java:divide((erlang:get({erlang:get({local, ?MODULE, 'N66779', imageData}), width}) * Percent), 100))),
            NewHeight = trunc((allbinary_java:divide((erlang:get({erlang:get({local, ?MODULE, 'N66779', imageData}), height}) * Percent), 100))),
            erlang:put({local, ?MODULE, 'N66779', scaledBufferedImageArray}, array:set(Index, (erlang:get({This, '$class'})):createBufferedImage5(This, erlang:get({local, ?MODULE, 'N66779', bufferedImage}), NewWidth, NewHeight, Scale), erlang:get({local, ?MODULE, 'N66779', scaledBufferedImageArray})))
        end, allbinary_java:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N66779', scaledBufferedImageArray}).

% throws Exception
createBufferedImage2(This, BufferedImageArray, Percent, Scale) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined), is_number(Percent), is_boolean(Scale) ->
        Size = array:size(BufferedImageArray),
        erlang:put({local, ?MODULE, 'N67454', scaledBufferedImageArray}, array:new(Size, {default, undefined})),
        erlang:put({local, ?MODULE, 'N67454', bufferedImage}, undefined),
        erlang:put({local, ?MODULE, 'N67454', imageData}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67454', bufferedImage}, array:get(Index, BufferedImageArray)),
            erlang:put({local, ?MODULE, 'N67454', imageData}, (fun(Target_N67688) -> (erlang:get({Target_N67688, '$class'})):getImageData(Target_N67688) end)(erlang:get({local, ?MODULE, 'N67454', bufferedImage}))),
            NewWidth = trunc(((erlang:get({erlang:get({local, ?MODULE, 'N67454', imageData}), width}) * Percent))),
            NewHeight = trunc(((erlang:get({erlang:get({local, ?MODULE, 'N67454', imageData}), height}) * Percent))),
            erlang:put({local, ?MODULE, 'N67454', scaledBufferedImageArray}, array:set(Index, (erlang:get({This, '$class'})):createBufferedImage5(This, erlang:get({local, ?MODULE, 'N67454', bufferedImage}), NewWidth, NewHeight, Scale), erlang:get({local, ?MODULE, 'N67454', scaledBufferedImageArray})))
        end, allbinary_java:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N67454', scaledBufferedImageArray}).

% throws Exception
createBufferedImage3(This, BufferedImageArray, Width, Height, Scale) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined), is_integer(Width), is_integer(Height), is_boolean(Scale) ->
        Size = array:size(BufferedImageArray),
        erlang:put({local, ?MODULE, 'N68111', scaledBufferedImageArray}, array:new(Size, {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68111', scaledBufferedImageArray}, array:set(Index, (erlang:get({This, '$class'})):createBufferedImage5(This, array:get(Index, BufferedImageArray), Width, Height, Scale), erlang:get({local, ?MODULE, 'N68111', scaledBufferedImageArray})))
        end, allbinary_java:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N68111', scaledBufferedImageArray}).

% throws Exception
createBufferedImage4(This, BufferedImage, NewWidth, NewHeight) when is_integer(NewWidth), is_integer(NewHeight) ->
        (erlang:get({This, '$class'})):createBufferedImage5(This, BufferedImage, NewWidth, NewHeight, true).

% throws Exception
createBufferedImage5(This, BufferedImage, NewWidth, NewHeight, Scale) when is_integer(NewWidth), is_integer(NewHeight), is_boolean(Scale) ->
        (erlang:get({This, '$class'})):createBufferedImage6(This, BufferedImage, NewWidth, NewHeight, Scale, false).

% throws Exception
createBufferedImage6(This, BufferedImage, NewWidth, NewHeight, Scale, AllowTranslate) when is_integer(NewWidth), is_integer(NewHeight), is_boolean(Scale), is_boolean(AllowTranslate) ->
        ImageData = (erlang:get({BufferedImage, '$class'})):getImageData(BufferedImage),
        Width = erlang:get({ImageData, width}),
        Height = erlang:get({ImageData, height}),
        D_newWidth = float(NewWidth),
        D_newHeight = float(NewHeight),
        WidthRatio = (D_newWidth / Width),
        HeightRatio = (D_newHeight / Height),
        erlang:put({local, ?MODULE, 'N68856', ratioX}, 1.0),
        erlang:put({local, ?MODULE, 'N68856', ratioY}, 1.0),
        case Scale of
            true ->
            erlang:put({local, ?MODULE, 'N68856', ratioX}, WidthRatio),
            erlang:put({local, ?MODULE, 'N68856', ratioY}, HeightRatio);
            false -> ok
        end,
        (fun(Target_N69310) -> (erlang:get({Target_N69310, '$class'})):putF(Target_N69310, (fun(Target_N69330) -> (erlang:get({Target_N69330, '$class'})):toString(Target_N69330) end)((fun(Target_N69337) -> (erlang:get({Target_N69337, '$class'})):appendfloat(Target_N69337, HeightRatio) end)((fun(Target_N69344) -> (erlang:get({Target_N69344, '$class'})):append(Target_N69344, erlang:get({erlang:get({This, 'commonSeps_pImageUtil'}), 'FORWARD_SLASH'})) end)((fun(Target_N69351) -> (erlang:get({Target_N69351, '$class'})):appendfloat(Target_N69351, WidthRatio) end)((fun(Target_N69358) -> (erlang:get({Target_N69358, '$class'})):append(Target_N69358, erlang:get({erlang:get({This, 'commonSeps_pImageUtil'}), 'COLON'})) end)((fun(Target_N69365) -> (erlang:get({Target_N69365, '$class'})):appendint(Target_N69365, NewHeight) end)((fun(Target_N69372) -> (erlang:get({Target_N69372, '$class'})):append(Target_N69372, erlang:get({erlang:get({This, 'commonSeps_pImageUtil'}), 'FORWARD_SLASH'})) end)((fun(Target_N69379) -> (erlang:get({Target_N69379, '$class'})):appendint(Target_N69379, NewWidth) end)((fun(Target_N69386) -> (erlang:get({Target_N69386, '$class'})):append(Target_N69386, erlang:get({erlang:get({This, 'commonSeps_pImageUtil'}), 'COLON'})) end)((fun(Target_N69393) -> (erlang:get({Target_N69393, '$class'})):appendfloat(Target_N69393, Height) end)((fun(Target_N69400) -> (erlang:get({Target_N69400, '$class'})):append(Target_N69400, erlang:get({erlang:get({This, 'commonSeps_pImageUtil'}), 'FORWARD_SLASH'})) end)((fun(Target_N69407) -> (erlang:get({Target_N69407, '$class'})):appendfloat(Target_N69407, Width) end)('StringMaker':new())))))))))))), This, erlang:get({This, 'CREATE_BUFFERED_IMAGE_pImageUtil'})) end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N68856', dx}, 0.0),
        erlang:put({local, ?MODULE, 'N68856', dy}, 0.0),
        case ((not Scale) andalso AllowTranslate) of
            true ->
            erlang:put({local, ?MODULE, 'N68856', dx}, (((float(NewWidth) - Width)) / 2.0)),
            erlang:put({local, ?MODULE, 'N68856', dy}, (((float(NewHeight) - Height)) / 2.0)),
            (fun(Target_N69824) -> (erlang:get({Target_N69824, '$class'})):putF(Target_N69824, (fun(Target_N69844) -> (erlang:get({Target_N69844, '$class'})):toString(Target_N69844) end)((fun(Target_N69851) -> (erlang:get({Target_N69851, '$class'})):appendfloat(Target_N69851, erlang:get({local, ?MODULE, 'N68856', dy})) end)((fun(Target_N69858) -> (erlang:get({Target_N69858, '$class'})):append(Target_N69858, " dy: ") end)((fun(Target_N69865) -> (erlang:get({Target_N69865, '$class'})):appendfloat(Target_N69865, erlang:get({local, ?MODULE, 'N68856', dx})) end)((fun(Target_N69872) -> (erlang:get({Target_N69872, '$class'})):append(Target_N69872, "Translate dx: ") end)('StringMaker':new()))))), This, erlang:get({This, 'CREATE_BUFFERED_IMAGE_pImageUtil'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        NewBufferedImage = 'Image':new((fun(Target_N69983) -> (erlang:get({Target_N69983, '$class'})):getDisplay(Target_N69983) end)(erlang:get(allbinary_java:static_key('BareMain', shell))), NewWidth, NewHeight),
        Gc = 'GC':new(NewBufferedImage),
        AffineTransform = 'Transform':new((erlang:get({Gc, '$class'})):getDevice(Gc)),
        (erlang:get({AffineTransform, '$class'})):scale(AffineTransform, erlang:get({local, ?MODULE, 'N68856', ratioX}), erlang:get({local, ?MODULE, 'N68856', ratioY})),
        (erlang:get({AffineTransform, '$class'})):translate(AffineTransform, erlang:get({local, ?MODULE, 'N68856', dx}), erlang:get({local, ?MODULE, 'N68856', dy})),
        (erlang:get({Gc, '$class'})):setTransform(Gc, AffineTransform),
        (erlang:get({Gc, '$class'})):setAntialias(Gc, erlang:get(allbinary_java:static_key('SWT', 'ON'))),
        (erlang:get({Gc, '$class'})):setInterpolation(Gc, erlang:get(allbinary_java:static_key('SWT', 'HIGH'))),
        (erlang:get({Gc, '$class'})):drawImage(Gc, BufferedImage, 0, 0, erlang:get({(erlang:get({BufferedImage, '$class'})):getBounds(BufferedImage), width}), erlang:get({(erlang:get({BufferedImage, '$class'})):getBounds(BufferedImage), height}), 0, 0, NewWidth, NewHeight),
        (erlang:get({Gc, '$class'})):dispose(Gc),
        NewBufferedImage.

drawTransformedImage(This, Image, Parent, Dx, Dy, Width, Height) when is_integer(Dx), is_integer(Dy), is_integer(Width), is_integer(Height) ->
        ImageCanvas = 'Canvas':new(Parent, erlang:get(allbinary_java:static_key('SWT', 'NONE'))),
        (erlang:get({ImageCanvas, '$class'})):addPaintListener(ImageCanvas, 'ImageUtil_Anon_drawTransformedImage_1':new(Dx, Dy, Image, Width, Height)),
        ImageCanvas.

toString(This, BufferedImage) ->
        CommonLabels = 'CommonLabels':getInstance(),
        StringBuffer = 'StringMaker':new(),
        ImageData = (erlang:get({BufferedImage, '$class'})):getImageData(BufferedImage),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " org.eclipse.swt.graphics.Image: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'WIDTH_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({ImageData, width}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'HEIGHT_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({ImageData, height}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Type: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get({ImageData, type}))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

