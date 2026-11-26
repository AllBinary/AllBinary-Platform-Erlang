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
% package org.allbinary.game.health
% import org.allbinary.animation.Animation
% import org.allbinary.game.graphics.hud.BasicHudFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayer

-module('HealthBarAnimation').
-allbinary_package('org.allbinary.game.health').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Animation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, basicColorFactory}, 'BasicColorFactory':getInstance()),
    allbinary_java:init_field(This, x2, 0),
    allbinary_java:init_field(This, thickness, 0),
    allbinary_java:init_field(This, location, 0),
    allbinary_java:init_field(This, allbinaryLayer, undefined),
    ok.


new(LayerInterface, Location) when is_integer(Location) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerInterface, Location),
    This.

'$init'(This, LayerInterface, Location) when is_integer(Location) ->
    'Animation':'$init'(This),
    init_fields(This),
        erlang:put({This, allbinaryLayer}, LayerInterface),
        erlang:put({This, location}, Location),
        BasicHudFactory = 'BasicHudFactory':getInstance(),
        case ((erlang:get({This, location}) =/= erlang:get({BasicHudFactory, 'TOPLEFT'})) andalso (erlang:get({This, location}) =/= erlang:get({BasicHudFactory, 'BOTTOMLEFT'}))) of
            true ->
            erlang:error({'Exception', "Location Not Valid"});
            false -> ok
        end,
        case ((erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface) > 40) of
            true ->
            erlang:put({This, thickness}, 3);
            false ->
            case ((erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface) > 20) of
            true ->
            erlang:put({This, thickness}, 2);
            false ->
            erlang:put({This, thickness}, 1)
        end
        end.

onHealthChange(This, NewX2) when is_integer(NewX2) ->
        erlang:put({This, x2}, NewX2),
        Quarter = (((fun(Target_N66361) -> (erlang:get({Target_N66361, '$class'})):getWidth(Target_N66361) end)(erlang:get({This, allbinaryLayer})) bsr 2)),
        case (erlang:get({This, x2}) > (Quarter * 3)) of
            true ->
            erlang:put({This, basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'})),
            erlang:put({This, colorP}, (fun(Target_N66816) -> (erlang:get({Target_N66816, '$class'})):intValue(Target_N66816) end)(erlang:get({This, basicColor})));
            false ->
            case (erlang:get({This, x2}) > (Quarter * 2)) of
            true ->
            erlang:put({This, basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'YELLOW'})),
            erlang:put({This, colorP}, (fun(Target_N66730) -> (erlang:get({Target_N66730, '$class'})):intValue(Target_N66730) end)(erlang:get({This, basicColor})));
            false ->
            case (erlang:get({This, x2}) > Quarter) of
            true ->
            erlang:put({This, basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'ORANGE'})),
            erlang:put({This, colorP}, (fun(Target_N66644) -> (erlang:get({Target_N66644, '$class'})):intValue(Target_N66644) end)(erlang:get({This, basicColor})));
            false ->
            erlang:put({This, basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'RED'})),
            erlang:put({This, colorP}, (fun(Target_N66559) -> (erlang:get({Target_N66559, '$class'})):intValue(Target_N66559) end)(erlang:get({This, basicColor})))
        end
        end
        end;
onHealthChange(This, Argument1) ->
    'Animation':onHealthChange(This, Argument1).

getY(This) ->
        try
        BasicHudFactory = 'BasicHudFactory':getInstance(),
        case (erlang:get({This, location}) =:= erlang:get({BasicHudFactory, 'TOPLEFT'})) of
            true ->
            throw({'$return', ((fun(Target_N67068) -> (erlang:get({Target_N67068, '$class'})):getY(Target_N67068) end)((fun(Target_N67075) -> (erlang:get({Target_N67075, '$class'})):getViewPosition(Target_N67075) end)(erlang:get({This, allbinaryLayer}))) - 4)});
            false ->
            case (erlang:get({This, location}) =:= erlang:get({BasicHudFactory, 'BOTTOMLEFT'})) of
            true ->
            throw({'$return', ((fun(Target_N67020) -> (erlang:get({Target_N67020, '$class'})):getY2(Target_N67020) end)((fun(Target_N67027) -> (erlang:get({Target_N67027, '$class'})):getViewPosition(Target_N67027) end)(erlang:get({This, allbinaryLayer}))) + 4)});
            false -> ok
        end
        end,
        (-1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

