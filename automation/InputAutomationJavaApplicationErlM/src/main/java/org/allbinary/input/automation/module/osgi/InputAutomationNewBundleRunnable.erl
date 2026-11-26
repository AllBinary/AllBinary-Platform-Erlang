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
% package org.allbinary.input.automation.module.osgi
% import java.io.File
% import java.io.FileFilter
% import java.io.FileInputStream
% import java.net.URL
% import java.util.HashMap
% import java.util.Set
% import java.util.jar.JarInputStream
% import java.util.jar.Manifest
% import org.osgi.framework.Bundle
% import org.osgi.framework.BundleContext
% import org.osgi.framework.Constants
% import bundle.input.automation.InputAutomationBundleActivator
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileWrapperUtil
% import org.allbinary.logic.io.file.directory.SubDirectory
% import org.allbinary.logic.io.file.filter.BasicFileFilterUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.RunnableInterface
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('InputAutomationNewBundleRunnable').
-allbinary_package('org.allbinary.input.automation.module.osgi').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RunnableInterface
-allbinary_implements(['RunnableInterface']).

static_init() ->
    erlang:put({?MODULE, 'FILE'}, "file:"),
    erlang:put({?MODULE, 'JAR_DIR_PROP'}, "org.knopflerfish.gosg.jars"),
    erlang:put({?MODULE, 'INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH'}, "ia/auto"),
    erlang:put({?MODULE, 'MODULES_START_LEVEL'}, 8),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, inputAutomationBundleActivator, undefined),
    allbinary_java:init_field(This, running, false),
    allbinary_java:init_field(This, fileBasicArrayList, undefined),
    ok.


new(InputAutomationBundleActivator) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InputAutomationBundleActivator),
    This.

'$init'(This, InputAutomationBundleActivator) ->
    init_fields(This),
        erlang:put({This, inputAutomationBundleActivator}, InputAutomationBundleActivator),
        erlang:put({This, fileBasicArrayList}, 'BasicArrayListD':new()).

% throws Exception
setThread(This, Thread) ->
        ok.

isRunning(This) ->
        erlang:get({This, running}).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running).

% throws Exception
updateModules(This) ->
        (fun(Target_N66836) -> (erlang:get({Target_N66836, '$class'})):putF(Target_N66836, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "updateModules") end)(erlang:get({This, logUtil})),
        List = (erlang:get({This, '$class'})):findNewModules(This),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N66825', bundle}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66825', bundle}, (erlang:get({This, '$class'})):install(This, (erlang:get({List, '$class'})):get(List, Index))),
            case (erlang:get({local, ?MODULE, 'N66825', bundle}) =/= undefined) of
                true ->
                (fun(Target_N67108) -> (erlang:get({Target_N67108, '$class'})):start(Target_N67108, erlang:get(allbinary_java:static_key('InputAutomationNewBundleRunnable', 'MODULES_START_LEVEL'))) end)(erlang:get({local, ?MODULE, 'N66825', bundle}));
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

% throws Exception
getAllJarSymbolicNameHashMap(This) ->
        (fun(Target_N67256) -> (erlang:get({Target_N67256, '$class'})):putF(Target_N67256, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getAllJarSymbolicNameHashMap") end)(erlang:get({This, logUtil})),
        HashMap = (fun(Target_N67323) -> (erlang:get({Target_N67323, '$class'})):createHashMap(Target_N67323) end)('StdUtil':getInstance()),
        JarFileBasicArrayList = (erlang:get({This, '$class'})):getJarModuleFileBasicArrayList(This),
        (fun(Target_N67411) -> (erlang:get({Target_N67411, '$class'})):putF(Target_N67411, allbinary_java:string_concat(["Jar Module Files: ", JarFileBasicArrayList]), This, "getAllJarSymbolicNameHashMap") end)(erlang:get({This, logUtil})),
        Size = (erlang:get({JarFileBasicArrayList, '$class'})):size(JarFileBasicArrayList),
        erlang:put({local, ?MODULE, 'N67245', file}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67245', file}, (erlang:get({JarFileBasicArrayList, '$class'})):get(JarFileBasicArrayList, Index)),
            case (not (fun(Target_N67602) -> (erlang:get({Target_N67602, '$class'})):isDirectory(Target_N67602) end)(erlang:get({local, ?MODULE, 'N67245', file}))) of
                true ->
                FileInputStream = 'FileInputStream':new(erlang:get({local, ?MODULE, 'N67245', file})),
                JarInputStream = 'JarInputStream':new(FileInputStream),
                Manifest = (erlang:get({JarInputStream, '$class'})):getManifest(JarInputStream),
                case (Manifest =:= undefined) of
                    true ->
                    ok;
                    false ->
                    SymbolicName = (fun(Target_N67823) -> (erlang:get({Target_N67823, '$class'})):getValue(Target_N67823, erlang:get(allbinary_java:static_key('Constants', 'BUNDLE_SYMBOLICNAME'))) end)((erlang:get({Manifest, '$class'})):getMainAttributes(Manifest)),
                    case (SymbolicName =/= undefined) of
                        true ->
                        (erlang:get({HashMap, '$class'})):put(HashMap, SymbolicName, 'URL':new(allbinary_java:string_concat([erlang:get(allbinary_java:static_key('InputAutomationNewBundleRunnable', 'FILE')), (fun(Target_N67962) -> (erlang:get({Target_N67962, '$class'})):getAbsolutePath(Target_N67962) end)(erlang:get({local, ?MODULE, 'N67245', file}))])));
                        false -> ok
                    end
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        HashMap.

getJarModuleFileBasicArrayList(This) ->
        (fun(Target_N68116) -> (erlang:get({Target_N68116, '$class'})):putF(Target_N68116, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getJarModuleFileBasicArrayList") end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N68105', baseJarPath}, 'System':getProperty(erlang:get(allbinary_java:static_key('InputAutomationNewBundleRunnable', 'JAR_DIR_PROP')))),
        case lists:prefix(erlang:get(allbinary_java:static_key('InputAutomationNewBundleRunnable', 'FILE')), erlang:get({local, ?MODULE, 'N68105', baseJarPath})) of
            true ->
            erlang:put({local, ?MODULE, 'N68105', baseJarPath}, string:slice(erlang:get({local, ?MODULE, 'N68105', baseJarPath}), (fun(Target_N68294) -> (erlang:get({Target_N68294, '$class'})):length(Target_N68294) end)(erlang:get(allbinary_java:static_key('InputAutomationNewBundleRunnable', 'FILE')))));
            false -> ok
        end,
        JarFileFilter = 'BasicFileFilterUtil':getInstance(".jar"),
        Path = allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N68105', baseJarPath}), erlang:get(allbinary_java:static_key('InputAutomationNewBundleRunnable', 'INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH'))]),
        (fun(Target_N68434) -> (erlang:get({Target_N68434, '$class'})):putF(Target_N68434, allbinary_java:string_concat(["Path: ", Path]), This, "getJarModuleFileBasicArrayList") end)(erlang:get({This, logUtil})),
        File = 'JavaFile':new(Path),
        (fun(Target_N68534) -> (erlang:get({Target_N68534, '$class'})):putF(Target_N68534, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["File: ", (erlang:get({File, '$class'})):getAbsolutePath(File)]), " isDirectory: "]), (erlang:get({File, '$class'})):isDirectory(File)]), This, "getJarModuleFileBasicArrayList") end)(erlang:get({This, logUtil})),
        (fun(Target_N68622) -> (erlang:get({Target_N68622, '$class'})):search(Target_N68622, JarFileFilter, 'FileWrapperUtil':wrapFile(File)) end)('SubDirectory':getInstance()).

% throws Exception
getInstalledJarSymbolicNameBasicArrayList(This) ->
        (fun(Target_N68718) -> (erlang:get({Target_N68718, '$class'})):putF(Target_N68718, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getInstalledJarSymbolicNameBasicArrayList") end)(erlang:get({This, logUtil})),
        Vector = 'BasicArrayListD':new(),
        BundleContext = 'InputAutomationBundleActivator':getBundleContext(),
        BundleArray = (erlang:get({BundleContext, '$class'})):getBundles(BundleContext),
        case (BundleArray =/= undefined) of
            true ->
            (fun(Target_N68924) -> (erlang:get({Target_N68924, '$class'})):putF(Target_N68924, allbinary_java:string_concat(["bundleArray: ", array:size(BundleArray)]), This, "getInputAutomationModuleServices") end)(erlang:get({This, logUtil})),
            lists:foreach(fun(Index) ->
                Bundle = array:get(Index, BundleArray),
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Bundle, '$class'})):getSymbolicName(Bundle))
            end, lists:seq(0, array:size(BundleArray) - 1));
            false -> ok
        end,
        Vector.

% throws Exception
isInstalled(This, SymbolicName) when (is_list(SymbolicName) orelse SymbolicName =:= undefined) ->
        try
        (fun(Target_N69206) -> (erlang:get({Target_N69206, '$class'})):putF(Target_N69206, allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'START'}), SymbolicName]), This, "isInstalled") end)(erlang:get({This, logUtil})),
        List = (erlang:get({This, '$class'})):getInstalledJarSymbolicNameBasicArrayList(This),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N69195', nextSymbolicName}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N69195', nextSymbolicName}, (erlang:get({List, '$class'})):get(List, Index)),
            case ((fun(Target_N69462) -> (erlang:get({Target_N69462, '$class'})):compareTo(Target_N69462, SymbolicName) end)(erlang:get({local, ?MODULE, 'N69195', nextSymbolicName})) =:= 0) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
findNewModules(This) ->
        (fun(Target_N69644) -> (erlang:get({Target_N69644, '$class'})):putF(Target_N69644, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "findNewModules") end)(erlang:get({This, logUtil})),
        Vector = 'BasicArrayListD':new(),
        HashMap = (erlang:get({This, '$class'})):getAllJarSymbolicNameHashMap(This),
        (fun(Target_N69773) -> (erlang:get({Target_N69773, '$class'})):putF(Target_N69773, allbinary_java:string_concat(["All: ", HashMap]), This, "findNewModules") end)(erlang:get({This, logUtil})),
        Set = (erlang:get({HashMap, '$class'})):keySet(HashMap),
        SymbolicNameArray = (erlang:get({Set, '$class'})):toArray(Set),
        Size = array:size(SymbolicNameArray),
        lists:foreach(fun(Index) ->
            SymbolicName = array:get(Index, SymbolicNameArray),
            case (not (erlang:get({This, '$class'})):isInstalled(This, SymbolicName)) of
                true ->
                (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({HashMap, '$class'})):get(HashMap, SymbolicName));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        Vector.

% throws Exception
install(This, Url) ->
        (fun(Target_N70241) -> (erlang:get({Target_N70241, '$class'})):putF(Target_N70241, (erlang:get({'CommonLabels':getInstance(), 'START'}) + Url), This, "install") end)(erlang:get({This, logUtil})),
        BundleContext = 'InputAutomationBundleActivator':getBundleContext(),
        (erlang:get({BundleContext, '$class'})):installBundle(BundleContext, (erlang:get({Url, '$class'})):toString(Url)).

run(This) ->
        try
            (fun(Target_N70462) -> (erlang:get({Target_N70462, '$class'})):putF(Target_N70462, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, true),
            TimeHelper = 'TimeDelayHelper':new(1000),
            try (fun Loop() -> case (erlang:get({This, '$class'})):isRunning(This) of true ->
                (erlang:get({TimeHelper, '$class'})):setStartTimeTNT(TimeHelper),
                (fun(Target_N70625) -> (erlang:get({Target_N70625, '$class'})):putF(Target_N70625, (erlang:get({'CommonLabels':getInstance(), 'ELAPSED'}) + (erlang:get({TimeHelper, '$class'})):getElapsedTNT(TimeHelper)), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
                (erlang:get({This, '$class'})):updateModules(This),
                throw('$break'),
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end,
            (fun(Target_N70755) -> (erlang:get({Target_N70755, '$class'})):putF(Target_N70755, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70834) -> (erlang:get({Target_N70834, '$class'})):put(Target_N70834, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

