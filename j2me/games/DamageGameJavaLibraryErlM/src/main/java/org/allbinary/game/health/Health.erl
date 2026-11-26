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
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('Health').
-allbinary_package('org.allbinary.game.health').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements HealthInterface
-allbinary_implements(['HealthInterface']).

static_init() ->
    erlang:put({?MODULE, 'NULL_HEALTH'}, 'Health':new(0)),
    erlang:put({?MODULE, 'NAME'}, "Health Resource"),
    erlang:put({?MODULE, 'HEALTH_LABEL'}, "Health: "),
    erlang:put({?MODULE, 'MAX_HEALTH_LABEL'}, " Max: "),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, health, 0),
    allbinary_java:init_field(This, maxHealth, 0),
    erlang:put({This, healthListenerInterface}, erlang:get(allbinary_java:static_key('NullHealthListener', 'NULL_HEALTH_LISTENER'))),
    ok.


new(MaxHealth) when is_integer(MaxHealth) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MaxHealth),
    This.

'$init'(This, MaxHealth) when is_integer(MaxHealth) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setMaxHealth(This, MaxHealth),
        (erlang:get({This, '$class'})):setHealth(This, MaxHealth).

heal(This, Ahealth) when is_integer(Ahealth) ->
        NewHealth = ((erlang:get({This, '$class'})):getHealth(This) + Ahealth),
        case (NewHealth > (erlang:get({This, '$class'})):getMaxHealth(This)) of
            true ->
            (erlang:get({This, '$class'})):setHealth(This, (erlang:get({This, '$class'})):getMaxHealth(This));
            false ->
            (erlang:get({This, '$class'})):setHealth(This, NewHealth)
        end.

healMax(This) ->
        (erlang:get({This, '$class'})):setHealth(This, (erlang:get({This, '$class'})):getMaxHealth(This)).

isDamaged(This) ->
        try
        case ((erlang:get({This, '$class'})):getHealth(This) =/= (erlang:get({This, '$class'})):getMaxHealth(This)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

damage(This, Ahealth) when is_integer(Ahealth) ->
        try
        case (Ahealth < 0) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "******* Trying to heal when damaging. Damage: "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Ahealth),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):toString(This)),
            'ForcedLogUtil':log((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This),
            throw({'$return', ok});
            false -> ok
        end,
        Health = ((erlang:get({This, '$class'})):getHealth(This) - Ahealth),
        (erlang:get({This, '$class'})):setHealth(This, Health)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isAlive(This) ->
        try
        case ((erlang:get({This, '$class'})):getHealth(This) =< 0) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getMaxHealth(This) ->
        erlang:get({This, maxHealth}).

setMaxHealth(This, MaxHealth) when is_integer(MaxHealth) ->
        erlang:put({This, maxHealth}, MaxHealth).

setHealth(This, Health) when is_integer(Health) ->
        case (Health > (erlang:get({This, '$class'})):getMaxHealth(This)) of
            true ->
            erlang:put({This, health}, (erlang:get({This, '$class'})):getMaxHealth(This));
            false ->
            case (Health < 0) of
            true ->
            erlang:put({This, health}, 0);
            false ->
            erlang:put({This, health}, Health)
        end
        end,
        case (erlang:get({This, healthListenerInterface}) =/= undefined) of
            true ->
            (fun(Target_N67113) -> (erlang:get({Target_N67113, '$class'})):onHealthChange(Target_N67113) end)(erlang:get({This, healthListenerInterface}));
            false -> ok
        end.

getHealth(This) ->
        erlang:get({This, health}).

addListener(This, HealthGraphic) ->
        erlang:put({This, healthListenerInterface}, HealthGraphic).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('Health', 'HEALTH_LABEL'))),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, health})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('Health', 'MAX_HEALTH_LABEL'))),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, maxHealth})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

