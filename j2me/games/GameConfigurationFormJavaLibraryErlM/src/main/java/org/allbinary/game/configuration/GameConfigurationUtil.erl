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
% import javax.microedition.lcdui.Item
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
        Value = (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, ((erlang:get({Gauge, '$class'})):getValue(Gauge) + (fun(Target_N66495) -> (erlang:get({Target_N66495, '$class'})):intValue(Target_N66495) end)((erlang:get({GameConfiguration, '$class'})):getMinValue(GameConfiguration)))),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'GAUGE_UPDATE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({GameConfiguration, '$class'})):getName(GameConfiguration)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'FROM'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N66704) -> (erlang:get({Target_N66704, '$class'})):intValue(Target_N66704) end)((erlang:get({GameConfiguration, '$class'})):getValue(GameConfiguration)))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'TO'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({Value, '$class'})):intValue(Value))),
        (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):putF(Target_N66807, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
        (erlang:get({GameConfiguration, '$class'})):setValue(GameConfiguration, Value).

% throws Exception
setDefault(This, Gauge) ->
        GameConfigurationSingleton = 'GameConfigurationSingleton':getInstance(),
        GameConfiguration = (erlang:get({GameConfigurationSingleton, '$class'})):getInstanceByName(GameConfigurationSingleton, (erlang:get({Gauge, '$class'})):getLabel(Gauge)),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Gauge Default: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({GameConfiguration, '$class'})):getName(GameConfiguration)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'TO'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N67219) -> (erlang:get({Target_N67219, '$class'})):intValue(Target_N67219) end)((erlang:get({GameConfiguration, '$class'})):getDefaultValue(GameConfiguration)))),
        (fun(Target_N67249) -> (erlang:get({Target_N67249, '$class'})):putF(Target_N67249, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "setDefault") end)(erlang:get({This, logUtil})),
        (erlang:get({Gauge, '$class'})):setValue(Gauge, ((fun(Target_N67319) -> (erlang:get({Target_N67319, '$class'})):intValue(Target_N67319) end)((erlang:get({GameConfiguration, '$class'})):getDefaultValue(GameConfiguration)) - (fun(Target_N67343) -> (erlang:get({Target_N67343, '$class'})):intValue(Target_N67343) end)((erlang:get({GameConfiguration, '$class'})):getMinValue(GameConfiguration)))),
        (erlang:get({GameConfiguration, '$class'})):setValue(GameConfiguration, (erlang:get({GameConfiguration, '$class'})):getDefaultValue(GameConfiguration)).

% throws Exception
updateChallange(This, GameOptionsForm, GameConfiguration) ->
        GameConfigurationSingleton = 'GameConfigurationSingleton':getInstance(),
        GameConfigurationCentral = 'GameConfigurationCentral':getInstance(),
        case (GameConfiguration =:= erlang:get({GameConfigurationCentral, 'CHALLENGE_LEVEL'})) of
            true ->
            (fun(Target_N67592) -> (erlang:get({Target_N67592, '$class'})):putF(Target_N67592, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "updateChallange") end)(erlang:get({This, logUtil})),
            (fun(Target_N67644) -> (erlang:get({Target_N67644, '$class'})):setValue(Target_N67644, (erlang:get({GameConfiguration, '$class'})):getValue(GameConfiguration)) end)(erlang:get({GameConfigurationCentral, 'COLLIDE_DAMAGE'})),
            (fun(Target_N67691) -> (erlang:get({Target_N67691, '$class'})):setValue(Target_N67691, (erlang:get({GameConfiguration, '$class'})):getValue(GameConfiguration)) end)(erlang:get({GameConfigurationCentral, 'ATTACK_CHALLENGE_LEVEL'})),
            (fun(Target_N67738) -> (erlang:get({Target_N67738, '$class'})):setValue(Target_N67738, (erlang:get({GameConfiguration, '$class'})):getValue(GameConfiguration)) end)(erlang:get({GameConfigurationCentral, 'DURABILITY_CHALLENGE_LEVEL'})),
            (fun(Target_N67785) -> (erlang:get({Target_N67785, '$class'})):setValue(Target_N67785, (erlang:get({GameConfiguration, '$class'})):getValue(GameConfiguration)) end)(erlang:get({GameConfigurationCentral, 'SPEED_CHALLENGE_LEVEL'})),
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
                        (erlang:get({Gauge, '$class'})):setValue(Gauge, ((fun(Target_N68542) -> (erlang:get({Target_N68542, '$class'})):intValue(Target_N68542) end)((fun(Target_N68549) -> (erlang:get({Target_N68549, '$class'})):getValue(Target_N68549) end)(erlang:get({GameConfigurationCentral, 'COLLIDE_DAMAGE'}))) - (fun(Target_N68574) -> (erlang:get({Target_N68574, '$class'})):intValue(Target_N68574) end)((erlang:get({GameConfiguration, '$class'})):getMinValue(GameConfiguration))));
                        false ->
                        case (NextGameConfiguration =:= erlang:get({GameConfigurationCentral, 'DURABILITY_CHALLENGE_LEVEL'})) of
                        true ->
                        (erlang:get({Gauge, '$class'})):setValue(Gauge, ((fun(Target_N68450) -> (erlang:get({Target_N68450, '$class'})):intValue(Target_N68450) end)((fun(Target_N68457) -> (erlang:get({Target_N68457, '$class'})):getValue(Target_N68457) end)(erlang:get({GameConfigurationCentral, 'DURABILITY_CHALLENGE_LEVEL'}))) - (fun(Target_N68482) -> (erlang:get({Target_N68482, '$class'})):intValue(Target_N68482) end)((erlang:get({GameConfiguration, '$class'})):getMinValue(GameConfiguration))));
                        false ->
                        case (NextGameConfiguration =:= erlang:get({GameConfigurationCentral, 'ATTACK_CHALLENGE_LEVEL'})) of
                        true ->
                        (erlang:get({Gauge, '$class'})):setValue(Gauge, ((fun(Target_N68358) -> (erlang:get({Target_N68358, '$class'})):intValue(Target_N68358) end)((fun(Target_N68365) -> (erlang:get({Target_N68365, '$class'})):getValue(Target_N68365) end)(erlang:get({GameConfigurationCentral, 'ATTACK_CHALLENGE_LEVEL'}))) - (fun(Target_N68390) -> (erlang:get({Target_N68390, '$class'})):intValue(Target_N68390) end)((erlang:get({GameConfiguration, '$class'})):getMinValue(GameConfiguration))));
                        false ->
                        case (NextGameConfiguration =:= erlang:get({GameConfigurationCentral, 'SPEED_CHALLENGE_LEVEL'})) of
                        true ->
                        (erlang:get({Gauge, '$class'})):setValue(Gauge, ((fun(Target_N68266) -> (erlang:get({Target_N68266, '$class'})):intValue(Target_N68266) end)((fun(Target_N68273) -> (erlang:get({Target_N68273, '$class'})):getValue(Target_N68273) end)(erlang:get({GameConfigurationCentral, 'SPEED_CHALLENGE_LEVEL'}))) - (fun(Target_N68298) -> (erlang:get({Target_N68298, '$class'})):intValue(Target_N68298) end)((erlang:get({GameConfiguration, '$class'})):getMinValue(GameConfiguration))));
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
        (fun(Target_N68783) -> (erlang:get({Target_N68783, '$class'})):putF(Target_N68783, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "updateCompetitionValue") end)(erlang:get({This, logUtil})),
        GameConfigurationCentral = 'GameConfigurationCentral':getInstance(),
        erlang:put({This, 'COMPETITION_VALUE'}, ((((fun(Target_N68905) -> (erlang:get({Target_N68905, '$class'})):intValue(Target_N68905) end)((fun(Target_N68912) -> (erlang:get({Target_N68912, '$class'})):getValue(Target_N68912) end)(erlang:get({GameConfigurationCentral, 'COLLIDE_DAMAGE'}))) + (fun(Target_N68937) -> (erlang:get({Target_N68937, '$class'})):intValue(Target_N68937) end)((fun(Target_N68944) -> (erlang:get({Target_N68944, '$class'})):getValue(Target_N68944) end)(erlang:get({GameConfigurationCentral, 'ATTACK_CHALLENGE_LEVEL'})))) + (fun(Target_N68970) -> (erlang:get({Target_N68970, '$class'})):intValue(Target_N68970) end)((fun(Target_N68977) -> (erlang:get({Target_N68977, '$class'})):getValue(Target_N68977) end)(erlang:get({GameConfigurationCentral, 'DURABILITY_CHALLENGE_LEVEL'})))) + (fun(Target_N69003) -> (erlang:get({Target_N69003, '$class'})):intValue(Target_N69003) end)((fun(Target_N69010) -> (erlang:get({Target_N69010, '$class'})):getValue(Target_N69010) end)(erlang:get({GameConfigurationCentral, 'SPEED_CHALLENGE_LEVEL'}))))),
        erlang:put({This, 'COMPETITION_VALUE'}, ((erlang:get({This, 'COMPETITION_VALUE'}) bsr 2))).

getCompetitionValue(This) ->
        erlang:get({This, 'COMPETITION_VALUE'}).

