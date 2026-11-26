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
% package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
% import java.io.ByteArrayInputStream
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FileUtil
% import org.allbinary.logic.io.file.directory.Directory
% import org.allbinary.logic.io.path.AbPath
% import org.apache.commons.fileupload.FileItem

-module('LogoImageFileUtil').
-allbinary_package('org.allbinary.logic.visual.transform.template.customizer.widgets.logo').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, directory}, 'Directory':getInstance()),
    allbinary_java:init_field(This, fileName, undefined),
    allbinary_java:init_field(This, imageFileAbPath, undefined),
    ok.


new(ImageAbPath, ImageFile) when (is_list(ImageFile) orelse ImageFile =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageAbPath, ImageFile),
    This.

'$init'(This, ImageAbPath, ImageFile) when (is_list(ImageFile) orelse ImageFile =:= undefined) ->
    init_fields(This),
        erlang:put({This, fileName}, ImageFile),
        erlang:put({This, imageFileAbPath}, ImageAbPath).

% throws Exception
saveFiles(This, FileItem) ->
        case (erlang:get({This, fileName}) =:= undefined) of
            true ->
            erlang:error({'Exception', "Image File Name Was Null"});
            false -> ok
        end,
        case (not (fun(Target_N66122) -> (erlang:get({Target_N66122, '$class'})):create(Target_N66122, erlang:get({This, imageFileAbPath})) end)(erlang:get({This, directory}))) of
            true ->
            erlang:error({'Exception', "Unable to save file to non creatable directory"});
            false -> ok
        end,
        OriginalImageFile = 'AbFile':createAbFile(allbinary_java:string_concat([(fun(Target_N66226) -> (erlang:get({Target_N66226, '$class'})):toString(Target_N66226) end)(erlang:get({This, imageFileAbPath})), erlang:get({This, fileName})])),
        (erlang:get({OriginalImageFile, '$class'})):createNewFile(OriginalImageFile),
        (fun(Target_N66298) -> (erlang:get({Target_N66298, '$class'})):write(Target_N66298, 'ByteArrayInputStream':new((erlang:get({FileItem, '$class'})):get(FileItem)), OriginalImageFile) end)('FileUtil':getInstance()).

