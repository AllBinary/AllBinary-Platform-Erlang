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
% package org.allbinary.game.input.mapping
% import java.util.Enumeration
% import org.allbinary.game.configuration.persistance.GamePersistanceStrings
% import org.allbinary.game.input.Input
% import org.allbinary.game.input.InputPersistance
% import org.allbinary.game.input.mapping.event.InputMappingEvent
% import org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface
% import org.allbinary.game.input.mapping.event.NullInputMappingEventListener
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.EnumerationUtil
% import org.allbinary.util.ABHashtable

-module('PersistentInputMapping').
-allbinary_package('org.allbinary.game.input.mapping').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, enumerationUtil}, 'EnumerationUtil':getInstance()),
    erlang:put({This, inputMapping}, 'InputToGameKeyMapping':new()),
    erlang:put({This, inputMappingEventListenerInterface}, erlang:get(allbinary_java:static_key('NullInputMappingEventListener', 'NULL_INPUT_MAPPING_EVENT_LISTENER'))),
    allbinary_java:init_field(This, inputPersistance, undefined),
    erlang:put({This, inputMappingEvent}, 'InputMappingEvent':new(This)),
    ok.


getNullInstance() ->
        case (erlang:get(allbinary_java:static_key('PersistentInputMapping', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('PersistentInputMapping', instance), 'PersistentInputMapping':new(erlang:get({'GamePersistanceStrings':getInstance(), 'SAVED_INPUT_CONFIGURATION_RECORD_ID'})));
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('PersistentInputMapping', instance)).

new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, inputPersistance}, 'InputPersistance':new(Name)).

getTotalMapped(This) ->
        (fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):size(Target_N66708) end)((fun(Target_N66715) -> (erlang:get({Target_N66715, '$class'})):getHashtable(Target_N66715) end)((erlang:get({This, '$class'})):getInputMapping(This))).

isDefaultNew(This) ->
        false.

getDefault(This) ->
        'InputToGameKeyMapping':getNullInstance().

% throws Exception
setDefault(This, AbeClientInformation) ->
        (fun(Target_N66849) -> (erlang:get({Target_N66849, '$class'})):removeAll(Target_N66849) end)((erlang:get({This, '$class'})):getInputMapping(This)),
        (fun(Target_N66872) -> (erlang:get({Target_N66872, '$class'})):addMapping(Target_N66872, (erlang:get({This, '$class'})):getDefault(This)) end)((erlang:get({This, '$class'})):getInputMapping(This)),
        (erlang:get({This, '$class'})):save(This, AbeClientInformation).

% throws Exception
update(This, AbeClientInformation) ->
        (fun(Target_N67006) -> (erlang:get({Target_N67006, '$class'})):deleteAll(Target_N67006, AbeClientInformation) end)(erlang:get({This, inputPersistance})),
        (erlang:get({This, '$class'})):save(This, AbeClientInformation).

% throws Exception
save(This, AbeClientInformation) ->
        (fun(Target_N67177) -> (erlang:get({Target_N67177, '$class'})):save(Target_N67177, AbeClientInformation, (fun(Target_N67205) -> (erlang:get({Target_N67205, '$class'})):getHashtable(Target_N67205) end)((erlang:get({This, '$class'})):getInputMapping(This))) end)(erlang:get({This, inputPersistance})),
        (fun(Target_N67230) -> (erlang:get({Target_N67230, '$class'})):setInputToGameKeyMapping(Target_N67230, (erlang:get({This, '$class'})):getInputMapping(This)) end)(erlang:get({This, inputMappingEvent})),
        case ((erlang:get({This, '$class'})):getInputMappingEventListenerInterface(This) =/= undefined) of
            true ->
            (fun(Target_N67298) -> (erlang:get({Target_N67298, '$class'})):onInputMappingEvent(Target_N67298, erlang:get({This, inputMappingEvent})) end)((erlang:get({This, '$class'})):getInputMappingEventListenerInterface(This));
            false -> ok
        end.

% throws Exception
init(This, AbeClientInformation) ->
        (fun(Target_N67405) -> (erlang:get({Target_N67405, '$class'})):putF(Target_N67405, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
        try
            (fun(Target_N67480) -> (erlang:get({Target_N67480, '$class'})):loadAll(Target_N67480, AbeClientInformation) end)(erlang:get({This, inputPersistance}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E),
            (fun(Target_N67606) -> (erlang:get({Target_N67606, '$class'})):deleteRecoreStore(Target_N67606, AbeClientInformation) end)(erlang:get({This, inputPersistance})),
            (erlang:get({This, '$class'})):setDefault(This, AbeClientInformation),
            (fun(Target_N67670) -> (erlang:get({Target_N67670, '$class'})):loadAll(Target_N67670, AbeClientInformation) end)(erlang:get({This, inputPersistance}))
        end,
        List = (fun(Target_N67745) -> (erlang:get({Target_N67745, '$class'})):getList(Target_N67745) end)(erlang:get({This, inputPersistance})),
        erlang:put({local, ?MODULE, 'N67394', totalMappedTo}, 0),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N67394', hashtable}, undefined),
        erlang:put({local, ?MODULE, 'N67394', enumeration}, undefined),
        erlang:put({local, ?MODULE, 'N67394', mappedToInput}, undefined),
        erlang:put({local, ?MODULE, 'N67394', gameActionInput}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67394', hashtable}, array:get(Index, erlang:get({List, objectArray}))),
            erlang:put({local, ?MODULE, 'N67394', enumeration}, (fun(Target_N68083) -> (erlang:get({Target_N68083, '$class'})):keys(Target_N68083) end)(erlang:get({local, ?MODULE, 'N67394', hashtable}))),
            (fun Loop() -> case (fun(Target_N68289) -> (erlang:get({Target_N68289, '$class'})):hasMoreElements(Target_N68289, erlang:get({local, ?MODULE, 'N67394', enumeration})) end)(erlang:get({This, enumerationUtil})) of true ->
                erlang:put({local, ?MODULE, 'N67394', mappedToInput}, (fun(Target_N68127) -> (erlang:get({Target_N68127, '$class'})):nextElement(Target_N68127, erlang:get({local, ?MODULE, 'N67394', enumeration})) end)(erlang:get({This, enumerationUtil}))),
                erlang:put({local, ?MODULE, 'N67394', gameActionInput}, (fun(Target_N68186) -> (erlang:get({Target_N68186, '$class'})):get(Target_N68186, erlang:get({local, ?MODULE, 'N67394', mappedToInput})) end)(erlang:get({local, ?MODULE, 'N67394', hashtable}))),
                erlang:put({local, ?MODULE, 'N67394', totalMappedTo}, erlang:get({local, ?MODULE, 'N67394', totalMappedTo}) + 1),
                (fun(Target_N68248) -> (erlang:get({Target_N68248, '$class'})):add(Target_N68248, erlang:get({local, ?MODULE, 'N67394', gameActionInput}), erlang:get({local, ?MODULE, 'N67394', mappedToInput})) end)((erlang:get({This, '$class'})):getInputMapping(This)),
                Loop();
            false -> ok end end)()
        end, lists:seq(0, Size - 1)),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "End - Total Loaded Keys Mapped: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getTotalMapped(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " to: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({local, ?MODULE, 'N67394', totalMappedTo})),
        (fun(Target_N68554) -> (erlang:get({Target_N68554, '$class'})):putF(Target_N68554, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})).

setInputMappingEventListenerInterface(This, InputMappingEventListenerInterface) ->
        erlang:put({This, inputMappingEventListenerInterface}, InputMappingEventListenerInterface).

getInputMappingEventListenerInterface(This) ->
        erlang:get({This, inputMappingEventListenerInterface}).

getInputMapping(This) ->
        erlang:get({This, inputMapping}).

% throws Exception
isDelete(This, Input) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
isSystemInput(This, Input) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

