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
% package org.allbinary.game.input
% import java.io.ByteArrayInputStream
% import java.io.ByteArrayOutputStream
% import java.io.DataInputStream
% import java.io.DataOutputStream
% import javax.microedition.rms.RecordEnumeration
% import javax.microedition.rms.RecordStore
% import org.allbinary.TsUtil
% import org.allbinary.game.configuration.persistance.BasicPersitance
% import org.allbinary.game.configuration.persistance.NullRecordComparator
% import org.allbinary.game.configuration.persistance.NullRecordFilter
% import org.allbinary.game.configuration.persistance.NullRecordStore
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.HashtableUtil
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable

-module('InputPersistance').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicPersitance']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicPersitance', Function, Arguments).

init_fields(This) ->
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    erlang:put({This, hashtableUtil}, 'HashtableUtil':getInstance()),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        'BasicPersitance':'$init'(This, Name),
        init_fields(This).

% throws Exception
loadAll(This, AbeClientInformation) ->
        erlang:put({local, ?MODULE, 'N66343', recordStore}, erlang:get(allbinary_java:static_key('NullRecordStore', 'NULL_RECORD_STORE'))),
        try
            erlang:put({local, ?MODULE, 'N66343', recordStore}, 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true)),
            RecordEnum = (fun(Target_N66600) -> (erlang:get({Target_N66600, '$class'})):enumerateRecords(Target_N66600, erlang:get(allbinary_java:static_key('NullRecordFilter', 'NULL_RECORD_FILTER')), erlang:get(allbinary_java:static_key('NullRecordComparator', 'NULL_RECORD_COMPARATOR')), true) end)(erlang:get({local, ?MODULE, 'N66343', recordStore})),
            erlang:put({local, ?MODULE, 'N66343', gameActionInputId}, 0),
            erlang:put({local, ?MODULE, 'N66343', inputId}, 0),
            erlang:put({local, ?MODULE, 'N66343', gameActionInput}, undefined),
            erlang:put({local, ?MODULE, 'N66343', input}, undefined),
            erlang:put({local, ?MODULE, 'N66343', hashtable}, undefined),
            GameKeyFactory = 'GameKeyMappingFactory':getInstance(),
            StringBuffer = 'StringMaker':new(),
            InputFactory = 'InputFactory':getInstance(),
            SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
            StdUtil = 'StdUtil':getInstance(),
            erlang:put({local, ?MODULE, 'N66343', recordAsBytes}, undefined),
            erlang:put({local, ?MODULE, 'N66343', byteArrayInputStream}, undefined),
            erlang:put({local, ?MODULE, 'N66343', inputStream}, undefined),
            (fun Loop() -> case (erlang:get({RecordEnum, '$class'})):hasNextElement(RecordEnum) of true ->
                Id = (erlang:get({RecordEnum, '$class'})):nextRecordId(RecordEnum),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (fun(Target_N67249) -> (erlang:get({Target_N67249, '$class'})):putF(Target_N67249, (fun(Target_N67269) -> (erlang:get({Target_N67269, '$class'})):toString(Target_N67269) end)((fun(Target_N67276) -> (erlang:get({Target_N67276, '$class'})):appendint(Target_N67276, Id) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, persistanceStrings}), 'LOADING_ID'})))), This, erlang:get({erlang:get({This, persistanceStrings}), 'LOAD_ALL'})) end)(erlang:get({This, logUtil})),
                erlang:put({local, ?MODULE, 'N66343', recordAsBytes}, (fun(Target_N67374) -> (erlang:get({Target_N67374, '$class'})):getRecord(Target_N67374, erlang:get({local, ?MODULE, 'N66343', recordStore}), Id) end)(erlang:get({This, tsUtil}))),
                case (erlang:get({local, ?MODULE, 'N66343', recordAsBytes}) =/= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66343', byteArrayInputStream}, 'ByteArrayInputStream':new(erlang:get({local, ?MODULE, 'N66343', recordAsBytes}))),
                    erlang:put({local, ?MODULE, 'N66343', inputStream}, 'DataInputStream':new(erlang:get({local, ?MODULE, 'N66343', byteArrayInputStream}))),
                    erlang:put({local, ?MODULE, 'N66343', hashtable}, (erlang:get({StdUtil, '$class'})):createHashtable(StdUtil)),
                    erlang:put({local, ?MODULE, 'N66343', value}, 0),
                    (fun Loop() -> case ((fun(Target_N68625) -> (erlang:get({Target_N68625, '$class'})):available(Target_N68625) end)(erlang:get({local, ?MODULE, 'N66343', inputStream})) > 0) of true ->
                        GameActionInputIdAsString = (fun(Target_N67611) -> (erlang:get({Target_N67611, '$class'})):readUTF(Target_N67611) end)(erlang:get({local, ?MODULE, 'N66343', inputStream})),
                        erlang:put({local, ?MODULE, 'N66343', value}, list_to_integer(GameActionInputIdAsString)),
                        erlang:put({local, ?MODULE, 'N66343', gameActionInputId}, erlang:get({local, ?MODULE, 'N66343', value})),
                        (fun(Target_N67727) -> (erlang:get({Target_N67727, '$class'})):readUTF(Target_N67727) end)(erlang:get({local, ?MODULE, 'N66343', inputStream})),
                        erlang:put({local, ?MODULE, 'N66343', value}, list_to_integer((fun(Target_N67780) -> (erlang:get({Target_N67780, '$class'})):readUTF(Target_N67780) end)(erlang:get({local, ?MODULE, 'N66343', inputStream})))),
                        erlang:put({local, ?MODULE, 'N66343', inputId}, erlang:get({local, ?MODULE, 'N66343', value})),
                        erlang:put({local, ?MODULE, 'N66343', gameActionInput}, (erlang:get({GameKeyFactory, '$class'})):getGameKey(GameKeyFactory, erlang:get({local, ?MODULE, 'N66343', gameActionInputId}))),
                        erlang:put({local, ?MODULE, 'N66343', input}, (erlang:get({InputFactory, '$class'})):getInstanceById(InputFactory, erlang:get({local, ?MODULE, 'N66343', inputId}))),
                        case ((erlang:get({local, ?MODULE, 'N66343', input}) =:= erlang:get({InputFactory, 'NO_INPUT'})) orelse (erlang:get({local, ?MODULE, 'N66343', gameActionInput}) =:= undefined)) of
                            true ->
                            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                            case (erlang:get({local, ?MODULE, 'N66343', input}) =:= erlang:get({InputFactory, 'NO_INPUT'})) of
                                true ->
                                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, persistanceStrings}), 'ERROR_LOADING_ID'})),
                                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, erlang:get({local, ?MODULE, 'N66343', inputId})),
                                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, persistanceStrings}), 'GAME_ACTION_INPUT'})),
                                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, erlang:get({local, ?MODULE, 'N66343', gameActionInputId})),
                                'PreLogUtil':put((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, persistanceStrings}), 'LOAD_ALL'}));
                                false -> ok
                            end,
                            case (erlang:get({local, ?MODULE, 'N66343', gameActionInput}) =:= undefined) of
                                true ->
                                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, persistanceStrings}), 'ERROR_LOADING'})),
                                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, erlang:get({local, ?MODULE, 'N66343', gameActionInputId})),
                                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, persistanceStrings}), 'ID'})),
                                (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, erlang:get({local, ?MODULE, 'N66343', inputId})),
                                'PreLogUtil':put((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, persistanceStrings}), 'LOAD_ALL'}));
                                false -> ok
                            end;
                            false ->
                            ok
                        end,
                        (fun(Target_N68583) -> (erlang:get({Target_N68583, '$class'})):put(Target_N68583, erlang:get({local, ?MODULE, 'N66343', input}), erlang:get({local, ?MODULE, 'N66343', gameActionInput})) end)(erlang:get({local, ?MODULE, 'N66343', hashtable})),
                        Loop();
                    false -> ok end end)(),
                    (fun(Target_N68650) -> (erlang:get({Target_N68650, '$class'})):add(Target_N68650, erlang:get({local, ?MODULE, 'N66343', hashtable})) end)(erlang:get({This, valueList})),
                    (fun(Target_N68688) -> (erlang:get({Target_N68688, '$class'})):add(Target_N68688, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, Id)) end)(erlang:get({This, idList}));
                    false ->
                    ok
                end,
                Loop();
            false -> ok end end)()
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        after
            case (erlang:get({local, ?MODULE, 'N66343', recordStore}) =/= undefined) of
                true ->
                'PreLogUtil':put(erlang:get({erlang:get({This, persistanceStrings}), 'CLOSING_RECORDSTORE'}), This, erlang:get({erlang:get({This, persistanceStrings}), 'LOAD_ALL'})),
                (fun(Target_N66493) -> (erlang:get({Target_N66493, '$class'})):closeRecordStore(Target_N66493) end)(erlang:get({local, ?MODULE, 'N66343', recordStore}));
                false -> ok
            end
        end.

% throws Exception
save(This, AbeClientInformation, Hashtable) ->
        erlang:put({local, ?MODULE, 'N68861', recordStore}, erlang:get(allbinary_java:static_key('NullRecordStore', 'NULL_RECORD_STORE'))),
        try
            StringBuffer = 'StringMaker':new(),
            'PreLogUtil':put((fun(Target_N69104) -> (erlang:get({Target_N69104, '$class'})):toString(Target_N69104) end)((fun(Target_N69111) -> (erlang:get({Target_N69111, '$class'})):append(Target_N69111, (fun(Target_N69158) -> (erlang:get({Target_N69158, '$class'})):toString(Target_N69158, Hashtable) end)('StringUtil':getInstance())) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, persistanceStrings}), 'SAVING'})))), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})),
            erlang:put({local, ?MODULE, 'N68861', recordStore}, 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true)),
            ByteArrayOutputStream = 'ByteArrayOutputStream':new(),
            OutputStream = 'DataOutputStream':new(ByteArrayOutputStream),
            erlang:put({local, ?MODULE, 'N68861', gameActionInput}, undefined),
            erlang:put({local, ?MODULE, 'N68861', list}, undefined),
            erlang:put({local, ?MODULE, 'N68861', input}, undefined),
            erlang:put({local, ?MODULE, 'N68861', savedGameBytes}, undefined),
            CommonSeps = 'CommonSeps':getInstance(),
            SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
            InputObjectArray = (fun(Target_N69603) -> (erlang:get({Target_N69603, '$class'})):getKeysAsArray(Target_N69603, Hashtable) end)(erlang:get({This, hashtableUtil})),
            Size = array:size(InputObjectArray),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N68861', gameActionInput}, array:get(Index, InputObjectArray)),
                erlang:put({local, ?MODULE, 'N68861', list}, (erlang:get({Hashtable, '$class'})):get(Hashtable, array:get(Index, InputObjectArray))),
                lists:foreach(fun(Index2) ->
                    GameActionInputIdAsString = (fun(Target_N69863) -> (erlang:get({Target_N69863, '$class'})):toString(Target_N69863) end)((erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, (fun(Target_N69887) -> (erlang:get({Target_N69887, '$class'})):getId(Target_N69887) end)(erlang:get({local, ?MODULE, 'N68861', gameActionInput})))),
                    (erlang:get({OutputStream, '$class'})):writeUTF(OutputStream, GameActionInputIdAsString),
                    (erlang:get({OutputStream, '$class'})):writeUTF(OutputStream, erlang:get({CommonSeps, 'EQUALS'})),
                    erlang:put({local, ?MODULE, 'N68861', input}, array:get(Index2, erlang:get({erlang:get({local, ?MODULE, 'N68861', list}), objectArray}))),
                    InputIdAsString = (fun(Target_N70075) -> (erlang:get({Target_N70075, '$class'})):toString(Target_N70075) end)((erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, (fun(Target_N70099) -> (erlang:get({Target_N70099, '$class'})):getId(Target_N70099) end)(erlang:get({local, ?MODULE, 'N68861', input})))),
                    (erlang:get({OutputStream, '$class'})):writeUTF(OutputStream, InputIdAsString)
                end, lists:seq(0, (fun(Target_N70183) -> (erlang:get({Target_N70183, '$class'})):size(Target_N70183) end)(erlang:get({local, ?MODULE, 'N68861', list})) - 1))
            end, lists:seq(0, Size - 1)),
            erlang:put({local, ?MODULE, 'N68861', savedGameBytes}, (erlang:get({ByteArrayOutputStream, '$class'})):toByteArray(ByteArrayOutputStream)),
            (fun(Target_N70349) -> (erlang:get({Target_N70349, '$class'})):addRecord(Target_N70349, erlang:get({local, ?MODULE, 'N68861', savedGameBytes}), 0, array:size(erlang:get({local, ?MODULE, 'N68861', savedGameBytes}))) end)(erlang:get({local, ?MODULE, 'N68861', recordStore}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        after
            case (erlang:get({local, ?MODULE, 'N68861', recordStore}) =/= undefined) of
                true ->
                'PreLogUtil':put(erlang:get({erlang:get({This, persistanceStrings}), 'CLOSING_RECORDSTORE'}), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})),
                (fun(Target_N69011) -> (erlang:get({Target_N69011, '$class'})):closeRecordStore(Target_N69011) end)(erlang:get({local, ?MODULE, 'N68861', recordStore}));
                false -> ok
            end
        end.

