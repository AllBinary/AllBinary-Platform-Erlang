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
% import java.io.FileInputStream
% import java.io.IOException
% import java.util.Map
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogBuffer
% import org.allbinary.logic.communication.log.LogFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.AbCryptUtil
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbeClassLoader').
-allbinary_package('org.allbinary.logic.system.loader').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ClassLoader']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ClassLoader', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, classes}, (fun(Target_N66195) -> (erlang:get({Target_N66195, '$class'})):createHashMap(Target_N66195) end)('StdUtil':getInstance())),
    erlang:put({?MODULE, 'PATH'}, undefined),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, abCryptUtil}, 'AbCryptUtil':getInstance()),
    erlang:put({This, 'LOAD_CLASS'}, "loadClass"),
    erlang:put({This, 'ENCRYPTED_EXTENSION'}, allbinary_java:string_concat([erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'}), "abc"])),
    allbinary_java:init_field(This, key, undefined),
    ok.


new(Parent, Key) when (is_list(Key) orelse Key =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Parent, Key),
    This.

'$init'(This, Parent, Key) when (is_list(Key) orelse Key =:= undefined) ->
        'ClassLoader':'$init'(This, Parent),
        init_fields(This),
        erlang:put({This, key}, Key),
        erlang:put(allbinary_java:static_key('AbeClassLoader', 'PATH'), allbinary_java:string_concat(['URLGLOBALS':getWebappPath(), "WEB-INF/classes/"])).

findLoadedClass1(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N66540) -> (erlang:get({Target_N66540, '$class'})):get(Target_N66540, Name) end)(erlang:get(allbinary_java:static_key('AbeClassLoader', classes)));
findLoadedClass1(This, Argument1) ->
    'ClassLoader':findLoadedClass1(This, Argument1).

% throws ClassNotFoundException
loadClass(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (erlang:get({This, '$class'})):loadClass(This, Name, false);
loadClass(This, Argument1) ->
    'ClassLoader':loadClass(This, Argument1).

% throws ClassNotFoundException
loadClass(This, Name, Resolve) when (is_list(Name) orelse Name =:= undefined), is_boolean(Resolve) ->
        try
        erlang:put({local, ?MODULE, 'N66726', loadedWith}, "findLoadedClass1"),
        LogBuffer = 'LogBuffer':new(),
        try
            erlang:put({local, ?MODULE, 'N66726', myClass}, (erlang:get({This, '$class'})):findLoadedClass1(This, Name)),
            case (erlang:get({local, ?MODULE, 'N66726', myClass}) =:= undefined) of
                true ->
                try
                    erlang:put({local, ?MODULE, 'N66726', loadedWith}, "super.loadClass"),
                    NormalClass = 'ClassLoader':loadClass(This, Name, Resolve),
                    case (NormalClass =/= undefined) of
                        true ->
                        throw({'$return', NormalClass});
                        false -> ok
                    end
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                    (erlang:get({LogBuffer, '$class'})):add(LogBuffer, 'LogFactory':getInstance(allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Failed to Load Class: ", Name]), "\nwith: "]), erlang:get({local, ?MODULE, 'N66726', loadedWith})]), This, erlang:get({This, 'LOAD_CLASS'}), E))
                end,
                ClassBytes = (erlang:get({This, '$class'})):loadClassBytesFromFile(This, Name),
                case (ClassBytes =:= undefined) of
                    true ->
                    erlang:error({'ClassNotFoundException', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["My Bytes not loaded for: ", Name]), "\nwith: "]), "loadClassBytes"])});
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66726', myClass}, (erlang:get({This, '$class'})):defineClass(This, Name, ClassBytes, 0, array:size(ClassBytes))),
                case (erlang:get({local, ?MODULE, 'N66726', myClass}) =:= undefined) of
                    true ->
                    erlang:error({'ClassNotFoundException', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["My Class Not Defineable for: ", Name]), "\nwith: "]), "loadClassBytes"])});
                    false -> ok
                end,
                (fun(Target_N67798) -> (erlang:get({Target_N67798, '$class'})):put(Target_N67798, Name, erlang:get({local, ?MODULE, 'N66726', myClass})) end)(erlang:get(allbinary_java:static_key('AbeClassLoader', classes)));
                false ->
                (erlang:get({LogBuffer, '$class'})):add(LogBuffer, 'LogFactory':getInstanceF(allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Already Loaded: ", Name]), "\nwith: "]), erlang:get({local, ?MODULE, 'N66726', loadedWith})]), This, erlang:get({This, 'LOAD_CLASS'})))
            end,
            (erlang:get({This, '$class'})):resolveClass(This, erlang:get({local, ?MODULE, 'N66726', myClass})),
            throw({'$return', erlang:get({local, ?MODULE, 'N66726', myClass})})
        catch _:E_N67888 when E_N67888 =/= '$break', E_N67888 =/= '$continue', (not is_tuple(E_N67888) orelse element(1, E_N67888) =/= '$return') ->
            case (fun(Target_N67899) -> (erlang:get({Target_N67899, '$class'})):contains(Target_N67899, erlang:get({'LogConfigTypeFactory':getInstance(), 'LOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({LogBuffer, '$class'})):logAll(LogBuffer),
                (fun(Target_N67978) -> (erlang:get({Target_N67978, '$class'})):put(Target_N67978, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Failure loading: ", Name]), "\nwith: "]), erlang:get({local, ?MODULE, 'N66726', loadedWith})]), This, erlang:get({This, 'LOAD_CLASS'}), E_N67888) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
loadClass(This, Argument1, Argument2) ->
    'ClassLoader':loadClass(This, Argument1, Argument2).

loadClassBytesFromFile(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        erlang:put({local, ?MODULE, 'N68168', in}, undefined),
        erlang:put({local, ?MODULE, 'N68168', cname}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        try
            erlang:put({local, ?MODULE, 'N68168', cname}, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key('AbeClassLoader', 'PATH')), (erlang:get({Name, '$class'})):replace(Name, $., erlang:get({'AbPathData':getInstance(), 'SEPARATORCHAR'}))]), erlang:get({This, 'ENCRYPTED_EXTENSION'})])),
            erlang:put({local, ?MODULE, 'N68168', in}, 'FileInputStream':new(erlang:get({local, ?MODULE, 'N68168', cname}))),
            Decrypted = (fun(Target_N68428) -> (erlang:get({Target_N68428, '$class'})):decrypt(Target_N68428, erlang:get({local, ?MODULE, 'N68168', in}), erlang:get({This, key})) end)(erlang:get({This, abCryptUtil})),
            throw({'$return', Decrypted})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68517) -> (erlang:get({Target_N68517, '$class'})):contains(Target_N68517, erlang:get({'LogConfigTypeFactory':getInstance(), 'LOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68576) -> (erlang:get({Target_N68576, '$class'})):put(Target_N68576, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["(Before LogBuffer Output) Failure loading Encrypted: ", Name]), " File: "]), erlang:get({local, ?MODULE, 'N68168', cname})]), "AbeClassLoader", "loadClassBytes", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N68660) -> (erlang:get({Target_N68660, '$class'})):close(Target_N68660, erlang:get({local, ?MODULE, 'N68168', in})) end)('StreamUtil':getInstance())
        end,
        undefined
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
loadClassBytesFromFile(This, Argument1) ->
    'ClassLoader':loadClassBytesFromFile(This, Argument1).

% throws ClassNotFoundException
oldLoadClass(This, Name, Resolve) when (is_list(Name) orelse Name =:= undefined), is_boolean(Resolve) ->
        try
        erlang:put({local, ?MODULE, 'N69220', loadedWith}, "findLoadedClass1"),
        try
            erlang:put({local, ?MODULE, 'N69220', myClass}, (erlang:get({This, '$class'})):findLoadedClass1(This, Name)),
            case (erlang:get({local, ?MODULE, 'N69220', myClass}) =:= undefined) of
                true ->
                try
                    erlang:put({local, ?MODULE, 'N69220', loadedWith}, "super.loadClass"),
                    NormalClass = 'ClassLoader':loadClass(This, Name, Resolve),
                    case (NormalClass =/= undefined) of
                        true ->
                        throw({'$return', NormalClass});
                        false -> ok
                    end
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                    case (fun(Target_N69640) -> (erlang:get({Target_N69640, '$class'})):contains(Target_N69640, erlang:get({'LogConfigTypeFactory':getInstance(), 'LOADER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N69699) -> (erlang:get({Target_N69699, '$class'})):putF(Target_N69699, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Failed Loaded Class: ", Name]), " with: "]), erlang:get({local, ?MODULE, 'N69220', loadedWith})]), This, erlang:get({This, 'LOAD_CLASS'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end
                end,
                erlang:put({local, ?MODULE, 'N69220', loadedWith}, "loadClassBytes"),
                ClassBytes = (erlang:get({This, '$class'})):loadClassBytesFromFile(This, Name),
                case (ClassBytes =:= undefined) of
                    true ->
                    erlang:error({'ClassNotFoundException', allbinary_java:string_concat(["Bytes not loaded for: ", Name])});
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N69220', myClass}, (erlang:get({This, '$class'})):defineClass(This, Name, ClassBytes, 0, array:size(ClassBytes))),
                case (erlang:get({local, ?MODULE, 'N69220', myClass}) =:= undefined) of
                    true ->
                    erlang:error({'ClassNotFoundException', allbinary_java:string_concat(["Class Not Defineable for: ", Name])});
                    false -> ok
                end,
                (fun(Target_N70414) -> (erlang:get({Target_N70414, '$class'})):put(Target_N70414, Name, erlang:get({local, ?MODULE, 'N69220', myClass})) end)(erlang:get(allbinary_java:static_key('AbeClassLoader', classes)));
                false ->
                case (fun(Target_N69347) -> (erlang:get({Target_N69347, '$class'})):contains(Target_N69347, erlang:get({'LogConfigTypeFactory':getInstance(), 'LOADER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69406) -> (erlang:get({Target_N69406, '$class'})):putF(Target_N69406, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Already Loaded: ", Name]), " with: "]), erlang:get({local, ?MODULE, 'N69220', loadedWith})]), This, erlang:get({This, 'LOAD_CLASS'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end,
            (erlang:get({This, '$class'})):resolveClass(This, erlang:get({local, ?MODULE, 'N69220', myClass})),
            throw({'$return', erlang:get({local, ?MODULE, 'N69220', myClass})})
        catch _:E_N70504 when E_N70504 =/= '$break', E_N70504 =/= '$continue', (not is_tuple(E_N70504) orelse element(1, E_N70504) =/= '$return') ->
            case (fun(Target_N70515) -> (erlang:get({Target_N70515, '$class'})):contains(Target_N70515, erlang:get({'LogConfigTypeFactory':getInstance(), 'LOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70574) -> (erlang:get({Target_N70574, '$class'})):put(Target_N70574, allbinary_java:string_concat(["Failure loading: ", Name]), "AbeClassLoader", erlang:get({This, 'LOAD_CLASS'}), E_N70504) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
oldLoadClass(This, Argument1, Argument2) ->
    'ClassLoader':oldLoadClass(This, Argument1, Argument2).

