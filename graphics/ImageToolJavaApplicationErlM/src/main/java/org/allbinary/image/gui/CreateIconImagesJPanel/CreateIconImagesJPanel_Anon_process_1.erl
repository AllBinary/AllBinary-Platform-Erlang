% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.image.gui.CreateIconImagesJPanel
% import java.awt.image.BufferedImage
% import java.awt.image.Raster
% import java.io.File
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.image.ImagePersistanceUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JPanel
% import org.allbinary.image.gui.CreateIconImagesJPanel

-module('CreateIconImagesJPanel_Anon_process_1').
-allbinary_package('org.allbinary.image.gui.CreateIconImagesJPanel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Thread']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Thread', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'Thread':'$init'(This),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

run(This) ->
        LogUtil = 'LogUtil':getInstance(),
        try
            ImageUtil = 'ImageUtil':getInstance(),
            StringMaker = 'StringMaker':new(),
            ImageProcessorInput = (fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):getImageProcessorInput(Target_N66369) end)(erlang:get({This, jouter})),
            Files = (erlang:get({ImageProcessorInput, '$class'})):getFiles(ImageProcessorInput),
            IconWidthList = 'BasicArrayListD':new(),
            IconHeightList = 'BasicArrayListD':new(),
            (erlang:get({IconWidthList, '$class'})):add(IconWidthList, 864),
            (erlang:get({IconHeightList, '$class'})):add(IconHeightList, 864),
            ANDROID = "android-icon-",
            IOS = "ios-icon-",
            Size = (erlang:get({IconWidthList, '$class'})):size(IconWidthList),
            erlang:put({local, ?MODULE, 'N66189', width}, 0),
            erlang:put({local, ?MODULE, 'N66189', height}, 0),
            lists:foreach(fun(Index2) ->
                erlang:put({local, ?MODULE, 'N66189', width}, (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):intValue(Target_N66807) end)(((erlang:get({IconWidthList, '$class'})):get(IconWidthList, Index2)))),
                erlang:put({local, ?MODULE, 'N66189', height}, (fun(Target_N66875) -> (erlang:get({Target_N66875, '$class'})):intValue(Target_N66875) end)(((erlang:get({IconHeightList, '$class'})):get(IconHeightList, Index2)))),
                GeneratedBufferedImageArray = (erlang:get({ImageUtil, '$class'})):createBufferedImage3(ImageUtil, (erlang:get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput), erlang:get({local, ?MODULE, 'N66189', width}), erlang:get({local, ?MODULE, 'N66189', height}), true),
                ImagePersistanceUtil = 'ImagePersistanceUtil':getInstance(),
                lists:foreach(fun(Index) ->
                    FilePath = (fun(Target_N67091) -> (erlang:get({Target_N67091, '$class'})):getAbsolutePath(Target_N67091) end)(array:get(Index, Files)),
                    EndIndex = allbinary_java:last_index_of(FilePath, $\\),
                    Path = string:slice(FilePath, 0, ((EndIndex + 1)) - (0)),
                    (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                    (fun(Target_N67308) -> (erlang:get({Target_N67308, '$class'})):append(Target_N67308, erlang:get({'CanvasStrings':getInstance(), '_PNG'})) end)((fun(Target_N67315) -> (erlang:get({Target_N67315, '$class'})):appendint(Target_N67315, erlang:get({local, ?MODULE, 'N66189', width})) end)((fun(Target_N67322) -> (erlang:get({Target_N67322, '$class'})):append(Target_N67322, ANDROID) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, Path)))),
                    erlang:put({local, ?MODULE, 'N66189', newFilePath}, (erlang:get({StringMaker, '$class'})):toString(StringMaker)),
                    (erlang:get({ImagePersistanceUtil, '$class'})):saveWithBatik(ImagePersistanceUtil, 'AbFile':createAbFile(erlang:get({local, ?MODULE, 'N66189', newFilePath})), array:get(Index, GeneratedBufferedImageArray)),
                    (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                    (fun(Target_N67568) -> (erlang:get({Target_N67568, '$class'})):append(Target_N67568, erlang:get({'CanvasStrings':getInstance(), '_PNG'})) end)((fun(Target_N67575) -> (erlang:get({Target_N67575, '$class'})):appendint(Target_N67575, erlang:get({local, ?MODULE, 'N66189', width})) end)((fun(Target_N67582) -> (erlang:get({Target_N67582, '$class'})):append(Target_N67582, IOS) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, Path)))),
                    erlang:put({local, ?MODULE, 'N66189', newFilePath}, (erlang:get({StringMaker, '$class'})):toString(StringMaker)),
                    (erlang:get({ImagePersistanceUtil, '$class'})):saveWithBatik(ImagePersistanceUtil, 'AbFile':createAbFile(erlang:get({local, ?MODULE, 'N66189', newFilePath})), array:get(Index, GeneratedBufferedImageArray))
                end, lists:seq(0, array:size(GeneratedBufferedImageArray) - 1))
            end, lists:seq(0, Size - 1)),
            (fun(Target_N67915) -> (erlang:get({Target_N67915, '$class'})):repaint(Target_N67915) end)((fun(Target_N67922) -> (erlang:get({Target_N67922, '$class'})):getParent(Target_N67922) end)(erlang:get({This, jouter})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({erlang:get({This, jouter}), commonStrings}), 'RUN'}), E)
        end.

