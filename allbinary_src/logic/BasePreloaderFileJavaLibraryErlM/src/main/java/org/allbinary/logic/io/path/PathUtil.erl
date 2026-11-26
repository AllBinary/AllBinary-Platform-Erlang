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
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil

-module('PathUtil').
-allbinary_package('org.allbinary.logic.io.path').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PathUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, abPathData}, 'AbPathData':getInstance()),
    erlang:put({This, filePathData}, 'FilePathData':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('PathUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getExtensionWithAbFilePath(This, AbFilePath) ->
        (fun(Target_N65928) -> (erlang:get({Target_N65928, '$class'})):getExtension(Target_N65928, (erlang:get({AbFilePath, '$class'})):toString(AbFilePath)) end)(erlang:get({This, abPathData})).

getExtensionWithAbPath(This, AbPath) ->
        (fun(Target_N66024) -> (erlang:get({Target_N66024, '$class'})):getExtension(Target_N66024, (erlang:get({AbPath, '$class'})):toString(AbPath)) end)(erlang:get({This, abPathData})).

% throws Exception
getWithoutExtensionWithAbFilePath(This, AbFilePath) ->
        (erlang:get({This, '$class'})):getWithoutExtension(This, (erlang:get({AbFilePath, '$class'})):toString(AbFilePath)).

% throws Exception
getWithoutExtensionWithAbPath(This, AbPath) ->
        (erlang:get({This, '$class'})):getWithoutExtension(This, (erlang:get({AbPath, '$class'})):toString(AbPath)).

% throws Exception
getWithoutExtension(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        IndexOfFileExtensionDelmiter = (fun(Target_N66314) -> (erlang:get({Target_N66314, '$class'})):getExtensionIndex(Target_N66314, FilePath) end)(erlang:get({This, abPathData})),
        erlang:put({local, ?MODULE, 'N66295', pathWithoutExtension}, FilePath),
        case (IndexOfFileExtensionDelmiter >= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66295', pathWithoutExtension}, string:slice(FilePath, 0, (IndexOfFileExtensionDelmiter) - (0)));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66295', pathWithoutExtension}).

isValid(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        case (erlang:get({This, '$class'})):isValidStart(This, Path) of
            true ->
            case (erlang:get({This, '$class'})):isValidEnd(This, Path) of
                true ->
                throw({'$return', true});
                false -> ok
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValidStart(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        case ((lists:nth((0) + 1, Path) =:= erlang:get({erlang:get({This, abPathData}), 'SEPARATORCHAR'})) orelse (lists:nth((0) + 1, Path) =:= $.)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValidEnd(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, Path) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case (lists:nth(((string:length(Path) - 1)) + 1, Path) =:= erlang:get({erlang:get({This, abPathData}), 'SEPARATORCHAR'})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

adjustStart(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67076', path}, Path),
        case (not (erlang:get({This, '$class'})):isValidStart(This, erlang:get({local, ?MODULE, 'N67076', path}))) of
            true ->
            erlang:put({local, ?MODULE, 'N67076', path}, allbinary_java:string_concat([erlang:get({erlang:get({This, abPathData}), 'SEPARATOR'}), erlang:get({local, ?MODULE, 'N67076', path})]));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67076', path}).

adjustEnd(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67225', path}, Path),
        case (not (erlang:get({This, '$class'})):isValidEnd(This, erlang:get({local, ?MODULE, 'N67225', path}))) of
            true ->
            erlang:put({local, ?MODULE, 'N67225', path}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67225', path}), erlang:get({erlang:get({This, abPathData}), 'SEPARATOR'})]));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67225', path}).

adjust(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67374', path}, Path),
        try
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({local, ?MODULE, 'N67374', path})) of
            true ->
            throw({'$return', erlang:get({erlang:get({This, abPathData}), 'SEPARATOR'})});
            false -> ok
        end,
        case (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N67374', path}), "\\") >= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67374', path}, (fun(Target_N67548) -> (erlang:get({Target_N67548, '$class'})):replace(Target_N67548, $\\, erlang:get({erlang:get({This, abPathData}), 'SEPARATORCHAR'})) end)(erlang:get({local, ?MODULE, 'N67374', path})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67374', path})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
removeNameFromPath(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        erlang:put({local, ?MODULE, 'N67661', endIndex}, allbinary_java:last_index_of(Path, erlang:get({erlang:get({This, abPathData}), 'SEPARATOR'}))),
        case (erlang:get({local, ?MODULE, 'N67661', endIndex}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67661', endIndex}, allbinary_java:last_index_of(Path, erlang:get({erlang:get({This, filePathData}), 'SEPARATORCHAR'})));
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N67661', endIndex}) < 0) of
            true ->
            throw({'$return', 'AbPath':createAbPath()});
            false -> ok
        end,
        case (string:length(Path) =:= (erlang:get({local, ?MODULE, 'N67661', endIndex}) + 1)) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):removeNameFromPath(This, string:slice(Path, 0, ((erlang:get({local, ?MODULE, 'N67661', endIndex}) - 1)) - (0)))});
            false ->
            PathWithoutName = string:slice(Path, 0, (erlang:get({local, ?MODULE, 'N67661', endIndex})) - (0)),
            throw({'$return', 'AbPath':new(PathWithoutName, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

