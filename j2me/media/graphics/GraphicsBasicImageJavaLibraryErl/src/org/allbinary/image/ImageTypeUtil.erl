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
% package org.allbinary.image
% import org.allbinary.util.BasicArrayList

-module('ImageTypeUtil').
-allbinary_package('org.allbinary.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'ImageTypeUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'PNG'}, "png"),
    erlang:put({This, 'JPG'}, "jpg"),
    erlang:put({This, 'GIF'}, "gif"),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N65820) -> (erlang:get({Target_N65820, '$class'})):add(Target_N65820, erlang:get({This, 'JPG'})) end)(erlang:get({This, list})),
        (fun(Target_N65854) -> (erlang:get({Target_N65854, '$class'})):add(Target_N65854, erlang:get({This, 'GIF'})) end)(erlang:get({This, list})),
        (fun(Target_N65888) -> (erlang:get({Target_N65888, '$class'})):add(Target_N65888, erlang:get({This, 'PNG'})) end)(erlang:get({This, list})).

isSupported(This, MediaFileType) when (is_list(MediaFileType) orelse MediaFileType =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65933', mediaFileType}, MediaFileType),
        try
        erlang:put({local, ?MODULE, 'N65933', mediaFileType}, string:lowercase(erlang:get({local, ?MODULE, 'N65933', mediaFileType}))),
        lists:foreach(fun(Index) ->
            Name = array:get(Index, erlang:get({erlang:get({This, list}), objectArray})),
            case ((fun(Target_N66059) -> (erlang:get({Target_N66059, '$class'})):compareTo(Target_N66059, Name) end)(erlang:get({local, ?MODULE, 'N65933', mediaFileType})) =:= 0) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(((fun(Target_N66140) -> (erlang:get({Target_N66140, '$class'})):size(Target_N66140) end)(erlang:get({This, list})) - 1), 0, -1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstance() ->
        erlang:get(allbinary_java:static_key('ImageTypeUtil', 'SINGLETON')).

