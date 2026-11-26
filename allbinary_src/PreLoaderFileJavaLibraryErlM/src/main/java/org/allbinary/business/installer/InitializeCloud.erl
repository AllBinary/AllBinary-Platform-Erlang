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
% package org.allbinary.business.installer
% import org.allbinary.globals.PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.AbIOSystem
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FileUtil
% import org.allbinary.logic.io.file.directory.Directory
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList

-module('InitializeCloud').
-allbinary_package('org.allbinary.business.installer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'CLOUD'}, "cloud/"),
    erlang:put({?MODULE, 'CLOUD_UPDATE'}, "cloudupdate/"),
    ok.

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

initialize(This, Cloud, OverwriteNewer, OverwriteAll, Current, Total) when (is_list(Cloud) orelse Cloud =:= undefined), is_boolean(OverwriteNewer), is_boolean(OverwriteAll), is_integer(Current), is_integer(Total) ->
        try
        try
            case (fun(Target_N66099) -> (erlang:get({Target_N66099, '$class'})):isType(Target_N66099, "com.vobject.appengine.java.io") end)('AbIOSystem':getInstance()) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Cloud),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PATH_GLOBALS':getInstance(), 'DATA_PATH'})),
                Path = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
                RealPath = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                File = 'AbFile':createAbFileFromAbPath(Path),
                FileBasicArrayList = (fun(Target_N66649) -> (erlang:get({Target_N66649, '$class'})):search(Target_N66649, File, true) end)('Directory':getInstance()),
                Size = (erlang:get({FileBasicArrayList, '$class'})):size(FileBasicArrayList),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Searched: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Path, '$class'})):toFileSystemString(Path)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " BasicArrayList: "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Size),
                Portion = ((Size div Total) + 1),
                Start = (Portion * Current),
                erlang:put({local, ?MODULE, 'N66080', 'end'}, (Start + Portion)),
                case (erlang:get({local, ?MODULE, 'N66080', 'end'}) > Size) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66080', 'end'}, Size);
                    false -> ok
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Section: "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Start),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " - "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({local, ?MODULE, 'N66080', 'end'})),
                (fun(Target_N67252) -> (erlang:get({Target_N67252, '$class'})):putF(Target_N67252, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "initialize()") end)(erlang:get({This, logUtil})),
                erlang:put({local, ?MODULE, 'N66080', nextFile}, undefined),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N66080', nextFile}, (erlang:get({FileBasicArrayList, '$class'})):get(FileBasicArrayList, Index)),
                    case (fun(Target_N67392) -> (erlang:get({Target_N67392, '$class'})):isDirectory(Target_N67392) end)(erlang:get({local, ?MODULE, 'N66080', nextFile})) of
                        true ->
                        ok;
                        false ->
                        (fun(Target_N67416) -> (erlang:get({Target_N67416, '$class'})):copyToCloud(Target_N67416, erlang:get({local, ?MODULE, 'N66080', nextFile}), Path, RealPath, Cloud, OverwriteNewer, OverwriteAll) end)('FileUtil':getInstance())
                    end
                end, lists:seq(Start, erlang:get({local, ?MODULE, 'N66080', 'end'}) - 1)),
                (fun(Target_N67571) -> (erlang:get({Target_N67571, '$class'})):putF(Target_N67571, "Copied Files To Cloud", This, "initialize()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67631) -> (erlang:get({Target_N67631, '$class'})):put(Target_N67631, "Unable to copy installer files into cloud", This, "initialize()", E) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

