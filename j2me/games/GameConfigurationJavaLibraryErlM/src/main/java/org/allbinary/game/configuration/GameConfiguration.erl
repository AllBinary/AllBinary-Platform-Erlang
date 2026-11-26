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
% import org.allbinary.game.configuration.event.GameFeatureEvent
% import org.allbinary.game.configuration.event.GameFeatureEventHandler
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('GameConfiguration').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'MIN_VALUE'}, 'Integer':'MIN_VALUE'()),
    ok.

init_fields(This) ->
    erlang:put({This, name}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, defaultValue}, (fun(Target_N65916) -> (erlang:get({Target_N65916, '$class'})):getAt(Target_N65916, 0) end)('SmallIntegerSingletonFactory':getInstance())),
    erlang:put({This, value}, erlang:get(allbinary_java:static_key('GameConfiguration', 'MIN_VALUE'))),
    erlang:put({This, minValue}, erlang:get({This, defaultValue})),
    erlang:put({This, maxValue}, erlang:get({This, defaultValue})),
    erlang:put({This, modifiable}, erlang:get({'BooleanFactory':getInstance(), 'TRUE'})),
    ok.


new(Name, DefaultValue, MinValue, MaxValue) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, DefaultValue, MinValue, MaxValue),
    This.

'$init'(This, Name, DefaultValue, MinValue, MaxValue) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, Name),
        (erlang:get({This, '$class'})):setDefaultValue(This, DefaultValue),
        erlang:put({This, value}, (erlang:get({This, '$class'})):getDefaultValue(This)),
        (erlang:get({This, '$class'})):setMinValue(This, MinValue),
        (erlang:get({This, '$class'})):setMaxValue(This, MaxValue),
        (fun(Target_N66290) -> (erlang:get({Target_N66290, '$class'})):put(Target_N66290, (erlang:get({This, '$class'})):getName(This), This) end)((fun(Target_N66297) -> (erlang:get({Target_N66297, '$class'})):getHashtable(Target_N66297) end)('GameConfigurationSingleton':getInstance())).

% throws Exception
setValue(This, Value) ->
        case (erlang:get({This, value}) =/= Value) of
            true ->
            OldValue = erlang:get({This, value}),
            erlang:put({This, value}, Value),
            (fun(Target_N66569) -> (erlang:get({Target_N66569, '$class'})):fireEvent(Target_N66569, 'GameFeatureEvent':new(This, (fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):toString(Target_N66610) end)((fun(Target_N66617) -> (erlang:get({Target_N66617, '$class'})):appendint(Target_N66617, trunc((fun(Target_N66717) -> (erlang:get({Target_N66717, '$class'})):intValue(Target_N66717) end)(erlang:get({This, value})))) end)((fun(Target_N66624) -> (erlang:get({Target_N66624, '$class'})):append(Target_N66624, " to ") end)((fun(Target_N66631) -> (erlang:get({Target_N66631, '$class'})):appendint(Target_N66631, trunc((erlang:get({OldValue, '$class'})):intValue(OldValue))) end)((fun(Target_N66638) -> (erlang:get({Target_N66638, '$class'})):append(Target_N66638, " value: from: ") end)((fun(Target_N66645) -> (erlang:get({Target_N66645, '$class'})):append(Target_N66645, erlang:get({This, name})) end)('StringMaker':new())))))))) end)('GameFeatureEventHandler':getInstance());
            false -> ok
        end.

getValue(This) ->
        erlang:get({This, value}).

setMaxValue(This, MaxValue) ->
        erlang:put({This, maxValue}, MaxValue).

getMaxValue(This) ->
        erlang:get({This, maxValue}).

setMinValue(This, MinValue) ->
        erlang:put({This, minValue}, MinValue).

getMinValue(This) ->
        erlang:get({This, minValue}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

getName(This) ->
        erlang:get({This, name}).

setDefaultValue(This, DefaultValue) ->
        erlang:put({This, defaultValue}, DefaultValue).

getDefaultValue(This) ->
        erlang:get({This, defaultValue}).

% throws Exception
setDefault(This) ->
        (erlang:get({This, '$class'})):setValue(This, (erlang:get({This, '$class'})):getDefaultValue(This)).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Name: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, name})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Min: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N67574) -> (erlang:get({Target_N67574, '$class'})):intValue(Target_N67574) end)((erlang:get({This, '$class'})):getMinValue(This)))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Max: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N67643) -> (erlang:get({Target_N67643, '$class'})):intValue(Target_N67643) end)((erlang:get({This, '$class'})):getMaxValue(This)))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Value: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N67712) -> (erlang:get({Target_N67712, '$class'})):intValue(Target_N67712) end)((erlang:get({This, '$class'})):getValue(This)))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Default: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((fun(Target_N67781) -> (erlang:get({Target_N67781, '$class'})):intValue(Target_N67781) end)((erlang:get({This, '$class'})):getDefaultValue(This)))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Modifiable: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (fun(Target_N67850) -> (erlang:get({Target_N67850, '$class'})):booleanValue(Target_N67850) end)((erlang:get({This, '$class'})):isModifiable(This))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

setModifiable(This, Modifiable) ->
        erlang:put({This, modifiable}, Modifiable).

isModifiable(This) ->
        erlang:get({This, modifiable}).

