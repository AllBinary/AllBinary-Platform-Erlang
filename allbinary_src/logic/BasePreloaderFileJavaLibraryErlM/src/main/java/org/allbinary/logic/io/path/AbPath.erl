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
% package org.allbinary.logic.io.path
% import org.allbinary.logic.io.file.FilePathData
% import org.allbinary.logic.io.file.FilePathUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonSeps

-module('AbPath').
-allbinary_package('org.allbinary.logic.io.path').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NETWORK_SEP'}, ":/"),
    ok.

init_fields(This) ->
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, abPathData}, 'AbPathData':getInstance()),
    erlang:put({This, abPathUtil}, 'PathUtil':getInstance()),
    erlang:put({This, 'EMPTY_STRING'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, schema}, erlang:get({This, 'EMPTY_STRING'})),
    erlang:put({This, path}, erlang:get({This, 'EMPTY_STRING'})),
    erlang:put({This, nameP}, erlang:get({This, 'EMPTY_STRING'})),
    erlang:put({This, hasSchemaP}, false),
    erlang:put({This, numberOfSeps}, 0),
    ok.


createAbPath() ->
        try
        try
            EMPTY_STRING = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
            throw({'$return', 'AbPath':new(EMPTY_STRING, EMPTY_STRING)})
        catch _:Ex when Ex =/= '$break', Ex =/= '$continue', (not is_tuple(Ex) orelse element(1, Ex) =/= '$return') ->
            erlang:error({'RuntimeException'})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

new(APath, Name) when (is_list(APath) orelse APath =:= undefined), (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, APath, Name),
    This.

'$init'(This, APath, Name) when (is_list(APath) orelse APath =:= undefined), (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, APath)) of
            true ->
            erlang:put({This, schema}, (erlang:get({This, '$class'})):getSchema(This, APath)),
            erlang:put({This, nameP}, Name),
            erlang:put({This, path}, (fun(Target_N66640) -> (erlang:get({Target_N66640, '$class'})):adjustEnd(Target_N66640, (fun(Target_N66660) -> (erlang:get({Target_N66660, '$class'})):adjust(Target_N66660, (erlang:get({This, '$class'})):getPathFromPath(This, APath)) end)(erlang:get({This, abPathUtil}))) end)(erlang:get({This, abPathUtil})));
            false ->
            (erlang:get({This, '$class'})):init(This),
            case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, Name)) of
                true ->
                erlang:put({This, nameP}, Name);
                false -> ok
            end
        end.

init(This) ->
        erlang:put({This, schema}, erlang:get({This, 'EMPTY_STRING'})),
        (erlang:get({This, '$class'})):setPath(This, erlang:get({erlang:get({This, abPathData}), 'SEPARATOR'})),
        erlang:put({This, nameP}, erlang:get({This, 'EMPTY_STRING'})).

getSchema(This, APath) when (is_list(APath) orelse APath =:= undefined) ->
        try
        BeginIndex = allbinary_java:index_of(APath, erlang:get({erlang:get({This, commonSeps}), 'COLON'})),
        case (BeginIndex >= 0) of
            true ->
            erlang:put({This, hasSchemaP}, true),
            throw({'$return', string:slice(APath, 0, (BeginIndex) - (0))});
            false -> ok
        end,
        erlang:put({This, hasSchemaP}, false),
        erlang:get({This, 'EMPTY_STRING'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

hasSchema(This) ->
        erlang:get({This, hasSchemaP}).

% throws Exception
getPathFromPath(This, APath) when (is_list(APath) orelse APath =:= undefined) ->
        FilePathData = 'FilePathData':getInstance(),
        erlang:put({local, ?MODULE, 'N67179', tempPath}, APath),
        case (not (erlang:get({This, '$class'})):hasSchema(This)) of
            true ->
            erlang:put({local, ?MODULE, 'N67179', tempPath}, (fun(Target_N67690) -> (erlang:get({Target_N67690, '$class'})):adjustStart(Target_N67690, erlang:get({local, ?MODULE, 'N67179', tempPath})) end)(erlang:get({This, abPathUtil})));
            false ->
            erlang:put({local, ?MODULE, 'N67179', beginIndex}, allbinary_java:index_of(erlang:get({local, ?MODULE, 'N67179', tempPath}), erlang:get({erlang:get({This, commonSeps}), 'COLON'}))),
            case (erlang:get({local, ?MODULE, 'N67179', beginIndex}) >= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N67179', beginIndex}, erlang:get({local, ?MODULE, 'N67179', beginIndex}) + 1),
                (fun Loop() -> case ((lists:nth((erlang:get({local, ?MODULE, 'N67179', beginIndex})) + 1, erlang:get({local, ?MODULE, 'N67179', tempPath})) =:= erlang:get({erlang:get({This, abPathData}), 'SEPARATORCHAR'})) orelse (lists:nth((erlang:get({local, ?MODULE, 'N67179', beginIndex})) + 1, erlang:get({local, ?MODULE, 'N67179', tempPath})) =:= erlang:get({FilePathData, 'SEPARATORCHAR'}))) of true ->
                    erlang:put({local, ?MODULE, 'N67179', beginIndex}, erlang:get({local, ?MODULE, 'N67179', beginIndex}) + 1),
                    erlang:put({This, numberOfSeps}, erlang:get({This, numberOfSeps}) + 1),
                    case (erlang:get({This, numberOfSeps}) > 2) of
                        true ->
                        erlang:error({'Exception', "Should Not Have More Than Two Seps"});
                        false -> ok
                    end,
                    Loop();
                false -> ok end end)(),
                erlang:put({local, ?MODULE, 'N67179', tempPath}, string:slice(erlang:get({local, ?MODULE, 'N67179', tempPath}), erlang:get({local, ?MODULE, 'N67179', beginIndex}), (string:length(erlang:get({local, ?MODULE, 'N67179', tempPath}))) - (erlang:get({local, ?MODULE, 'N67179', beginIndex}))));
                false -> ok
            end
        end,
        erlang:get({local, ?MODULE, 'N67179', tempPath}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, nameP}, Name).

getName(This) ->
        erlang:get({This, nameP}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        case (erlang:get({This, '$class'})):hasSchema(This) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, schema})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('AbPath', 'NETWORK_SEP')));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getPath(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, nameP})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

toFileSystemString(This) ->
        try
        case (erlang:get({This, '$class'})):hasSchema(This) of
            true ->
            FilePathData = 'FilePathData':getInstance(),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, schema})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'COLON'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({FilePathData, 'PATH_START'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'FilePathUtil':adjust((erlang:get({This, '$class'})):getPath(This))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, nameP})),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
            false ->
            throw({'$return', allbinary_java:string_concat(['FilePathUtil':adjust((erlang:get({This, '$class'})):getPath(This)), erlang:get({This, nameP})])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getPath(This) ->
        erlang:get({This, path}).

setPath(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        erlang:put({This, path}, Path).

