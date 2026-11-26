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

-module('ImageUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, 'IIOIMAGE_POOL_NAME'}, "IIOIMAGE_POOL_NAME"),
    erlang:put({This, 'CREATE_BUFFERED_IMAGE'}, "createBufferedImage"),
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
            (fun(Target_N66396) -> (erlang:get({Target_N66396, '$class'})):putF(Target_N66396, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66475) -> (erlang:get({Target_N66475, '$class'})):put(Target_N66475, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

create(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        Display = (fun(Target_N66609) -> (erlang:get({Target_N66609, '$class'})):getDisplay(Target_N66609) end)(erlang:get(allbinary_java:static_key('BareMain', shell))),
        'Image':new(Display, Width, Height).

% throws Exception
createBufferedImage(This, BufferedImageArray, Percent, Scale) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined), is_integer(Percent), is_boolean(Scale) ->
        Size = array:size(BufferedImageArray),
        erlang:put({local, ?MODULE, 'N66757', scaledBufferedImageArray}, array:new(Size, {default, undefined})),
        erlang:put({local, ?MODULE, 'N66757', bufferedImage}, undefined),
        erlang:put({local, ?MODULE, 'N66757', imageData}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66757', bufferedImage}, array:get(Index, BufferedImageArray)),
            erlang:put({local, ?MODULE, 'N66757', imageData}, (fun(Target_N66991) -> (erlang:get({Target_N66991, '$class'})):getImageData(Target_N66991) end)(erlang:get({local, ?MODULE, 'N66757', bufferedImage}))),
            NewWidth = trunc((allbinary_java:divide((erlang:get({erlang:get({local, ?MODULE, 'N66757', imageData}), width}) * Percent), 100))),
            NewHeight = trunc((allbinary_java:divide((erlang:get({erlang:get({local, ?MODULE, 'N66757', imageData}), height}) * Percent), 100))),
            erlang:put({local, ?MODULE, 'N66757', scaledBufferedImageArray}, array:set(Index, (erlang:get({This, '$class'})):createBufferedImage5(This, erlang:get({local, ?MODULE, 'N66757', bufferedImage}), NewWidth, NewHeight, Scale), erlang:get({local, ?MODULE, 'N66757', scaledBufferedImageArray})))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N66757', scaledBufferedImageArray}).

% throws Exception
createBufferedImage2(This, BufferedImageArray, Percent, Scale) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined), is_number(Percent), is_boolean(Scale) ->
        Size = array:size(BufferedImageArray),
        erlang:put({local, ?MODULE, 'N67432', scaledBufferedImageArray}, array:new(Size, {default, undefined})),
        erlang:put({local, ?MODULE, 'N67432', bufferedImage}, undefined),
        erlang:put({local, ?MODULE, 'N67432', imageData}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67432', bufferedImage}, array:get(Index, BufferedImageArray)),
            erlang:put({local, ?MODULE, 'N67432', imageData}, (fun(Target_N67666) -> (erlang:get({Target_N67666, '$class'})):getImageData(Target_N67666) end)(erlang:get({local, ?MODULE, 'N67432', bufferedImage}))),
            NewWidth = trunc(((erlang:get({erlang:get({local, ?MODULE, 'N67432', imageData}), width}) * Percent))),
            NewHeight = trunc(((erlang:get({erlang:get({local, ?MODULE, 'N67432', imageData}), height}) * Percent))),
            erlang:put({local, ?MODULE, 'N67432', scaledBufferedImageArray}, array:set(Index, (erlang:get({This, '$class'})):createBufferedImage5(This, erlang:get({local, ?MODULE, 'N67432', bufferedImage}), NewWidth, NewHeight, Scale), erlang:get({local, ?MODULE, 'N67432', scaledBufferedImageArray})))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N67432', scaledBufferedImageArray}).

% throws Exception
createBufferedImage3(This, BufferedImageArray, Width, Height, Scale) when (is_tuple(BufferedImageArray) orelse BufferedImageArray =:= undefined), is_integer(Width), is_integer(Height), is_boolean(Scale) ->
        Size = array:size(BufferedImageArray),
        erlang:put({local, ?MODULE, 'N68089', scaledBufferedImageArray}, array:new(Size, {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68089', scaledBufferedImageArray}, array:set(Index, (erlang:get({This, '$class'})):createBufferedImage5(This, array:get(Index, BufferedImageArray), Width, Height, Scale), erlang:get({local, ?MODULE, 'N68089', scaledBufferedImageArray})))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N68089', scaledBufferedImageArray}).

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
        erlang:put({local, ?MODULE, 'N68834', ratioX}, 1.0),
        erlang:put({local, ?MODULE, 'N68834', ratioY}, 1.0),
        case Scale of
            true ->
            erlang:put({local, ?MODULE, 'N68834', ratioX}, WidthRatio),
            erlang:put({local, ?MODULE, 'N68834', ratioY}, HeightRatio);
            false -> ok
        end,
        (fun(Target_N69288) -> (erlang:get({Target_N69288, '$class'})):putF(Target_N69288, (fun(Target_N69308) -> (erlang:get({Target_N69308, '$class'})):toString(Target_N69308) end)((fun(Target_N69315) -> (erlang:get({Target_N69315, '$class'})):appendfloat(Target_N69315, HeightRatio) end)((fun(Target_N69322) -> (erlang:get({Target_N69322, '$class'})):append(Target_N69322, erlang:get({erlang:get({This, commonSeps}), 'FORWARD_SLASH'})) end)((fun(Target_N69329) -> (erlang:get({Target_N69329, '$class'})):appendfloat(Target_N69329, WidthRatio) end)((fun(Target_N69336) -> (erlang:get({Target_N69336, '$class'})):append(Target_N69336, erlang:get({erlang:get({This, commonSeps}), 'COLON'})) end)((fun(Target_N69343) -> (erlang:get({Target_N69343, '$class'})):appendint(Target_N69343, NewHeight) end)((fun(Target_N69350) -> (erlang:get({Target_N69350, '$class'})):append(Target_N69350, erlang:get({erlang:get({This, commonSeps}), 'FORWARD_SLASH'})) end)((fun(Target_N69357) -> (erlang:get({Target_N69357, '$class'})):appendint(Target_N69357, NewWidth) end)((fun(Target_N69364) -> (erlang:get({Target_N69364, '$class'})):append(Target_N69364, erlang:get({erlang:get({This, commonSeps}), 'COLON'})) end)((fun(Target_N69371) -> (erlang:get({Target_N69371, '$class'})):appendfloat(Target_N69371, Height) end)((fun(Target_N69378) -> (erlang:get({Target_N69378, '$class'})):append(Target_N69378, erlang:get({erlang:get({This, commonSeps}), 'FORWARD_SLASH'})) end)((fun(Target_N69385) -> (erlang:get({Target_N69385, '$class'})):appendfloat(Target_N69385, Width) end)('StringMaker':new())))))))))))), This, erlang:get({This, 'CREATE_BUFFERED_IMAGE'})) end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N68834', dx}, 0.0),
        erlang:put({local, ?MODULE, 'N68834', dy}, 0.0),
        case ((not Scale) andalso AllowTranslate) of
            true ->
            erlang:put({local, ?MODULE, 'N68834', dx}, (((float(NewWidth) - Width)) / 2.0)),
            erlang:put({local, ?MODULE, 'N68834', dy}, (((float(NewHeight) - Height)) / 2.0)),
            (fun(Target_N69802) -> (erlang:get({Target_N69802, '$class'})):putF(Target_N69802, (fun(Target_N69822) -> (erlang:get({Target_N69822, '$class'})):toString(Target_N69822) end)((fun(Target_N69829) -> (erlang:get({Target_N69829, '$class'})):appendfloat(Target_N69829, erlang:get({local, ?MODULE, 'N68834', dy})) end)((fun(Target_N69836) -> (erlang:get({Target_N69836, '$class'})):append(Target_N69836, " dy: ") end)((fun(Target_N69843) -> (erlang:get({Target_N69843, '$class'})):appendfloat(Target_N69843, erlang:get({local, ?MODULE, 'N68834', dx})) end)((fun(Target_N69850) -> (erlang:get({Target_N69850, '$class'})):append(Target_N69850, "Translate dx: ") end)('StringMaker':new()))))), This, erlang:get({This, 'CREATE_BUFFERED_IMAGE'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        NewBufferedImage = 'Image':new((fun(Target_N69961) -> (erlang:get({Target_N69961, '$class'})):getDisplay(Target_N69961) end)(erlang:get(allbinary_java:static_key('BareMain', shell))), NewWidth, NewHeight),
        Gc = 'GC':new(NewBufferedImage),
        AffineTransform = 'Transform':new((erlang:get({Gc, '$class'})):getDevice(Gc)),
        (erlang:get({AffineTransform, '$class'})):scale(AffineTransform, erlang:get({local, ?MODULE, 'N68834', ratioX}), erlang:get({local, ?MODULE, 'N68834', ratioY})),
        (erlang:get({AffineTransform, '$class'})):translate(AffineTransform, erlang:get({local, ?MODULE, 'N68834', dx}), erlang:get({local, ?MODULE, 'N68834', dy})),
        (erlang:get({Gc, '$class'})):setTransform(Gc, AffineTransform),
        (erlang:get({Gc, '$class'})):setAntialias(Gc, erlang:get(allbinary_java:static_key('SWT', 'ON'))),
        (erlang:get({Gc, '$class'})):setInterpolation(Gc, erlang:get(allbinary_java:static_key('SWT', 'HIGH'))),
        (erlang:get({Gc, '$class'})):drawImage(Gc, BufferedImage, 0, 0, erlang:get({(erlang:get({BufferedImage, '$class'})):getBounds(BufferedImage), width}), erlang:get({(erlang:get({BufferedImage, '$class'})):getBounds(BufferedImage), height}), 0, 0, NewWidth, NewHeight),
        (erlang:get({Gc, '$class'})):dispose(Gc),
        NewBufferedImage.

drawTransformedImage(This, Image, Parent, Dx, Dy, Width, Height) when is_integer(Dx), is_integer(Dy), is_integer(Width), is_integer(Height) ->
        ImageCanvas = 'Canvas':new(Parent, erlang:get(allbinary_java:static_key('SWT', 'NONE'))),
        (erlang:get({ImageCanvas, '$class'})):addPaintListener(ImageCanvas, 'PaintListener':new() % Java anonymous class body: implement it as a module
%             ok % paintControl
),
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

