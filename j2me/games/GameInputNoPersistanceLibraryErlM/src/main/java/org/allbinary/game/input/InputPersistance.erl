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
% import javax.microedition.rms.RecordEnumeration
% import javax.microedition.rms.RecordStore
% import org.allbinary.game.configuration.persistance.BasicPersitance
% import org.allbinary.game.configuration.persistance.NullRecordComparator
% import org.allbinary.game.configuration.persistance.NullRecordFilter
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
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
        RecordStore = 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true),
        RecordEnum = (erlang:get({RecordStore, '$class'})):enumerateRecords(RecordStore, erlang:get(allbinary_java:static_key('NullRecordFilter', 'NULL_RECORD_FILTER')), erlang:get(allbinary_java:static_key('NullRecordComparator', 'NULL_RECORD_COMPARATOR')), true),
        erlang:put({local, ?MODULE, 'N66126', hashtable}, undefined),
        StringBuffer = 'StringMaker':new(),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N66126', id}, 0),
        (fun Loop() -> case (erlang:get({RecordEnum, '$class'})):hasNextElement(RecordEnum) of true ->
            erlang:put({local, ?MODULE, 'N66126', id}, (erlang:get({RecordEnum, '$class'})):nextRecordId(RecordEnum)),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (fun(Target_N66562) -> (erlang:get({Target_N66562, '$class'})):putF(Target_N66562, (fun(Target_N66582) -> (erlang:get({Target_N66582, '$class'})):toString(Target_N66582) end)((fun(Target_N66589) -> (erlang:get({Target_N66589, '$class'})):appendint(Target_N66589, erlang:get({local, ?MODULE, 'N66126', id})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, persistanceStrings}), 'LOADING_ID'})))), This, erlang:get({erlang:get({This, persistanceStrings}), 'LOAD_ALL'})) end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N66126', hashtable}, (fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):createHashtable(Target_N66687) end)('StdUtil':getInstance())),
            (fun(Target_N66720) -> (erlang:get({Target_N66720, '$class'})):add(Target_N66720, erlang:get({local, ?MODULE, 'N66126', hashtable})) end)(erlang:get({This, valueList})),
            (fun(Target_N66758) -> (erlang:get({Target_N66758, '$class'})):add(Target_N66758, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, erlang:get({local, ?MODULE, 'N66126', id}))) end)(erlang:get({This, idList})),
            Loop();
        false -> ok end end)(),
        (erlang:get({RecordStore, '$class'})):closeRecordStore(RecordStore).

% throws Exception
save(This, AbeClientInformation, Hashtable) ->
        'PreLogUtil':put((fun(Target_N66930) -> (erlang:get({Target_N66930, '$class'})):toString(Target_N66930) end)((fun(Target_N66937) -> (erlang:get({Target_N66937, '$class'})):append(Target_N66937, (fun(Target_N66988) -> (erlang:get({Target_N66988, '$class'})):toString(Target_N66988, Hashtable) end)('StringUtil':getInstance())) end)((fun(Target_N66944) -> (erlang:get({Target_N66944, '$class'})):append(Target_N66944, erlang:get({erlang:get({This, persistanceStrings}), 'NOT_SAVING'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})),
        RecordStore = 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true),
        erlang:put({local, ?MODULE, 'N66902', gameActionInput}, undefined),
        erlang:put({local, ?MODULE, 'N66902', list}, undefined),
        erlang:put({local, ?MODULE, 'N66902', input}, undefined),
        InputObjectArray = (fun(Target_N67237) -> (erlang:get({Target_N67237, '$class'})):getKeysAsArray(Target_N67237, Hashtable) end)(erlang:get({This, hashtableUtil})),
        Size = array:size(InputObjectArray),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66902', gameActionInput}, array:get(Index, InputObjectArray)),
            erlang:put({local, ?MODULE, 'N66902', list}, (erlang:get({Hashtable, '$class'})):get(Hashtable, array:get(Index, InputObjectArray))),
            lists:foreach(fun(Index2) ->
                erlang:put({local, ?MODULE, 'N66902', input}, (fun(Target_N67489) -> (erlang:get({Target_N67489, '$class'})):get(Target_N67489, Index2) end)(erlang:get({local, ?MODULE, 'N66902', list})))
            end, lists:seq(0, (fun(Target_N67545) -> (erlang:get({Target_N67545, '$class'})):size(Target_N67545) end)(erlang:get({local, ?MODULE, 'N66902', list})) - 1))
        end, lists:seq(0, Size - 1)),
        (erlang:get({RecordStore, '$class'})):closeRecordStore(RecordStore).

