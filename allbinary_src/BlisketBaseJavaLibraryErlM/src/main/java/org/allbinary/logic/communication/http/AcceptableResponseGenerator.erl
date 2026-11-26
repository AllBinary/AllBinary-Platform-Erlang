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
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AcceptableResponseGenerator').
-allbinary_package('org.allbinary.logic.communication.http').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AcceptableResponseGenerator':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AcceptableResponseGenerator', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
get(This, HttpServletRequest) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        try
            AcceptableResponseUtil = 'AcceptableResponseUtil':getInstance(),
            Acceptable = (erlang:get({HttpServletRequest, '$class'})):getHeader(HttpServletRequest, "accept"),
            erlang:put({local, ?MODULE, 'N65935', result}, (erlang:get({AcceptableResponseUtil, '$class'})):getTagName(AcceptableResponseUtil, 0)),
            case (fun(Target_N66147) -> (erlang:get({Target_N66147, '$class'})):contains(Target_N66147, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTP'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66206) -> (erlang:get({Target_N66206, '$class'})):putF(Target_N66206, allbinary_java:string_concat(["Request Type: ", Acceptable]), This, erlang:get({CommonStrings, 'GET'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (Acceptable =/= undefined) of
                true ->
                Size = (erlang:get({AcceptableResponseUtil, '$class'})):size(AcceptableResponseUtil),
                lists:foreach(fun(Index) ->
                    case ((erlang:get({Acceptable, '$class'})):compareTo(Acceptable, (erlang:get({AcceptableResponseUtil, '$class'})):get(AcceptableResponseUtil, Index)) =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N65935', result}, (erlang:get({AcceptableResponseUtil, '$class'})):getTagName(AcceptableResponseUtil, Index));
                        false -> ok
                    end
                end, lists:seq(0, Size - 1));
                false -> ok
            end,
            case (fun(Target_N66525) -> (erlang:get({Target_N66525, '$class'})):contains(Target_N66525, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTP'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66584) -> (erlang:get({Target_N66584, '$class'})):putF(Target_N66584, allbinary_java:string_concat(["Response Type: ", erlang:get({local, ?MODULE, 'N65935', result})]), This, erlang:get({CommonStrings, 'GET'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N65935', result})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66673) -> (erlang:get({Target_N66673, '$class'})):contains(Target_N66673, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66732) -> (erlang:get({Target_N66732, '$class'})):put(Target_N66732, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

