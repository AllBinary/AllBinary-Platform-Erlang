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
% package org.allbinary.game.layer.hud.basic
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.opengles.OpenGLFeatureUtil
% import org.allbinary.game.graphics.hud.BasicHud
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.logic.math.MathUtil
% import org.allbinary.logic.math.PrimitiveLongSingleton
% import org.allbinary.logic.math.PrimitiveLongUtil

-module('VelocityWidget').
-allbinary_package('org.allbinary.game.layer.hud.basic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicHud']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicHud', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'KILOMETERS_PER_HOUR_STR'}, array:from_list([$\s, $k, $m, $/, $h])),
    erlang:put({This, totalChars}, array:size(erlang:get({This, 'KILOMETERS_PER_HOUR_STR'}))),
    allbinary_java:init_field(This, velocity, 0),
    allbinary_java:init_field(This, maxVelocity, 0),
    erlang:put({This, string}, erlang:get({'PrimitiveLongSingleton':getInstance(), 'ZERO'})),
    erlang:put({This, totalDigits}, 1),
    allbinary_java:init_field(This, powerOfTenVelocity, 0),
    allbinary_java:init_field(This, primitiveLongUtil, undefined),
    erlang:put({This, offset}, 0),
    erlang:put({This, offset2}, 0),
    ok.


new(PowerOfTenVelocity, Location, Direction, BasicColor) when is_integer(PowerOfTenVelocity), is_integer(Location), is_integer(Direction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PowerOfTenVelocity, Location, Direction, BasicColor),
    This.

'$init'(This, PowerOfTenVelocity, Location, Direction, BasicColor) when is_integer(PowerOfTenVelocity), is_integer(Location), is_integer(Direction) ->
        'BasicHud':'$init'(This, Location, Direction, 2, BasicColor),
        init_fields(This),
        erlang:put({This, powerOfTenVelocity}, PowerOfTenVelocity),
        erlang:put({This, maxVelocity}, PowerOfTenVelocity),
        erlang:put({This, velocity}, 0),
        erlang:put({This, primitiveLongUtil}, 'PrimitiveLongUtil':createPowerOfTen(PowerOfTenVelocity)),
        erlang:put({This, updateMaxHeight}, 14).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, updateMaxWidth}, ((erlang:get({Font, '$class'})):getSize(Font) * (((5 + (fun(Target_N66641) -> (erlang:get({Target_N66641, '$class'})):getTotalDigits(Target_N66641, erlang:get({This, powerOfTenVelocity})) end)('MathUtil':getInstance())) + 1)))),
        'BasicHud':updateMeasurement(This, Graphics),
        erlang:put({This, offset}, ('MyFontProcessor':defaultStringWidth(Font, (fun(Target_N66762) -> (erlang:get({Target_N66762, '$class'})):getMaxDigits(Target_N66762) end)(erlang:get({This, primitiveLongUtil}))) + 'MyFontProcessor':defaultStringWidth(Font, 2))),
        erlang:put({This, offset2}, ((erlang:get({This, offset}) - 'MyFontProcessor':defaultStringWidth(Font, erlang:get({This, totalDigits}))) - 'MyFontProcessor':defaultStringWidth(Font, 2))).

get(This) ->
        erlang:get({This, velocity}).

add(This, Value) when is_integer(Value) ->
        (erlang:get({This, '$class'})):set(This, (erlang:get({This, velocity}) + Value));
add(This, Argument1) ->
    'BasicHud':add(This, Argument1).

set(This, Value) when is_integer(Value) ->
        LastVelocity = erlang:get({This, velocity}),
        erlang:put({This, velocity}, Value),
        case (erlang:get({This, velocity}) > erlang:get({This, maxVelocity})) of
            true ->
            erlang:put({This, velocity}, 0);
            false -> ok
        end,
        case (LastVelocity =/= erlang:get({This, velocity})) of
            true ->
            erlang:put({This, string}, (fun(Target_N67288) -> (erlang:get({Target_N67288, '$class'})):getCharArray(Target_N67288, (erlang:get({This, velocity}) * 18)) end)(erlang:get({This, primitiveLongUtil}))),
            case (fun(Target_N67339) -> (erlang:get({Target_N67339, '$class'})):isAnyThreed(Target_N67339) end)('OpenGLFeatureUtil':getInstance()) of
                true ->
                erlang:put({This, totalDigits}, ((fun(Target_N67436) -> (erlang:get({Target_N67436, '$class'})):getCurrentTotalDigits(Target_N67436) end)(erlang:get({This, primitiveLongUtil})) + 1));
                false ->
                erlang:put({This, totalDigits}, (fun(Target_N67386) -> (erlang:get({Target_N67386, '$class'})):getCurrentTotalDigits(Target_N67386) end)(erlang:get({This, primitiveLongUtil})))
            end,
            erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor}));
            false -> ok
        end;
set(This, Argument1) ->
    'BasicHud':set(This, Argument1).

reduce(This, Value) when is_integer(Value) ->
        (erlang:get({This, '$class'})):set(This, (erlang:get({This, velocity}) - Value));
reduce(This, Argument1) ->
    'BasicHud':reduce(This, Argument1).

paint(This, Graphics) ->
        'BasicHud':paintDXY(This, Graphics, erlang:get({This, string}), 0, erlang:get({This, totalDigits}), erlang:get({This, 'KILOMETERS_PER_HOUR_STR'}), 0, erlang:get({This, totalChars}), erlang:get({This, offset2}), erlang:get({This, offset})).

