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
    put({?MODULE, classes}, (fun(Target_N66195) -> (get({Target_N66195, '$class'})):createHashMap(Target_N66195) end)('StdUtil':getInstance())),
    put({?MODULE, 'PATH'}, undefined),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, abCryptUtil}, 'AbCryptUtil':getInstance()),
    put({This, 'LOAD_CLASS'}, "loadClass"),
    put({This, 'ENCRYPTED_EXTENSION'}, allbinary_java:string_concat([get({'AbPathData':getInstance(), 'EXTENSION_SEP'}), "abc"])),
    allbinary_java:init_field(This, key, undefined),
    ok.


new(Parent, Key) when (is_list(Key) orelse Key =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Parent, Key),
    This.

'$init'(This, Parent, Key) when (is_list(Key) orelse Key =:= undefined) ->
        'ClassLoader':'$init'(This, Parent),
        init_fields(This),
        put({This, key}, Key),
        put(allbinary_java:static_key('AbeClassLoader', 'PATH'), allbinary_java:string_concat(['URLGLOBALS':getWebappPath(), "WEB-INF/classes/"])).

findLoadedClass1(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N66540) -> (get({Target_N66540, '$class'})):get(Target_N66540, Name) end)(get(allbinary_java:static_key('AbeClassLoader', classes)));
findLoadedClass1(This, Argument1) ->
    'ClassLoader':findLoadedClass1(This, Argument1).

% throws ClassNotFoundException
loadClass(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (get({This, '$class'})):loadClass(This, Name, false);
loadClass(This, Argument1) ->
    'ClassLoader':loadClass(This, Argument1).

% throws ClassNotFoundException
loadClass(This, Name, Resolve) when (is_list(Name) orelse Name =:= undefined), is_boolean(Resolve) ->
        try
        put({local, loadedWith}, "findLoadedClass1"),
        LogBuffer = 'LogBuffer':new(),
        try
            put({local, myClass}, (get({This, '$class'})):findLoadedClass1(This, Name)),
            case (get({local, myClass}) =:= undefined) of
                true ->
                try
                    put({local, loadedWith}, "super.loadClass"),
                    NormalClass = 'ClassLoader':loadClass(This, Name, Resolve),
                    case (NormalClass =/= undefined) of
                        true ->
                        throw({'$return', NormalClass});
                        false -> ok
                    end
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                    (get({LogBuffer, '$class'})):add(LogBuffer, 'LogFactory':getInstance(allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Failed to Load Class: ", Name]), "\nwith: "]), get({local, loadedWith})]), This, get({This, 'LOAD_CLASS'}), E))
                end,
                ClassBytes = (get({This, '$class'})):loadClassBytesFromFile(This, Name),
                case (ClassBytes =:= undefined) of
                    true ->
                    erlang:error({'ClassNotFoundException', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["My Bytes not loaded for: ", Name]), "\nwith: "]), "loadClassBytes"])});
                    false -> ok
                end,
                put({local, myClass}, (get({This, '$class'})):defineClass(This, Name, ClassBytes, 0, array:size(ClassBytes))),
                case (get({local, myClass}) =:= undefined) of
                    true ->
                    erlang:error({'ClassNotFoundException', allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["My Class Not Defineable for: ", Name]), "\nwith: "]), "loadClassBytes"])});
                    false -> ok
                end,
                (fun(Target_N67798) -> (get({Target_N67798, '$class'})):put(Target_N67798, Name, get({local, myClass})) end)(get(allbinary_java:static_key('AbeClassLoader', classes)));
                false ->
                (get({LogBuffer, '$class'})):add(LogBuffer, 'LogFactory':getInstanceF(allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Already Loaded: ", Name]), "\nwith: "]), get({local, loadedWith})]), This, get({This, 'LOAD_CLASS'})))
            end,
            (get({This, '$class'})):resolveClass(This, get({local, myClass})),
            throw({'$return', get({local, myClass})})
        catch _:E_N67888 when E_N67888 =/= '$break', E_N67888 =/= '$continue', (not is_tuple(E_N67888) orelse element(1, E_N67888) =/= '$return') ->
            case (fun(Target_N67899) -> (get({Target_N67899, '$class'})):contains(Target_N67899, get({'LogConfigTypeFactory':getInstance(), 'LOADERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({LogBuffer, '$class'})):logAll(LogBuffer),
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Failure loading: ", Name]), "\nwith: "]), get({local, loadedWith})]), This, get({This, 'LOAD_CLASS'}), E_N67888);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
loadClass(This, Argument1, Argument2) ->
    'ClassLoader':loadClass(This, Argument1, Argument2).

loadClassBytesFromFile(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        put({local, in}, undefined),
        put({local, cname}, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        try
            put({local, cname}, allbinary_java:string_concat([allbinary_java:string_concat([get(allbinary_java:static_key('AbeClassLoader', 'PATH')), (get({Name, '$class'})):replace(Name, $., get({'AbPathData':getInstance(), 'SEPARATORCHAR'}))]), get({This, 'ENCRYPTED_EXTENSION'})])),
            put({local, in}, 'FileInputStream':new(get({local, cname}))),
            Decrypted = (get({get({This, abCryptUtil}), '$class'})):decrypt(get({This, abCryptUtil}), get({local, in}), get({This, key})),
            throw({'$return', Decrypted})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68517) -> (get({Target_N68517, '$class'})):contains(Target_N68517, get({'LogConfigTypeFactory':getInstance(), 'LOADERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["(Before LogBuffer Output) Failure loading Encrypted: ", Name]), " File: "]), get({local, cname})]), "AbeClassLoader", "loadClassBytes", E);
                false -> ok
            end,
            (fun(Target_N68660) -> (get({Target_N68660, '$class'})):close(Target_N68660, get({local, in})) end)('StreamUtil':getInstance())
        end,
        undefined
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
loadClassBytesFromFile(This, Argument1) ->
    'ClassLoader':loadClassBytesFromFile(This, Argument1).

% throws ClassNotFoundException
oldLoadClass(This, Name, Resolve) when (is_list(Name) orelse Name =:= undefined), is_boolean(Resolve) ->
        try
        put({local, loadedWith}, "findLoadedClass1"),
        try
            put({local, myClass}, (get({This, '$class'})):findLoadedClass1(This, Name)),
            case (get({local, myClass}) =:= undefined) of
                true ->
                try
                    put({local, loadedWith}, "super.loadClass"),
                    NormalClass = 'ClassLoader':loadClass(This, Name, Resolve),
                    case (NormalClass =/= undefined) of
                        true ->
                        throw({'$return', NormalClass});
                        false -> ok
                    end
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                    case (fun(Target_N69640) -> (get({Target_N69640, '$class'})):contains(Target_N69640, get({'LogConfigTypeFactory':getInstance(), 'LOADER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Failed Loaded Class: ", Name]), " with: "]), get({local, loadedWith})]), This, get({This, 'LOAD_CLASS'}));
                        false -> ok
                    end
                end,
                put({local, loadedWith}, "loadClassBytes"),
                ClassBytes = (get({This, '$class'})):loadClassBytesFromFile(This, Name),
                case (ClassBytes =:= undefined) of
                    true ->
                    erlang:error({'ClassNotFoundException', allbinary_java:string_concat(["Bytes not loaded for: ", Name])});
                    false -> ok
                end,
                put({local, myClass}, (get({This, '$class'})):defineClass(This, Name, ClassBytes, 0, array:size(ClassBytes))),
                case (get({local, myClass}) =:= undefined) of
                    true ->
                    erlang:error({'ClassNotFoundException', allbinary_java:string_concat(["Class Not Defineable for: ", Name])});
                    false -> ok
                end,
                (fun(Target_N70414) -> (get({Target_N70414, '$class'})):put(Target_N70414, Name, get({local, myClass})) end)(get(allbinary_java:static_key('AbeClassLoader', classes)));
                false ->
                case (fun(Target_N69347) -> (get({Target_N69347, '$class'})):contains(Target_N69347, get({'LogConfigTypeFactory':getInstance(), 'LOADER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Already Loaded: ", Name]), " with: "]), get({local, loadedWith})]), This, get({This, 'LOAD_CLASS'}));
                    false -> ok
                end
            end,
            (get({This, '$class'})):resolveClass(This, get({local, myClass})),
            throw({'$return', get({local, myClass})})
        catch _:E_N70504 when E_N70504 =/= '$break', E_N70504 =/= '$continue', (not is_tuple(E_N70504) orelse element(1, E_N70504) =/= '$return') ->
            case (fun(Target_N70515) -> (get({Target_N70515, '$class'})):contains(Target_N70515, get({'LogConfigTypeFactory':getInstance(), 'LOADERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat(["Failure loading: ", Name]), "AbeClassLoader", get({This, 'LOAD_CLASS'}), E_N70504);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
oldLoadClass(This, Argument1, Argument2) ->
    'ClassLoader':oldLoadClass(This, Argument1, Argument2).

