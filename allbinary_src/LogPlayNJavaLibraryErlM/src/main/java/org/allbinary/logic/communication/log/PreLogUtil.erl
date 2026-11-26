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
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import playn.core.PlayN

-module('PreLogUtil').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'LOG_SUCCESS'}, "org.allbinary: "),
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

put(SpecialMessage, AnyType, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65744', className}, 'PreLogUtil':getClassName(AnyType)),
        case (erlang:get({local, ?MODULE, 'N65744', className}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N65744', className}, erlang:get({'CommonStrings':getInstance(), 'EMPTY'}));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N65744', className}, (fun(Target_N65893) -> (erlang:get({Target_N65893, '$class'})):toString(Target_N65893) end)((fun(Target_N65900) -> (erlang:get({Target_N65900, '$class'})):append(Target_N65900, (fun(Target_N65975) -> (erlang:get({Target_N65975, '$class'})):toString(Target_N65975, AnyType) end)('StringUtil':getInstance())) end)((fun(Target_N65907) -> (erlang:get({Target_N65907, '$class'})):append(Target_N65907, erlang:get({'CommonSeps':getInstance(), 'FORWARD_SLASH'})) end)((fun(Target_N65914) -> (erlang:get({Target_N65914, '$class'})):append(Target_N65914, erlang:get({local, ?MODULE, 'N65744', className})) end)('StringMaker':new()))))),
        Message = (fun(Target_N66033) -> (erlang:get({Target_N66033, '$class'})):getS(Target_N66033, erlang:get({local, ?MODULE, 'N65744', className}), FunctionName, SpecialMessage) end)('LogFormatUtil':getInstance()),
        (fun(Target_N66103) -> (erlang:get({Target_N66103, '$class'})):debug(Target_N66103, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('PreLogUtil', 'LOG_SUCCESS')), Message])) end)('PlayN':log()).

putOE(SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66302', className}, 'PreLogUtil':getClassName(AnyType)),
        case (erlang:get({local, ?MODULE, 'N66302', className}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66302', className}, erlang:get({'CommonStrings':getInstance(), 'EMPTY'}));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66302', className}, (fun(Target_N66451) -> (erlang:get({Target_N66451, '$class'})):toString(Target_N66451) end)((fun(Target_N66458) -> (erlang:get({Target_N66458, '$class'})):append(Target_N66458, (fun(Target_N66533) -> (erlang:get({Target_N66533, '$class'})):toString(Target_N66533, AnyType) end)('StringUtil':getInstance())) end)((fun(Target_N66465) -> (erlang:get({Target_N66465, '$class'})):append(Target_N66465, erlang:get({'CommonSeps':getInstance(), 'FORWARD_SLASH'})) end)((fun(Target_N66472) -> (erlang:get({Target_N66472, '$class'})):append(Target_N66472, erlang:get({local, ?MODULE, 'N66302', className})) end)('StringMaker':new()))))),
        Message = (fun(Target_N66591) -> (erlang:get({Target_N66591, '$class'})):get(Target_N66591, erlang:get({local, ?MODULE, 'N66302', className}), FunctionName, SpecialMessage, Exception) end)('LogFormatUtil':getInstance()),
        (fun(Target_N66669) -> (erlang:get({Target_N66669, '$class'})):error(Target_N66669, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('PreLogUtil', 'LOG_SUCCESS')), Message]), Exception) end)('PlayN':log()).

putS(SpecialMessage, ClassName, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        Message = (fun(Target_N66896) -> (erlang:get({Target_N66896, '$class'})):getS(Target_N66896, ClassName, FunctionName, SpecialMessage) end)('LogFormatUtil':getInstance()),
        (fun(Target_N66966) -> (erlang:get({Target_N66966, '$class'})):debug(Target_N66966, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('PreLogUtil', 'LOG_SUCCESS')), Message])) end)('PlayN':log()).

putSE(SpecialMessage, ClassName, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        Message = (fun(Target_N67149) -> (erlang:get({Target_N67149, '$class'})):get(Target_N67149, ClassName, FunctionName, SpecialMessage, Exception) end)('LogFormatUtil':getInstance()),
        (fun(Target_N67227) -> (erlang:get({Target_N67227, '$class'})):error(Target_N67227, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('PreLogUtil', 'LOG_SUCCESS')), Message]), Exception) end)('PlayN':log()).

getClassName(AnyType) ->
    erlang:error({'UnsupportedOperationException', "native method PreLogUtil.getClassName has a parameter or result type the Erlang JNI runtime does not pass"}).

