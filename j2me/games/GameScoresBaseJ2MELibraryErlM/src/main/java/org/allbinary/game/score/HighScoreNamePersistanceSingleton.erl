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
% package org.allbinary.game.score
% import java.io.ByteArrayInputStream
% import java.io.ByteArrayOutputStream
% import java.io.DataInputStream
% import java.io.DataOutputStream
% import javax.microedition.rms.RecordEnumeration
% import javax.microedition.rms.RecordStore
% import javax.microedition.rms.RecordStoreException
% import org.allbinary.TsUtil
% import org.allbinary.game.GameInfo
% import org.allbinary.game.configuration.persistance.NullRecordComparator
% import org.allbinary.game.configuration.persistance.NullRecordFilter
% import org.allbinary.game.configuration.persistance.NullRecordStore
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.java.exception.ExceptionUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.persistance.PlatformRecordIdUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('HighScoreNamePersistanceSingleton').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'HighScoreNamePersistanceSingleton':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, platformRecordIdUtil}, 'PlatformRecordIdUtil':getInstance()),
    erlang:put({This, 'RECORD_ID'}, "_SN"),
    erlang:put({This, name}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, nameBasicArrayList}, 'BasicArrayListD':new()),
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
        erlang:get(allbinary_java:static_key('HighScoreNamePersistanceSingleton', 'SINGLETON')).

clear(This) ->
        erlang:put({This, name}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

% throws Exception
deleteAll(This, AbeClientInformation, GameInfo) ->
        Size = (fun(Target_N66753) -> (erlang:get({Target_N66753, '$class'})):size(Target_N66753) end)(erlang:get({This, nameBasicArrayList})),
        lists:foreach(fun(Index) ->
            Integer = array:get(Index, erlang:get({erlang:get({This, nameBasicArrayList}), objectArray})),
            (erlang:get({This, '$class'})):delete(This, AbeClientInformation, GameInfo, (erlang:get({Integer, '$class'})):intValue(Integer))
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):clear(This).

getRecordId(This, AbeClientInformation) ->
        (fun(Target_N67090) -> (erlang:get({Target_N67090, '$class'})):getRecordId(Target_N67090, AbeClientInformation, erlang:get({This, 'RECORD_ID'})) end)(erlang:get({This, platformRecordIdUtil})).

% throws Exception
delete(This, AbeClientInformation, GameInfo, DeleteId) when is_integer(DeleteId) ->
        erlang:put({local, ?MODULE, 'N67181', recordStore}, erlang:get(allbinary_java:static_key('NullRecordStore', 'NULL_RECORD_STORE'))),
        try
            (fun(Target_N67346) -> (erlang:get({Target_N67346, '$class'})):putF(Target_N67346, (fun(Target_N67366) -> (erlang:get({Target_N67366, '$class'})):toString(Target_N67366) end)((fun(Target_N67373) -> (erlang:get({Target_N67373, '$class'})):appendint(Target_N67373, DeleteId) end)((fun(Target_N67380) -> (erlang:get({Target_N67380, '$class'})):append(Target_N67380, "Deleting: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N67181', recordStore}, 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true)),
            (fun(Target_N67510) -> (erlang:get({Target_N67510, '$class'})):deleteRecord(Target_N67510, DeleteId) end)(erlang:get({local, ?MODULE, 'N67181', recordStore}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        after
            case (erlang:get({local, ?MODULE, 'N67181', recordStore}) =/= undefined) of
                true ->
                'PreLogUtil':put("Closing RecordStore", This, erlang:get({erlang:get({This, commonStrings}), delete})),
                (fun(Target_N67316) -> (erlang:get({Target_N67316, '$class'})):closeRecordStore(Target_N67316) end)(erlang:get({local, ?MODULE, 'N67181', recordStore}));
                false -> ok
            end
        end.

getIds(This) ->
        erlang:get({This, nameBasicArrayList}).

load(This, AbeClientInformation, GameInfo) ->
        erlang:put({local, ?MODULE, 'N67728', recordStore}, erlang:get(allbinary_java:static_key('NullRecordStore', 'NULL_RECORD_STORE'))),
        try
            case (erlang:get({This, name}) =:= erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) of
                true ->
                LOADING_ID = "Loading id: ",
                erlang:put({local, ?MODULE, 'N67728', recordStore}, 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true)),
                RecordEnum = (fun(Target_N68173) -> (erlang:get({Target_N68173, '$class'})):enumerateRecords(Target_N68173, erlang:get(allbinary_java:static_key('NullRecordFilter', 'NULL_RECORD_FILTER')), erlang:get(allbinary_java:static_key('NullRecordComparator', 'NULL_RECORD_COMPARATOR')), true) end)(erlang:get({local, ?MODULE, 'N67728', recordStore})),
                SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
                erlang:put({local, ?MODULE, 'N67728', recordAsBytes}, undefined),
                erlang:put({local, ?MODULE, 'N67728', byteArrayInputStream}, undefined),
                erlang:put({local, ?MODULE, 'N67728', inputStream}, undefined),
                (fun Loop() -> case (erlang:get({RecordEnum, '$class'})):hasNextElement(RecordEnum) of true ->
                    Id = (erlang:get({RecordEnum, '$class'})):nextRecordId(RecordEnum),
                    (fun(Target_N68433) -> (erlang:get({Target_N68433, '$class'})):putF(Target_N68433, (fun(Target_N68453) -> (erlang:get({Target_N68453, '$class'})):toString(Target_N68453) end)((fun(Target_N68460) -> (erlang:get({Target_N68460, '$class'})):appendint(Target_N68460, Id) end)((fun(Target_N68467) -> (erlang:get({Target_N68467, '$class'})):append(Target_N68467, LOADING_ID) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'LOAD'})) end)(erlang:get({This, logUtil})),
                    erlang:put({local, ?MODULE, 'N67728', recordAsBytes}, (fun(Target_N68551) -> (erlang:get({Target_N68551, '$class'})):getRecord(Target_N68551, erlang:get({local, ?MODULE, 'N67728', recordStore}), Id) end)(erlang:get({This, tsUtil}))),
                    erlang:put({local, ?MODULE, 'N67728', byteArrayInputStream}, 'ByteArrayInputStream':new(erlang:get({local, ?MODULE, 'N67728', recordAsBytes}))),
                    erlang:put({local, ?MODULE, 'N67728', inputStream}, 'DataInputStream':new(erlang:get({local, ?MODULE, 'N67728', byteArrayInputStream}))),
                    (fun Loop() -> case ((fun(Target_N68721) -> (erlang:get({Target_N68721, '$class'})):available(Target_N68721) end)(erlang:get({local, ?MODULE, 'N67728', inputStream})) > 0) of true ->
                        erlang:put({This, name}, (fun(Target_N68697) -> (erlang:get({Target_N68697, '$class'})):readUTF(Target_N68697) end)(erlang:get({local, ?MODULE, 'N67728', inputStream}))),
                        Loop();
                    false -> ok end end)(),
                    (fun(Target_N68750) -> (erlang:get({Target_N68750, '$class'})):add(Target_N68750, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, Id)) end)(erlang:get({This, nameBasicArrayList})),
                    Loop();
                false -> ok end end)();
                false -> ok
            end
        catch _:E_N68830 when E_N68830 =/= '$break', E_N68830 =/= '$continue', (not is_tuple(E_N68830) orelse element(1, E_N68830) =/= '$return') ->
            (erlang:get({This, '$class'})):save(This, AbeClientInformation, GameInfo, erlang:get({This, name})),
            (fun(Target_N68886) -> (erlang:get({Target_N68886, '$class'})):putF(Target_N68886, (fun(Target_N68906) -> (erlang:get({Target_N68906, '$class'})):toString(Target_N68906) end)((fun(Target_N68913) -> (erlang:get({Target_N68913, '$class'})):append(Target_N68913, (fun(Target_N68964) -> (erlang:get({Target_N68964, '$class'})):getStackTrace(Target_N68964, E_N68830) end)('ExceptionUtil':getInstance())) end)((fun(Target_N68920) -> (erlang:get({Target_N68920, '$class'})):append(Target_N68920, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'LOAD'})) end)(erlang:get({This, logUtil}))
        after
            try
                case (erlang:get({local, ?MODULE, 'N67728', recordStore}) =/= undefined) of
                    true ->
                    'PreLogUtil':put("Closing RecordStore", This, erlang:get({erlang:get({This, commonStrings}), 'LOAD'})),
                    (fun(Target_N67871) -> (erlang:get({Target_N67871, '$class'})):closeRecordStore(Target_N67871) end)(erlang:get({local, ?MODULE, 'N67728', recordStore}));
                    false -> ok
                end
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67906) -> (erlang:get({Target_N67906, '$class'})):put(Target_N67906, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'LOAD'}), E) end)(erlang:get({This, logUtil}))
            end
        end,
        erlang:get({This, name}).

save(This, AbeClientInformation, GameInfo, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({local, ?MODULE, 'N69137', recordStore}, erlang:get(allbinary_java:static_key('NullRecordStore', 'NULL_RECORD_STORE'))),
        try
            (fun(Target_N69419) -> (erlang:get({Target_N69419, '$class'})):putF(Target_N69419, (fun(Target_N69439) -> (erlang:get({Target_N69439, '$class'})):toString(Target_N69439) end)((fun(Target_N69446) -> (erlang:get({Target_N69446, '$class'})):append(Target_N69446, Name) end)((fun(Target_N69453) -> (erlang:get({Target_N69453, '$class'})):append(Target_N69453, "Saving: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})) end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N69137', recordStore}, 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true)),
            ByteArrayOutputStream = 'ByteArrayOutputStream':new(),
            OutputStream = 'DataOutputStream':new(ByteArrayOutputStream),
            (erlang:get({OutputStream, '$class'})):writeUTF(OutputStream, Name),
            SavedGameBytes = (erlang:get({ByteArrayOutputStream, '$class'})):toByteArray(ByteArrayOutputStream),
            (fun(Target_N69772) -> (erlang:get({Target_N69772, '$class'})):addRecord(Target_N69772, SavedGameBytes, 0, array:size(SavedGameBytes)) end)(erlang:get({local, ?MODULE, 'N69137', recordStore})),
            erlang:put({This, name}, Name)
        catch _:E_N69852 when E_N69852 =/= '$break', E_N69852 =/= '$continue', (not is_tuple(E_N69852) orelse element(1, E_N69852) =/= '$return') ->
            (fun(Target_N69863) -> (erlang:get({Target_N69863, '$class'})):put(Target_N69863, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'}), E_N69852) end)(erlang:get({This, logUtil}))
        after
            try
                case (erlang:get({local, ?MODULE, 'N69137', recordStore}) =/= undefined) of
                    true ->
                    'PreLogUtil':put("Closing RecordStore", This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})),
                    (fun(Target_N69280) -> (erlang:get({Target_N69280, '$class'})):closeRecordStore(Target_N69280) end)(erlang:get({local, ?MODULE, 'N69137', recordStore}));
                    false -> ok
                end
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N69315) -> (erlang:get({Target_N69315, '$class'})):put(Target_N69315, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'}), E) end)(erlang:get({This, logUtil}))
            end
        end.

