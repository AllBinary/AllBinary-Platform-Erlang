% 
% To change this license header, choose License Headers in Project Properties. 
% To change this template file, choose Tools | Templates 
% and open the template in the editor.  
% Generated Code Do Not Modify
% package org.allbinary.media.image
% import java.awt.image.BufferedImage
% import java.io.File
% import java.io.IOException
% import java.util.Iterator
% import javax.imageio.IIOImage
% import javax.imageio.ImageIO
% import javax.imageio.ImageWriteParam
% import javax.imageio.ImageWriter
% import javax.imageio.stream.ImageOutputStream
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.AbFileOutputStream
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.string.CommonStrings
% import org.apache.batik.ext.awt.image.codec.png.PNGImageWriter

-module('ImagePersistanceUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImagePersistanceUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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
        erlang:get(allbinary_java:static_key('ImagePersistanceUtil', instance)).

% throws Exception
saveWithBatik(This, File, BufferedImage) ->
        BatikPNGImageWriter = 'PNGImageWriter':new(),
        FileOutputStream = 'AbFileOutputStream':createFromAbFile(File),
        try
            (erlang:get({BatikPNGImageWriter, '$class'})):writeImage(BatikPNGImageWriter, BufferedImage, FileOutputStream)
        after
            (erlang:get({FileOutputStream, '$class'})):flush(FileOutputStream),
            (fun(Target_N66332) -> (erlang:get({Target_N66332, '$class'})):close(Target_N66332, FileOutputStream) end)('StreamUtil':getInstance())
        end,
        (fun(Target_N66420) -> (erlang:get({Target_N66420, '$class'})):putF(Target_N66420, allbinary_java:string_concat(["Wrote Image: ", (erlang:get({File, '$class'})):getAbsolutePath(File)]), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})) end)(erlang:get({This, logUtil})).

saveWithImageIO(This, FilePath, BufferedImage) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        (erlang:get({This, '$class'})):saveWithImageIO(This, 'JavaFile':new(FilePath), BufferedImage);
saveWithImageIO(This, File, BufferedImage) ->
        try
        erlang:put({local, ?MODULE, 'N66698', writer}, undefined),
        erlang:put({local, ?MODULE, 'N66698', ios}, undefined),
        try
            Iter = 'ImageIO':getImageWritersByFormatName("jpeg"),
            case (not (erlang:get({Iter, '$class'})):hasNext(Iter)) of
                true ->
                (fun(Target_N67321) -> (erlang:get({Target_N67321, '$class'})):putF(Target_N67321, "Unable to save image to jpeg file type.", This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})) end)(erlang:get({This, logUtil})),
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66698', writer}, (erlang:get({Iter, '$class'})):next(Iter)),
            erlang:put({local, ?MODULE, 'N66698', ios}, 'ImageIO':createImageOutputStream(File)),
            (fun(Target_N67480) -> (erlang:get({Target_N67480, '$class'})):setOutput(Target_N67480, erlang:get({local, ?MODULE, 'N66698', ios})) end)(erlang:get({local, ?MODULE, 'N66698', writer})),
            Iwp = (fun(Target_N67526) -> (erlang:get({Target_N67526, '$class'})):getDefaultWriteParam(Target_N67526) end)(erlang:get({local, ?MODULE, 'N66698', writer})),
            (erlang:get({Iwp, '$class'})):setCompressionMode(Iwp, erlang:get(allbinary_java:static_key('ImageWriteParam', 'MODE_EXPLICIT'))),
            (erlang:get({Iwp, '$class'})):setCompressionQuality(Iwp, 0.95),
            (fun(Target_N67631) -> (erlang:get({Target_N67631, '$class'})):write(Target_N67631, undefined, 'IIOImage':new(BufferedImage, undefined, undefined), Iwp) end)(erlang:get({local, ?MODULE, 'N66698', writer})),
            (fun(Target_N67698) -> (erlang:get({Target_N67698, '$class'})):putF(Target_N67698, allbinary_java:string_concat(["Wrote Image: ", (erlang:get({File, '$class'})):getAbsolutePath(File)]), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})) end)(erlang:get({This, logUtil}))
        catch _:E_N67776 when E_N67776 =/= '$break', E_N67776 =/= '$continue', (not is_tuple(E_N67776) orelse element(1, E_N67776) =/= '$return') ->
            (fun(Target_N67787) -> (erlang:get({Target_N67787, '$class'})):put(Target_N67787, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'}), E_N67776) end)(erlang:get({This, logUtil}))
        after
            try
                case (erlang:get({local, ?MODULE, 'N66698', ios}) =/= undefined) of
                    true ->
                    (fun(Target_N66809) -> (erlang:get({Target_N66809, '$class'})):flush(Target_N66809) end)(erlang:get({local, ?MODULE, 'N66698', ios})),
                    try
                        case (erlang:get({local, ?MODULE, 'N66698', ios}) =/= undefined) of
                            true ->
                            (fun(Target_N66861) -> (erlang:get({Target_N66861, '$class'})):putF(Target_N66861, (fun(Target_N66881) -> (erlang:get({Target_N66881, '$class'})):toString(Target_N66881) end)(erlang:get({local, ?MODULE, 'N66698', ios})), erlang:get({local, ?MODULE, 'N66698', ios}), erlang:get({erlang:get({This, commonStrings}), 'CLOSE'})) end)(erlang:get({This, logUtil})),
                            (fun(Target_N66930) -> (erlang:get({Target_N66930, '$class'})):close(Target_N66930) end)(erlang:get({local, ?MODULE, 'N66698', ios}));
                            false -> ok
                        end
                    catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                        (fun(Target_N66969) -> (erlang:get({Target_N66969, '$class'})):put(Target_N66969, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), erlang:get({local, ?MODULE, 'N66698', ios}), erlang:get({erlang:get({This, commonStrings}), 'CLOSE'}), E) end)(erlang:get({This, logUtil}))
                    end;
                    false -> ok
                end,
                case (erlang:get({local, ?MODULE, 'N66698', writer}) =/= undefined) of
                    true ->
                    (fun(Target_N67092) -> (erlang:get({Target_N67092, '$class'})):dispose(Target_N67092) end)(erlang:get({local, ?MODULE, 'N66698', writer}));
                    false -> ok
                end
            catch _:E2 when E2 =/= '$break', E2 =/= '$continue', (not is_tuple(E2) orelse element(1, E2) =/= '$return') ->
                (fun(Target_N67127) -> (erlang:get({Target_N67127, '$class'})):put(Target_N67127, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'}), E2) end)(erlang:get({This, logUtil}))
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


