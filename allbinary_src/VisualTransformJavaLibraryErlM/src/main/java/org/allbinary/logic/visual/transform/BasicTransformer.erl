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
% package org.allbinary.logic.visual.transform
% import java.io.ByteArrayInputStream
% import java.io.ByteArrayOutputStream
% import java.io.InputStream
% import javax.xml.transform.URIResolver
% import org.allbinary.data.tree.dom.BasicUriResolver
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.crypt.jcehelper.AbCrypt
% import org.allbinary.logic.control.crypt.jcehelper.KeySpecFactory
% import org.allbinary.logic.io.AbFileInputStream
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.io.path.PathUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.AbKeys
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicTransformer').
-allbinary_package('org.allbinary.logic.visual.transform').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbTransformer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbTransformer', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, streamUtil}, 'StreamUtil':getInstance()),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    ok.


new(AbeClientInformation, TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, TransformInfoInterface),
    This.

'$init'(This, AbeClientInformation, TransformInfoInterface) ->
        'AbTransformer':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, abeClientInformation}, AbeClientInformation),
        (erlang:get({This, '$class'})):setTemplateAsInputStream(This).

% throws Exception
setEncryptedTemplateFileAsInputStream(This, File) ->
        erlang:put({local, ?MODULE, 'N66560', outputStream}, undefined),
        erlang:put({local, ?MODULE, 'N66560', inputStream}, undefined),
        try
            erlang:put({local, ?MODULE, 'N66560', outputStream}, 'ByteArrayOutputStream':new()),
            erlang:put({local, ?MODULE, 'N66560', inputStream}, 'AbFileInputStream':createFromAbFile(File)),
            erlang:put({local, ?MODULE, 'N66560', outputStream}, (fun(Target_N66802) -> (erlang:get({Target_N66802, '$class'})):get(Target_N66802, erlang:get({local, ?MODULE, 'N66560', inputStream}), erlang:get({local, ?MODULE, 'N66560', outputStream}), array:new(16384, {default, 0})) end)(erlang:get({This, streamUtil}))),
            AbCrypt = 'AbCrypt':new(erlang:get(allbinary_java:static_key('KeySpecFactory', 'DESEDE')), (fun(Target_N66917) -> (erlang:get({Target_N66917, '$class'})):getKey(Target_N66917, erlang:get({This, abeClientInformation}), (erlang:get({File, '$class'})):getAbsolutePath(File)) end)('AbKeys':getInstance())),
            Decrypted = (erlang:get({AbCrypt, '$class'})):decrypt(AbCrypt, (fun(Target_N67024) -> (erlang:get({Target_N67024, '$class'})):toByteArray(Target_N67024) end)(erlang:get({local, ?MODULE, 'N66560', outputStream}))),
            case (fun(Target_N67062) -> (erlang:get({Target_N67062, '$class'})):contains(Target_N67062, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67121) -> (erlang:get({Target_N67121, '$class'})):putF(Target_N67121, allbinary_java:string_concat(["Decrypted Template: \n", allbinary_java:to_string(Decrypted)]), This, "setEncryptedTemplateFileAsInputStream(file)") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({This, '$class'})):setInputStream(This, 'ByteArrayInputStream':new(Decrypted)),
            (erlang:get({This, '$class'})):setURIResolver(This, 'BasicUriResolver':new(erlang:get({'TransformInfoTemplateData':getInstance(), 'ENCRYPTED_EXTENSION'})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67323) -> (erlang:get({Target_N67323, '$class'})):contains(Target_N67323, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Failed to get Encrypted File: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({File, '$class'})):getPath(File)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " \nName:"),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({File, '$class'})):getName(File)),
                (fun(Target_N67553) -> (erlang:get({Target_N67553, '$class'})):put(Target_N67553, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "setEncryptedTemplateFileAsInputStream()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        after
            (fun(Target_N66639) -> (erlang:get({Target_N66639, '$class'})):close(Target_N66639, erlang:get({local, ?MODULE, 'N66560', outputStream})) end)(erlang:get({This, streamUtil})),
            (fun(Target_N66673) -> (erlang:get({Target_N66673, '$class'})):close(Target_N66673, erlang:get({local, ?MODULE, 'N66560', inputStream})) end)(erlang:get({This, streamUtil}))
        end.

% throws Exception
setEncryptedTemplateAsInputStream(This) ->
        erlang:put({local, ?MODULE, 'N67703', outputStream}, undefined),
        erlang:put({local, ?MODULE, 'N67703', inputStream}, undefined),
        try
            erlang:put({local, ?MODULE, 'N67703', outputStream}, 'ByteArrayOutputStream':new()),
            erlang:put({local, ?MODULE, 'N67703', inputStream}, 'ByteArrayInputStream':new((fun(Target_N67911) -> (erlang:get({Target_N67911, '$class'})):getBytes(Target_N67911) end)((fun(Target_N67918) -> (erlang:get({Target_N67918, '$class'})):getTemplate(Target_N67918) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))))),
            erlang:put({local, ?MODULE, 'N67703', outputStream}, (fun(Target_N67960) -> (erlang:get({Target_N67960, '$class'})):get(Target_N67960, erlang:get({local, ?MODULE, 'N67703', inputStream}), erlang:get({local, ?MODULE, 'N67703', outputStream}), array:new(16384, {default, 0})) end)(erlang:get({This, streamUtil}))),
            AbCrypt = 'AbCrypt':new(erlang:get(allbinary_java:static_key('KeySpecFactory', 'DESEDE')), (fun(Target_N68075) -> (erlang:get({Target_N68075, '$class'})):getKey(Target_N68075, erlang:get({This, abeClientInformation}), (fun(Target_N68111) -> (erlang:get({Target_N68111, '$class'})):getName(Target_N68111) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))) end)('AbKeys':getInstance())),
            Decrypted = (erlang:get({AbCrypt, '$class'})):decrypt(AbCrypt, (fun(Target_N68185) -> (erlang:get({Target_N68185, '$class'})):toByteArray(Target_N68185) end)(erlang:get({local, ?MODULE, 'N67703', outputStream}))),
            case (fun(Target_N68223) -> (erlang:get({Target_N68223, '$class'})):contains(Target_N68223, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68282) -> (erlang:get({Target_N68282, '$class'})):putF(Target_N68282, allbinary_java:string_concat(["Decrypted Template: \n", (erlang:get({Decrypted, '$class'})):toString(Decrypted)]), This, "setEncryptedTemplateAsInputStream()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({This, '$class'})):setInputStream(This, 'ByteArrayInputStream':new(Decrypted)),
            (erlang:get({This, '$class'})):setURIResolver(This, 'BasicUriResolver':new(erlang:get({'TransformInfoTemplateData':getInstance(), 'ENCRYPTED_EXTENSION'})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68477) -> (erlang:get({Target_N68477, '$class'})):contains(Target_N68477, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68536) -> (erlang:get({Target_N68536, '$class'})):put(Target_N68536, allbinary_java:string_concat(["Failed to set with template: ", (fun(Target_N68564) -> (erlang:get({Target_N68564, '$class'})):getTemplateFilePath(Target_N68564) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))]), This, "setEncryptedTemplateFileAsInputStream()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        after
            (fun(Target_N67782) -> (erlang:get({Target_N67782, '$class'})):close(Target_N67782, erlang:get({local, ?MODULE, 'N67703', outputStream})) end)(erlang:get({This, streamUtil})),
            (fun(Target_N67816) -> (erlang:get({Target_N67816, '$class'})):close(Target_N67816, erlang:get({local, ?MODULE, 'N67703', inputStream})) end)(erlang:get({This, streamUtil}))
        end.

% throws Exception
setTemplateAsInputStream(This) ->
        try
        erlang:put({local, ?MODULE, 'N68667', inputStream}, undefined),
        erlang:put({local, ?MODULE, 'N68667', outputStream}, undefined),
        try
            case (fun(Target_N68821) -> (erlang:get({Target_N68821, '$class'})):contains(Target_N68821, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68880) -> (erlang:get({Target_N68880, '$class'})):putF(Target_N68880, (fun(Target_N68900) -> (erlang:get({Target_N68900, '$class'})):log(Target_N68900) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)), This, "setTemplateAsInputStream()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            TransformInfoTemplateData = 'TransformInfoTemplateData':getInstance(),
            PathUtil = 'PathUtil':getInstance(),
            case ((fun(Target_N69039) -> (erlang:get({Target_N69039, '$class'})):getTemplateFilePath(Target_N69039) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)) =/= undefined) of
                true ->
                Extension = (erlang:get({PathUtil, '$class'})):getExtensionWithAbPath(PathUtil, (fun(Target_N69124) -> (erlang:get({Target_N69124, '$class'})):getTemplateFilePath(Target_N69124) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))),
                FilePath = (erlang:get({PathUtil, '$class'})):getWithoutExtensionWithAbPath(PathUtil, (fun(Target_N69196) -> (erlang:get({Target_N69196, '$class'})):getTemplateFilePath(Target_N69196) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))),
                case (fun(Target_N69236) -> (erlang:get({Target_N69236, '$class'})):contains(Target_N69236, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69295) -> (erlang:get({Target_N69295, '$class'})):putF(Target_N69295, (fun(Target_N69315) -> (erlang:get({Target_N69315, '$class'})):log(Target_N69315) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)), This, "setTemplateAsInputStream()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                case ((erlang:get({Extension, '$class'})):compareTo(Extension, erlang:get({TransformInfoTemplateData, 'UNCRYPTED_EXTENSION'})) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68667', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N69839) -> (erlang:get({Target_N69839, '$class'})):append(Target_N69839, FilePath) end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer})),
                    (fun(Target_N69870) -> (erlang:get({Target_N69870, '$class'})):append(Target_N69870, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})) end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer})),
                    (fun(Target_N69917) -> (erlang:get({Target_N69917, '$class'})):append(Target_N69917, erlang:get({TransformInfoTemplateData, 'ENCRYPTED_EXTENSION'})) end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer})),
                    EncFile = 'AbFile':createAbFile((fun(Target_N69988) -> (erlang:get({Target_N69988, '$class'})):toString(Target_N69988) end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer}))),
                    case (fun(Target_N70025) -> (erlang:get({Target_N70025, '$class'})):contains(Target_N70025, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N70084) -> (erlang:get({Target_N70084, '$class'})):putF(Target_N70084, (fun(Target_N70104) -> (erlang:get({Target_N70104, '$class'})):log(Target_N70104) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)), This, "setTemplateAsInputStream()") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    case (fun(Target_N70139) -> (erlang:get({Target_N70139, '$class'})):contains(Target_N70139, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N68667', stringBuffer}, 'StringMaker':new()),
                        (fun(Target_N70227) -> (erlang:get({Target_N70227, '$class'})):append(Target_N70227, "Encrypted Template File isFile=") end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer})),
                        (fun(Target_N70258) -> (erlang:get({Target_N70258, '$class'})):appendboolean(Target_N70258, (erlang:get({EncFile, '$class'})):isFile(EncFile)) end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer})),
                        (fun(Target_N70297) -> (erlang:get({Target_N70297, '$class'})):append(Target_N70297, "\nEncTemplateFilePath: ") end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer})),
                        (fun(Target_N70324) -> (erlang:get({Target_N70324, '$class'})):append(Target_N70324, (erlang:get({EncFile, '$class'})):getPath(EncFile)) end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer})),
                        (fun(Target_N70363) -> (erlang:get({Target_N70363, '$class'})):putF(Target_N70363, (fun(Target_N70383) -> (erlang:get({Target_N70383, '$class'})):toString(Target_N70383) end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer})), This, "setTemplateAsInputStream()") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    case (erlang:get({EncFile, '$class'})):isFile(EncFile) of
                        true ->
                        (erlang:get({This, '$class'})):setEncryptedTemplateFileAsInputStream(This, EncFile),
                        throw({'$return', ok});
                        false ->
                        erlang:put({local, ?MODULE, 'N68667', file}, 'AbFile':createAbFileFromAbPath((fun(Target_N70471) -> (erlang:get({Target_N70471, '$class'})):getTemplateFilePath(Target_N70471) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)))),
                        case (fun(Target_N70511) -> (erlang:get({Target_N70511, '$class'})):contains(Target_N70511, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N70570) -> (erlang:get({Target_N70570, '$class'})):putF(Target_N70570, (fun(Target_N70590) -> (erlang:get({Target_N70590, '$class'})):log(Target_N70590) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)), This, "setTemplateAsInputStream()") end)(erlang:get({This, logUtil}));
                            false -> ok
                        end,
                        case (fun(Target_N70625) -> (erlang:get({Target_N70625, '$class'})):contains(Target_N70625, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N70684) -> (erlang:get({Target_N70684, '$class'})):putF(Target_N70684, allbinary_java:string_concat(["Template File isFile=", (fun(Target_N70712) -> (erlang:get({Target_N70712, '$class'})):isFile(Target_N70712) end)(erlang:get({local, ?MODULE, 'N68667', file}))]), This, "setTemplateAsInputStream()") end)(erlang:get({This, logUtil}));
                            false -> ok
                        end,
                        case (fun(Target_N70745) -> (erlang:get({Target_N70745, '$class'})):isFile(Target_N70745) end)(erlang:get({local, ?MODULE, 'N68667', file})) of
                            true ->
                            erlang:put({local, ?MODULE, 'N68667', inputStream}, 'AbFileInputStream':createFromAbFile(erlang:get({local, ?MODULE, 'N68667', file}))),
                            erlang:put({local, ?MODULE, 'N68667', outputStream}, 'ByteArrayOutputStream':new()),
                            erlang:put({local, ?MODULE, 'N68667', outputStream}, (fun(Target_N70857) -> (erlang:get({Target_N70857, '$class'})):get(Target_N70857, erlang:get({local, ?MODULE, 'N68667', inputStream}), erlang:get({local, ?MODULE, 'N68667', outputStream}), array:new(16384, {default, 0})) end)(erlang:get({This, streamUtil}))),
                            case (fun(Target_N70928) -> (erlang:get({Target_N70928, '$class'})):contains(Target_N70928, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                                true ->
                                (fun(Target_N70987) -> (erlang:get({Target_N70987, '$class'})):putF(Target_N70987, allbinary_java:string_concat(["Template: ", (fun(Target_N71015) -> (erlang:get({Target_N71015, '$class'})):toString(Target_N71015) end)(erlang:get({local, ?MODULE, 'N68667', outputStream}))]), This, "getTemplateAsInputStream()") end)(erlang:get({This, logUtil}));
                                false -> ok
                            end,
                            (erlang:get({This, '$class'})):setInputStream(This, 'ByteArrayInputStream':new((fun(Target_N71076) -> (erlang:get({Target_N71076, '$class'})):toByteArray(Target_N71076) end)(erlang:get({local, ?MODULE, 'N68667', outputStream})))),
                            (erlang:get({This, '$class'})):setURIResolver(This, 'BasicUriResolver':new(erlang:get({TransformInfoTemplateData, 'UNCRYPTED_EXTENSION'}))),
                            throw({'$return', ok});
                            false -> ok
                        end
                    end;
                    false ->
                    case ((erlang:get({Extension, '$class'})):compareTo(Extension, erlang:get({TransformInfoTemplateData, 'ENCRYPTED_EXTENSION'})) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68667', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N69549) -> (erlang:get({Target_N69549, '$class'})):append(Target_N69549, FilePath) end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer})),
                    (fun(Target_N69580) -> (erlang:get({Target_N69580, '$class'})):append(Target_N69580, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})) end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer})),
                    (fun(Target_N69627) -> (erlang:get({Target_N69627, '$class'})):append(Target_N69627, erlang:get({TransformInfoTemplateData, 'ENCRYPTED_EXTENSION'})) end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer})),
                    erlang:put({local, ?MODULE, 'N68667', file}, 'AbFile':createAbFile((fun(Target_N69698) -> (erlang:get({Target_N69698, '$class'})):toString(Target_N69698) end)(erlang:get({local, ?MODULE, 'N68667', stringBuffer})))),
                    case (fun(Target_N69735) -> (erlang:get({Target_N69735, '$class'})):isFile(Target_N69735) end)(erlang:get({local, ?MODULE, 'N68667', file})) of
                        true ->
                        (erlang:get({This, '$class'})):setEncryptedTemplateFileAsInputStream(This, erlang:get({local, ?MODULE, 'N68667', file}));
                        false -> ok
                    end;
                    false ->
                    erlang:error({'Exception', allbinary_java:string_concat(["View Template File Type Is Not Recognized: ", (fun(Target_N69470) -> (erlang:get({Target_N69470, '$class'})):getTemplateFilePath(Target_N69470) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))])})
                end
                end;
                false ->
                (erlang:get({This, '$class'})):setEncryptedTemplateAsInputStream(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71233) -> (erlang:get({Target_N71233, '$class'})):contains(Target_N71233, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71292) -> (erlang:get({Target_N71292, '$class'})):put(Target_N71292, "Failed to get Template Data", This, "setTemplateAsInputStream()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        after
            (fun(Target_N68746) -> (erlang:get({Target_N68746, '$class'})):close(Target_N68746, erlang:get({local, ?MODULE, 'N68667', outputStream})) end)(erlang:get({This, streamUtil})),
            (fun(Target_N68780) -> (erlang:get({Target_N68780, '$class'})):close(Target_N68780, erlang:get({local, ?MODULE, 'N68667', inputStream})) end)(erlang:get({This, streamUtil}))
        end,
        erlang:error({'Exception', "Error setTemplateAsInputStream()"})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

