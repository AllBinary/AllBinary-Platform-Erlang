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
% package views.admin.inventory
% import java.io.ByteArrayInputStream
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.item.ItemInterface
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FileUtil
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.media.MediaData
% import org.allbinary.logic.visual.media.MediaTypeData
% import org.allbinary.logic.visual.media.MediaUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InventoryUploadMediaUtil').
-allbinary_package('views.admin.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, mediaUtil}, 'MediaUtil':getInstance()),
    erlang:put({This, 'LARGEWIDTH'}, 1024),
    erlang:put({This, 'LARGEHEIGHT'}, 1024),
    erlang:put({This, 'MEDIUMWIDTH'}, 256),
    erlang:put({This, 'MEDIUMHEIGHT'}, 256),
    erlang:put({This, 'SMALLWIDTH'}, 128),
    erlang:put({This, 'SMALLHEIGHT'}, 128),
    erlang:put({This, 'SMALL'}, "Small"),
    erlang:put({This, 'MEDIUM'}, "Medium"),
    erlang:put({This, 'LARGE'}, "Large"),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    allbinary_java:init_field(This, itemInterface, undefined),
    ok.


new(StoreFrontInterface, ItemInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFrontInterface, ItemInterface),
    This.

'$init'(This, StoreFrontInterface, ItemInterface) ->
    init_fields(This),
        erlang:put({This, storeFrontInterface}, StoreFrontInterface),
        erlang:put({This, itemInterface}, ItemInterface).

% throws Exception
saveFiles(This, ByteArray, FileName, MediaData) when (is_tuple(ByteArray) orelse ByteArray =:= undefined), (is_list(FileName) orelse FileName =:= undefined) ->
        case (fun(Target_N66790) -> (erlang:get({Target_N66790, '$class'})):contains(Target_N66790, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66849) -> (erlang:get({Target_N66849, '$class'})):putF(Target_N66849, allbinary_java:string_concat(["Start FileName: ", FileName]), This, "saveFiles()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        case (fun(Target_N66902) -> (erlang:get({Target_N66902, '$class'})):isEmpty(Target_N66902, FileName) end)('StringValidationUtil':getInstance()) of
            true ->
            erlang:error({'Exception', "Image File Name Was Null"});
            false -> ok
        end,
        FileUtil = 'FileUtil':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67109) -> (erlang:get({Target_N67109, '$class'})):getCurrentHostNamePath(Target_N67109) end)(erlang:get({This, storeFrontInterface}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67151) -> (erlang:get({Target_N67151, '$class'})):getCategory(Target_N67151) end)(erlang:get({This, itemInterface}))),
        FullPath = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
        ImageDirectoryFile = 'AbFile':createAbFile(FullPath),
        case (not (erlang:get({ImageDirectoryFile, '$class'})):isDirectory(ImageDirectoryFile)) of
            true ->
            erlang:error({'Exception', "Unable to save file to non existant directory"});
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, FullPath),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, FileName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({MediaData, '$class'})):getName(MediaData)),
        OriginalImageFile = 'AbFile':createAbFile((erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        case (fun(Target_N67585) -> (erlang:get({Target_N67585, '$class'})):contains(Target_N67585, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67644) -> (erlang:get({Target_N67644, '$class'})):putF(Target_N67644, allbinary_java:string_concat(["Saving Original Image: ", OriginalImageFile]), This, "saveFiles()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({OriginalImageFile, '$class'})):createNewFile(OriginalImageFile),
        (erlang:get({FileUtil, '$class'})):write(FileUtil, 'ByteArrayInputStream':new(ByteArray), OriginalImageFile),
        UploadMedia = 'UploadMediaSingleton':getInstance(),
        IsMediaSupported = ((erlang:get({UploadMedia, '$class'})):isWriterSupported(UploadMedia, (erlang:get({MediaData, '$class'})):getName(MediaData)) orelse (erlang:get({UploadMedia, '$class'})):isReaderSupported(UploadMedia, (erlang:get({MediaData, '$class'})):getName(MediaData))),
        case (fun(Target_N67916) -> (erlang:get({Target_N67916, '$class'})):contains(Target_N67916, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Is Image Type: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({MediaData, '$class'})):getName(MediaData)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " supported: "),
            (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, IsMediaSupported),
            (fun(Target_N68142) -> (erlang:get({Target_N68142, '$class'})):putF(Target_N68142, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "saveFiles()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        DefaultMediaData = 'MediaData':getDefault(),
        (erlang:get({This, '$class'})):setFileNames(This, FileName),
        case IsMediaSupported of
            true ->
            IsMediaResizable = (erlang:get({UploadMedia, '$class'})):isWriterMedia(UploadMedia, (erlang:get({MediaData, '$class'})):getName(MediaData), erlang:get({'MediaTypeData':getInstance(), 'RESIZABLE_MEDIA'})),
            case (fun(Target_N68361) -> (erlang:get({Target_N68361, '$class'})):contains(Target_N68361, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Is "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({MediaData, '$class'})):toString(MediaData)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Image Resize Supported:"),
                (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({UploadMedia, '$class'})):isSupported(UploadMedia, (erlang:get({MediaData, '$class'})):getName(MediaData))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " WriterMedia: "),
                (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, IsMediaResizable),
                (fun(Target_N68672) -> (erlang:get({Target_N68672, '$class'})):putF(Target_N68672, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "saveFiles()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case IsMediaResizable of
                true ->
                case (fun(Target_N69996) -> (erlang:get({Target_N69996, '$class'})):contains(Target_N69996, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70055) -> (erlang:get({Target_N70055, '$class'})):putF(Target_N70055, allbinary_java:string_concat(["Saving Small Image: ", (fun(Target_N70083) -> (erlang:get({Target_N70083, '$class'})):getSmallImage(Target_N70083) end)(erlang:get({This, itemInterface}))]), This, "saveFiles()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (fun(Target_N70119) -> (erlang:get({Target_N70119, '$class'})):saveImageFile(Target_N70119, OriginalImageFile, (fun(Target_N70147) -> (erlang:get({Target_N70147, '$class'})):getSmallImage(Target_N70147) end)(erlang:get({This, itemInterface})), FullPath, MediaData, erlang:get({This, 'SMALLWIDTH'}), erlang:get({This, 'SMALLHEIGHT'})) end)(erlang:get({This, mediaUtil})),
                (fun(Target_N70210) -> (erlang:get({Target_N70210, '$class'})):saveImageFile(Target_N70210, OriginalImageFile, (fun(Target_N70238) -> (erlang:get({Target_N70238, '$class'})):getMediumImage(Target_N70238) end)(erlang:get({This, itemInterface})), FullPath, MediaData, erlang:get({This, 'MEDIUMWIDTH'}), erlang:get({This, 'MEDIUMHEIGHT'})) end)(erlang:get({This, mediaUtil})),
                (fun(Target_N70301) -> (erlang:get({Target_N70301, '$class'})):saveImageFile(Target_N70301, OriginalImageFile, (fun(Target_N70329) -> (erlang:get({Target_N70329, '$class'})):getLargeImage(Target_N70329) end)(erlang:get({This, itemInterface})), FullPath, MediaData, erlang:get({This, 'LARGEWIDTH'}), erlang:get({This, 'LARGEHEIGHT'})) end)(erlang:get({This, mediaUtil}));
                false ->
                IsConvertable = (erlang:get({MediaData, '$class'})):isConvertableTo(MediaData, DefaultMediaData),
                case (fun(Target_N68794) -> (erlang:get({Target_N68794, '$class'})):contains(Target_N68794, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Converting: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({DefaultMediaData, '$class'})):getName(DefaultMediaData)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " into "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({MediaData, '$class'})):getName(MediaData)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " if Convertable is it: "),
                    (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, IsConvertable),
                    (fun(Target_N69086) -> (erlang:get({Target_N69086, '$class'})):putF(Target_N69086, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "saveFiles()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                case IsConvertable of
                    true ->
                    case (fun(Target_N69590) -> (erlang:get({Target_N69590, '$class'})):contains(Target_N69590, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N69649) -> (erlang:get({Target_N69649, '$class'})):putF(Target_N69649, allbinary_java:string_concat(["Saving Small Image: ", (fun(Target_N69677) -> (erlang:get({Target_N69677, '$class'})):getSmallImage(Target_N69677) end)(erlang:get({This, itemInterface}))]), This, "saveFiles()") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    (fun(Target_N69713) -> (erlang:get({Target_N69713, '$class'})):saveImageFile(Target_N69713, OriginalImageFile, (fun(Target_N69741) -> (erlang:get({Target_N69741, '$class'})):getSmallImage(Target_N69741) end)(erlang:get({This, itemInterface})), FullPath, DefaultMediaData, erlang:get({This, 'SMALLWIDTH'}), erlang:get({This, 'SMALLHEIGHT'})) end)(erlang:get({This, mediaUtil})),
                    (fun(Target_N69804) -> (erlang:get({Target_N69804, '$class'})):saveImageFile(Target_N69804, OriginalImageFile, (fun(Target_N69832) -> (erlang:get({Target_N69832, '$class'})):getMediumImage(Target_N69832) end)(erlang:get({This, itemInterface})), FullPath, DefaultMediaData, erlang:get({This, 'MEDIUMWIDTH'}), erlang:get({This, 'MEDIUMHEIGHT'})) end)(erlang:get({This, mediaUtil})),
                    (fun(Target_N69895) -> (erlang:get({Target_N69895, '$class'})):saveImageFile(Target_N69895, OriginalImageFile, (fun(Target_N69923) -> (erlang:get({Target_N69923, '$class'})):getLargeImage(Target_N69923) end)(erlang:get({This, itemInterface})), FullPath, DefaultMediaData, erlang:get({This, 'LARGEWIDTH'}), erlang:get({This, 'LARGEHEIGHT'})) end)(erlang:get({This, mediaUtil}));
                    false ->
                    SmallImageFile = 'AbFile':createAbFile((fun(Target_N69179) -> (erlang:get({Target_N69179, '$class'})):getSmallImage(Target_N69179) end)(erlang:get({This, itemInterface}))),
                    (erlang:get({SmallImageFile, '$class'})):createNewFile(SmallImageFile),
                    (erlang:get({FileUtil, '$class'})):write(FileUtil, 'ByteArrayInputStream':new(ByteArray), SmallImageFile),
                    MediumImageFile = 'AbFile':createAbFile((fun(Target_N69322) -> (erlang:get({Target_N69322, '$class'})):getMediumImage(Target_N69322) end)(erlang:get({This, itemInterface}))),
                    (erlang:get({SmallImageFile, '$class'})):createNewFile(SmallImageFile),
                    (erlang:get({FileUtil, '$class'})):write(FileUtil, 'ByteArrayInputStream':new(ByteArray), MediumImageFile),
                    LargeImageFile = 'AbFile':createAbFile((fun(Target_N69465) -> (erlang:get({Target_N69465, '$class'})):getSmallImage(Target_N69465) end)(erlang:get({This, itemInterface}))),
                    (erlang:get({LargeImageFile, '$class'})):createNewFile(LargeImageFile),
                    (erlang:get({FileUtil, '$class'})):write(FileUtil, 'ByteArrayInputStream':new(ByteArray), LargeImageFile)
                end
            end;
            false -> ok
        end,
        case (fun(Target_N70402) -> (erlang:get({Target_N70402, '$class'})):contains(Target_N70402, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N70511) -> (erlang:get({Target_N70511, '$class'})):putF(Target_N70511, erlang:get({CommonStrings, 'END'}), This, "saveFiles()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:get({This, itemInterface}).

setFileNames(This, FileName) when (is_list(FileName) orelse FileName =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70730) -> (erlang:get({Target_N70730, '$class'})):getId(Target_N70730) end)(erlang:get({This, itemInterface}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70819) -> (erlang:get({Target_N70819, '$class'})):getName(Target_N70819) end)('MediaData':getDefault())),
        END = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, FileName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SMALL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, END),
        erlang:put({local, ?MODULE, 'N70663', newImageFileName}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (fun(Target_N71074) -> (erlang:get({Target_N71074, '$class'})):setSmallImage(Target_N71074, erlang:get({local, ?MODULE, 'N70663', newImageFileName})) end)(erlang:get({This, itemInterface})),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, FileName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'MEDIUM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, END),
        erlang:put({local, ?MODULE, 'N70663', newImageFileName}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (fun(Target_N71280) -> (erlang:get({Target_N71280, '$class'})):setMediumImage(Target_N71280, erlang:get({local, ?MODULE, 'N70663', newImageFileName})) end)(erlang:get({This, itemInterface})),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, FileName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'LARGE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, END),
        erlang:put({local, ?MODULE, 'N70663', newImageFileName}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (fun(Target_N71486) -> (erlang:get({Target_N71486, '$class'})):setLargeImage(Target_N71486, erlang:get({local, ?MODULE, 'N70663', newImageFileName})) end)(erlang:get({This, itemInterface})).

