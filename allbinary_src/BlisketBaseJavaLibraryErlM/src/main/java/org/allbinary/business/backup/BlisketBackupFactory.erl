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
% package org.allbinary.business.backup
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity
% import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory
% import org.allbinary.globals.PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.directory.Directory
% import org.allbinary.logic.io.file.zip.ZipFileUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('BlisketBackupFactory').
-allbinary_package('org.allbinary.business.backup').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BlisketBackupFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, directory}, 'Directory':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('BlisketBackupFactory', instance)).

% throws Exception
getFileBasicArrayList(This, PathString) when (is_list(PathString) orelse PathString =:= undefined) ->
        Path = 'AbPath':new(PathString, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
        File = 'AbFile':createAbFileFromAbPath(Path),
        (fun(Target_N66556) -> (erlang:get({Target_N66556, '$class'})):search(Target_N66556, File, true) end)(erlang:get({This, directory})).

backup(This) ->
        try
            (fun(Target_N66663) -> (erlang:get({Target_N66663, '$class'})):putF(Target_N66663, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "backup()") end)(erlang:get({This, logUtil})),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PATH_GLOBALS':getInstance(), 'BACKUP_PATH'})),
            BackupPath = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            Path = 'AbPath':new(BackupPath, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
            FileBasicArrayList = (erlang:get({This, '$class'})):getFileBasicArrayList(This, BackupPath),
            (erlang:get({This, '$class'})):backup(This, FileBasicArrayList, allbinary_java:string_concat([(erlang:get({Path, '$class'})):toFileSystemString(Path), "backup.zip"]))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67064) -> (erlang:get({Target_N67064, '$class'})):put(Target_N67064, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}))
        end.

backupViews(This) ->
        try
            (fun(Target_N67179) -> (erlang:get({Target_N67179, '$class'})):putF(Target_N67179, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "backupViews()") end)(erlang:get({This, logUtil})),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PATH_GLOBALS':getInstance(), 'BACKUP_PATH'})),
            BackupPath = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            Path = 'AbPath':new(BackupPath, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
            FileBasicArrayList = 'BasicArrayListD':new(),
            StoreFrontsEntity = (fun(Target_N67550) -> (erlang:get({Target_N67550, '$class'})):getStoreFrontsEntityInstance(Target_N67550) end)('StoreFrontsEntityFactory':getInstance()),
            StoreFrontNamesBasicArrayList = (erlang:get({StoreFrontsEntity, '$class'})):getStoreFrontNames(StoreFrontsEntity),
            Size = (erlang:get({StoreFrontNamesBasicArrayList, '$class'})):size(StoreFrontNamesBasicArrayList),
            erlang:put({local, ?MODULE, 'N67160', nextStore}, undefined),
            erlang:put({local, ?MODULE, 'N67160', viewsPath}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N67160', nextStore}, (erlang:get({StoreFrontNamesBasicArrayList, '$class'})):get(StoreFrontNamesBasicArrayList, Index)),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PATH_GLOBALS':getInstance(), 'VIEWS_PATH'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N67160', nextStore})),
                erlang:put({local, ?MODULE, 'N67160', viewsPath}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Backup Store Views: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N67160', nextStore})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " from: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N67160', viewsPath})),
                'PreLogUtil':put((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "backupViews()"),
                (erlang:get({FileBasicArrayList, '$class'})):addAllList(FileBasicArrayList, (erlang:get({This, '$class'})):getFileBasicArrayList(This, erlang:get({local, ?MODULE, 'N67160', viewsPath})))
            end, lists:seq(0, Size - 1)),
            (erlang:get({This, '$class'})):backup(This, FileBasicArrayList, allbinary_java:string_concat([(erlang:get({Path, '$class'})):toFileSystemString(Path), "backupViews.zip"]))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68387) -> (erlang:get({Target_N68387, '$class'})):put(Target_N68387, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backupViews()", E) end)(erlang:get({This, logUtil}))
        end.

backupResources(This) ->
        try
            (fun(Target_N68502) -> (erlang:get({Target_N68502, '$class'})):putF(Target_N68502, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "backupResources()") end)(erlang:get({This, logUtil})),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PATH_GLOBALS':getInstance(), 'BACKUP_PATH'})),
            BackupPath = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            Path = 'AbPath':new(BackupPath, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
            FileBasicArrayList = 'BasicArrayListD':new(),
            StoreFrontsEntity = (fun(Target_N68873) -> (erlang:get({Target_N68873, '$class'})):getStoreFrontsEntityInstance(Target_N68873) end)('StoreFrontsEntityFactory':getInstance()),
            StoreFrontNamesBasicArrayList = (erlang:get({StoreFrontsEntity, '$class'})):getStoreFrontNames(StoreFrontsEntity),
            Size = (erlang:get({StoreFrontNamesBasicArrayList, '$class'})):size(StoreFrontNamesBasicArrayList),
            erlang:put({local, ?MODULE, 'N68483', nextStore}, undefined),
            erlang:put({local, ?MODULE, 'N68483', storeFrontInterface}, undefined),
            erlang:put({local, ?MODULE, 'N68483', resourcesPath}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N68483', nextStore}, (erlang:get({StoreFrontNamesBasicArrayList, '$class'})):get(StoreFrontNamesBasicArrayList, Index)),
                erlang:put({local, ?MODULE, 'N68483', storeFrontInterface}, (erlang:get({StoreFrontsEntity, '$class'})):getStoreFrontInterface(StoreFrontsEntity, erlang:get({local, ?MODULE, 'N68483', nextStore}))),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69304) -> (erlang:get({Target_N69304, '$class'})):getCurrentHostNamePath(Target_N69304) end)(erlang:get({local, ?MODULE, 'N68483', storeFrontInterface}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69343) -> (erlang:get({Target_N69343, '$class'})):getCategoryPath(Target_N69343) end)(erlang:get({local, ?MODULE, 'N68483', storeFrontInterface}))),
                erlang:put({local, ?MODULE, 'N68483', resourcesPath}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Backup Store Resrouces: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N68483', nextStore})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " from: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N68483', resourcesPath})),
                'PreLogUtil':put((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "backupResources()"),
                (erlang:get({FileBasicArrayList, '$class'})):addAllList(FileBasicArrayList, (erlang:get({This, '$class'})):getFileBasicArrayList(This, erlang:get({local, ?MODULE, 'N68483', resourcesPath})))
            end, lists:seq(0, Size - 1)),
            (erlang:get({This, '$class'})):backup(This, FileBasicArrayList, allbinary_java:string_concat([(erlang:get({Path, '$class'})):toFileSystemString(Path), "backupResources.zip"]))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69781) -> (erlang:get({Target_N69781, '$class'})):put(Target_N69781, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backupResources()", E) end)(erlang:get({This, logUtil}))
        end.

backupJsps(This) ->
        try
            (fun(Target_N69896) -> (erlang:get({Target_N69896, '$class'})):putF(Target_N69896, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "backupJsps()") end)(erlang:get({This, logUtil})),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PATH_GLOBALS':getInstance(), 'BACKUP_PATH'})),
            BackupPath = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            Path = 'AbPath':new(BackupPath, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
            FileBasicArrayList = 'BasicArrayListD':new(),
            StoreFrontsEntity = (fun(Target_N70267) -> (erlang:get({Target_N70267, '$class'})):getStoreFrontsEntityInstance(Target_N70267) end)('StoreFrontsEntityFactory':getInstance()),
            StoreFrontNamesBasicArrayList = (erlang:get({StoreFrontsEntity, '$class'})):getStoreFrontNames(StoreFrontsEntity),
            Size = (erlang:get({StoreFrontNamesBasicArrayList, '$class'})):size(StoreFrontNamesBasicArrayList),
            erlang:put({local, ?MODULE, 'N69877', nextStore}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N69877', nextStore}, (erlang:get({StoreFrontNamesBasicArrayList, '$class'})):get(StoreFrontNamesBasicArrayList, Index)),
                'PreLogUtil':put(allbinary_java:string_concat(["Backup Store Jsps: ", erlang:get({local, ?MODULE, 'N69877', nextStore})]), This, "backupJsps()"),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N69877', nextStore})),
                (erlang:get({FileBasicArrayList, '$class'})):addAllList(FileBasicArrayList, (erlang:get({This, '$class'})):getFileBasicArrayList(This, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)))
            end, lists:seq(0, Size - 1)),
            (erlang:get({This, '$class'})):backup(This, FileBasicArrayList, allbinary_java:string_concat([(erlang:get({Path, '$class'})):toFileSystemString(Path), "backupJsps.zip"]))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70847) -> (erlang:get({Target_N70847, '$class'})):put(Target_N70847, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backupJsps()", E) end)(erlang:get({This, logUtil}))
        end.

backup(This, FileBasicArrayList, ZipFile) when (is_list(ZipFile) orelse ZipFile =:= undefined) ->
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "ZipFile: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ZipFile),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " BasicArrayList: "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({FileBasicArrayList, '$class'})):size(FileBasicArrayList)),
            'PreLogUtil':put(allbinary_java:string_concat(["Creating Backup Zip File: ", (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)]), This, "backup()"),
            (fun(Target_N71234) -> (erlang:get({Target_N71234, '$class'})):create(Target_N71234, ZipFile, FileBasicArrayList) end)('ZipFileUtil':getInstance()),
            (fun(Target_N71281) -> (erlang:get({Target_N71281, '$class'})):putF(Target_N71281, "Created Backup Zip File", This, "backup()") end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71330) -> (erlang:get({Target_N71330, '$class'})):put(Target_N71330, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "backup()", E) end)(erlang:get({This, logUtil}))
        end.

