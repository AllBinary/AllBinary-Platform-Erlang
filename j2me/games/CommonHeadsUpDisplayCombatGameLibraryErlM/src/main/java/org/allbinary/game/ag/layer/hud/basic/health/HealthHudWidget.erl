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
% package org.allbinary.game.ag.layer.hud.basic.health
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.game.graphics.hud.BasicHud
% import org.allbinary.game.health.Health
% import org.allbinary.game.health.HealthListenerInterface
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.NoTimeDelayHelper
% import org.allbinary.time.TimeDelayHelper

-module('HealthHudWidget').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic.health').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PaintableInterface
% implements HealthListenerInterface
-allbinary_super(['BasicHud']).
-allbinary_implements(['PaintableInterface', 'HealthListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicHud', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, healthScale, 0),
    allbinary_java:init_field(This, animationInterface, undefined),
    allbinary_java:init_field(This, healthInterface, undefined),
    allbinary_java:init_field(This, max, 0),
    allbinary_java:init_field(This, xArray, undefined),
    erlang:put({This, gameTickTimeDelayHelper}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, timeDelayHelper}, erlang:get(allbinary_java:static_key('NoTimeDelayHelper', 'SINGLETON'))),
    erlang:put({This, slowBeatTimeDelayHelper}, 'TimeDelayHelper':new(1280)),
    erlang:put({This, mediumBeatTimeDelayHelper}, 'TimeDelayHelper':new(640)),
    erlang:put({This, fastBeatTimeDelayHelper}, 'TimeDelayHelper':new(320)),
    ok.


new(AnimationInterface, HealthInterface, Location, Direction) when is_integer(Location), is_integer(Direction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterface, HealthInterface, Location, Direction),
    This.

'$init'(This, AnimationInterface, HealthInterface, Location, Direction) when is_integer(Location), is_integer(Direction) ->
        'BasicHud':'$init'(This, Location, Direction, 2, erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})),
        init_fields(This),
        erlang:put({This, animationInterface}, AnimationInterface),
        erlang:put({This, healthInterface}, HealthInterface),
        (fun(Target_N66247) -> (erlang:get({Target_N66247, '$class'})):addListener(Target_N66247, This) end)(erlang:get({This, healthInterface})),
        erlang:put({This, healthScale}, ((allbinary_java:divide((fun(Target_N66302) -> (erlang:get({Target_N66302, '$class'})):getMaxHealth(Target_N66302) end)(erlang:get({This, healthInterface})), 6)) + 1)),
        (erlang:get({This, '$class'})):onHealthChange(This),
        erlang:put({This, updateMaxWidth}, ((erlang:get({HealthInterface, '$class'})):getMaxHealth(HealthInterface) * 16)),
        erlang:put({This, updateMaxHeight}, 16),
        erlang:put({This, xArray}, array:new(30, {default, 0})),
        (erlang:get({This, '$class'})):update(This).

update(This) ->
        case (erlang:get({This, xArray}) =/= undefined) of
            true ->
            lists:foreach(fun(Index) ->
                erlang:put({This, xArray}, array:set(Index, ((erlang:get({This, '$class'})):getX(This) + ((Index * 16))), erlang:get({This, xArray})))
            end, lists:seq(0, array:size(erlang:get({This, xArray})) - 1));
            false -> ok
        end.

setX(This, X) when is_integer(X) ->
        'BasicHud':setX(This, X),
        (erlang:get({This, '$class'})):update(This);
setX(This, Argument1) ->
    'BasicHud':setX(This, Argument1).

onHealthChange(This) ->
        erlang:put({This, max}, (allbinary_java:divide((fun(Target_N67116) -> (erlang:get({Target_N67116, '$class'})):getHealth(Target_N67116) end)(erlang:get({This, healthInterface})), erlang:get({This, healthScale})))),
        erlang:put({This, timeDelayHelper}, erlang:get(allbinary_java:static_key('NoTimeDelayHelper', 'SINGLETON'))),
        case ((erlang:get({This, max}) =< 1) andalso (fun(Target_N67213) -> (erlang:get({Target_N67213, '$class'})):isAlive(Target_N67213) end)(erlang:get({This, healthInterface}))) of
            true ->
            erlang:put({This, max}, 1),
            case ((erlang:get({This, healthScale}) - (fun(Target_N67284) -> (erlang:get({Target_N67284, '$class'})):getHealth(Target_N67284) end)(erlang:get({This, healthInterface}))) > (((erlang:get({This, healthScale}) * 2)) div 3)) of
                true ->
                erlang:put({This, timeDelayHelper}, erlang:get({This, slowBeatTimeDelayHelper}));
                false ->
                case ((erlang:get({This, healthScale}) - (fun(Target_N67360) -> (erlang:get({Target_N67360, '$class'})):getHealth(Target_N67360) end)(erlang:get({This, healthInterface}))) > (erlang:get({This, healthScale}) div 3)) of
                true ->
                erlang:put({This, timeDelayHelper}, erlang:get({This, mediumBeatTimeDelayHelper}));
                false ->
                erlang:put({This, timeDelayHelper}, erlang:get({This, fastBeatTimeDelayHelper}))
            end
            end;
            false -> ok
        end.

paint(This, Graphics) ->
        (fun(Target_N67559) -> (erlang:get({Target_N67559, '$class'})):process(Target_N67559, Graphics) end)(erlang:get({This, myFontProcessor})),
        lists:foreach(fun(Index) ->
            case (fun(Target_N67601) -> (erlang:get({Target_N67601, '$class'})):isTime(Target_N67601, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, timeDelayHelper})) of
                true ->
                (fun(Target_N67650) -> (erlang:get({Target_N67650, '$class'})):paintXY(Target_N67650, Graphics, array:get(Index, erlang:get({This, xArray})), (erlang:get({This, '$class'})):getY(This)) end)(erlang:get({This, animationInterface}));
                false -> ok
            end
        end, lists:seq(0, erlang:get({This, max}) - 1)).

paintThreed(This, Graphics) ->
        ok.

