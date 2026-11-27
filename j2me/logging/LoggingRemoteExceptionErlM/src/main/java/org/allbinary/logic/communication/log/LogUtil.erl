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
% package org.allbinary.logic.communication.log
% import java.io.IOException
% import org.apache.xmlrpc.XmlRpcException
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.canvas.SpecialMessageUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ABHashtable

-module('LogUtil').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LogUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'MESSAGE'}, "message"),
    erlang:put({This, isFirstException}, true),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(200000)),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    erlang:put({This, stringBuffer}, 'StringMaker':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('LogUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

putL(This, Log) ->
        try
        case (Log =:= undefined) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        SpecialMessage = (erlang:get({Log, '$class'})):getSpecialMessage(Log),
        AnyType = (erlang:get({Log, '$class'})):getObject(Log),
        FunctionName = (erlang:get({Log, '$class'})):getFunctionName(Log),
        Exception = (erlang:get({Log, '$class'})):getThrowable(Log),
        (erlang:get({This, '$class'})):put(This, SpecialMessage, AnyType, FunctionName, Exception)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

putF(This, SpecialMessage, AnyType, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        ok.

putFS(This, SpecialMessage, ClassName, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        ok.

put(This, SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        try
        case (Exception =/= undefined) of
            true ->
            case ((fun(Target_N66727) -> (erlang:get({Target_N66727, '$class'})):compareTo(Target_N66727, (erlang:get({'XmlRpcException', '$class'})):getName('XmlRpcException')) end)('Class':getName(erlang:get({Exception, '$class'}))) =:= 0) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            case ((fun(Target_N66809) -> (erlang:get({Target_N66809, '$class'})):compareTo(Target_N66809, (erlang:get({'IOException', '$class'})):getName('IOException')) end)('Class':getName(erlang:get({Exception, '$class'}))) =:= 0) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            case (erlang:get({This, isFirstException}) orelse (fun(Target_N66898) -> (erlang:get({Target_N66898, '$class'})):isTimeTNT(Target_N66898) end)(erlang:get({This, timeDelayHelper}))) of
                true ->
                erlang:put({local, ?MODULE, 'N66688', className}, erlang:get({'CommonStrings':getInstance(), 'EMPTY'})),
                erlang:put({This, isFirstException}, false),
                case ((AnyType =/= undefined) andalso ('Class':getName(erlang:get({AnyType, '$class'})) =/= undefined)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66688', className}, allbinary_java:to_string('Class':getName(erlang:get({AnyType, '$class'}))));
                    false -> ok
                end,
                Message = (fun(Target_N67136) -> (erlang:get({Target_N67136, '$class'})):get(Target_N67136, erlang:get({local, ?MODULE, 'N66688', className}), FunctionName, SpecialMessage, Exception) end)('LogFormatUtil':getInstance()),
                try
                    io:format("~ts~n", [allbinary_java:to_string("Eeeek")]),
                    case (erlang:get({This, abeClientInformation}) =:= undefined) of
                        true ->
                        erlang:error({'RuntimeException'});
                        false -> ok
                    end,
                    Hashtable = (fun(Target_N67322) -> (erlang:get({Target_N67322, '$class'})):toHashtable(Target_N67322) end)(erlang:get({This, abeClientInformation})),
                    (fun(Target_N67379) -> (erlang:get({Target_N67379, '$class'})):delete(Target_N67379, 0, (fun(Target_N67403) -> (erlang:get({Target_N67403, '$class'})):length(Target_N67403) end)(erlang:get({This, stringBuffer}))) end)(erlang:get({This, stringBuffer})),
                    (fun(Target_N67428) -> (erlang:get({Target_N67428, '$class'})):append(Target_N67428, Message) end)(erlang:get({This, stringBuffer})),
                    (fun(Target_N67462) -> (erlang:get({Target_N67462, '$class'})):append(Target_N67462, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)(erlang:get({This, stringBuffer})),
                    (fun(Target_N67512) -> (erlang:get({Target_N67512, '$class'})):append(Target_N67512, (fun(Target_N67532) -> (erlang:get({Target_N67532, '$class'})):get(Target_N67532) end)('SpecialMessageUtil':getInstance())) end)(erlang:get({This, stringBuffer})),
                    (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({This, 'MESSAGE'}), (fun(Target_N67590) -> (erlang:get({Target_N67590, '$class'})):toString(Target_N67590) end)(erlang:get({This, stringBuffer}))),
                    (fun(Target_N67615) -> (erlang:get({Target_N67615, '$class'})):get(Target_N67615, Hashtable) end)('XmlRpcRemoteLogClient':new(erlang:get({This, abeClientInformation})))
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                    io:format("~ts~n", [allbinary_java:to_string("Exception")]),
                    io:format("~p~n", [E])
                end;
                false -> ok
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

