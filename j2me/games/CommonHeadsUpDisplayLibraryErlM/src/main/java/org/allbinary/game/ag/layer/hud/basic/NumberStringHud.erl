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
% package org.allbinary.game.ag.layer.hud.basic
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.graphics.hud.BasicHud
% import org.allbinary.game.graphics.hud.BasicHudFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.logic.math.PrimitiveLongSingleton
% import org.allbinary.logic.math.PrimitiveLongUtil

-module('NumberStringHud').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PaintableInterface
-allbinary_super(['BasicHud']).
-allbinary_implements(['PaintableInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicHud', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, primitiveLongUtil, undefined),
    allbinary_java:init_field(This, prependString, undefined),
    allbinary_java:init_field(This, 'PREPEND_STRING', undefined),
    allbinary_java:init_field(This, value, 0),
    allbinary_java:init_field(This, max, 0),
    allbinary_java:init_field(This, offset, 0),
    allbinary_java:init_field(This, valueString, undefined),
    allbinary_java:init_field(This, valueTotalDigits, 0),
    ok.


new(PrependString, Max, Location, Direction, BufferZone, BasicColor) when (is_list(PrependString) orelse PrependString =:= undefined), is_integer(Max), is_integer(Location), is_integer(Direction), is_integer(BufferZone) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PrependString, Max, Location, Direction, BufferZone, BasicColor),
    This.

'$init'(This, PrependString, Max, Location, Direction, BufferZone, BasicColor) when (is_list(PrependString) orelse PrependString =:= undefined), is_integer(Max), is_integer(Location), is_integer(Direction), is_integer(BufferZone) ->
        'BasicHud':'$init'(This, Location, Direction, BufferZone, BasicColor),
        init_fields(This),
        erlang:put({This, prependString}, PrependString),
        erlang:put({This, 'PREPEND_STRING'}, (erlang:get({PrependString, '$class'})):toCharArray(PrependString)),
        erlang:put({This, valueString}, array:get(0, erlang:get({'PrimitiveLongSingleton':getInstance(), 'NUMBER_CHAR_ARRAYS'}))),
        erlang:put({This, primitiveLongUtil}, 'PrimitiveLongUtil':createPowerOfTen((Max + 1))),
        erlang:put({This, max}, Max),
        erlang:put({This, value}, 0),
        case (Direction =:= 0) of
            true ->
            erlang:error({'RuntimeException', erlang:get({'BasicHudFactory':getInstance(), 'DIRECTION_EXCEPTION'})});
            false -> ok
        end.

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, offset}, ((erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, prependString})) + 'MyFontProcessor':defaultCharWidth(Font))),
        'BasicHud':updateMeasurement(This, Graphics).

get(This) ->
        erlang:get({This, value}).

add(This, Value) when is_integer(Value) ->
        (erlang:get({This, '$class'})):set(This, (erlang:get({This, value}) + Value));
add(This, Argument1) ->
    'BasicHud':add(This, Argument1).

set(This, Value) when is_integer(Value) ->
        erlang:put({This, value}, Value),
        case (erlang:get({This, value}) > erlang:get({This, max})) of
            true ->
            erlang:put({This, value}, 0);
            false -> ok
        end,
        erlang:put({This, valueString}, (fun(Target_N67106) -> (erlang:get({Target_N67106, '$class'})):getCharArray(Target_N67106, erlang:get({This, value})) end)(erlang:get({This, primitiveLongUtil}))),
        erlang:put({This, valueTotalDigits}, (fun(Target_N67159) -> (erlang:get({Target_N67159, '$class'})):getCurrentTotalDigits(Target_N67159) end)(erlang:get({This, primitiveLongUtil})));
set(This, Argument1) ->
    'BasicHud':set(This, Argument1).

reduce(This, Value) when is_integer(Value) ->
        (erlang:get({This, '$class'})):set(This, (erlang:get({This, value}) - Value));
reduce(This, Argument1) ->
    'BasicHud':reduce(This, Argument1).

paint(This, Graphics) ->
        'BasicHud':paintDX(This, Graphics, erlang:get({This, 'PREPEND_STRING'}), 0, array:size(erlang:get({This, 'PREPEND_STRING'})), erlang:get({This, valueString}), 0, erlang:get({This, valueTotalDigits}), erlang:get({This, offset})).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N67485) -> (erlang:get({Target_N67485, '$class'})):process(Target_N67485, Graphics) end)(erlang:get({This, myFontProcessor})),
        CharArray = erlang:get({This, 'PREPEND_STRING'}),
        Len = array:size(erlang:get({This, 'PREPEND_STRING'})),
        CharArray2 = erlang:get({This, valueString}),
        Len2 = erlang:get({This, valueTotalDigits}),
        (fun(Target_N67681) -> (erlang:get({Target_N67681, '$class'})):setBasicColorP(Target_N67681, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This)) end)(erlang:get({This, basicSetColorUtil})),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, CharArray, 0, Len, X, Y, 0),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, CharArray2, 0, Len2, (X - erlang:get({This, offset})), Y, 0);
paintXY(This, Argument1, Argument2, Argument3) ->
    'BasicHud':paintXY(This, Argument1, Argument2, Argument3).

paintThreed(This, Graphics) ->
        ok.

