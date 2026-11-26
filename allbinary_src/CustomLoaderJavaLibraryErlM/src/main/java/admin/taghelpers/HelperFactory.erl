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
% package admin.taghelpers
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.loader.AbeFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('HelperFactory').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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

% throws LicensingException
getInstance(AbeClientInformation, FactoryName, ClassName, HashMap, HttpServletRequest) when (is_list(FactoryName) orelse FactoryName =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined) ->
        try
        LogUtil = 'LogUtil':getInstance(),
        try
            erlang:put({local, ?MODULE, 'N65976', params}, array:new(2, {default, undefined})),
            erlang:put({local, ?MODULE, 'N65976', classes}, array:new(2, {default, undefined})),
            AbeFactory = 'AbeFactory':getInstance(),
            erlang:put({local, ?MODULE, 'N65976', classes}, array:set(0, erlang:get({HashMap, '$class'}), erlang:get({local, ?MODULE, 'N65976', classes}))),
            erlang:put({local, ?MODULE, 'N65976', classes}, array:set(1, (erlang:get({AbeFactory, '$class'})):getClass(AbeFactory, AbeClientInformation, "javax.servlet.http.HttpServletRequest"), erlang:get({local, ?MODULE, 'N65976', classes}))),
            erlang:put({local, ?MODULE, 'N65976', params}, array:set(0, HashMap, erlang:get({local, ?MODULE, 'N65976', params}))),
            erlang:put({local, ?MODULE, 'N65976', params}, array:set(1, HttpServletRequest, erlang:get({local, ?MODULE, 'N65976', params}))),
            AnyType = (erlang:get({AbeFactory, '$class'})):getInstance(AbeFactory, AbeClientInformation, ClassName, erlang:get({local, ?MODULE, 'N65976', classes}), erlang:get({local, ?MODULE, 'N65976', params})),
            throw({'$return', AnyType})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N65976', error}, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Failed To Get Instance Args: HashMap=", (erlang:get({HashMap, '$class'})):toString(HashMap)]), " HttpServletRequest="]), HttpServletRequest])),
            case (fun(Target_N66576) -> (erlang:get({Target_N66576, '$class'})):contains(Target_N66576, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({local, ?MODULE, 'N65976', error}), allbinary_java:string_concat([FactoryName, "->HelperFactory"]), "getInstance(String, String, HashMap, PageContext)", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload getInstance(AbeClientInformationInterface abeClientInformation, String factoryName, String className, HashMap hashMap, PageContext pageContext) has the same guards as an earlier clause
.

% throws LicensingException
getInstance__LAbeClientInformationInterface_2LString_2LString_2LHashMap_2LHttpServletRequest_2(AbeClientInformation, FactoryName, ClassName, HashMap, HttpServletRequest) when (is_list(FactoryName) orelse FactoryName =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined) ->
        try
        LogUtil = 'LogUtil':getInstance(),
        try
            erlang:put({local, ?MODULE, 'N65976', params}, array:new(2, {default, undefined})),
            erlang:put({local, ?MODULE, 'N65976', classes}, array:new(2, {default, undefined})),
            AbeFactory = 'AbeFactory':getInstance(),
            erlang:put({local, ?MODULE, 'N65976', classes}, array:set(0, erlang:get({HashMap, '$class'}), erlang:get({local, ?MODULE, 'N65976', classes}))),
            erlang:put({local, ?MODULE, 'N65976', classes}, array:set(1, (erlang:get({AbeFactory, '$class'})):getClass(AbeFactory, AbeClientInformation, "javax.servlet.http.HttpServletRequest"), erlang:get({local, ?MODULE, 'N65976', classes}))),
            erlang:put({local, ?MODULE, 'N65976', params}, array:set(0, HashMap, erlang:get({local, ?MODULE, 'N65976', params}))),
            erlang:put({local, ?MODULE, 'N65976', params}, array:set(1, HttpServletRequest, erlang:get({local, ?MODULE, 'N65976', params}))),
            AnyType = (erlang:get({AbeFactory, '$class'})):getInstance(AbeFactory, AbeClientInformation, ClassName, erlang:get({local, ?MODULE, 'N65976', classes}), erlang:get({local, ?MODULE, 'N65976', params})),
            throw({'$return', AnyType})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N65976', error}, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Failed To Get Instance Args: HashMap=", (erlang:get({HashMap, '$class'})):toString(HashMap)]), " HttpServletRequest="]), HttpServletRequest])),
            case (fun(Target_N66576) -> (erlang:get({Target_N66576, '$class'})):contains(Target_N66576, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({local, ?MODULE, 'N65976', error}), allbinary_java:string_concat([FactoryName, "->HelperFactory"]), "getInstance(String, String, HashMap, PageContext)", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
getInstance__LAbeClientInformationInterface_2LString_2LString_2LHashMap_2LPageContext_2(AbeClientInformation, FactoryName, ClassName, HashMap, PageContext) when (is_list(FactoryName) orelse FactoryName =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined) ->
        try
        LogUtil = 'LogUtil':getInstance(),
        try
            erlang:put({local, ?MODULE, 'N67077', params}, array:new(2, {default, undefined})),
            erlang:put({local, ?MODULE, 'N67077', classes}, array:new(2, {default, undefined})),
            AbeFactory = 'AbeFactory':getInstance(),
            erlang:put({local, ?MODULE, 'N67077', classes}, array:set(0, erlang:get({HashMap, '$class'}), erlang:get({local, ?MODULE, 'N67077', classes}))),
            erlang:put({local, ?MODULE, 'N67077', classes}, array:set(1, (erlang:get({AbeFactory, '$class'})):getClass(AbeFactory, AbeClientInformation, "javax.servlet.jsp.PageContext"), erlang:get({local, ?MODULE, 'N67077', classes}))),
            erlang:put({local, ?MODULE, 'N67077', params}, array:set(0, HashMap, erlang:get({local, ?MODULE, 'N67077', params}))),
            erlang:put({local, ?MODULE, 'N67077', params}, array:set(1, PageContext, erlang:get({local, ?MODULE, 'N67077', params}))),
            AnyType = (erlang:get({AbeFactory, '$class'})):getInstance(AbeFactory, AbeClientInformation, ClassName, erlang:get({local, ?MODULE, 'N67077', classes}), erlang:get({local, ?MODULE, 'N67077', params})),
            throw({'$return', AnyType})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67603) -> (erlang:get({Target_N67603, '$class'})):contains(Target_N67603, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                Error = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Failed To Get Instance Args: HashMap=", (erlang:get({HashMap, '$class'})):toString(HashMap)]), " PageContext="]), PageContext]),
                (erlang:get({LogUtil, '$class'})):put(LogUtil, Error, allbinary_java:string_concat([FactoryName, "->HelperFactory"]), "getInstance(String, String, HashMap, PageContext)", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


% throws LicensingException
getInstance(AbeClientInformation, FactoryName, ClassName, HashMap, SpecialhashMap, PageContext) when (is_list(FactoryName) orelse FactoryName =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined) ->
        try
        LogUtil = 'LogUtil':getInstance(),
        try
            erlang:put({local, ?MODULE, 'N68205', params}, array:new(3, {default, undefined})),
            erlang:put({local, ?MODULE, 'N68205', classes}, array:new(3, {default, undefined})),
            AbeFactory = 'AbeFactory':getInstance(),
            erlang:put({local, ?MODULE, 'N68205', classes}, array:set(0, erlang:get({HashMap, '$class'}), erlang:get({local, ?MODULE, 'N68205', classes}))),
            erlang:put({local, ?MODULE, 'N68205', classes}, array:set(1, erlang:get({SpecialhashMap, '$class'}), erlang:get({local, ?MODULE, 'N68205', classes}))),
            erlang:put({local, ?MODULE, 'N68205', classes}, array:set(2, (erlang:get({AbeFactory, '$class'})):getClass(AbeFactory, AbeClientInformation, "javax.servlet.jsp.PageContext"), erlang:get({local, ?MODULE, 'N68205', classes}))),
            erlang:put({local, ?MODULE, 'N68205', params}, array:set(0, HashMap, erlang:get({local, ?MODULE, 'N68205', params}))),
            erlang:put({local, ?MODULE, 'N68205', params}, array:set(1, SpecialhashMap, erlang:get({local, ?MODULE, 'N68205', params}))),
            erlang:put({local, ?MODULE, 'N68205', params}, array:set(2, PageContext, erlang:get({local, ?MODULE, 'N68205', params}))),
            AnyType = (erlang:get({AbeFactory, '$class'})):getInstance(AbeFactory, AbeClientInformation, ClassName, erlang:get({local, ?MODULE, 'N68205', classes}), erlang:get({local, ?MODULE, 'N68205', params})),
            throw({'$return', AnyType})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68817) -> (erlang:get({Target_N68817, '$class'})):contains(Target_N68817, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                Error = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Failed To Get Instance Args: HashMap=", (erlang:get({HashMap, '$class'})):toString(HashMap)]), " PageContext="]), PageContext]),
                (erlang:get({LogUtil, '$class'})):put(LogUtil, Error, allbinary_java:string_concat([FactoryName, "->HelperFactory"]), "getInstance(String, String, HashMap, PageContext)", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
getInstance(AbeClientInformation, FactoryName, ClassName) when (is_list(FactoryName) orelse FactoryName =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined) ->
        try
        LogUtil = 'LogUtil':getInstance(),
        try
            AnyType = (fun(Target_N69520) -> (erlang:get({Target_N69520, '$class'})):getInstance(Target_N69520, AbeClientInformation, ClassName) end)('AbeFactory':getInstance()),
            throw({'$return', AnyType})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69606) -> (erlang:get({Target_N69606, '$class'})):contains(Target_N69606, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N69443', commonStrings}, 'CommonStrings':getInstance()),
                (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({erlang:get({local, ?MODULE, 'N69443', commonStrings}), 'EXCEPTION'}), allbinary_java:string_concat([FactoryName, "->HelperFactory"]), "getInstance(String, String, HashMap, PageContext)", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

