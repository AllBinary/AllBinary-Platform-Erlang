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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('AcceptableResponse').
-allbinary_package('org.allbinary.logic.communication.http').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


new(Candidate, TagName, Index) when (is_list(Candidate) orelse Candidate =:= undefined), (is_list(TagName) orelse TagName =:= undefined), is_integer(Index) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Candidate, TagName, Index),
    This.

'$init'(This, Candidate, TagName, Index) when (is_list(Candidate) orelse Candidate =:= undefined), (is_list(TagName) orelse TagName =:= undefined), is_integer(Index) ->
    init_fields(This),
        (fun(Target_N65759) -> (erlang:get({Target_N65759, '$class'})):putF(Target_N65759, TagName, This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        AcceptableResponseUtil = 'AcceptableResponseUtil':getInstance(),
        (fun(Target_N65858) -> (erlang:get({Target_N65858, '$class'})):addAt(Target_N65858, Index, Candidate) end)(erlang:get({AcceptableResponseUtil, candidateVector})),
        (fun(Target_N65905) -> (erlang:get({Target_N65905, '$class'})):addAt(Target_N65905, Index, TagName) end)(erlang:get({AcceptableResponseUtil, tagNameVector})).

