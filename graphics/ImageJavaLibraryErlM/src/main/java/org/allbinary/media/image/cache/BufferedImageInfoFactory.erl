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
% package org.allbinary.media.image.cache
% import java.util.HashMap
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringMaker

-module('BufferedImageInfoFactory').
-allbinary_package('org.allbinary.media.image.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, hashMap}, (fun(Target_N65682) -> (erlang:get({Target_N65682, '$class'})):createHashMap(Target_N65682) end)('StdUtil':getInstance())),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance(Width, Height, Type) when is_integer(Width), is_integer(Height), is_integer(Type) ->
        Stringbuffer = 'StringMaker':new(),
        (erlang:get({Stringbuffer, '$class'})):appendint(Stringbuffer, Width),
        (erlang:get({Stringbuffer, '$class'})):appendint(Stringbuffer, Height),
        (erlang:get({Stringbuffer, '$class'})):appendint(Stringbuffer, Type),
        Key = (erlang:get({Stringbuffer, '$class'})):toString(Stringbuffer),
        erlang:put({local, ?MODULE, 'N65739', bufferedImageInfo}, (fun(Target_N65936) -> (erlang:get({Target_N65936, '$class'})):get(Target_N65936, Key) end)(erlang:get(allbinary_java:static_key('BufferedImageInfoFactory', hashMap)))),
        case (erlang:get({local, ?MODULE, 'N65739', bufferedImageInfo}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N65739', bufferedImageInfo}, 'BufferedImageInfo':new(Width, Height, Type)),
            (fun(Target_N66079) -> (erlang:get({Target_N66079, '$class'})):put(Target_N66079, Key, erlang:get({local, ?MODULE, 'N65739', bufferedImageInfo})) end)(erlang:get(allbinary_java:static_key('BufferedImageInfoFactory', hashMap)));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N65739', bufferedImageInfo}).

