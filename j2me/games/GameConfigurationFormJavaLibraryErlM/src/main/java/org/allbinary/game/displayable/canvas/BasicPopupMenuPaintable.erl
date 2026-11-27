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
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.animation.Animation
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.vector.RectangleFilledAnimation
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorSetUtil
% import org.allbinary.graphics.draw.DrawVerticalStringUtil
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureUtil
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.graphics.threed.SWTJOGLProcessor

-module('BasicPopupMenuPaintable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['Paintable']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "MENU"),
    ok.

init_fields(This) ->
    erlang:put({This, basicSetColorUtil}, 'BasicColorSetUtil':getInstance()),
    erlang:put({This, drawStringUtil}, 'DrawVerticalStringUtil':getInstance()),
    allbinary_java:init_field(This, label, undefined),
    allbinary_java:init_field(This, foregroundBasicColor, undefined),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    allbinary_java:init_field(This, rectangle, undefined),
    allbinary_java:init_field(This, 'BORDER', 0),
    allbinary_java:init_field(This, heightOffset, 0),
    allbinary_java:init_field(This, offset, 0),
    allbinary_java:init_field(This, animationInterface, undefined),
    ok.


new(Rectangle, BackgroundBasicColor, ForegroundBasicColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Rectangle, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Rectangle, BackgroundBasicColor, ForegroundBasicColor) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, foregroundBasicColor}, ForegroundBasicColor),
        erlang:put({This, label}, erlang:get(allbinary_java:static_key('BasicPopupMenuPaintable', 'NAME'))),
        erlang:put({This, rectangle}, Rectangle),
        case ('J2MEUtil':isJ2ME() orelse 'J2MEUtil':isHTML()) of
            true ->
            erlang:put({This, animationInterface}, (fun(Target_N66899) -> (erlang:get({Target_N66899, '$class'})):getInstance(Target_N66899, 0) end)('NullAnimationFactory':getFactoryInstance()));
            false ->
            erlang:put({This, animationInterface}, 'RectangleFilledAnimation':new((fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):getWidth(Target_N66808) end)(erlang:get({This, rectangle})), (fun(Target_N66827) -> (erlang:get({Target_N66827, '$class'})):getHeight(Target_N66827) end)(erlang:get({This, rectangle})), erlang:get({'BasicColorFactory':getInstance(), 'TRANSPARENT_GREY'})))
        end,
        (erlang:get({This, '$class'})):init(This, Rectangle).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        Features = 'Features':getInstance(),
        IsOpenGL = (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})),
        (fun(Target_N67251) -> (erlang:get({Target_N67251, '$class'})):updateMeasurement(Target_N67251, Graphics, erlang:get({This, label})) end)(erlang:get({This, drawStringUtil})),
        erlang:put({local, ?MODULE, 'N67066', 'BORDER'}, 0),
        case ('J2MEUtil':isHTML() orelse IsOpenGL) of
            true ->
            erlang:put({local, ?MODULE, 'N67066', 'BORDER'}, allbinary_java:divide('MyFontProcessor':defaultCharWidth(Font), 2));
            false ->
            case (('AndroidUtil':isAndroid() orelse 'J2MEUtil':isJ2SE()) orelse erlang:get(allbinary_java:static_key('SWTUtil', isSWT))) of
            true ->
            erlang:put({local, ?MODULE, 'N67066', 'BORDER'}, 'MyFontProcessor':defaultCharWidth(Font));
            false ->
            erlang:put({local, ?MODULE, 'N67066', 'BORDER'}, ('MyFontProcessor':defaultCharWidth(Font) * 2))
        end
        end,
        erlang:put({This, 'BORDER'}, erlang:get({local, ?MODULE, 'N67066', 'BORDER'})),
        erlang:put({This, heightOffset}, ((fun(Target_N67640) -> (erlang:get({Target_N67640, '$class'})):getHeight(Target_N67640) end)(erlang:get({This, rectangle})) - (((erlang:get({Font, '$class'})):getHeight(Font) * (fun(Target_N67682) -> (erlang:get({Target_N67682, '$class'})):length(Target_N67682) end)(erlang:get(allbinary_java:static_key('BasicPopupMenuPaintable', 'NAME'))))))),
        case (fun(Target_N67714) -> (erlang:get({Target_N67714, '$class'})):isAnyThreed(Target_N67714) end)('OpenGLFeatureUtil':getInstance()) of
            true ->
            erlang:put({This, heightOffset}, (erlang:get({This, heightOffset}) - ((erlang:get({Font, '$class'})):getHeight(Font) + 2))),
            case 'AndroidUtil':isAndroid() of
                true ->
                erlang:put({This, heightOffset}, (erlang:get({Font, '$class'})):getHeight(Font));
                false ->
                erlang:put({This, heightOffset}, (erlang:get({This, heightOffset}) - ((erlang:get({Font, '$class'})):getHeight(Font) + 2)))
            end;
            false -> ok
        end,
        erlang:put({This, offset}, (((erlang:get({This, heightOffset}) bsr 1)) + (case (fun(Target_N67958) -> (erlang:get({Target_N67958, '$class'})):isJOGL(Target_N67958) end)('SWTJOGLProcessor':getInstance()) of true -> 4; false -> 0 end))),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

% throws Exception
init(This, Rectangle) ->
        erlang:put({This, rectangle}, Rectangle),
        Width = (fun(Target_N68140) -> (erlang:get({Target_N68140, '$class'})):getWidth(Target_N68140) end)(erlang:get({This, rectangle})),
        Height = (fun(Target_N68189) -> (erlang:get({Target_N68189, '$class'})):getHeight(Target_N68189) end)(erlang:get({This, rectangle})),
        case ('J2MEUtil':isJ2ME() orelse 'J2MEUtil':isHTML()) of
            true ->
            ok;
            false ->
            RectangleFilledAnimation = erlang:get({This, animationInterface}),
            (erlang:get({RectangleFilledAnimation, '$class'})):setWidth(RectangleFilledAnimation, Width),
            (erlang:get({RectangleFilledAnimation, '$class'})):setHeight(RectangleFilledAnimation, Height)
        end.

paint(This, Graphics) ->
        (fun(Target_N68457) -> (erlang:get({Target_N68457, '$class'})):process(Target_N68457, Graphics) end)(erlang:get({This, myFontProcessor})),
        Point = (fun(Target_N68506) -> (erlang:get({Target_N68506, '$class'})):getPoint(Target_N68506) end)(erlang:get({This, rectangle})),
        X = (erlang:get({Point, '$class'})):getX(Point),
        Y = (erlang:get({Point, '$class'})):getY(Point),
        Width = (fun(Target_N68651) -> (erlang:get({Target_N68651, '$class'})):getWidth(Target_N68651) end)(erlang:get({This, rectangle})),
        Height = (fun(Target_N68700) -> (erlang:get({Target_N68700, '$class'})):getHeight(Target_N68700) end)(erlang:get({This, rectangle})),
        (fun(Target_N68734) -> (erlang:get({Target_N68734, '$class'})):paintXY(Target_N68734, Graphics, X, Y) end)(erlang:get({This, animationInterface})),
        (fun(Target_N68784) -> (erlang:get({Target_N68784, '$class'})):setBasicColorP(Target_N68784, Graphics, erlang:get({This, foregroundBasicColor})) end)(erlang:get({This, basicSetColorUtil})),
        (fun(Target_N68829) -> (erlang:get({Target_N68829, '$class'})):paintVerticle(Target_N68829, Graphics, erlang:get({This, label}), (X + erlang:get({This, 'BORDER'})), (Y + erlang:get({This, offset})), 0) end)(erlang:get({This, drawStringUtil})),
        (erlang:get({Graphics, '$class'})):drawRect(Graphics, X, Y, Width, Height).

