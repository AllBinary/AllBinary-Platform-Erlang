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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.string.CommonStrings

-module('BasicHud_1').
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
            erlang:put({This, hudGraphicsPosition}, (erlang:get({This, '$class'})):getHudGraphicsPositionWH(This, (fun(Target_N67166) -> (erlang:get({Target_N67166, '$class'})):getLastWidth(Target_N67166) end)(erlang:get({This, displayInfo})), (fun(Target_N67185) -> (erlang:get({Target_N67185, '$class'})):getLastHeight(Target_N67185) end)(erlang:get({This, displayInfo})), erlang:get({This, updateMaxWidth}), erlang:get({This, updateMaxHeight}))),
            erlang:put({This, x}, (fun(Target_N67252) -> (erlang:get({Target_N67252, '$class'})):getX(Target_N67252) end)((fun(Target_N67259) -> (erlang:get({Target_N67259, '$class'})):getPoint(Target_N67259) end)(erlang:get({This, hudGraphicsPosition})))),
            (erlang:get({This, '$class'})):setY(This, (fun(Target_N67296) -> (erlang:get({Target_N67296, '$class'})):getY(Target_N67296) end)((fun(Target_N67303) -> (erlang:get({Target_N67303, '$class'})):getPoint(Target_N67303) end)(erlang:get({This, hudGraphicsPosition}))))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N67391) -> (erlang:get({Target_N67391, '$class'})):put(Target_N67391, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

getLocation(This) ->
        erlang:get({This, location}).

getDirection(This) ->
        erlang:get({This, direction}).

% throws Exception
getHudGraphicsPositionWH(This, Width, Height, MaxWidth, MaxHeight) when is_integer(Width), is_integer(Height), is_integer(MaxWidth), is_integer(MaxHeight) ->
        erlang:put({local, ?MODULE, 'N67655', x}, 0),
        erlang:put({local, ?MODULE, 'N67655', y}, 0),
        erlang:put({local, ?MODULE, 'N67655', anchor}, 0),
        BasicHudFactory = 'BasicHudFactory':getInstance(),
        case (erlang:get({BasicHudFactory, 'BOTTOMLEFT'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67655', x}, (erlang:get({This, bufferZone}) + 2)),
            erlang:put({local, ?MODULE, 'N67655', y}, ((Height - MaxHeight) - erlang:get({This, bufferZone}))),
            erlang:put({local, ?MODULE, 'N67655', anchor}, (erlang:get(allbinary_java:static_key('Graphics', 'BOTTOM')) band erlang:get(allbinary_java:static_key('Graphics', 'LEFT'))));
            false ->
            case (erlang:get({BasicHudFactory, 'BOTTOMRIGHT'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67655', x}, (Width - MaxWidth)),
            erlang:put({local, ?MODULE, 'N67655', y}, ((Height - MaxHeight) - erlang:get({This, bufferZone}))),
            erlang:put({local, ?MODULE, 'N67655', anchor}, (erlang:get(allbinary_java:static_key('Graphics', 'BOTTOM')) band erlang:get(allbinary_java:static_key('Graphics', 'RIGHT'))));
            false ->
            case (erlang:get({BasicHudFactory, 'TOPLEFT'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67655', x}, (erlang:get({This, bufferZone}) + 2)),
            erlang:put({local, ?MODULE, 'N67655', y}, (erlang:get({This, bufferZone}) + 5)),
            erlang:put({local, ?MODULE, 'N67655', anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT')));
            false ->
            case (erlang:get({BasicHudFactory, 'TOPRIGHT'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67655', x}, (Width - MaxWidth)),
            erlang:put({local, ?MODULE, 'N67655', y}, (erlang:get({This, bufferZone}) + 5)),
            erlang:put({local, ?MODULE, 'N67655', anchor}, (erlang:get(allbinary_java:static_key('Graphics', 'TOP')) band erlang:get(allbinary_java:static_key('Graphics', 'RIGHT'))));
            false ->
            case (erlang:get({BasicHudFactory, 'TOPCENTER'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67655', x}, ((((Width - MaxWidth)) div 2))),
            erlang:put({local, ?MODULE, 'N67655', y}, (erlang:get({This, bufferZone}) + 5)),
            erlang:put({local, ?MODULE, 'N67655', anchor}, (erlang:get(allbinary_java:static_key('Graphics', 'TOP')) band erlang:get(allbinary_java:static_key('Graphics', 'HCENTER'))));
            false ->
            case (erlang:get({BasicHudFactory, 'BOTTOMCENTER'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67655', x}, ((((Width - MaxWidth)) div 2))),
            erlang:put({local, ?MODULE, 'N67655', y}, ((Height - MaxHeight) - erlang:get({This, bufferZone}))),
            erlang:put({local, ?MODULE, 'N67655', anchor}, (erlang:get(allbinary_java:static_key('Graphics', 'BOTTOM')) band erlang:get(allbinary_java:static_key('Graphics', 'HCENTER'))));
            false ->
            case (erlang:get({BasicHudFactory, 'ABSOLUTE'}) =:= (erlang:get({This, '$class'})):getLocation(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67655', x}, MaxHeight),
            erlang:put({local, ?MODULE, 'N67655', y}, MaxWidth),
            erlang:put({local, ?MODULE, 'N67655', anchor}, 0);
            false -> ok
        end
        end
        end
        end
        end
        end
        end,
        'HudGraphicsPosition':new((erlang:get({This, '$class'})):getPoint(This, erlang:get({local, ?MODULE, 'N67655', x}), erlang:get({local, ?MODULE, 'N67655', y})), erlang:get({local, ?MODULE, 'N67655', anchor})).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})).

getPoint(This, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N69379) -> (erlang:get({Target_N69379, '$class'})):createXY(Target_N69379, X, Y) end)('PointFactory':getInstance()).

getBufferZone(This) ->
        erlang:get({This, bufferZone}).

setBufferZone(This, BufferZone) when is_integer(BufferZone) ->
        erlang:put({This, bufferZone}, BufferZone).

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
        (fun(Target_N70225) -> (erlang:get({Target_N70225, '$class'})):process(Target_N70225, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N70259) -> (erlang:get({Target_N70259, '$class'})):setBasicColorP(Target_N70259, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This)) end)(erlang:get({This, basicSetColorUtil})),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, String, erlang:get({This, x}), (erlang:get({This, '$class'})):getY(This), (fun(Target_N70359) -> (erlang:get({Target_N70359, '$class'})):getAnchor(Target_N70359) end)(erlang:get({This, hudGraphicsPosition}))),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, String2, (erlang:get({This, x}) + Offset), (erlang:get({This, '$class'})):getY(This), (fun(Target_N70452) -> (erlang:get({Target_N70452, '$class'})):getAnchor(Target_N70452) end)(erlang:get({This, hudGraphicsPosition}))).

paintSSOO(This, Graphics, String, String2, Offset, Offset2) when (is_list(String) orelse String =:= undefined), (is_list(String2) orelse String2 =:= undefined), is_integer(Offset), is_integer(Offset2) ->
        (fun(Target_N70597) -> (erlang:get({Target_N70597, '$class'})):process(Target_N70597, Graphics) end)(erlang:get({This, myFontProcessor})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (erlang:get({This, '$class'})):getColor(This)),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, String, (erlang:get({This, x}) + Offset), (erlang:get({This, '$class'})):getY(This), (fun(Target_N70733) -> (erlang:get({Target_N70733, '$class'})):getAnchor(Target_N70733) end)(erlang:get({This, hudGraphicsPosition}))),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, String2, (erlang:get({This, x}) + Offset2), (erlang:get({This, '$class'})):getY(This), (fun(Target_N70826) -> (erlang:get({Target_N70826, '$class'})):getAnchor(Target_N70826) end)(erlang:get({This, hudGraphicsPosition}))).

paintDXY(This, Graphics, CharArray, Offset, Len, CharArray2, Offset2, Len2, XOffset, XOffset2) when (is_tuple(CharArray) orelse CharArray =:= undefined), is_integer(Offset), is_integer(Len), (is_tuple(CharArray2) orelse CharArray2 =:= undefined), is_integer(Offset2), is_integer(Len2), is_integer(XOffset), is_integer(XOffset2) ->
        (fun(Target_N70991) -> (erlang:get({Target_N70991, '$class'})):process(Target_N70991, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N71025) -> (erlang:get({Target_N71025, '$class'})):setBasicColorP(Target_N71025, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This)) end)(erlang:get({This, basicSetColorUtil})),
        Y = (erlang:get({This, '$class'})):getY(This),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, CharArray, Offset, Len, (erlang:get({This, x}) + XOffset), Y, (fun(Target_N71192) -> (erlang:get({Target_N71192, '$class'})):getAnchor(Target_N71192) end)(erlang:get({This, hudGraphicsPosition}))),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, CharArray2, Offset2, Len2, (erlang:get({This, x}) + XOffset2), Y, (fun(Target_N71298) -> (erlang:get({Target_N71298, '$class'})):getAnchor(Target_N71298) end)(erlang:get({This, hudGraphicsPosition}))).

paintDX(This, Graphics, CharArray, Offset, Len, CharArray2, Offset2, Len2, XOffset) when (is_tuple(CharArray) orelse CharArray =:= undefined), is_integer(Offset), is_integer(Len), (is_tuple(CharArray2) orelse CharArray2 =:= undefined), is_integer(Offset2), is_integer(Len2), is_integer(XOffset) ->
        (fun(Target_N71545) -> (erlang:get({Target_N71545, '$class'})):process(Target_N71545, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N71579) -> (erlang:get({Target_N71579, '$class'})):setBasicColorP(Target_N71579, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This)) end)(erlang:get({This, basicSetColorUtil})),
        Y = (erlang:get({This, '$class'})):getY(This),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, CharArray, Offset, Len, erlang:get({This, x}), Y, (fun(Target_N71733) -> (erlang:get({Target_N71733, '$class'})):getAnchor(Target_N71733) end)(erlang:get({This, hudGraphicsPosition}))),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, CharArray2, Offset2, Len2, (erlang:get({This, x}) + XOffset), Y, (fun(Target_N71839) -> (erlang:get({Target_N71839, '$class'})):getAnchor(Target_N71839) end)(erlang:get({This, hudGraphicsPosition}))).

paintOffsetAndLength(This, Graphics, CharArray, Offset, Len) when (is_tuple(CharArray) orelse CharArray =:= undefined), is_integer(Offset), is_integer(Len) ->
        (fun(Target_N72066) -> (erlang:get({Target_N72066, '$class'})):process(Target_N72066, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N72100) -> (erlang:get({Target_N72100, '$class'})):setBasicColorP(Target_N72100, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This)) end)(erlang:get({This, basicSetColorUtil})),
        Y = (erlang:get({This, '$class'})):getY(This),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, CharArray, Offset, Len, erlang:get({This, x}), Y, (fun(Target_N72254) -> (erlang:get({Target_N72254, '$class'})):getAnchor(Target_N72254) end)(erlang:get({This, hudGraphicsPosition}))).

paintString(This, Graphics, String) when (is_list(String) orelse String =:= undefined) ->
        (fun(Target_N72422) -> (erlang:get({Target_N72422, '$class'})):process(Target_N72422, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N72456) -> (erlang:get({Target_N72456, '$class'})):setBasicColorP(Target_N72456, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This)) end)(erlang:get({This, basicSetColorUtil})),
        Y = ((erlang:get({This, '$class'})):getY(This) + erlang:get({This, offsetY})),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, String, erlang:get({This, x}), Y, (fun(Target_N72610) -> (erlang:get({Target_N72610, '$class'})):getAnchor(Target_N72610) end)(erlang:get({This, hudGraphicsPosition}))).

