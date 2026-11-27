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
% package org.allbinary.game.ag.layer.hud.basic.time
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.graphics.hud.BasicHud
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.logic.math.PrimitiveLongSingleton

-module('TimeHudWidget').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic.time').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicHud']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicHud', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'TIME_STRING'}, "Time "),
    erlang:put({This, 'TIME_CHAR_ARRAY'}, array:from_list([$T, $i, $m, $e, $\s])),
    allbinary_java:init_field(This, offset, 0),
    erlang:put({This, string}, erlang:get({'PrimitiveLongSingleton':getInstance(), 'ZERO'})),
    erlang:put({This, totalDigits}, 1),
    allbinary_java:init_field(This, timer, undefined),
    ok.


% throws Exception
getInstance(Location, Direction, BasicColor, Timer) when is_integer(Location), is_integer(Direction) ->
        'TimeHudWidget':new(Location, Direction, 2, BasicColor, Timer);
getInstance(Argument1, Argument2, Argument3, Argument4) ->
    'BasicHud':getInstance(Argument1, Argument2, Argument3, Argument4).

new(Location, Direction, BufferZone, BasicColor, Timer) when is_integer(Location), is_integer(Direction), is_integer(BufferZone) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Location, Direction, BufferZone, BasicColor, Timer),
    This.

'$init'(This, Location, Direction, BufferZone, BasicColor, Timer) when is_integer(Location), is_integer(Direction), is_integer(BufferZone) ->
        'BasicHud':'$init'(This, Location, Direction, BufferZone, BasicColor),
        init_fields(This),
        erlang:put({This, timer}, Timer),
        (erlang:get({This, '$class'})):set(This),
        erlang:put({This, updateMaxHeight}, 14).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, updateMaxWidth}, ((erlang:get({Font, '$class'})):getSize(Font) * 5)),
        erlang:put({This, offset}, ((erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, 'TIME_STRING'})) + 'MyFontProcessor':defaultStringWidth(Font, 3))),
        'BasicHud':updateMeasurement(This, Graphics).

update(This) ->
        (fun(Target_N66728) -> (erlang:get({Target_N66728, '$class'})):update(Target_N66728) end)(erlang:get({This, timer})),
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        erlang:put({This, string}, (fun(Target_N66806) -> (erlang:get({Target_N66806, '$class'})):getTimeChars(Target_N66806) end)(erlang:get({This, timer}))),
        erlang:put({This, totalDigits}, (fun(Target_N66849) -> (erlang:get({Target_N66849, '$class'})):getCurrentTotalDigits(Target_N66849) end)(erlang:get({This, timer}))).

getTimer(This) ->
        erlang:get({This, timer}).

paint(This, Graphics) ->
        'BasicHud':paintDX(This, Graphics, erlang:get({This, 'TIME_CHAR_ARRAY'}), 0, array:size(erlang:get({This, 'TIME_CHAR_ARRAY'})), erlang:get({This, string}), 0, erlang:get({This, totalDigits}), erlang:get({This, offset})).

