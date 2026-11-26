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
% import javax.microedition.rms.RecordStore
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.persistance.PlatformRecordIdUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('BasicPersitance').
-allbinary_package('org.allbinary.game.configuration.persistance').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, persistanceStrings}, 'PersistanceStrings':getInstance()),
    erlang:put({This, platformRecordIdUtil}, 'PlatformRecordIdUtil':getInstance()),
    allbinary_java:init_field(This, recordId, undefined),
    erlang:put({This, valueList}, 'BasicArrayListD':new()),
    erlang:put({This, idList}, 'BasicArrayListD':new()),
    ok.


new(RecordId) when (is_list(RecordId) orelse RecordId =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RecordId),
    This.

'$init'(This, RecordId) when (is_list(RecordId) orelse RecordId =:= undefined) ->
    init_fields(This),
        erlang:put({This, recordId}, RecordId).

% throws Exception
deleteRecoreStore(This, AbeClientInformation) ->
        'RecordStore':deleteRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation)).

% throws Exception
deleteAll(This, AbeClientInformation) ->
        Size = (fun(Target_N66383) -> (erlang:get({Target_N66383, '$class'})):size(Target_N66383) end)(erlang:get({This, idList})),
        lists:foreach(fun(Index) ->
            Integer = array:get(Index, erlang:get({erlang:get({This, idList}), objectArray})),
            (erlang:get({This, '$class'})):delete(This, AbeClientInformation, (erlang:get({Integer, '$class'})):intValue(Integer))
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):clear(This).

% throws Exception
delete(This, AbeClientInformation, DeleteId) when is_integer(DeleteId) ->
        erlang:put({local, ?MODULE, 'N66674', recordStore}, erlang:get(allbinary_java:static_key('NullRecordStore', 'NULL_RECORD_STORE'))),
        try
            (fun(Target_N66854) -> (erlang:get({Target_N66854, '$class'})):putF(Target_N66854, (fun(Target_N66874) -> (erlang:get({Target_N66874, '$class'})):toString(Target_N66874) end)((fun(Target_N66881) -> (erlang:get({Target_N66881, '$class'})):appendint(Target_N66881, DeleteId) end)((fun(Target_N66888) -> (erlang:get({Target_N66888, '$class'})):append(Target_N66888, erlang:get({erlang:get({This, persistanceStrings}), 'DELETING_WITH_ID'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N66674', recordStore}, 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true)),
            (fun(Target_N67033) -> (erlang:get({Target_N67033, '$class'})):deleteRecord(Target_N67033, DeleteId) end)(erlang:get({local, ?MODULE, 'N66674', recordStore}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        after
            case (erlang:get({local, ?MODULE, 'N66674', recordStore}) =/= undefined) of
                true ->
                'PreLogUtil':put(erlang:get({erlang:get({This, persistanceStrings}), 'CLOSING_RECORDSTORE'}), This, erlang:get({erlang:get({This, commonStrings}), delete})),
                (fun(Target_N66824) -> (erlang:get({Target_N66824, '$class'})):closeRecordStore(Target_N66824) end)(erlang:get({local, ?MODULE, 'N66674', recordStore}));
                false -> ok
            end
        end.

getRecordId(This, AbeClientInformation) ->
        (fun(Target_N67193) -> (erlang:get({Target_N67193, '$class'})):getRecordId(Target_N67193, AbeClientInformation, erlang:get({This, recordId})) end)(erlang:get({This, platformRecordIdUtil})).

getList(This) ->
        erlang:get({This, valueList}).

getIds(This) ->
        erlang:get({This, idList}).

clear(This) ->
        (fun(Target_N67385) -> (erlang:get({Target_N67385, '$class'})):clear(Target_N67385) end)(erlang:get({This, valueList})),
        (fun(Target_N67408) -> (erlang:get({Target_N67408, '$class'})):clear(Target_N67408) end)(erlang:get({This, idList})).

