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
% package org.allbinary.logic.system.loader
% import java.lang.reflect.Constructor
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.anyType.ConstructorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.AbKeys
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbeFactory').
-allbinary_package('org.allbinary.logic.system.loader').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AbeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, useCustomLoader}, false),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AbeFactory', instance)).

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
getInstance(This, AbeClientInformation, ClassName) when (is_list(ClassName) orelse ClassName =:= undefined) ->
        try
        try
            throw({'$return', (fun(Target_N66164) -> (erlang:get({Target_N66164, '$class'})):newInstance(Target_N66164) end)((erlang:get({This, '$class'})):getClass(This, AbeClientInformation, ClassName))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66222) -> (erlang:get({Target_N66222, '$class'})):contains(Target_N66222, erlang:get({'LogConfigTypeFactory':getInstance(), 'LOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66281) -> (erlang:get({Target_N66281, '$class'})):put(Target_N66281, allbinary_java:string_concat(["Failure for: ", ClassName]), This, "getInstance(classname)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
getInstance(This, AbeClientInformation, ClassName, Classes, Params) when (is_list(ClassName) orelse ClassName =:= undefined), (is_tuple(Classes) orelse Classes =:= undefined), (is_tuple(Params) orelse Params =:= undefined) ->
        try
        erlang:put({local, ?MODULE, 'N66616', constructor}, undefined),
        try
            Parent = 'WebappClassLoaderInfo':getLoader(),
            case erlang:get({This, useCustomLoader}) of
                true ->
                Loader = 'AbeClassLoader':new(Parent, (fun(Target_N66896) -> (erlang:get({Target_N66896, '$class'})):getKey(Target_N66896, AbeClientInformation, ClassName) end)('AbKeys':getInstance())),
                erlang:put({local, ?MODULE, 'N66616', myClass}, (erlang:get({Loader, '$class'})):loadClass(Loader, ClassName)),
                erlang:put({local, ?MODULE, 'N66616', constructor}, 'Class':getConstructor(erlang:get({local, ?MODULE, 'N66616', myClass}), Classes)),
                throw({'$return', (fun(Target_N67058) -> (erlang:get({Target_N67058, '$class'})):newInstance(Target_N67058, Params) end)(erlang:get({local, ?MODULE, 'N66616', constructor}))});
                false ->
                erlang:put({local, ?MODULE, 'N66616', myClass}, (erlang:get({Parent, '$class'})):loadClass(Parent, ClassName)),
                erlang:put({local, ?MODULE, 'N66616', constructor}, 'Class':getConstructor(erlang:get({local, ?MODULE, 'N66616', myClass}), Classes)),
                throw({'$return', (fun(Target_N66829) -> (erlang:get({Target_N66829, '$class'})):newInstance(Target_N66829, Params) end)(erlang:get({local, ?MODULE, 'N66616', constructor}))})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67108) -> (erlang:get({Target_N67108, '$class'})):contains(Target_N67108, erlang:get({'LogConfigTypeFactory':getInstance(), 'LOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66616', stringBuffer}, 'StringMaker':new()),
                (fun(Target_N67206) -> (erlang:get({Target_N67206, '$class'})):append(Target_N67206, "Failure for: ") end)(erlang:get({local, ?MODULE, 'N66616', stringBuffer})),
                (fun(Target_N67233) -> (erlang:get({Target_N67233, '$class'})):append(Target_N67233, ClassName) end)(erlang:get({local, ?MODULE, 'N66616', stringBuffer})),
                (fun(Target_N67264) -> (erlang:get({Target_N67264, '$class'})):append(Target_N67264, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)(erlang:get({local, ?MODULE, 'N66616', stringBuffer})),
                (fun(Target_N67311) -> (erlang:get({Target_N67311, '$class'})):append(Target_N67311, 'ConstructorUtil':view(erlang:get({local, ?MODULE, 'N66616', constructor}), erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'}))) end)(erlang:get({local, ?MODULE, 'N66616', stringBuffer})),
                (fun(Target_N67385) -> (erlang:get({Target_N67385, '$class'})):put(Target_N67385, (fun(Target_N67405) -> (erlang:get({Target_N67405, '$class'})):toString(Target_N67405) end)(erlang:get({local, ?MODULE, 'N66616', stringBuffer})), This, "getInstance(className,params)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
getClass(This, AbeClientInformation, ClassName) when (is_list(ClassName) orelse ClassName =:= undefined) ->
        try
        try
            Parent = 'WebappClassLoaderInfo':getLoader(),
            case erlang:get({This, useCustomLoader}) of
                true ->
                Loader = 'AbeClassLoader':new(Parent, (fun(Target_N68156) -> (erlang:get({Target_N68156, '$class'})):getKey(Target_N68156, AbeClientInformation, ClassName) end)('AbKeys':getInstance())),
                erlang:put({local, ?MODULE, 'N67973', c}, (erlang:get({Loader, '$class'})):loadClass(Loader, ClassName)),
                throw({'$return', erlang:get({local, ?MODULE, 'N67973', c})});
                false ->
                erlang:put({local, ?MODULE, 'N67973', c}, (erlang:get({Parent, '$class'})):loadClass(Parent, ClassName)),
                throw({'$return', erlang:get({local, ?MODULE, 'N67973', c})})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68305) -> (erlang:get({Target_N68305, '$class'})):contains(Target_N68305, erlang:get({'LogConfigTypeFactory':getInstance(), 'LOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68364) -> (erlang:get({Target_N68364, '$class'})):put(Target_N68364, allbinary_java:string_concat(["Failure for: ", ClassName]), This, "getClass(className)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

