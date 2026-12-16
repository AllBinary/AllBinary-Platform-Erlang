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
% package org.allbinary.media.image.ImageUtil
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
% import org.allbinary.media.image.ImageUtil

-module('ImageUtil_Anon_drawTransformedImage_1').
-allbinary_package('org.allbinary.media.image.ImageUtil').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PaintListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PaintListener', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    allbinary_java:init_field(This, image, undefined),
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    ok.


new(Dx, Dy, Image, Width, Height) when is_integer(Dx), is_integer(Dy), is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Dx, Dy, Image, Width, Height),
    This.

'$init'(This, Dx, Dy, Image, Width, Height) when is_integer(Dx), is_integer(Dy), is_integer(Width), is_integer(Height) ->
        'PaintListener':'$init'(This),
        init_fields(This),
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy),
        erlang:put({This, image}, Image),
        erlang:put({This, width}, Width),
        erlang:put({This, height}, Height).

paintControl(This, Event) ->
        Gc = erlang:get({Event, gc}),
        AffineTransform = 'Transform':new((erlang:get({Gc, '$class'})):getDevice(Gc)),
        (erlang:get({AffineTransform, '$class'})):translate(AffineTransform, erlang:get({This, dx}), erlang:get({This, dy})),
        (erlang:get({Gc, '$class'})):setAntialias(Gc, erlang:get(allbinary_java:static_key('SWT', 'ON'))),
        (erlang:get({Gc, '$class'})):setInterpolation(Gc, erlang:get(allbinary_java:static_key('SWT', 'HIGH'))),
        (erlang:get({Gc, '$class'})):drawImage(Gc, erlang:get({This, image}), 0, 0, erlang:get({(fun(Target_N66671) -> (erlang:get({Target_N66671, '$class'})):getBounds(Target_N66671) end)(erlang:get({This, image})), width}), erlang:get({(fun(Target_N66695) -> (erlang:get({Target_N66695, '$class'})):getBounds(Target_N66695) end)(erlang:get({This, image})), height}), 0, 0, erlang:get({This, width}), erlang:get({This, height})).

