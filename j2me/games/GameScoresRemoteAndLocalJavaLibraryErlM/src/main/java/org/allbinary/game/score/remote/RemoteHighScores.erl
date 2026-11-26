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
% package org.allbinary.game.score.remote
% import java.util.Enumeration
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.GameInfo
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.score.RemoteErrorHighScoresSingletonFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.SoftwareInformation
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.EnumerationUtil

-module('RemoteHighScores').
-allbinary_package('org.allbinary.game.score.remote').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HighScores']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HighScores', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, hashTable}, (fun(Target_N66142) -> (erlang:get({Target_N66142, '$class'})):createHashtable(Target_N66142) end)('StdUtil':getInstance())),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, enumerationUtil}, 'EnumerationUtil':getInstance()),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    allbinary_java:init_field(This, softwareInformation, undefined),
    allbinary_java:init_field(This, ascending, undefined),
    erlang:put({This, 'ASCENDING'}, "ASCENDING"),
    ok.


new(AbeClientInformation, SoftwareInformation, GameInfo, Heading, ColumnTwoHeading, Ascending, Preload) when (is_list(Heading) orelse Heading =:= undefined), (is_list(ColumnTwoHeading) orelse ColumnTwoHeading =:= undefined), is_boolean(Preload) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, SoftwareInformation, GameInfo, Heading, ColumnTwoHeading, Ascending, Preload),
    This.

'$init'(This, AbeClientInformation, SoftwareInformation, GameInfo, Heading, ColumnTwoHeading, Ascending, Preload) when (is_list(Heading) orelse Heading =:= undefined), (is_list(ColumnTwoHeading) orelse ColumnTwoHeading =:= undefined), is_boolean(Preload) ->
        'HighScores':'$init'(This, (erlang:get({GameInfo, '$class'})):toString(GameInfo), Heading, ColumnTwoHeading),
        init_fields(This),
        erlang:put({This, abeClientInformation}, AbeClientInformation),
        erlang:put({This, softwareInformation}, SoftwareInformation),
        (erlang:get({This, '$class'})):setAscending(This, Ascending),
        case Preload of
            true ->
            (fun(Target_N66485) -> (erlang:get({Target_N66485, '$class'})):process(Target_N66485, This, erlang:get({This, abeClientInformation}), GameInfo) end)('RemoteHighScoresProcessorFactory':getInstance());
            false -> ok
        end.

getInstance(AbeClientInformation, SoftwareInformation, GameInfo, Heading, ColumnTwoHeading, IsAscending) when (is_list(Heading) orelse Heading =:= undefined), (is_list(ColumnTwoHeading) orelse ColumnTwoHeading =:= undefined) ->
        'RemoteHighScores':getInstancePreload(AbeClientInformation, SoftwareInformation, GameInfo, Heading, ColumnTwoHeading, IsAscending, true);
getInstance(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'HighScores':getInstance(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

getInstancePreload(AbeClientInformation, SoftwareInformation, GameInfo, Heading, ColumnTwoHeading, IsAscending, Preload) when (is_list(Heading) orelse Heading =:= undefined), (is_list(ColumnTwoHeading) orelse ColumnTwoHeading =:= undefined), is_boolean(Preload) ->
        try
        LogUtil = 'LogUtil':getInstance(),
        try
            erlang:put({local, ?MODULE, 'N66990', highScores}, (fun(Target_N67070) -> (erlang:get({Target_N67070, '$class'})):get(Target_N67070, GameInfo) end)(erlang:get(allbinary_java:static_key('RemoteHighScores', hashTable)))),
            case (erlang:get({local, ?MODULE, 'N66990', highScores}) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66990', highScores}, 'RemoteHighScores':new(AbeClientInformation, SoftwareInformation, GameInfo, Heading, ColumnTwoHeading, IsAscending, Preload)),
                (fun(Target_N67245) -> (erlang:get({Target_N67245, '$class'})):put(Target_N67245, GameInfo, erlang:get({local, ?MODULE, 'N66990', highScores})) end)(erlang:get(allbinary_java:static_key('RemoteHighScores', hashTable)));
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N66990', highScores})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), 'RemoteErrorHighScoresSingletonFactory':getInstance(), erlang:get({CommonStrings, 'GET_INSTANCE'}), E),
            throw({'$return', 'RemoteErrorHighScoresSingletonFactory':getInstance()})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstancePreload(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'HighScores':getInstancePreload(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

addHighScore(This, NewHighScore) ->
        (fun(Target_N67695) -> (erlang:get({Target_N67695, '$class'})):process(Target_N67695, This, erlang:get({This, abeClientInformation}), NewHighScore) end)('RemoteHighScoresSubmissionProcessorFactory':getInstance()).

update(This, Hashtable) ->
        (fun(Target_N67804) -> (erlang:get({Target_N67804, '$class'})):clear(Target_N67804) end)((erlang:get({This, '$class'})):getList(This)),
        Vector = (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get({'RemoteHighScoresData':getInstance(), 'HIGH_SCORES'})),
        case (Vector =/= undefined) of
            true ->
            Size = (erlang:get({Vector, '$class'})):size(Vector),
            lists:foreach(fun(Index) ->
                HighScoreVector = (erlang:get({Vector, '$class'})):get(Vector, Index),
                DisplayName = (erlang:get({HighScoreVector, '$class'})):get(HighScoreVector, 0),
                Score = (erlang:get({HighScoreVector, '$class'})):get(HighScoreVector, 1),
                LongScore = list_to_integer(Score),
                HighScore = 'HighScore':new((-1), DisplayName, undefined, LongScore),
                (fun(Target_N68747) -> (erlang:get({Target_N68747, '$class'})):add(Target_N68747, HighScore) end)((erlang:get({This, '$class'})):getList(This))
            end, lists:seq(0, Size - 1));
            false ->
            NEXT_ELEMENT = (fun(Target_N67967) -> (erlang:get({Target_N67967, '$class'})):toString(Target_N67967) end)((fun(Target_N67974) -> (erlang:get({Target_N67974, '$class'})):append(Target_N67974, "Element: ") end)((fun(Target_N67981) -> (erlang:get({Target_N67981, '$class'})):append(Target_N67981, erlang:get({'CommonLabels':getInstance(), 'NEXT'})) end)('StringMaker':new()))),
            CommonStrings = 'CommonStrings':getInstance(),
            Enumeration = (erlang:get({Hashtable, '$class'})):elements(Hashtable),
            erlang:put({local, ?MODULE, 'N67793', nextElement}, undefined),
            (fun Loop() -> case (fun(Target_N68303) -> (erlang:get({Target_N68303, '$class'})):hasMoreElements(Target_N68303, Enumeration) end)(erlang:get({This, enumerationUtil})) of true ->
                erlang:put({local, ?MODULE, 'N67793', nextElement}, (fun(Target_N68203) -> (erlang:get({Target_N68203, '$class'})):nextElement(Target_N68203, Enumeration) end)(erlang:get({This, enumerationUtil}))),
                (fun(Target_N68238) -> (erlang:get({Target_N68238, '$class'})):putF(Target_N68238, allbinary_java:string_concat([NEXT_ELEMENT, erlang:get({local, ?MODULE, 'N67793', nextElement})]), This, erlang:get({CommonStrings, 'PROCESS'})) end)(erlang:get({This, logUtil})),
                Loop();
            false -> ok end end)()
        end.

setAscending(This, Ascending) ->
        erlang:put({This, ascending}, Ascending).

getAscending(This) ->
        erlang:get({This, ascending}).

getSoftwareInformation(This) ->
        erlang:get({This, softwareInformation}).

