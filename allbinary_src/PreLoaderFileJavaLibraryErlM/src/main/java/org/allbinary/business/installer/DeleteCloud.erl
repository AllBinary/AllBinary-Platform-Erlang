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
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.http.file.upload.FileUploadData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.AbIOSystem
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.directory.Directory
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList

-module('DeleteCloud').
-allbinary_package('org.allbinary.business.installer').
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

delete(This, PrePath, Current, Total) when (is_list(PrePath) orelse PrePath =:= undefined), is_integer(Current), is_integer(Total) ->
        try
        try
            case (fun(Target_N66000) -> (erlang:get({Target_N66000, '$class'})):isType(Target_N66000, "com.vobject.appengine.java.io") end)('AbIOSystem':getInstance()) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PrePath),
                Path = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                File = 'AbFile':createAbFileFromAbPath(Path),
                FileBasicArrayList = (fun(Target_N66324) -> (erlang:get({Target_N66324, '$class'})):search(Target_N66324, File, true) end)('Directory':getInstance()),
                Size = (erlang:get({FileBasicArrayList, '$class'})):size(FileBasicArrayList),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Searched: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Path, '$class'})):toFileSystemString(Path)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " BasicArrayList: "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Size),
                Portion = ((Size div Total) + 1),
                Start = (Portion * Current),
                erlang:put({local, ?MODULE, 'N65981', 'end'}, (Start + Portion)),
                case (erlang:get({local, ?MODULE, 'N65981', 'end'}) > Size) of
                    true ->
                    erlang:put({local, ?MODULE, 'N65981', 'end'}, Size);
                    false -> ok
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Section: "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Start),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " - "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({local, ?MODULE, 'N65981', 'end'})),
                (fun(Target_N66902) -> (erlang:get({Target_N66902, '$class'})):putF(Target_N66902, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "initialize()") end)(erlang:get({This, logUtil})),
                erlang:put({local, ?MODULE, 'N65981', nextFile}, undefined),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N65981', nextFile}, (erlang:get({FileBasicArrayList, '$class'})):get(FileBasicArrayList, Index)),
                    try
                        case ((fun(Target_N67054) -> (erlang:get({Target_N67054, '$class'})):indexOf(Target_N67054, erlang:get({'FileUploadData':getInstance(), 'FILE'})) end)((fun(Target_N67061) -> (erlang:get({Target_N67061, '$class'})):getPath(Target_N67061) end)(erlang:get({local, ?MODULE, 'N65981', nextFile}))) < 0) of
                            true ->
                            (fun(Target_N67118) -> (erlang:get({Target_N67118, '$class'})):delete(Target_N67118) end)(erlang:get({local, ?MODULE, 'N65981', nextFile}));
                            false -> ok
                        end
                    catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                        ok
                    end
                end, lists:seq(Start, erlang:get({local, ?MODULE, 'N65981', 'end'}) - 1)),
                (fun(Target_N67245) -> (erlang:get({Target_N67245, '$class'})):putF(Target_N67245, "Deleted Files From Cloud", This, "initialize()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', true})
        catch _:E_N67294 when E_N67294 =/= '$break', E_N67294 =/= '$continue', (not is_tuple(E_N67294) orelse element(1, E_N67294) =/= '$return') ->
            (fun(Target_N67305) -> (erlang:get({Target_N67305, '$class'})):put(Target_N67305, "Unable to copy installer files into cloud", This, "initialize()", E_N67294) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

