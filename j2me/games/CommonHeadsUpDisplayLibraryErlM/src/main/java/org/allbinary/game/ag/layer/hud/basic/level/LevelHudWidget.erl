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
% package org.allbinary.game.ag.layer.hud.basic.level
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.graphics.hud.BasicHud
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.math.PrimitiveLongUtil

-module('LevelHudWidget').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic.level').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PaintableInterface
-allbinary_super(['BasicHud']).
-allbinary_implements(['PaintableInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicHud', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, level, 0),
    allbinary_java:init_field(This, maxlevel, 0),
    allbinary_java:init_field(This, levelString, undefined),
    erlang:put({This, levelNumberCharArray}, erlang:get({'NullUtil':getInstance(), 'NULL_CHAR_ARRAY'})),
    allbinary_java:init_field(This, levelNumberTotalDigits, 0),
    allbinary_java:init_field(This, offset, 0),
    allbinary_java:init_field(This, primitiveLongUtil, undefined),
    ok.


% throws Exception
createHud(Maxlevel, Location, Direction) when is_integer(Maxlevel), is_integer(Location), is_integer(Direction) ->
        'LevelHudWidget':new(Maxlevel, Location, Direction);
createHud(Argument1, Argument2, Argument3) ->
    'BasicHud':createHud(Argument1, Argument2, Argument3).

new(Maxlevel, Location, Direction) when is_integer(Maxlevel), is_integer(Location), is_integer(Direction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Maxlevel, Location, Direction),
    This.

'$init'(This, Maxlevel, Location, Direction) when is_integer(Maxlevel), is_integer(Location), is_integer(Direction) ->
        'BasicHud':'$init'(This, Location, Direction, 2, erlang:get({'BasicColorFactory':getInstance(), 'GREY'})),
        init_fields(This),
        erlang:put({This, primitiveLongUtil}, 'PrimitiveLongUtil':createPowerOfTen(1000)),
        LEVEL = "Lv ",
        erlang:put({This, levelString}, (erlang:get({LEVEL, '$class'})):toCharArray(LEVEL)),
        erlang:put({This, maxlevel}, Maxlevel),
        erlang:put({This, level}, Maxlevel),
        (erlang:get({This, '$class'})):update(This),
        erlang:put({This, updateMaxHeight}, 14).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, updateMaxWidth}, ((erlang:get({Font, '$class'})):getSize(Font) * 4)),
        erlang:put({This, offset}, ((erlang:get({Font, '$class'})):charsWidth(Font, erlang:get({This, levelString}), 0, array:size(erlang:get({This, levelString}))) + (erlang:get({Font, '$class'})):getSize(Font))),
        'BasicHud':updateMeasurement(This, Graphics).

update(This) ->
        erlang:put({This, levelNumberCharArray}, (fun(Target_N66836) -> (erlang:get({Target_N66836, '$class'})):getCharArray(Target_N66836, erlang:get({This, level})) end)(erlang:get({This, primitiveLongUtil}))),
        erlang:put({This, levelNumberTotalDigits}, (fun(Target_N66889) -> (erlang:get({Target_N66889, '$class'})):getCurrentTotalDigits(Target_N66889) end)(erlang:get({This, primitiveLongUtil}))).

setLevel(This, Level) when is_integer(Level) ->
        erlang:put({This, level}, Level),
        (erlang:get({This, '$class'})):update(This);
setLevel(This, Argument1) ->
    'BasicHud':setLevel(This, Argument1).

nextLevel(This) ->
        erlang:put({This, level}, erlang:get({This, level}) + 1),
        (erlang:get({This, '$class'})):update(This).

previousLevel(This) ->
        erlang:put({This, level}, erlang:get({This, level}) - 1),
        case (erlang:get({This, level}) < 0) of
            true ->
            erlang:put({This, level}, 0);
            false -> ok
        end,
        (erlang:get({This, '$class'})):update(This).

isComplete(This) ->
        try
        case (erlang:get({This, level}) =< erlang:get({This, maxlevel})) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paint(This, Graphics) ->
        'BasicHud':paintDX(This, Graphics, erlang:get({This, levelString}), 0, array:size(erlang:get({This, levelString})), erlang:get({This, levelNumberCharArray}), 0, erlang:get({This, levelNumberTotalDigits}), erlang:get({This, offset})).

paintThreed(This, Graphics) ->
        ok.

