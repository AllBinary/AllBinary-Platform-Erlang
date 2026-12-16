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
% import javax.microedition.lcdui.Graphics
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.game.graphics.hud.BasicHud
% import org.allbinary.game.layer.hud.LapInfo
% import org.allbinary.graphics.color.BasicColor

-module('LapWidget').
-allbinary_package('org.allbinary.game.layer.hud.basic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicHud']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicHud', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'LAP_STR_pLapWidget'}, "Lap "),
    erlang:put({This, 'OF_STR_pLapWidget'}, " of "),
    erlang:put({This, 'string_pLapWidget'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


new(Location, Direction, BasicColor) when is_integer(Location), is_integer(Direction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Location, Direction, BasicColor),
    This.

'$init'(This, Location, Direction, BasicColor) when is_integer(Location), is_integer(Direction) ->
        'BasicHud':'$init'(This, Location, Direction, 2, BasicColor),
        init_fields(This),
        erlang:put({This, updateMaxHeight}, 15),
        erlang:put({This, updateMaxWidth}, 40).

update(This, LapInfo) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'LAP_STR_pLapWidget'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({LapInfo, '$class'})):getCurrentLap(LapInfo))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'OF_STR_pLapWidget'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({LapInfo, '$class'})):getTotalLaps(LapInfo))),
        erlang:put({This, 'string_pLapWidget'}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)).

paint(This, Graphics) ->
        'BasicHud':paintString(This, Graphics, erlang:get({This, 'string_pLapWidget'})).

