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
% package org.allbinary.util
% import java.util.Enumeration
% import jsinterop.annotations.JsType

-module('HashtableUtil').
-allbinary_package('org.allbinary.util').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'HashtableUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, enumerationUtil}, 'EnumerationUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('HashtableUtil', instance)).

putAll(This, FromHashtable, Hashtable) ->
        Enumeration = (erlang:get({FromHashtable, '$class'})):keys(FromHashtable),
        erlang:put({local, ?MODULE, 'N65776', keyCanBeNull}, undefined),
        erlang:put({local, ?MODULE, 'N65776', valueCanBeNull}, undefined),
        (fun Loop() -> case (fun(Target_N66058) -> (erlang:get({Target_N66058, '$class'})):hasMoreElements(Target_N66058, Enumeration) end)(erlang:get({This, enumerationUtil})) of true ->
            erlang:put({local, ?MODULE, 'N65776', keyCanBeNull}, (fun(Target_N65911) -> (erlang:get({Target_N65911, '$class'})):nextElement(Target_N65911, Enumeration) end)(erlang:get({This, enumerationUtil}))),
            erlang:put({local, ?MODULE, 'N65776', valueCanBeNull}, (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get({local, ?MODULE, 'N65776', keyCanBeNull}))),
            case (erlang:get({local, ?MODULE, 'N65776', valueCanBeNull}) =:= undefined) of
                true ->
                ok;
                false ->
                (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({local, ?MODULE, 'N65776', keyCanBeNull}), erlang:get({local, ?MODULE, 'N65776', valueCanBeNull}))
            end,
            Loop();
        false -> ok end end)().

getKeysAsArray(This, Hashtable) ->
        erlang:put({local, ?MODULE, 'N66195', objectArray}, array:new((erlang:get({Hashtable, '$class'})):size(Hashtable), {default, undefined})),
        erlang:put({local, ?MODULE, 'N66195', index}, 0),
        Enumeration = (erlang:get({Hashtable, '$class'})):keys(Hashtable),
        (fun Loop() -> case (fun(Target_N66432) -> (erlang:get({Target_N66432, '$class'})):hasMoreElements(Target_N66432, Enumeration) end)(erlang:get({This, enumerationUtil})) of true ->
            erlang:put({local, ?MODULE, 'N66195', objectArray}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N66195', index}), erlang:put({local, ?MODULE, 'N66195', index}, erlang:get({local, ?MODULE, 'N66195', index}) + 1)), (fun(Target_N66398) -> (erlang:get({Target_N66398, '$class'})):nextElement(Target_N66398, Enumeration) end)(erlang:get({This, enumerationUtil})), erlang:get({local, ?MODULE, 'N66195', objectArray}))),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N66195', objectArray}).

getKeysAsList(This, Hashtable) ->
        List = 'BasicArrayListS':new((erlang:get({Hashtable, '$class'})):size(Hashtable)),
        Enumeration = (erlang:get({Hashtable, '$class'})):keys(Hashtable),
        (fun Loop() -> case (fun(Target_N66738) -> (erlang:get({Target_N66738, '$class'})):hasMoreElements(Target_N66738, Enumeration) end)(erlang:get({This, enumerationUtil})) of true ->
            (erlang:get({List, '$class'})):add(List, (fun(Target_N66703) -> (erlang:get({Target_N66703, '$class'})):nextElement(Target_N66703, Enumeration) end)(erlang:get({This, enumerationUtil}))),
            Loop();
        false -> ok end end)(),
        List.

