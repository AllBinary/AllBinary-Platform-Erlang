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
% package org.allbinary.game.configuration
% import javax.microedition.lcdui.MidpItem
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings

-module('GameConfigurationUtil').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameConfigurationUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'GAUGE_UPDATE'}, "Gauge Update: "),
    erlang:put({This, 'FROM'}, " from: "),
    erlang:put({This, 'TO'}, " to: "),
    erlang:put({This, 'COMPETITION_VALUE'}, 1),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GameConfigurationUtil', instance)).

% throws Exception
change(This, GameOptionsForm, Gauge) ->
        (erlang:get({This, '$class'})):update(This, Gauge),
        GameConfigurationSingleton = 'GameConfigurationSingleton':getInstance(),
        GameConfiguration = (erlang:get({GameConfigurationSingleton, '$class'})):getInstanceByName(GameConfigurationSingleton, (erlang:get({Gauge, '$class'})):getLabel(Gauge)),
        (erlang:get({This, '$class'})):updateChallange(This, GameOptionsForm, GameConfiguration).

% throws Exception
update(This, Gauge) ->
        GameConfigurationSingleton = 'GameConfigurationSingleton':getInstance(),
        GameConfiguration = (erlang:get({GameConfigurationSingleton, '$class'})):getInstanceByName(GameConfigurationSingleton, (erlang:get({Gauge, '$class'})):getLabel(Gauge)),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        Value = (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, ((erlang:get({Gauge, '$class'})):getValue(Gauge) + (fun(Target_N66496) -> (erlang:get({Target_N66496, '$class'})):intValue(Target_N66496) end)((erlang:get({GameConfiguration, '$class'})):getMinValue(GameConfiguration)))),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'GAUGE_UPDATE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({GameConfiguration, '$class'})):getName(GameConfiguration)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'FROM'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N66705) -> (erlang:get({Target_N66705, '$class'})):intValue(Target_N66705) end)((erlang:get({GameConfiguration, '$class'})):getValue(GameConfiguration)))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'TO'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({Value, '$class'})):intValue(Value))),
        (fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):putF(Target_N66808, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
        (erlang:get({GameConfiguration, '$class'})):setValue(GameConfiguration, Value).

% throws Exception
setDefault(This, Gauge) ->
        GameConfigurationSingleton = 'GameConfigurationSingleton':getInstance(),
        GameConfiguration = (erlang:get({GameConfigurationSingleton, '$class'})):getInstanceByName(GameConfigurationSingleton, (erlang:get({Gauge, '$class'})):getLabel(Gauge)),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Gauge Default: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({GameConfiguration, '$class'})):getName(GameConfiguration)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'TO'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N67220) -> (erlang:get({Target_N67220, '$class'})):intValue(Target_N67220) end)((erlang:get({GameConfiguration, '$class'})):getDefaultValue(GameConfiguration)))),
        (fun(Target_N67250) -> (erlang:get({Target_N67250, '$class'})):putF(Target_N67250, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "setDefault") end)(erlang:get({This, logUtil})),
        (erlang:get({Gauge, '$class'})):setValue(Gauge, ((fun(Target_N67320) -> (erlang:get({Target_N67320, '$class'})):intValue(Target_N67320) end)((erlang:get({GameConfiguration, '$class'})):getDefaultValue(GameConfiguration)) - (fun(Target_N67344) -> (erlang:get({Target_N67344, '$class'})):intValue(Target_N67344) end)((erlang:get({GameConfiguration, '$class'})):getMinValue(GameConfiguration)))),
        (erlang:get({GameConfiguration, '$class'})):setValue(GameConfiguration, (erlang:get({GameConfiguration, '$class'})):getDefaultValue(GameConfiguration)).

% throws Exception
updateChallange(This, GameOptionsForm, GameConfiguration) ->
        GameConfigurationSingleton = 'GameConfigurationSingleton':getInstance(),
        GameConfigurationCentral = 'GameConfigurationCentral':getInstance(),
        case (GameConfiguration =:= erlang:get({GameConfigurationCentral, 'CHALLENGE_LEVEL'})) of
            true ->
            (fun(Target_N67593) -> (erlang:get({Target_N67593, '$class'})):putF(Target_N67593, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "updateChallange") end)(erlang:get({This, logUtil})),
            (fun(Target_N67645) -> (erlang:get({Target_N67645, '$class'})):setValue(Target_N67645, (erlang:get({GameConfiguration, '$class'})):getValue(GameConfiguration)) end)(erlang:get({GameConfigurationCentral, 'COLLIDE_DAMAGE'})),
            (fun(Target_N67692) -> (erlang:get({Target_N67692, '$class'})):setValue(Target_N67692, (erlang:get({GameConfiguration, '$class'})):getValue(GameConfiguration)) end)(erlang:get({GameConfigurationCentral, 'ATTACK_CHALLENGE_LEVEL'})),
            (fun(Target_N67739) -> (erlang:get({Target_N67739, '$class'})):setValue(Target_N67739, (erlang:get({GameConfiguration, '$class'})):getValue(GameConfiguration)) end)(erlang:get({GameConfigurationCentral, 'DURABILITY_CHALLENGE_LEVEL'})),
            (fun(Target_N67786) -> (erlang:get({Target_N67786, '$class'})):setValue(Target_N67786, (erlang:get({GameConfiguration, '$class'})):getValue(GameConfiguration)) end)(erlang:get({GameConfigurationCentral, 'SPEED_CHALLENGE_LEVEL'})),
            Size = (erlang:get({GameOptionsForm, '$class'})):size(GameOptionsForm),
            lists:foreach(fun(Index) ->
                Item = (erlang:get({GameOptionsForm, '$class'})):get(GameOptionsForm, Index),
                case allbinary_java:instance_of(Item, 'GameConfigurationGauge') of
                    true ->
                    Gauge = Item,
                    Name = (erlang:get({Item, '$class'})):getLabel(Item),
                    NextGameConfiguration = (erlang:get({GameConfigurationSingleton, '$class'})):getInstanceByName(GameConfigurationSingleton, Name),
                    case (NextGameConfiguration =:= erlang:get({GameConfigurationCentral, 'COLLIDE_DAMAGE'})) of
                        true ->
                        (erlang:get({Gauge, '$class'})):setValue(Gauge, ((fun(Target_N68544) -> (erlang:get({Target_N68544, '$class'})):intValue(Target_N68544) end)((fun(Target_N68551) -> (erlang:get({Target_N68551, '$class'})):getValue(Target_N68551) end)(erlang:get({GameConfigurationCentral, 'COLLIDE_DAMAGE'}))) - (fun(Target_N68576) -> (erlang:get({Target_N68576, '$class'})):intValue(Target_N68576) end)((erlang:get({GameConfiguration, '$class'})):getMinValue(GameConfiguration))));
                        false ->
                        case (NextGameConfiguration =:= erlang:get({GameConfigurationCentral, 'DURABILITY_CHALLENGE_LEVEL'})) of
                        true ->
                        (erlang:get({Gauge, '$class'})):setValue(Gauge, ((fun(Target_N68452) -> (erlang:get({Target_N68452, '$class'})):intValue(Target_N68452) end)((fun(Target_N68459) -> (erlang:get({Target_N68459, '$class'})):getValue(Target_N68459) end)(erlang:get({GameConfigurationCentral, 'DURABILITY_CHALLENGE_LEVEL'}))) - (fun(Target_N68484) -> (erlang:get({Target_N68484, '$class'})):intValue(Target_N68484) end)((erlang:get({GameConfiguration, '$class'})):getMinValue(GameConfiguration))));
                        false ->
                        case (NextGameConfiguration =:= erlang:get({GameConfigurationCentral, 'ATTACK_CHALLENGE_LEVEL'})) of
                        true ->
                        (erlang:get({Gauge, '$class'})):setValue(Gauge, ((fun(Target_N68360) -> (erlang:get({Target_N68360, '$class'})):intValue(Target_N68360) end)((fun(Target_N68367) -> (erlang:get({Target_N68367, '$class'})):getValue(Target_N68367) end)(erlang:get({GameConfigurationCentral, 'ATTACK_CHALLENGE_LEVEL'}))) - (fun(Target_N68392) -> (erlang:get({Target_N68392, '$class'})):intValue(Target_N68392) end)((erlang:get({GameConfiguration, '$class'})):getMinValue(GameConfiguration))));
                        false ->
                        case (NextGameConfiguration =:= erlang:get({GameConfigurationCentral, 'SPEED_CHALLENGE_LEVEL'})) of
                        true ->
                        (erlang:get({Gauge, '$class'})):setValue(Gauge, ((fun(Target_N68268) -> (erlang:get({Target_N68268, '$class'})):intValue(Target_N68268) end)((fun(Target_N68275) -> (erlang:get({Target_N68275, '$class'})):getValue(Target_N68275) end)(erlang:get({GameConfigurationCentral, 'SPEED_CHALLENGE_LEVEL'}))) - (fun(Target_N68300) -> (erlang:get({Target_N68300, '$class'})):intValue(Target_N68300) end)((erlang:get({GameConfiguration, '$class'})):getMinValue(GameConfiguration))));
                        false -> ok
                    end
                    end
                    end
                    end;
                    false -> ok
                end
            end, lists:seq(0, Size - 1));
            false -> ok
        end.

updateCompetitionValue(This) ->
        (fun(Target_N68785) -> (erlang:get({Target_N68785, '$class'})):putF(Target_N68785, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "updateCompetitionValue") end)(erlang:get({This, logUtil})),
        GameConfigurationCentral = 'GameConfigurationCentral':getInstance(),
        erlang:put({This, 'COMPETITION_VALUE'}, ((((fun(Target_N68907) -> (erlang:get({Target_N68907, '$class'})):intValue(Target_N68907) end)((fun(Target_N68914) -> (erlang:get({Target_N68914, '$class'})):getValue(Target_N68914) end)(erlang:get({GameConfigurationCentral, 'COLLIDE_DAMAGE'}))) + (fun(Target_N68939) -> (erlang:get({Target_N68939, '$class'})):intValue(Target_N68939) end)((fun(Target_N68946) -> (erlang:get({Target_N68946, '$class'})):getValue(Target_N68946) end)(erlang:get({GameConfigurationCentral, 'ATTACK_CHALLENGE_LEVEL'})))) + (fun(Target_N68972) -> (erlang:get({Target_N68972, '$class'})):intValue(Target_N68972) end)((fun(Target_N68979) -> (erlang:get({Target_N68979, '$class'})):getValue(Target_N68979) end)(erlang:get({GameConfigurationCentral, 'DURABILITY_CHALLENGE_LEVEL'})))) + (fun(Target_N69005) -> (erlang:get({Target_N69005, '$class'})):intValue(Target_N69005) end)((fun(Target_N69012) -> (erlang:get({Target_N69012, '$class'})):getValue(Target_N69012) end)(erlang:get({GameConfigurationCentral, 'SPEED_CHALLENGE_LEVEL'}))))),
        erlang:put({This, 'COMPETITION_VALUE'}, ((erlang:get({This, 'COMPETITION_VALUE'}) bsr 2))).

getCompetitionValue(This) ->
        erlang:get({This, 'COMPETITION_VALUE'}).

