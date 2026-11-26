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
% package org.allbinary.game.graphics.hud
% import javax.microedition.lcdui.Graphics
% import org.allbinary.J2MEUtil
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorSetUtil
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.string.CommonStrings

-module('BasicHud').
-allbinary_package('org.allbinary.game.graphics.hud').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_implements(['UpdateMyFontInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, canvasStrings}, 'CanvasStrings':getInstance()),
    erlang:put({This, basicSetColorUtil}, 'BasicColorSetUtil':getInstance()),
    erlang:put({This, displayInfo}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, updateMyFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
    allbinary_java:init_field(This, location, 0),
    allbinary_java:init_field(This, direction, 0),
    allbinary_java:init_field(This, bufferZone, 0),
    allbinary_java:init_field(This, bufferZoneY, 0),
    erlang:put({This, hudGraphicsPosition}, erlang:get(allbinary_java:static_key('HudGraphicsPosition', 'NULL_HUD_GRAPHICS_POSITION'))),
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, y, 0),
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'BLACK'})),
    allbinary_java:init_field(This, color, 0),
    allbinary_java:init_field(This, updateMaxWidth, 0),
    allbinary_java:init_field(This, updateMaxHeight, 0),
    allbinary_java:init_field(This, offsetY, 0),
    ok.


new(Location, Direction, BufferZone, BasicColor) when is_integer(Location), is_integer(Direction), is_integer(BufferZone) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Location, Direction, BufferZone, BasicColor),
    This.

'$init'(This, Location, Direction, BufferZone, BasicColor) when is_integer(Location), is_integer(Direction), is_integer(BufferZone) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setLocation(This, Location),
        (erlang:get({This, '$class'})):setDirection(This, Direction),
        (erlang:get({This, '$class'})):setBufferZone(This, BufferZone),
        (erlang:get({This, '$class'})):onDisplayChangeEvent(This, erlang:get({'DisplayInfoSingleton':getInstance(), displayChangeEvent})),
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor),
        erlang:put({This, color}, (erlang:get({BasicColor, '$class'})):intValue(BasicColor)).

updateMeasurement(This, Graphics) ->
        try
            erlang:put({This, hudGraphicsPosition}, (erlang:get({This, '$class'})):getHudGraphicsPositionWH(This, (fun(Target_N67208) -> (erlang:get({Target_N67208, '$class'})):getLastWidth(Target_N67208) end)(erlang:get({This, displayInfo})), (fun(Target_N67227) -> (erlang:get({Target_N67227, '$class'})):getLastHeight(Target_N67227) end)(erlang:get({This, displayInfo})), erlang:get({This, updateMaxWidth}), erlang:get({This, updateMaxHeight}))),
            erlang:put({This, x}, (fun(Target_N67294) -> (erlang:get({Target_N67294, '$class'})):getX(Target_N67294) end)((fun(Target_N67301) -> (erlang:get({Target_N67301, '$class'})):getPoint(Target_N67301) end)(erlang:get({This, hudGraphicsPosition})))),
            (erlang:get({This, '$class'})):setY(This, (fun(Target_N67338) -> (erlang:get({Target_N67338, '$class'})):getY(Target_N67338) end)((fun(Target_N67345) -> (erlang:get({Target_N67345, '$class'})):getPoint(Target_N67345) end)(erlang:get({This, hudGraphicsPosition}))))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N67433) -> (erlang:get({Target_N67433, '$class'})):put(Target_N67433, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

getLocation(This) ->
        erlang:get({This, location}).

getDirection(This) ->
        erlang:get({This, direction}).

% throws Exception
getHudGraphicsPositionWH(This, Width, Height, MaxWidth, MaxHeight) when is_integer(Width), is_integer(Height), is_integer(MaxWidth), is_integer(MaxHeight) ->
        erlang:put({local, ?MODULE, 'N67697', x}, 0),
        erlang:put({local, ?MODULE, 'N67697', y}, 0),
        erlang:put({local, ?MODULE, 'N67697', anchor}, 0),
        BasicHudFactory = 'BasicHudFactory':getInstance(),
        case (erlang:get({BasicHudFactory, 'BOTTOMLEFT'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67697', x}, (erlang:get({This, bufferZone}) + 2)),
            erlang:put({local, ?MODULE, 'N67697', y}, ((Height - MaxHeight) - erlang:get({This, bufferZone}))),
            erlang:put({local, ?MODULE, 'N67697', anchor}, (erlang:get(allbinary_java:static_key('Graphics', 'BOTTOM')) band erlang:get(allbinary_java:static_key('Graphics', 'LEFT'))));
            false ->
            case (erlang:get({BasicHudFactory, 'BOTTOMRIGHT'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67697', x}, (Width - MaxWidth)),
            erlang:put({local, ?MODULE, 'N67697', y}, ((Height - MaxHeight) - erlang:get({This, bufferZone}))),
            erlang:put({local, ?MODULE, 'N67697', anchor}, (erlang:get(allbinary_java:static_key('Graphics', 'BOTTOM')) band erlang:get(allbinary_java:static_key('Graphics', 'RIGHT'))));
            false ->
            case (erlang:get({BasicHudFactory, 'TOPLEFT'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67697', x}, (erlang:get({This, bufferZone}) + 2)),
            erlang:put({local, ?MODULE, 'N67697', y}, erlang:get({This, bufferZoneY})),
            erlang:put({local, ?MODULE, 'N67697', anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT')));
            false ->
            case (erlang:get({BasicHudFactory, 'TOPRIGHT'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67697', x}, (Width - MaxWidth)),
            erlang:put({local, ?MODULE, 'N67697', y}, erlang:get({This, bufferZoneY})),
            erlang:put({local, ?MODULE, 'N67697', anchor}, (erlang:get(allbinary_java:static_key('Graphics', 'TOP')) band erlang:get(allbinary_java:static_key('Graphics', 'RIGHT'))));
            false ->
            case (erlang:get({BasicHudFactory, 'TOPCENTER'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67697', x}, ((((Width - MaxWidth)) div 2))),
            erlang:put({local, ?MODULE, 'N67697', y}, erlang:get({This, bufferZoneY})),
            erlang:put({local, ?MODULE, 'N67697', anchor}, (erlang:get(allbinary_java:static_key('Graphics', 'TOP')) band erlang:get(allbinary_java:static_key('Graphics', 'HCENTER'))));
            false ->
            case (erlang:get({BasicHudFactory, 'BOTTOMCENTER'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67697', x}, ((((Width - MaxWidth)) div 2))),
            erlang:put({local, ?MODULE, 'N67697', y}, ((Height - MaxHeight) - erlang:get({This, bufferZone}))),
            erlang:put({local, ?MODULE, 'N67697', anchor}, (erlang:get(allbinary_java:static_key('Graphics', 'BOTTOM')) band erlang:get(allbinary_java:static_key('Graphics', 'HCENTER'))));
            false ->
            case (erlang:get({BasicHudFactory, 'ABSOLUTE'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67697', x}, MaxHeight),
            erlang:put({local, ?MODULE, 'N67697', y}, MaxWidth),
            erlang:put({local, ?MODULE, 'N67697', anchor}, 0);
            false -> ok
        end
        end
        end
        end
        end
        end
        end,
        'HudGraphicsPosition':new((erlang:get({This, '$class'})):getPoint(This, erlang:get({local, ?MODULE, 'N67697', x}), erlang:get({local, ?MODULE, 'N67697', y})), erlang:get({local, ?MODULE, 'N67697', anchor})).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})).

getPoint(This, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N69394) -> (erlang:get({Target_N69394, '$class'})):createXY(Target_N69394, X, Y) end)('PointFactory':getInstance()).

getBufferZone(This) ->
        erlang:get({This, bufferZone}).

setBufferZone(This, BufferZone) when is_integer(BufferZone) ->
        erlang:put({This, bufferZone}, BufferZone),
        case 'J2MEUtil':isHTML() of
            true ->
            erlang:put({This, bufferZoneY}, erlang:get({This, bufferZone}));
            false ->
            erlang:put({This, bufferZoneY}, (erlang:get({This, bufferZone}) + 5))
        end.

setLocation(This, Location) when is_integer(Location) ->
        erlang:put({This, location}, Location).

setDirection(This, Direction) when is_integer(Direction) ->
        erlang:put({This, direction}, Direction).

getHudGraphicsPosition(This) ->
        erlang:get({This, hudGraphicsPosition}).

getColor(This) ->
        erlang:get({This, color}).

getX(This) ->
        erlang:get({This, x}).

setX(This, X) when is_integer(X) ->
        erlang:put({This, x}, X).

setBasicColorP(This, BasicColor) ->
        erlang:put({This, basicColor}, BasicColor).

getBasicColorP(This) ->
        erlang:get({This, basicColor}).

setY(This, Y) when is_integer(Y) ->
        erlang:put({This, y}, Y).

getY(This) ->
        erlang:get({This, y}).

paintSSO(This, Graphics, String, String2, Offset) when (is_list(String) orelse String =:= undefined), (is_list(String2) orelse String2 =:= undefined), is_integer(Offset) ->
        (fun(Target_N70345) -> (erlang:get({Target_N70345, '$class'})):process(Target_N70345, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N70379) -> (erlang:get({Target_N70379, '$class'})):setBasicColorP(Target_N70379, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This)) end)(erlang:get({This, basicSetColorUtil})),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, String, erlang:get({This, x}), (erlang:get({This, '$class'})):getY(This), (fun(Target_N70479) -> (erlang:get({Target_N70479, '$class'})):getAnchor(Target_N70479) end)(erlang:get({This, hudGraphicsPosition}))),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, String2, (erlang:get({This, x}) + Offset), (erlang:get({This, '$class'})):getY(This), (fun(Target_N70572) -> (erlang:get({Target_N70572, '$class'})):getAnchor(Target_N70572) end)(erlang:get({This, hudGraphicsPosition}))).

paintSSOO(This, Graphics, String, String2, Offset, Offset2) when (is_list(String) orelse String =:= undefined), (is_list(String2) orelse String2 =:= undefined), is_integer(Offset), is_integer(Offset2) ->
        (fun(Target_N70717) -> (erlang:get({Target_N70717, '$class'})):process(Target_N70717, Graphics) end)(erlang:get({This, myFontProcessor})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (erlang:get({This, '$class'})):getColor(This)),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, String, (erlang:get({This, x}) + Offset), (erlang:get({This, '$class'})):getY(This), (fun(Target_N70853) -> (erlang:get({Target_N70853, '$class'})):getAnchor(Target_N70853) end)(erlang:get({This, hudGraphicsPosition}))),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, String2, (erlang:get({This, x}) + Offset2), (erlang:get({This, '$class'})):getY(This), (fun(Target_N70946) -> (erlang:get({Target_N70946, '$class'})):getAnchor(Target_N70946) end)(erlang:get({This, hudGraphicsPosition}))).

paintDXY(This, Graphics, CharArray, Offset, Len, CharArray2, Offset2, Len2, XOffset, XOffset2) when (is_tuple(CharArray) orelse CharArray =:= undefined), is_integer(Offset), is_integer(Len), (is_tuple(CharArray2) orelse CharArray2 =:= undefined), is_integer(Offset2), is_integer(Len2), is_integer(XOffset), is_integer(XOffset2) ->
        (fun(Target_N71111) -> (erlang:get({Target_N71111, '$class'})):process(Target_N71111, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N71145) -> (erlang:get({Target_N71145, '$class'})):setBasicColorP(Target_N71145, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This)) end)(erlang:get({This, basicSetColorUtil})),
        Y = (erlang:get({This, '$class'})):getY(This),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, CharArray, Offset, Len, (erlang:get({This, x}) + XOffset), Y, (fun(Target_N71312) -> (erlang:get({Target_N71312, '$class'})):getAnchor(Target_N71312) end)(erlang:get({This, hudGraphicsPosition}))),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, CharArray2, Offset2, Len2, (erlang:get({This, x}) + XOffset2), Y, (fun(Target_N71418) -> (erlang:get({Target_N71418, '$class'})):getAnchor(Target_N71418) end)(erlang:get({This, hudGraphicsPosition}))).

paintDX(This, Graphics, CharArray, Offset, Len, CharArray2, Offset2, Len2, XOffset) when (is_tuple(CharArray) orelse CharArray =:= undefined), is_integer(Offset), is_integer(Len), (is_tuple(CharArray2) orelse CharArray2 =:= undefined), is_integer(Offset2), is_integer(Len2), is_integer(XOffset) ->
        (fun(Target_N71665) -> (erlang:get({Target_N71665, '$class'})):process(Target_N71665, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N71699) -> (erlang:get({Target_N71699, '$class'})):setBasicColorP(Target_N71699, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This)) end)(erlang:get({This, basicSetColorUtil})),
        Y = (erlang:get({This, '$class'})):getY(This),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, CharArray, Offset, Len, erlang:get({This, x}), Y, (fun(Target_N71853) -> (erlang:get({Target_N71853, '$class'})):getAnchor(Target_N71853) end)(erlang:get({This, hudGraphicsPosition}))),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, CharArray2, Offset2, Len2, (erlang:get({This, x}) + XOffset), Y, (fun(Target_N71959) -> (erlang:get({Target_N71959, '$class'})):getAnchor(Target_N71959) end)(erlang:get({This, hudGraphicsPosition}))).

paintOffsetAndLength(This, Graphics, CharArray, Offset, Len) when (is_tuple(CharArray) orelse CharArray =:= undefined), is_integer(Offset), is_integer(Len) ->
        (fun(Target_N72186) -> (erlang:get({Target_N72186, '$class'})):process(Target_N72186, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N72220) -> (erlang:get({Target_N72220, '$class'})):setBasicColorP(Target_N72220, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This)) end)(erlang:get({This, basicSetColorUtil})),
        Y = (erlang:get({This, '$class'})):getY(This),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, CharArray, Offset, Len, erlang:get({This, x}), Y, (fun(Target_N72374) -> (erlang:get({Target_N72374, '$class'})):getAnchor(Target_N72374) end)(erlang:get({This, hudGraphicsPosition}))).

paintString(This, Graphics, String) when (is_list(String) orelse String =:= undefined) ->
        (fun(Target_N72516) -> (erlang:get({Target_N72516, '$class'})):process(Target_N72516, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N72550) -> (erlang:get({Target_N72550, '$class'})):setBasicColorP(Target_N72550, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This)) end)(erlang:get({This, basicSetColorUtil})),
        Y = ((erlang:get({This, '$class'})):getY(This) + erlang:get({This, offsetY})),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, String, erlang:get({This, x}), Y, (fun(Target_N72704) -> (erlang:get({Target_N72704, '$class'})):getAnchor(Target_N72704) end)(erlang:get({This, hudGraphicsPosition}))).

