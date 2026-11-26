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
% package org.allbinary.logic.communication.http
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.StdUtil

-module('AcceptableResponseUtil').
-allbinary_package('org.allbinary.logic.communication.http').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AcceptableResponseUtil':new()),
        (fun(Target_N65799) -> (erlang:get({Target_N65799, '$class'})):hashCode(Target_N65799, erlang:get({'AcceptableResponseFactory':getInstance(), 'HTML'})) end)('TsUtil':getInstance()),
    ok.

init_fields(This) ->
    erlang:put({This, candidateVector}, 'BasicArrayListD':new()),
    erlang:put({This, tagNameVector}, 'BasicArrayListD':new()),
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
        erlang:get(allbinary_java:static_key('AcceptableResponseUtil', instance)).

get(This, Index) when is_integer(Index) ->
        (fun(Target_N65960) -> (erlang:get({Target_N65960, '$class'})):get(Target_N65960, Index) end)(erlang:get({This, candidateVector})).

getTagName(This, Index) when is_integer(Index) ->
        (fun(Target_N66052) -> (erlang:get({Target_N66052, '$class'})):get(Target_N66052, Index) end)(erlang:get({This, tagNameVector})).

size(This) ->
        (fun(Target_N66141) -> (erlang:get({Target_N66141, '$class'})):size(Target_N66141) end)(erlang:get({This, candidateVector})).

