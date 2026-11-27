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
% package org.allbinary.image.opengles
% import java.io.InputStream
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.NullImage
% import org.allbinary.device.NullGL10
% import org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.image.PreResourceImageUtil
% import org.allbinary.thread.SynchObject

-module('OpenGLImageCache').
-allbinary_package('org.allbinary.image.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageCache']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageCache', Function, Arguments).

init_fields(This) ->
    erlang:put({This, imageCache}, 'ImageCacheFactory':getInstance()),
    erlang:put({This, preResourceImageUtil}, 'PreResourceImageUtil':getInstance()),
    erlang:put({This, gl}, erlang:get(allbinary_java:static_key('NullGL10', 'NULL_GL10'))),
    erlang:put({This, lock}, 'SynchObject':new()),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    erlang:put({This, renderer}, 'AllBinaryRendererBase3':new()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ImageCache':'$init'(This),
    init_fields(This),
        ok.

addListener(This, Renderer) ->
        erlang:put({This, renderer}, Renderer).

% throws Exception
update(This, Gl) ->
        erlang:put({This, gl}, Gl),
        begin % synchronized
            lists:foreach(fun(Index) ->
                OpenGLESImage = (array:get(Index, erlang:get({erlang:get({This, list}), objectArray}))),
                case (OpenGLESImage =/= erlang:get(allbinary_java:static_key('OpenGLESImage', 'NULL_OPENGL_IMAGE'))) of
                    true ->
                    (erlang:get({OpenGLESImage, '$class'})):set(OpenGLESImage, Gl);
                    false -> ok
                end
            end, lists:seq(((fun(Target_N66541) -> (erlang:get({Target_N66541, '$class'})):size(Target_N66541) end)(erlang:get({This, list})) - 1), 0, -1))
        end.

% throws Exception
createImage(This, Caller, Width, Height) when (is_list(Caller) orelse Caller =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N66663', width}, Width),
        erlang:put({local, ?MODULE, 'N66663', height}, Height),
        erlang:put({local, ?MODULE, 'N66663', textureSize}, erlang:get({local, ?MODULE, 'N66663', width})),
        case (erlang:get({local, ?MODULE, 'N66663', height}) > erlang:get({local, ?MODULE, 'N66663', width})) of
            true ->
            erlang:put({local, ?MODULE, 'N66663', textureSize}, erlang:get({local, ?MODULE, 'N66663', height}));
            false -> ok
        end,
        (fun Loop() -> case (((erlang:get({local, ?MODULE, 'N66663', textureSize}) rem 4)) =/= 0) of true ->
            erlang:put({local, ?MODULE, 'N66663', textureSize}, erlang:get({local, ?MODULE, 'N66663', textureSize}) + 1),
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N66663', width}, erlang:get({local, ?MODULE, 'N66663', textureSize})),
        erlang:put({local, ?MODULE, 'N66663', height}, erlang:get({local, ?MODULE, 'N66663', textureSize})),
        Image2 = (fun(Target_N66885) -> (erlang:get({Target_N66885, '$class'})):get(Target_N66885, Caller, erlang:get({local, ?MODULE, 'N66663', width}), erlang:get({local, ?MODULE, 'N66663', height})) end)(erlang:get({This, imageCache})),
        Image = (fun(Target_N66966) -> (erlang:get({Target_N66966, '$class'})):encapsulate(Target_N66966, Image2) end)(erlang:get({This, preResourceImageUtil})),
        begin % synchronized
            case (Image =/= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
                true ->
                (fun(Target_N67061) -> (erlang:get({Target_N67061, '$class'})):add(Target_N67061, Image) end)(erlang:get({This, list}));
                false -> ok
            end
        end,
        Image;
createImage(This, Argument1, Argument2, Argument3) ->
    'ImageCache':createImage(This, Argument1, Argument2, Argument3).

% throws Exception
createImageFromInputStream(This, Key, InputStream) ->
        CachedImage = (fun(Target_N67249) -> (erlang:get({Target_N67249, '$class'})):getWithKey(Target_N67249, Key) end)(erlang:get({This, imageCache})),
        Image = (fun(Target_N67314) -> (erlang:get({Target_N67314, '$class'})):encapsulate(Target_N67314, CachedImage) end)(erlang:get({This, preResourceImageUtil})),
        begin % synchronized
            case (Image =/= erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))) of
                true ->
                (fun(Target_N67413) -> (erlang:get({Target_N67413, '$class'})):add(Target_N67413, Image) end)(erlang:get({This, list}));
                false -> ok
            end
        end,
        Image.

getGlP(This) ->
        erlang:get({This, gl}).

init(This, Image) ->
        try
            begin % synchronized
                case (fun(Target_N67649) -> (erlang:get({Target_N67649, '$class'})):contains(Target_N67649, Image) end)(erlang:get({This, list})) of
                    true ->
                    erlang:error({'RuntimeException'});
                    false -> ok
                end,
                (fun(Target_N67706) -> (erlang:get({Target_N67706, '$class'})):add(Target_N67706, Image) end)(erlang:get({This, list}))
            end,
            (fun(Target_N67758) -> (erlang:get({Target_N67758, '$class'})):add(Target_N67758, Image) end)(erlang:get({This, renderer}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67804) -> (erlang:get({Target_N67804, '$class'})):put(Target_N67804, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E) end)(erlang:get({This, logUtil}))
        end.

