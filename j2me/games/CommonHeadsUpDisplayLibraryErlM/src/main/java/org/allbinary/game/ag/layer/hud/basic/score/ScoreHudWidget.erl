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
% package org.allbinary.game.ag.layer.hud.basic.score
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.ag.layer.hud.basic.NumberStringHud
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory

-module('ScoreHudWidget').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['NumberStringHud']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('NumberStringHud', Function, Arguments).

init_fields(This) ->
    ok.


% throws Exception
getInstance(Maxscore, Location, Direction) when is_integer(Maxscore), is_integer(Location), is_integer(Direction) ->
        'ScoreHudWidget':new(Maxscore, Location, Direction, 2, erlang:get({'BasicColorFactory':getInstance(), 'GREY'}));
getInstance(Argument1, Argument2, Argument3) ->
    'NumberStringHud':getInstance(Argument1, Argument2, Argument3).

new(Maxscore, Location, Direction, BufferZone, BasicColor) when is_integer(Maxscore), is_integer(Location), is_integer(Direction), is_integer(BufferZone) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Maxscore, Location, Direction, BufferZone, BasicColor),
    This.

'$init'(This, Maxscore, Location, Direction, BufferZone, BasicColor) when is_integer(Maxscore), is_integer(Location), is_integer(Direction), is_integer(BufferZone) ->
        'NumberStringHud':'$init'(This, "Pts ", Maxscore, Location, Direction, BufferZone, BasicColor),
        init_fields(This),
        erlang:put({This, updateMaxHeight}, 14).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, updateMaxWidth}, ((erlang:get({Font, '$class'})):getSize(Font) * 5)),
        'NumberStringHud':updateMeasurement(This, Graphics).

