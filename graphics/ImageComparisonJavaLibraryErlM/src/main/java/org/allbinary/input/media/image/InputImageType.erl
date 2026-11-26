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
% package org.allbinary.input.media.image
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil

-module('InputImageType').
-allbinary_package('org.allbinary.input.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, hashMap}, (fun(Target_N65702) -> (erlang:get({Target_N65702, '$class'})):createHashMap(Target_N65702) end)('StdUtil':getInstance())),
    erlang:put({?MODULE, 'TYPE_VECTOR'}, 'BasicArrayListD':new()),
    erlang:put({?MODULE, 'CAPTURE'}, 'InputImageType':new("Capture", 0)),
    erlang:put({?MODULE, 'COMPARISON'}, 'InputImageType':new("Comparison", 1)),
    erlang:put({?MODULE, 'MOTION'}, 'InputImageType':new("Motion", 2)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, index, 0),
    ok.


new(Name, Index) when (is_list(Name) orelse Name =:= undefined), is_integer(Index) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Index),
    This.

'$init'(This, Name, Index) when (is_list(Name) orelse Name =:= undefined), is_integer(Index) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, index}, Index),
        (fun(Target_N66093) -> (erlang:get({Target_N66093, '$class'})):add(Target_N66093, This) end)(erlang:get(allbinary_java:static_key('InputImageType', 'TYPE_VECTOR'))),
        (fun(Target_N66127) -> (erlang:get({Target_N66127, '$class'})):put(Target_N66127, (erlang:get({This, '$class'})):getName(This), This) end)(erlang:get(allbinary_java:static_key('InputImageType', hashMap))).

toString(This) ->
        allbinary_java:string_concat(["ImageType: ", (erlang:get({This, '$class'})):getName(This)]).

getName(This) ->
        erlang:get({This, name}).

getInstance(ImageTypeString) when (is_list(ImageTypeString) orelse ImageTypeString =:= undefined) ->
        (fun(Target_N66329) -> (erlang:get({Target_N66329, '$class'})):get(Target_N66329, ImageTypeString) end)(erlang:get(allbinary_java:static_key('InputImageType', hashMap))).

getAllAsVector() ->
        erlang:get(allbinary_java:static_key('InputImageType', 'TYPE_VECTOR')).

getIndex(This) ->
        erlang:get({This, index}).

