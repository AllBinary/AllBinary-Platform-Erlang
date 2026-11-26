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
% import java.io.DataInputStream
% import java.io.EOFException
% import java.io.IOException
% import javax.microedition.rms.RecordComparator
% import javax.microedition.rms.RecordEnumeration
% import javax.microedition.rms.RecordStore
% import javax.microedition.rms.RecordStoreException
% import javax.microedition.rms.RecordStoreNotFoundException
% import org.allbinary.TsUtil
% import org.allbinary.game.GameInfo
% import org.allbinary.game.configuration.persistance.NullRecordComparator
% import org.allbinary.game.configuration.persistance.NullRecordFilter
% import org.allbinary.game.configuration.persistance.NullRecordStore
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.persistance.PlatformRecordIdUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('RecordStoreHighScores').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HighScores']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HighScores', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, hashTable}, (fun(Target_N66287) -> (erlang:get({Target_N66287, '$class'})):createHashtable(Target_N66287) end)('StdUtil':getInstance())),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, platformRecordIdUtil}, 'PlatformRecordIdUtil':getInstance()),
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    erlang:put({This, 'RECORD_ID'}, "_HS"),
    erlang:put({This, 'MAXHIGHSCORES'}, 100),
    allbinary_java:init_field(This, gameInfo, undefined),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    allbinary_java:init_field(This, recordComparatorInterface, undefined),
    ok.


new(AbeClientInformation, GameInfo, Name, Heading, ColumnTwoHeading, RecordComparatorInterface) when (is_list(Name) orelse Name =:= undefined), (is_list(Heading) orelse Heading =:= undefined), (is_list(ColumnTwoHeading) orelse ColumnTwoHeading =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, GameInfo, Name, Heading, ColumnTwoHeading, RecordComparatorInterface),
    This.

'$init'(This, AbeClientInformation, GameInfo, Name, Heading, ColumnTwoHeading, RecordComparatorInterface) when (is_list(Name) orelse Name =:= undefined), (is_list(Heading) orelse Heading =:= undefined), (is_list(ColumnTwoHeading) orelse ColumnTwoHeading =:= undefined) ->
        'HighScores':'$init'(This, Name, Heading, ColumnTwoHeading),
        init_fields(This),
        erlang:put({This, abeClientInformation}, AbeClientInformation),
        erlang:put({This, gameInfo}, GameInfo),
        erlang:put({This, recordComparatorInterface}, RecordComparatorInterface),
        (erlang:get({This, '$class'})):load(This).

getInstance(AbeClientInformation, GameInfo, HighScoreName, Heading, ColumnTwoHeading, RecordComparatorInterface) when (is_list(HighScoreName) orelse HighScoreName =:= undefined), (is_list(Heading) orelse Heading =:= undefined), (is_list(ColumnTwoHeading) orelse ColumnTwoHeading =:= undefined) ->
        try
        HighScoresCanBeNull = (fun(Target_N67061) -> (erlang:get({Target_N67061, '$class'})):get(Target_N67061, HighScoreName) end)(erlang:get(allbinary_java:static_key('RecordStoreHighScores', hashTable))),
        case (HighScoresCanBeNull =:= undefined) of
            true ->
            HighScores = 'RecordStoreHighScores':new(AbeClientInformation, GameInfo, HighScoreName, Heading, ColumnTwoHeading, RecordComparatorInterface),
            (fun(Target_N67248) -> (erlang:get({Target_N67248, '$class'})):put(Target_N67248, (erlang:get({HighScores, '$class'})):getName(HighScores), HighScores) end)(erlang:get(allbinary_java:static_key('RecordStoreHighScores', hashTable))),
            throw({'$return', HighScores});
            false -> ok
        end,
        HighScoresCanBeNull
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'HighScores':getInstance(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

getRecordId(This, AbeClientInformation) ->
        (fun(Target_N67527) -> (erlang:get({Target_N67527, '$class'})):getRecordId(Target_N67527, AbeClientInformation, (fun(Target_N67555) -> (erlang:get({Target_N67555, '$class'})):toString(Target_N67555) end)((fun(Target_N67562) -> (erlang:get({Target_N67562, '$class'})):append(Target_N67562, erlang:get({This, 'RECORD_ID'})) end)((fun(Target_N67569) -> (erlang:get({Target_N67569, '$class'})):append(Target_N67569, (erlang:get({This, '$class'})):getName(This)) end)((fun(Target_N67576) -> (erlang:get({Target_N67576, '$class'})):append(Target_N67576, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)('StringMaker':new()))))) end)(erlang:get({This, platformRecordIdUtil})).

addHighScore(This, NewHighScore) ->
        erlang:put({local, ?MODULE, 'N67706', recordStore}, erlang:get(allbinary_java:static_key('NullRecordStore', 'NULL_RECORD_STORE'))),
        try
            (fun(Target_N67988) -> (erlang:get({Target_N67988, '$class'})):putF(Target_N67988, (fun(Target_N68008) -> (erlang:get({Target_N68008, '$class'})):toString(Target_N68008) end)((fun(Target_N68015) -> (erlang:get({Target_N68015, '$class'})):appendlong(Target_N68015, trunc((erlang:get({NewHighScore, '$class'})):getScore(NewHighScore))) end)((fun(Target_N68022) -> (erlang:get({Target_N68022, '$class'})):append(Target_N68022, "Adding HighScore: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'ADD'})) end)(erlang:get({This, logUtil})),
            case (erlang:get({This, '$class'})):isTooManyHighScores(This) of
                true ->
                (fun(Target_N68117) -> (erlang:get({Target_N68117, '$class'})):putF(Target_N68117, "Removing Lowest Score", This, erlang:get({erlang:get({This, commonStrings}), 'ADD'})) end)(erlang:get({This, logUtil})),
                (erlang:get({This, '$class'})):removeLowestHighScore(This);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67706', recordStore}, 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, erlang:get({This, abeClientInformation})), true)),
            HighScoreBytes = (erlang:get({NewHighScore, '$class'})):getAsBytes(NewHighScore),
            RecordId = (fun(Target_N68322) -> (erlang:get({Target_N68322, '$class'})):addRecord(Target_N68322, HighScoreBytes, 0, array:size(HighScoreBytes)) end)(erlang:get({local, ?MODULE, 'N67706', recordStore})),
            (erlang:get({This, '$class'})):load(This)
        catch _:E_N68404 when E_N68404 =/= '$break', E_N68404 =/= '$continue', (not is_tuple(E_N68404) orelse element(1, E_N68404) =/= '$return') ->
            (fun(Target_N68415) -> (erlang:get({Target_N68415, '$class'})):put(Target_N68415, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'ADD'}), E_N68404) end)(erlang:get({This, logUtil}))
        after
            try
                case (erlang:get({local, ?MODULE, 'N67706', recordStore}) =/= undefined) of
                    true ->
                    'PreLogUtil':put("Closing RecordStore", This, erlang:get({erlang:get({This, commonStrings}), 'ADD'})),
                    (fun(Target_N67849) -> (erlang:get({Target_N67849, '$class'})):closeRecordStore(Target_N67849) end)(erlang:get({local, ?MODULE, 'N67706', recordStore}));
                    false -> ok
                end
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N67884) -> (erlang:get({Target_N67884, '$class'})):put(Target_N67884, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'ADD'}), E) end)(erlang:get({This, logUtil}))
            end
        end.

removeLowestHighScore(This) ->
        erlang:put({local, ?MODULE, 'N68788', recordStore}, erlang:get(allbinary_java:static_key('NullRecordStore', 'NULL_RECORD_STORE'))),
        try
            erlang:put({local, ?MODULE, 'N68788', recordStore}, 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, erlang:get({This, abeClientInformation})), true)),
            RecordEnum = (fun(Target_N69120) -> (erlang:get({Target_N69120, '$class'})):enumerateRecords(Target_N69120, erlang:get(allbinary_java:static_key('NullRecordFilter', 'NULL_RECORD_FILTER')), erlang:get(allbinary_java:static_key('NullRecordComparator', 'NULL_RECORD_COMPARATOR')), true) end)(erlang:get({local, ?MODULE, 'N68788', recordStore})),
            ScoreComparator = (erlang:get({This, recordComparatorInterface})),
            erlang:put({local, ?MODULE, 'N68788', bestHighScore}, 'HighScore':new((-1), "none", erlang:get(allbinary_java:static_key('GameInfo', 'NONE')), (erlang:get({ScoreComparator, '$class'})):getBestScore(ScoreComparator))),
            erlang:put({local, ?MODULE, 'N68788', recordAsBytes}, undefined),
            erlang:put({local, ?MODULE, 'N68788', byteArrayInputStream}, undefined),
            erlang:put({local, ?MODULE, 'N68788', inputStream}, undefined),
            (fun Loop() -> case (erlang:get({RecordEnum, '$class'})):hasNextElement(RecordEnum) of true ->
                Id = (erlang:get({RecordEnum, '$class'})):nextRecordId(RecordEnum),
                erlang:put({local, ?MODULE, 'N68788', recordAsBytes}, (fun(Target_N69490) -> (erlang:get({Target_N69490, '$class'})):getRecord(Target_N69490, erlang:get({local, ?MODULE, 'N68788', recordStore}), Id) end)(erlang:get({This, tsUtil}))),
                case (erlang:get({local, ?MODULE, 'N68788', recordAsBytes}) =/= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68788', byteArrayInputStream}, 'ByteArrayInputStream':new(erlang:get({local, ?MODULE, 'N68788', recordAsBytes}))),
                    erlang:put({local, ?MODULE, 'N68788', inputStream}, 'DataInputStream':new(erlang:get({local, ?MODULE, 'N68788', byteArrayInputStream}))),
                    Name = (fun(Target_N69652) -> (erlang:get({Target_N69652, '$class'})):readUTF(Target_N69652) end)(erlang:get({local, ?MODULE, 'N68788', inputStream})),
                    NextScore = (fun(Target_N69702) -> (erlang:get({Target_N69702, '$class'})):readLong(Target_N69702) end)(erlang:get({local, ?MODULE, 'N68788', inputStream})),
                    NextCurrentHighScore = 'HighScore':new(Id, Name, erlang:get(allbinary_java:static_key('GameInfo', 'NONE')), NextScore),
                    case ((fun(Target_N69826) -> (erlang:get({Target_N69826, '$class'})):compare(Target_N69826, (erlang:get({NextCurrentHighScore, '$class'})):getAsBytes(NextCurrentHighScore), (fun(Target_N69862) -> (erlang:get({Target_N69862, '$class'})):getAsBytes(Target_N69862) end)(erlang:get({local, ?MODULE, 'N68788', bestHighScore}))) end)(erlang:get({This, recordComparatorInterface})) =:= erlang:get(allbinary_java:static_key('RecordComparator', 'FOLLOWS'))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N68788', bestHighScore}, NextCurrentHighScore);
                        false -> ok
                    end;
                    false -> ok
                end,
                Loop();
            false -> ok end end)(),
            case ((fun(Target_N69959) -> (erlang:get({Target_N69959, '$class'})):getId(Target_N69959) end)(erlang:get({local, ?MODULE, 'N68788', bestHighScore})) =/= (-1)) of
                true ->
                (fun(Target_N69993) -> (erlang:get({Target_N69993, '$class'})):putF(Target_N69993, (fun(Target_N70013) -> (erlang:get({Target_N70013, '$class'})):toString(Target_N70013) end)((fun(Target_N70020) -> (erlang:get({Target_N70020, '$class'})):appendlong(Target_N70020, trunc((fun(Target_N70056) -> (erlang:get({Target_N70056, '$class'})):getScore(Target_N70056) end)(erlang:get({local, ?MODULE, 'N68788', bestHighScore})))) end)((fun(Target_N70027) -> (erlang:get({Target_N70027, '$class'})):append(Target_N70027, "Removing Lowest HighScore: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'LOAD'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N70103) -> (erlang:get({Target_N70103, '$class'})):deleteRecord(Target_N70103, (fun(Target_N70120) -> (erlang:get({Target_N70120, '$class'})):getId(Target_N70120) end)(erlang:get({local, ?MODULE, 'N68788', bestHighScore}))) end)(erlang:get({local, ?MODULE, 'N68788', recordStore}));
                false -> ok
            end
        catch _:E_N70146 when E_N70146 =/= '$break', E_N70146 =/= '$continue', (not is_tuple(E_N70146) orelse element(1, E_N70146) =/= '$return') ->
            (fun(Target_N70157) -> (erlang:get({Target_N70157, '$class'})):put(Target_N70157, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "removeLowestHighScore", E_N70146) end)(erlang:get({This, logUtil}))
        after
            try
                case (erlang:get({local, ?MODULE, 'N68788', recordStore}) =/= undefined) of
                    true ->
                    'PreLogUtil':put("Closing RecordStore", This, "removeLowestHighScore"),
                    (fun(Target_N68916) -> (erlang:get({Target_N68916, '$class'})):closeRecordStore(Target_N68916) end)(erlang:get({local, ?MODULE, 'N68788', recordStore}));
                    false -> ok
                end
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N68951) -> (erlang:get({Target_N68951, '$class'})):put(Target_N68951, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "removeLowestHighScore", E) end)(erlang:get({This, logUtil}))
            end
        end.

load(This) ->
        erlang:put({local, ?MODULE, 'N70351', recordStore}, erlang:get(allbinary_java:static_key('NullRecordStore', 'NULL_RECORD_STORE'))),
        try
            erlang:put({local, ?MODULE, 'N70351', recordStore}, 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, erlang:get({This, abeClientInformation})), true)),
            (erlang:get({This, '$class'})):setList(This, 'BasicArrayListD':new()),
            RecordEnum = (fun(Target_N70747) -> (erlang:get({Target_N70747, '$class'})):enumerateRecords(Target_N70747, erlang:get(allbinary_java:static_key('NullRecordFilter', 'NULL_RECORD_FILTER')), erlang:get(allbinary_java:static_key('NullRecordComparator', 'NULL_RECORD_COMPARATOR')), true) end)(erlang:get({local, ?MODULE, 'N70351', recordStore})),
            erlang:put({local, ?MODULE, 'N70351', recordAsBytes}, undefined),
            erlang:put({local, ?MODULE, 'N70351', byteArrayInputStream}, undefined),
            erlang:put({local, ?MODULE, 'N70351', inputStream}, undefined),
            (fun Loop() -> case (erlang:get({RecordEnum, '$class'})):hasNextElement(RecordEnum) of true ->
                Id = (erlang:get({RecordEnum, '$class'})):nextRecordId(RecordEnum),
                erlang:put({local, ?MODULE, 'N70351', recordAsBytes}, (fun(Target_N70973) -> (erlang:get({Target_N70973, '$class'})):getRecord(Target_N70973, erlang:get({local, ?MODULE, 'N70351', recordStore}), Id) end)(erlang:get({This, tsUtil}))),
                case (erlang:get({local, ?MODULE, 'N70351', recordAsBytes}) =/= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N70351', byteArrayInputStream}, 'ByteArrayInputStream':new(erlang:get({local, ?MODULE, 'N70351', recordAsBytes}))),
                    erlang:put({local, ?MODULE, 'N70351', inputStream}, 'DataInputStream':new(erlang:get({local, ?MODULE, 'N70351', byteArrayInputStream}))),
                    try
                        Name = (fun(Target_N71147) -> (erlang:get({Target_N71147, '$class'})):readUTF(Target_N71147) end)(erlang:get({local, ?MODULE, 'N70351', inputStream})),
                        Score = (fun(Target_N71197) -> (erlang:get({Target_N71197, '$class'})):readLong(Target_N71197) end)(erlang:get({local, ?MODULE, 'N70351', inputStream})),
                        NewHighScore = 'HighScore':new(Id, Name, erlang:get(allbinary_java:static_key('GameInfo', 'NONE')), Score),
                        List = (erlang:get({This, '$class'})):getList(This),
                        Size = (erlang:get({List, '$class'})):size(List),
                        erlang:put({local, ?MODULE, 'N70351', lastIndex}, Size),
                        try lists:foreach(fun(Index) ->
                            HighScore = array:get(Index, erlang:get({List, objectArray})),
                            case ((fun(Target_N71522) -> (erlang:get({Target_N71522, '$class'})):compare(Target_N71522, (erlang:get({NewHighScore, '$class'})):getAsBytes(NewHighScore), (erlang:get({HighScore, '$class'})):getAsBytes(HighScore)) end)(erlang:get({This, recordComparatorInterface})) =:= erlang:get(allbinary_java:static_key('RecordComparator', 'PRECEDES'))) of
                                true ->
                                erlang:put({local, ?MODULE, 'N70351', lastIndex}, Index),
                                throw('$break');
                                false -> ok
                            end
                        end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
                        (erlang:get({List, '$class'})):addAt(List, erlang:get({local, ?MODULE, 'N70351', lastIndex}), NewHighScore)
                    catch _:E_N71746 when E_N71746 =/= '$break', E_N71746 =/= '$continue', (not is_tuple(E_N71746) orelse element(1, E_N71746) =/= '$return') ->
                        (fun(Target_N71757) -> (erlang:get({Target_N71757, '$class'})):put(Target_N71757, "EOF", This, erlang:get({erlang:get({This, commonStrings}), 'LOAD'}), E_N71746) end)(erlang:get({This, logUtil})),
                        erlang:error(E_N71746)
                    end;
                    false -> ok
                end,
                Loop();
            false -> ok end end)()
        catch _:E_N71878 when E_N71878 =/= '$break', E_N71878 =/= '$continue', (not is_tuple(E_N71878) orelse element(1, E_N71878) =/= '$return') ->
            (fun(Target_N71889) -> (erlang:get({Target_N71889, '$class'})):put(Target_N71889, "No High Scores", This, erlang:get({erlang:get({This, commonStrings}), 'LOAD'}), E_N71878) end)(erlang:get({This, logUtil}))
        after
            try
                case (erlang:get({local, ?MODULE, 'N70351', recordStore}) =/= undefined) of
                    true ->
                    'PreLogUtil':put("Closing RecordStore", This, erlang:get({erlang:get({This, commonStrings}), 'LOAD'})),
                    (fun(Target_N70494) -> (erlang:get({Target_N70494, '$class'})):closeRecordStore(Target_N70494) end)(erlang:get({local, ?MODULE, 'N70351', recordStore}));
                    false -> ok
                end
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                (fun(Target_N70529) -> (erlang:get({Target_N70529, '$class'})):put(Target_N70529, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'LOAD'}), E) end)(erlang:get({This, logUtil}))
            end
        end.

isTooManyHighScores(This) ->
        try
        case (((erlang:get({This, '$class'})):getList(This) =/= undefined) andalso ((fun(Target_N72346) -> (erlang:get({Target_N72346, '$class'})):size(Target_N72346) end)((erlang:get({This, '$class'})):getList(This)) < erlang:get({This, 'MAXHIGHSCORES'}))) of
            true ->
            throw({'$return', false});
            false ->
            (fun(Target_N72386) -> (erlang:get({Target_N72386, '$class'})):putF(Target_N72386, (fun(Target_N72406) -> (erlang:get({Target_N72406, '$class'})):toString(Target_N72406) end)((fun(Target_N72413) -> (erlang:get({Target_N72413, '$class'})):appendint(Target_N72413, erlang:get({This, 'MAXHIGHSCORES'})) end)((fun(Target_N72420) -> (erlang:get({Target_N72420, '$class'})):append(Target_N72420, "HighScores RecordStore Max Reached: ") end)('StringMaker':new()))), This, "isTooManyHighScores") end)(erlang:get({This, logUtil})),
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isBestScore(This, NewHighScore) ->
        try
        try
            case (not (erlang:get({This, '$class'})):isTooManyHighScores(This)) of
                true ->
                (fun(Target_N72949) -> (erlang:get({Target_N72949, '$class'})):putF(Target_N72949, "Slot Available for a High Score", This, "isBestScore") end)(erlang:get({This, logUtil})),
                throw({'$return', true});
                false ->
                List = (erlang:get({This, '$class'})):getList(This),
                Size = (erlang:get({List, '$class'})):size(List),
                lists:foreach(fun(Index) ->
                    HighScore = array:get(Index, erlang:get({List, objectArray})),
                    case ((fun(Target_N72745) -> (erlang:get({Target_N72745, '$class'})):compare(Target_N72745, (erlang:get({NewHighScore, '$class'})):getAsBytes(NewHighScore), (erlang:get({HighScore, '$class'})):getAsBytes(HighScore)) end)(erlang:get({This, recordComparatorInterface})) =:= erlang:get(allbinary_java:static_key('RecordComparator', 'FOLLOWS'))) of
                        true ->
                        (fun(Target_N72828) -> (erlang:get({Target_N72828, '$class'})):putF(Target_N72828, "Obtained a High Score", This, "isBestScore") end)(erlang:get({This, logUtil})),
                        throw({'$return', true});
                        false -> ok
                    end
                end, lists:seq(0, Size - 1))
            end,
            (fun(Target_N73001) -> (erlang:get({Target_N73001, '$class'})):putF(Target_N73001, "Not a High Score", This, "isBestScore") end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73058) -> (erlang:get({Target_N73058, '$class'})):put(Target_N73058, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'ADD'}), E) end)(erlang:get({This, logUtil})),
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'HighScores':toString(This)),
        List = (erlang:get({This, '$class'})):getList(This),
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            HighScore = array:get(Index, erlang:get({List, objectArray})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({HighScore, '$class'})):getScoreString(HighScore)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'}))
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

