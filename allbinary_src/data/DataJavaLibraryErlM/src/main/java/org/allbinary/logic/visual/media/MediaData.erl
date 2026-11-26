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
% package org.allbinary.logic.visual.media
% import java.util.HashMap
% import org.allbinary.logic.StdUtil

-module('MediaData').
-allbinary_package('org.allbinary.logic.visual.media').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, hashMap}, (fun(Target_N65652) -> (erlang:get({Target_N65652, '$class'})):createHashMap(Target_N65652) end)('StdUtil':getInstance())),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, type, undefined),
    allbinary_java:init_field(This, extension, undefined),
    ok.


new(A_Name) when (is_list(A_Name) orelse A_Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, A_Name),
    This.

'$init'(This, A_Name) when (is_list(A_Name) orelse A_Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, A_Name),
        erlang:put({This, extension}, allbinary_java:string_concat([".", erlang:get({This, name})])),
        erlang:put({This, type}, erlang:get({'MediaTypeData':getInstance(), 'NOT_RESIZABLE_MEDIA'})),
        (fun(Target_N65904) -> (erlang:get({Target_N65904, '$class'})):put(Target_N65904, A_Name, This) end)(erlang:get(allbinary_java:static_key('MediaData', hashMap))).

getName(This) ->
        erlang:get({This, name}).

getType(This) ->
        erlang:get({This, type}).

getExtension(This) ->
        erlang:get({This, extension}).

isConvertableTo(This, MediaData) ->
        try
        case ((This =:= erlang:get({'MediaDataFactory':getInstance(), 'GIF'})) andalso (MediaData =:= erlang:get({'MediaDataFactory':getInstance(), 'JPG'}))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        (erlang:get({This, '$class'})):getName(This).

% throws Exception
get(A_Name) when (is_list(A_Name) orelse A_Name =:= undefined) ->
        try
        MediaData = (fun(Target_N66326) -> (erlang:get({Target_N66326, '$class'})):get(Target_N66326, A_Name) end)(erlang:get(allbinary_java:static_key('MediaData', hashMap))),
        case (MediaData =/= undefined) of
            true ->
            throw({'$return', MediaData});
            false ->
            erlang:error({'Exception', "No Such MediaData"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getDefault() ->
        erlang:get({'MediaDataFactory':getInstance(), 'JPG'}).

toHashMap() ->
        erlang:get(allbinary_java:static_key('MediaData', hashMap)).

