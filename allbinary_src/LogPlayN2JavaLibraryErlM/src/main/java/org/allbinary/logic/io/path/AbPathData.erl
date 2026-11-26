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
% import jsinterop.annotations.JsType
% import org.allbinary.logic.io.file.FilePathData
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps

-module('AbPathData').
-allbinary_package('org.allbinary.logic.io.path').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AbPathData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'EXTENSION_SEP'}, erlang:get({'CommonSeps':getInstance(), 'PERIOD'})),
    erlang:put({This, 'SEPARATORCHAR'}, $/),
    erlang:put({This, 'SEPARATOR'}, erlang:get({'CommonSeps':getInstance(), 'FORWARD_SLASH'})),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AbPathData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getExtensionIndex(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        try
        IndexOfFileExtensionDelmiter = allbinary_java:last_index_of(FilePath, erlang:get({This, 'EXTENSION_SEP'})),
        IndexOfLatDelimiter = allbinary_java:last_index_of(FilePath, erlang:get({This, 'SEPARATORCHAR'})),
        case (IndexOfFileExtensionDelmiter < 0) of
            true ->
            throw({'$return', (-1)});
            false -> ok
        end,
        case (IndexOfFileExtensionDelmiter < IndexOfLatDelimiter) of
            true ->
            throw({'$return', (-1)});
            false -> ok
        end,
        IndexOfFileExtensionDelmiter
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getExtensionWithDot(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        IndexOfFileExtensionDelmiter = (erlang:get({This, '$class'})):getExtensionIndex(This, FilePath),
        erlang:put({local, ?MODULE, 'N66271', extension}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        case (IndexOfFileExtensionDelmiter >= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66271', extension}, string:slice(FilePath, IndexOfFileExtensionDelmiter));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66271', extension}).

getExtension(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        IndexOfFileExtensionDelmiter = (erlang:get({This, '$class'})):getExtensionIndex(This, FilePath),
        erlang:put({local, ?MODULE, 'N66515', extension}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        case (IndexOfFileExtensionDelmiter >= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66515', extension}, string:slice(FilePath, (IndexOfFileExtensionDelmiter + 1)));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66515', extension}).

getNameFromPath(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        erlang:put({local, ?MODULE, 'N66785', endIndex}, allbinary_java:last_index_of(Path, erlang:get({This, 'SEPARATORCHAR'}))),
        case (erlang:get({local, ?MODULE, 'N66785', endIndex}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66785', endIndex}, allbinary_java:last_index_of(Path, erlang:get({'FilePathData':getInstance(), 'SEPARATORCHAR'})));
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N66785', endIndex}) < 0) of
            true ->
            throw({'$return', Path});
            false -> ok
        end,
        case (string:length(Path) =:= (erlang:get({local, ?MODULE, 'N66785', endIndex}) + 1)) of
            true ->
            erlang:put({local, ?MODULE, 'N66785', categoryName}, string:slice(Path, 0, (erlang:get({local, ?MODULE, 'N66785', endIndex})) - (0))),
            throw({'$return', (erlang:get({This, '$class'})):getNameFromPath(This, erlang:get({local, ?MODULE, 'N66785', categoryName}))});
            false ->
            erlang:put({local, ?MODULE, 'N66785', categoryName}, string:slice(Path, (erlang:get({local, ?MODULE, 'N66785', endIndex}) + 1))),
            throw({'$return', erlang:get({local, ?MODULE, 'N66785', categoryName})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

removeNameFromPath(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        erlang:put({local, ?MODULE, 'N67242', endIndex}, allbinary_java:last_index_of(Path, erlang:get({This, 'SEPARATORCHAR'}))),
        case (erlang:get({local, ?MODULE, 'N67242', endIndex}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67242', endIndex}, allbinary_java:last_index_of(Path, erlang:get({'FilePathData':getInstance(), 'SEPARATORCHAR'})));
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N67242', endIndex}) < 0) of
            true ->
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})});
            false -> ok
        end,
        case (string:length(Path) =:= (erlang:get({local, ?MODULE, 'N67242', endIndex}) + 1)) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):removeNameFromPath(This, string:slice(Path, 0, ((erlang:get({local, ?MODULE, 'N67242', endIndex}) - 1)) - (0)))});
            false ->
            PathWithoutName = string:slice(Path, 0, (erlang:get({local, ?MODULE, 'N67242', endIndex})) - (0)),
            throw({'$return', PathWithoutName})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

