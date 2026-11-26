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
% package org.allbinary.game.configuration.persistance
% import java.io.ByteArrayInputStream
% import java.io.ByteArrayOutputStream
% import java.io.DataInputStream
% import java.io.DataOutputStream
% import javax.microedition.rms.RecordEnumeration
% import javax.microedition.rms.RecordStore
% import org.allbinary.TsUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.HashtableUtil

-module('KeyValuePersistance').
-allbinary_package('org.allbinary.game.configuration.persistance').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicPersitance']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicPersitance', Function, Arguments).

init_fields(This) ->
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    ok.


new(RecordId) when (is_list(RecordId) orelse RecordId =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RecordId),
    This.

'$init'(This, RecordId) when (is_list(RecordId) orelse RecordId =:= undefined) ->
        'BasicPersitance':'$init'(This, RecordId),
        init_fields(This).

% throws Exception
loadAll(This, AbeClientInformation) ->
        (erlang:get({This, '$class'})):loadAllSize(This, AbeClientInformation, 1).

% throws Exception
loadAllSize(This, AbeClientInformation, Size) when is_integer(Size) ->
        erlang:put({local, ?MODULE, 'N66197', recordStore}, erlang:get(allbinary_java:static_key('NullRecordStore', 'NULL_RECORD_STORE'))),
        try
            erlang:put({local, ?MODULE, 'N66197', recordStore}, 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true)),
            RecordEnum = (fun(Target_N66454) -> (erlang:get({Target_N66454, '$class'})):enumerateRecords(Target_N66454, erlang:get(allbinary_java:static_key('NullRecordFilter', 'NULL_RECORD_FILTER')), erlang:get(allbinary_java:static_key('NullRecordComparator', 'NULL_RECORD_COMPARATOR')), true) end)(erlang:get({local, ?MODULE, 'N66197', recordStore})),
            erlang:put({local, ?MODULE, 'N66197', hashtable}, undefined),
            erlang:put({local, ?MODULE, 'N66197', name}, undefined),
            erlang:put({local, ?MODULE, 'N66197', value}, undefined),
            SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
            StringBuffer = 'StringMaker':new(),
            erlang:put({local, ?MODULE, 'N66197', recordAsBytes}, undefined),
            erlang:put({local, ?MODULE, 'N66197', byteArrayInputStream}, undefined),
            erlang:put({local, ?MODULE, 'N66197', inputStream}, undefined),
            (fun Loop() -> case (erlang:get({RecordEnum, '$class'})):hasNextElement(RecordEnum) of true ->
                Id = (erlang:get({RecordEnum, '$class'})):nextRecordId(RecordEnum),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (fun(Target_N66903) -> (erlang:get({Target_N66903, '$class'})):putF(Target_N66903, (fun(Target_N66923) -> (erlang:get({Target_N66923, '$class'})):toString(Target_N66923) end)((fun(Target_N66930) -> (erlang:get({Target_N66930, '$class'})):appendint(Target_N66930, Id) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, persistanceStrings}), 'LOADING_ID'})))), This, erlang:get({erlang:get({This, persistanceStrings}), 'LOAD_ALL'})) end)(erlang:get({This, logUtil})),
                erlang:put({local, ?MODULE, 'N66197', recordAsBytes}, (fun(Target_N67028) -> (erlang:get({Target_N67028, '$class'})):getRecord(Target_N67028, erlang:get({local, ?MODULE, 'N66197', recordStore}), Id) end)(erlang:get({This, tsUtil}))),
                case (erlang:get({local, ?MODULE, 'N66197', recordAsBytes}) =/= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66197', byteArrayInputStream}, 'ByteArrayInputStream':new(erlang:get({local, ?MODULE, 'N66197', recordAsBytes}))),
                    erlang:put({local, ?MODULE, 'N66197', inputStream}, 'DataInputStream':new(erlang:get({local, ?MODULE, 'N66197', byteArrayInputStream}))),
                    erlang:put({local, ?MODULE, 'N66197', hashtable}, 'ABHashtable':new()),
                    lists:foreach(fun(Index) ->
                        erlang:put({local, ?MODULE, 'N66197', name}, (fun(Target_N67243) -> (erlang:get({Target_N67243, '$class'})):readUTF(Target_N67243) end)(erlang:get({local, ?MODULE, 'N66197', inputStream}))),
                        (fun(Target_N67264) -> (erlang:get({Target_N67264, '$class'})):readUTF(Target_N67264) end)(erlang:get({local, ?MODULE, 'N66197', inputStream})),
                        erlang:put({local, ?MODULE, 'N66197', value}, (fun(Target_N67296) -> (erlang:get({Target_N67296, '$class'})):readUTF(Target_N67296) end)(erlang:get({local, ?MODULE, 'N66197', inputStream}))),
                        (fun(Target_N67317) -> (erlang:get({Target_N67317, '$class'})):put(Target_N67317, erlang:get({local, ?MODULE, 'N66197', name}), erlang:get({local, ?MODULE, 'N66197', value})) end)(erlang:get({local, ?MODULE, 'N66197', hashtable}))
                    end, lists:seq(0, Size - 1)),
                    (fun(Target_N67422) -> (erlang:get({Target_N67422, '$class'})):add(Target_N67422, erlang:get({local, ?MODULE, 'N66197', hashtable})) end)(erlang:get({This, valueList})),
                    (fun(Target_N67456) -> (erlang:get({Target_N67456, '$class'})):add(Target_N67456, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, Id)) end)(erlang:get({This, idList}));
                    false -> ok
                end,
                Loop();
            false -> ok end end)()
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        after
            case (erlang:get({local, ?MODULE, 'N66197', recordStore}) =/= undefined) of
                true ->
                'PreLogUtil':put(erlang:get({erlang:get({This, persistanceStrings}), 'CLOSING_RECORDSTORE'}), This, erlang:get({erlang:get({This, persistanceStrings}), 'LOAD_ALL'})),
                (fun(Target_N66347) -> (erlang:get({Target_N66347, '$class'})):closeRecordStore(Target_N66347) end)(erlang:get({local, ?MODULE, 'N66197', recordStore}));
                false -> ok
            end
        end;
loadAllSize(This, Argument1, Argument2) ->
    'BasicPersitance':loadAllSize(This, Argument1, Argument2).

% throws Exception
save(This, AbeClientInformation, Hashtable) ->
        erlang:put({local, ?MODULE, 'N67642', recordStore}, erlang:get(allbinary_java:static_key('NullRecordStore', 'NULL_RECORD_STORE'))),
        try
            (fun(Target_N67822) -> (erlang:get({Target_N67822, '$class'})):putF(Target_N67822, (fun(Target_N67842) -> (erlang:get({Target_N67842, '$class'})):toString(Target_N67842) end)((fun(Target_N67849) -> (erlang:get({Target_N67849, '$class'})):append(Target_N67849, (fun(Target_N67900) -> (erlang:get({Target_N67900, '$class'})):toString(Target_N67900, Hashtable) end)('StringUtil':getInstance())) end)((fun(Target_N67856) -> (erlang:get({Target_N67856, '$class'})):append(Target_N67856, erlang:get({erlang:get({This, persistanceStrings}), 'SAVING'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})) end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N67642', recordStore}, 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true)),
            ByteArrayOutputStream = 'ByteArrayOutputStream':new(),
            OutputStream = 'DataOutputStream':new(ByteArrayOutputStream),
            erlang:put({local, ?MODULE, 'N67642', value}, undefined),
            CommonSeps = 'CommonSeps':getInstance(),
            ObjectArray = (fun(Target_N68223) -> (erlang:get({Target_N68223, '$class'})):getKeysAsArray(Target_N68223, Hashtable) end)('HashtableUtil':getInstance()),
            erlang:put({local, ?MODULE, 'N67642', anyType}, undefined),
            Size = array:size(ObjectArray),
            lists:foreach(fun(Index) ->
                (erlang:get({OutputStream, '$class'})):writeUTF(OutputStream, array:get(Index, ObjectArray)),
                (erlang:get({OutputStream, '$class'})):writeUTF(OutputStream, erlang:get({CommonSeps, 'EQUALS'})),
                erlang:put({local, ?MODULE, 'N67642', anyType}, array:get(Index, ObjectArray)),
                erlang:put({local, ?MODULE, 'N67642', value}, (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get({local, ?MODULE, 'N67642', anyType}))),
                (erlang:get({OutputStream, '$class'})):writeUTF(OutputStream, erlang:get({local, ?MODULE, 'N67642', value}))
            end, lists:seq(0, Size - 1)),
            TsUtil = 'TsUtil':getInstance(),
            SavedGameBytes = (erlang:get({TsUtil, '$class'})):getByteArray(TsUtil, (erlang:get({ByteArrayOutputStream, '$class'})):toString(ByteArrayOutputStream)),
            (fun(Target_N68779) -> (erlang:get({Target_N68779, '$class'})):addRecord(Target_N68779, SavedGameBytes, 0, array:size(SavedGameBytes)) end)(erlang:get({local, ?MODULE, 'N67642', recordStore}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        after
            case (erlang:get({local, ?MODULE, 'N67642', recordStore}) =/= undefined) of
                true ->
                'PreLogUtil':put(erlang:get({erlang:get({This, persistanceStrings}), 'CLOSING_RECORDSTORE'}), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})),
                (fun(Target_N67792) -> (erlang:get({Target_N67792, '$class'})):closeRecordStore(Target_N67792) end)(erlang:get({local, ?MODULE, 'N67642', recordStore}));
                false -> ok
            end
        end.

get(This, Index) when is_integer(Index) ->
        Hashtable = array:get(Index, erlang:get({erlang:get({This, valueList}), objectArray})),
        Hashtable;
get(This, Argument1) ->
    'BasicPersitance':get(This, Argument1).

