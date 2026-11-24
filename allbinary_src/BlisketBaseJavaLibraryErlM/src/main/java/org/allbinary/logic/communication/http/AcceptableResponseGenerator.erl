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
    put({?MODULE, instance}, 'AcceptableResponseGenerator':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        get(allbinary_java:static_key('AcceptableResponseGenerator', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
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
            Acceptable = (get({HttpServletRequest, '$class'})):getHeader(HttpServletRequest, "accept"),
            put({local, result}, (get({AcceptableResponseUtil, '$class'})):getTagName(AcceptableResponseUtil, 0)),
            case (fun(Target_N66147) -> (get({Target_N66147, '$class'})):contains(Target_N66147, get({'LogConfigTypeFactory':getInstance(), 'HTTP'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Request Type: ", Acceptable]), This, get({CommonStrings, 'GET'}));
                false -> ok
            end,
            case (Acceptable =/= undefined) of
                true ->
                Size = (get({AcceptableResponseUtil, '$class'})):size(AcceptableResponseUtil),
                lists:foreach(fun(Index) ->
                    case ((get({Acceptable, '$class'})):compareTo(Acceptable, (get({AcceptableResponseUtil, '$class'})):get(AcceptableResponseUtil, Index)) =:= 0) of
                        true ->
                        put({local, result}, (get({AcceptableResponseUtil, '$class'})):getTagName(AcceptableResponseUtil, Index));
                        false -> ok
                    end
                end, lists:seq(0, Size - 1));
                false -> ok
            end,
            case (fun(Target_N66525) -> (get({Target_N66525, '$class'})):contains(Target_N66525, get({'LogConfigTypeFactory':getInstance(), 'HTTP'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Response Type: ", get({local, result})]), This, get({CommonStrings, 'GET'}));
                false -> ok
            end,
            throw({'$return', get({local, result})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66673) -> (get({Target_N66673, '$class'})):contains(Target_N66673, get({'LogConfigTypeFactory':getInstance(), 'HTTPERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, get({CommonStrings, 'GET'}), E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

