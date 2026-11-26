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
% package org.allbinary.game.ag.layer.hud.basic.life
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.game.ag.life.Life
% import org.allbinary.game.graphics.hud.BasicHud
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.paint.PaintableInterface

-module('LivesHudWidget').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic.life').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PaintableInterface
-allbinary_super(['BasicHud']).
-allbinary_implements(['PaintableInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicHud', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, lifeInterface, undefined),
    allbinary_java:init_field(This, xArray, undefined),
    allbinary_java:init_field(This, animationInterface, undefined),
    ok.


new(AnimationInterface, LifeInterface, Location, Direction) when is_integer(Location), is_integer(Direction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterface, LifeInterface, Location, Direction),
    This.

'$init'(This, AnimationInterface, LifeInterface, Location, Direction) when is_integer(Location), is_integer(Direction) ->
        'BasicHud':'$init'(This, Location, Direction, 2, erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})),
        init_fields(This),
        erlang:put({This, lifeInterface}, LifeInterface),
        Size = trunc((fun(Target_N66056) -> (erlang:get({Target_N66056, '$class'})):getMaxlives(Target_N66056) end)((erlang:get({This, '$class'})):getLifeInterface(This))),
        erlang:put({This, xArray}, array:new(Size, {default, 0})),
        erlang:put({This, animationInterface}, AnimationInterface),
        erlang:put({This, updateMaxWidth}, ((fun(Target_N66185) -> (erlang:get({Target_N66185, '$class'})):getMaxlives(Target_N66185) end)(erlang:get({This, lifeInterface})) * 16)),
        erlang:put({This, updateMaxHeight}, 16).

updateMeasurement(This, Graphics) ->
        'BasicHud':updateMeasurement(This, Graphics),
        MaxLives = trunc((fun(Target_N66375) -> (erlang:get({Target_N66375, '$class'})):getMaxlives(Target_N66375) end)((erlang:get({This, '$class'})):getLifeInterface(This))),
        lists:foreach(fun(Index) ->
            erlang:put({This, xArray}, array:set(Index, ((erlang:get({This, '$class'})):getX(This) + ((Index * 16))), erlang:get({This, xArray})))
        end, lists:seq(0, MaxLives - 1)).

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        'BasicHud':onDisplayChangeEvent(This, DisplayChangeEvent),
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})).

setX(This, X) when is_integer(X) ->
        'BasicHud':setX(This, X),
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor}));
setX(This, Argument1) ->
    'BasicHud':setX(This, Argument1).

paint(This, Graphics) ->
        (fun(Target_N66846) -> (erlang:get({Target_N66846, '$class'})):process(Target_N66846, Graphics) end)(erlang:get({This, myFontProcessor})),
        erlang:put({local, ?MODULE, 'N66835', index}, trunc((fun(Target_N66990) -> (erlang:get({Target_N66990, '$class'})):get(Target_N66990) end)((erlang:get({This, '$class'})):getLifeInterface(This)))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66835', index}, erlang:get({local, ?MODULE, 'N66835', index}) - 1), erlang:get({local, ?MODULE, 'N66835', index}) end >= 0) of true ->
            (fun(Target_N66888) -> (erlang:get({Target_N66888, '$class'})):paintXY(Target_N66888, Graphics, array:get(erlang:get({local, ?MODULE, 'N66835', index}), erlang:get({This, xArray})), (erlang:get({This, '$class'})):getY(This)) end)(erlang:get({This, animationInterface})),
            Loop();
        false -> ok end end)().

paintThreed(This, Graphics) ->
        ok.

getLifeInterface(This) ->
        erlang:get({This, lifeInterface}).

