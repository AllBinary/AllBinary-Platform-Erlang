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
% import org.allbinary.graphics.color.BasicColor

-module('PositionWidget').
-allbinary_package('org.allbinary.game.layer.hud.basic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicHud']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicHud', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'position_pPositionWidget', 0),
    erlang:put({This, 'positionString_pPositionWidget'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


new(Position, Location, Direction, BasicColor) when is_integer(Position), is_integer(Location), is_integer(Direction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Position, Location, Direction, BasicColor),
    This.

'$init'(This, Position, Location, Direction, BasicColor) when is_integer(Position), is_integer(Location), is_integer(Direction) ->
        'BasicHud':'$init'(This, Location, Direction, 2, BasicColor),
        init_fields(This),
        erlang:put({This, updateMaxHeight}, 10),
        erlang:put({This, updateMaxWidth}, 40).

get(This) ->
        erlang:get({This, 'position_pPositionWidget'}).

set(This, Position) when is_integer(Position) ->
        erlang:put({This, 'position_pPositionWidget'}, Position),
        erlang:put({This, 'positionString_pPositionWidget'}, 'PositionWidget':toString((erlang:get({This, '$class'})):get(This)));
set(This, Argument1) ->
    'BasicHud':set(This, Argument1).

paint(This, Graphics) ->
        'BasicHud':paintString(This, Graphics, erlang:get({This, 'positionString_pPositionWidget'})).

toString(Position) when is_integer(Position) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:to_string(Position)),
        case (Position =:= 1) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "st");
            false ->
            case (Position =:= 2) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "nd");
            false ->
            case (Position =:= 3) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "rd");
            false ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "th")
        end
        end
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer);
toString(Argument1) ->
    'BasicHud':toString(Argument1).

