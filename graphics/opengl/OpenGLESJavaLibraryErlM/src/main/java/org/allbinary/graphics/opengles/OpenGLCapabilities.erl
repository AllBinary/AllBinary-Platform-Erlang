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
% package org.allbinary.graphics.opengles
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.khronos.opengles.GL11
% import org.allbinary.AndroidUtil
% import org.allbinary.image.opengles.OpenGLESGL10ImageFactory
% import org.allbinary.image.opengles.OpenGLESGL11VBOImageFactory
% import org.allbinary.image.opengles.OpenGLImageSpecificFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.tokens.Tokenizer
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.logic.communication.log.LogUtil

-module('OpenGLCapabilities').
-allbinary_package('org.allbinary.graphics.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLCapabilities':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'CUSTOM_GL_SURFACE_VIEW'}, true),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, initialized}, false),
    erlang:put({This, glVersionString}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, glShaderVersionString}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, shaderVersion}, 0),
    erlang:put({This, glRenderer}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, glVendor}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, glExtensions}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    allbinary_java:init_field(This, possiblyAccelerated, false),
    erlang:put({This, acceleratedString}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, maxTextureSize}, 64),
    erlang:put({This, 'VERSION_1_0'}, "1.0"),
    erlang:put({This, 'VERSION_1_1'}, "1.1"),
    erlang:put({This, 'VERSION_2_0'}, "2.0"),
    erlang:put({This, 'VERSION_3_0'}, "3.0"),
    erlang:put({This, 'VERSION_3_1'}, "3.1"),
    erlang:put({This, 'VERSION_3_2'}, "3.2"),
    erlang:put({This, 'VERSION_HIGHER_THAN_EXISTS'}, "999.999"),
    erlang:put({This, 'VERSION_UNK'}, "Unk"),
    erlang:put({This, 'GL_EXT_GPU_SHADER_100'}, "GL_ARB_shading_language_100"),
    erlang:put({This, 'GL_EXT_GPU_SHADER4'}, "GL_EXT_gpu_shader4"),
    erlang:put({This, glVersion}, erlang:get({This, glVersionString})),
    erlang:put({This, glInstanceVersion}, erlang:get({This, 'VERSION_UNK'})),
    allbinary_java:init_field(This, glExtensionDrawTexture, false),
    allbinary_java:init_field(This, glThreedDrawTexture, false),
    allbinary_java:init_field(This, glExtensionGPUShader4, false),
    allbinary_java:init_field(This, glExtensionGPUShader100, false),
    allbinary_java:init_field(This, vertexBufferObjectSupport, false),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('OpenGLCapabilities', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

isInitialized(This) ->
        erlang:get({This, initialized}).

requireInitialization(This) ->
        ok.

initCapabilities(This, Gl) ->
        METHOD_NAME = "initGLCapabilities",
        try
            Features = 'Features':getInstance(),
            OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
            OpenGLImageSpecificFactory = 'OpenGLImageSpecificFactory':getInstance(),
            StringBuffer = 'StringMaker':new(),
            erlang:put({This, glVersionString}, (erlang:get({Gl, '$class'})):glGetString(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_VERSION')))),
            GL_SHADING_LANGUAGE_VERSION = 16#8b8c,
            erlang:put({This, glShaderVersionString}, (erlang:get({Gl, '$class'})):glGetString(Gl, GL_SHADING_LANGUAGE_VERSION)),
            case (erlang:get({This, glShaderVersionString}) =:= undefined) of
                true ->
                erlang:put({This, glShaderVersionString}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}));
                false -> ok
            end,
            try
                case ((erlang:get({This, glShaderVersionString}) =/= undefined) andalso (allbinary_java:index_of(erlang:get({This, glShaderVersionString}), $.) >= 0)) of
                    true ->
                    StartIndex = allbinary_java:last_index_of(erlang:get({This, glShaderVersionString}), $\s),
                    case (StartIndex >= 0) of
                        true ->
                        erlang:put({This, glShaderVersionString}, string:slice(erlang:get({This, glShaderVersionString}), (StartIndex + 1)));
                        false -> ok
                    end,
                    erlang:put({This, shaderVersion}, list_to_integer((fun(Target_N68089) -> (erlang:get({Target_N68089, '$class'})):replace(Target_N68089, erlang:get({'CommonSeps':getInstance(), 'PERIOD'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)(erlang:get({This, glShaderVersionString}))));
                    false -> ok
                end
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                erlang:put({local, ?MODULE, 'N67377', commonStrings}, 'CommonStrings':getInstance()),
                (fun(Target_N68231) -> (erlang:get({Target_N68231, '$class'})):put(Target_N68231, erlang:get({erlang:get({local, ?MODULE, 'N67377', commonStrings}), 'EXCEPTION'}), This, METHOD_NAME, E) end)(erlang:get({This, logUtil}))
            end,
            erlang:put({This, glRenderer}, (erlang:get({Gl, '$class'})):glGetString(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_RENDERER')))),
            erlang:put({This, glVendor}, (erlang:get({Gl, '$class'})):glGetString(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_VENDOR')))),
            erlang:put({This, glExtensions}, (erlang:get({Gl, '$class'})):glGetString(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_EXTENSIONS')))),
            case (allbinary_java:index_of(erlang:get({This, glExtensions}), erlang:get({This, 'GL_EXT_GPU_SHADER_100'})) >= 0) of
                true ->
                erlang:put({This, glExtensionGPUShader100}, true);
                false ->
                erlang:put({This, glExtensionGPUShader100}, false)
            end,
            case (allbinary_java:index_of(erlang:get({This, glExtensions}), erlang:get({This, 'GL_EXT_GPU_SHADER4'})) >= 0) of
                true ->
                erlang:put({This, glExtensionGPUShader4}, true);
                false ->
                erlang:put({This, glExtensionGPUShader4}, false)
            end,
            case (erlang:get({This, glRenderer}) =:= undefined) of
                true ->
                erlang:put({This, glRenderer}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}));
                false -> ok
            end,
            case (allbinary_java:index_of(string:lowercase(erlang:get({This, glRenderer})), "pixelflinger") >= 0) of
                true ->
                erlang:put({This, acceleratedString}, allbinary_java:string_concat(["Probably Not for ", erlang:get({This, glRenderer})])),
                erlang:put({This, possiblyAccelerated}, false);
                false ->
                erlang:put({This, acceleratedString}, allbinary_java:string_concat(["Probably for ", erlang:get({This, glRenderer})])),
                erlang:put({This, possiblyAccelerated}, true)
            end,
            erlang:put({This, glExtensionDrawTexture}, false),
            case (erlang:get({This, glVersionString}) =:= undefined) of
                true ->
                erlang:put({This, glVersionString}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
                erlang:put({This, glVersion}, erlang:get({This, 'VERSION_UNK'}));
                false ->
                case (allbinary_java:index_of(erlang:get({This, glVersionString}), " 1.0") >= 0) of
                true ->
                erlang:put({This, glVersion}, erlang:get({This, 'VERSION_1_0'}));
                false ->
                case (allbinary_java:index_of(erlang:get({This, glVersionString}), " 1.1") >= 0) of
                true ->
                erlang:put({This, glVersion}, erlang:get({This, 'VERSION_1_1'}));
                false ->
                erlang:put({This, glVersion}, erlang:get({This, 'VERSION_UNK'}))
            end
            end
            end,
            case allbinary_java:instance_of(Gl, 'GL11') of
                true ->
                erlang:put({This, glInstanceVersion}, erlang:get({This, 'VERSION_1_1'}));
                false ->
                case allbinary_java:instance_of(Gl, 'GL10') of
                true ->
                erlang:put({This, glInstanceVersion}, erlang:get({This, 'VERSION_1_0'}));
                false -> ok
            end
            end,
            case (erlang:get({This, glVendor}) =:= undefined) of
                true ->
                erlang:put({This, glVendor}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}));
                false -> ok
            end,
            case (erlang:get({This, glExtensions}) =:= undefined) of
                true ->
                erlang:put({This, glExtensions}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}));
                false -> ok
            end,
            case erlang:get({This, possiblyAccelerated}) of
                true ->
                'PreLogUtil':put((fun(Target_N69574) -> (erlang:get({Target_N69574, '$class'})):toString(Target_N69574) end)((fun(Target_N69581) -> (erlang:get({Target_N69581, '$class'})):appendboolean(Target_N69581, (erlang:get({This, '$class'})):isExtension(This, erlang:get({OpenGLFeatureFactory, 'OPENGL_VERTEX_BUFFER_OBJECT'}))) end)((fun(Target_N69588) -> (erlang:get({Target_N69588, '$class'})):append(Target_N69588, "||") end)((fun(Target_N69595) -> (erlang:get({Target_N69595, '$class'})):appendboolean(Target_N69595, ((erlang:get({This, glInstanceVersion}) =:= erlang:get({This, 'VERSION_1_1'})))) end)((fun(Target_N69602) -> (erlang:get({Target_N69602, '$class'})):append(Target_N69602, "VBO:?") end)('StringMaker':new()))))), This, METHOD_NAME),
                case (((erlang:get({This, glInstanceVersion}) =:= erlang:get({This, 'VERSION_1_1'})) orelse (erlang:get({This, '$class'})):isExtension(This, erlang:get({OpenGLFeatureFactory, 'OPENGL_VERTEX_BUFFER_OBJECT'})))) of
                    true ->
                    case 'AndroidUtil':isAndroid() of
                        true ->
                        'PreLogUtil':put("VBO implementation was detected, but disabled by default for Android", This, METHOD_NAME);
                        false ->
                        'PreLogUtil':put("VBO implementation was detected, but disabled for now", This, METHOD_NAME)
                    end;
                    false -> ok
                end;
                false -> ok
            end,
            StringUtil = 'StringUtil':getInstance(),
            case (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_AUTO_SELECT'})) of
                true ->
                case erlang:get({This, vertexBufferObjectSupport}) of
                    true ->
                    (erlang:get({OpenGLImageSpecificFactory, '$class'})):setImageFactory(OpenGLImageSpecificFactory, 'OpenGLESGL11VBOImageFactory':new());
                    false ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "OpenGL is on but "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, erlang:get({OpenGLFeatureFactory, 'OPENGL_DRAW_TEXTURE'}))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " was not available"),
                    'PreLogUtil':put((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, METHOD_NAME),
                    (erlang:get({OpenGLImageSpecificFactory, '$class'})):setImageFactory(OpenGLImageSpecificFactory, 'OpenGLESGL10ImageFactory':new())
                end;
                false ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, erlang:get({OpenGLFeatureFactory, 'OPENGL_AUTO_SELECT'}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " is not on"),
                'PreLogUtil':put((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, METHOD_NAME),
                (erlang:get({OpenGLImageSpecificFactory, '$class'})):setImageFactory(OpenGLImageSpecificFactory, 'OpenGLESGL10ImageFactory':new())
            end,
            MaxTextureSizeArray = array:new(1, {default, 0}),
            (erlang:get({Gl, '$class'})):glGetIntegerv(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_MAX_TEXTURE_SIZE')), MaxTextureSizeArray, 0),
            erlang:put({This, maxTextureSize}, array:get(0, MaxTextureSizeArray)),
            erlang:put({This, initialized}, true)
        catch _:E_N70630 when E_N70630 =/= '$break', E_N70630 =/= '$continue', (not is_tuple(E_N70630) orelse element(1, E_N70630) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N67377', commonStrings}, 'CommonStrings':getInstance()),
            (fun(Target_N70691) -> (erlang:get({Target_N70691, '$class'})):put(Target_N70691, erlang:get({erlang:get({local, ?MODULE, 'N67377', commonStrings}), 'EXCEPTION'}), This, METHOD_NAME, E_N70630) end)(erlang:get({This, logUtil}))
        end.

isExtension(This, GameFeature) ->
        try
        Index = allbinary_java:index_of(erlang:get({This, glExtensions}), (erlang:get({GameFeature, '$class'})):getName(GameFeature)),
        case (Index >= 0) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isGlExtensionDrawTexture(This) ->
        (erlang:get({This, '$class'})):requireInitialization(This),
        erlang:get({This, glExtensionDrawTexture}).

isGlExtensionGPUShader100(This) ->
        erlang:get({This, glExtensionGPUShader100}).

isGlExtensionGPUShader4(This) ->
        (erlang:get({This, '$class'})):requireInitialization(This),
        erlang:get({This, glExtensionGPUShader4}).

getGlVersion(This) ->
        (erlang:get({This, '$class'})):requireInitialization(This),
        erlang:get({This, glVersion}).

getGlVersionString(This) ->
        (erlang:get({This, '$class'})):requireInitialization(This),
        erlang:get({This, glVersionString}).

getGlShaderVersion(This) ->
        (erlang:get({This, '$class'})):requireInitialization(This),
        erlang:get({This, glShaderVersionString}).

isGlThreedDrawTexture(This) ->
        (erlang:get({This, '$class'})):requireInitialization(This),
        erlang:get({This, glThreedDrawTexture}).

getGlRenderer(This) ->
        (erlang:get({This, '$class'})):requireInitialization(This),
        erlang:get({This, glRenderer}).

isVertexBufferObjectSupport(This) ->
        (erlang:get({This, '$class'})):requireInitialization(This),
        erlang:get({This, vertexBufferObjectSupport}).

isTextureSizeValid(This, WidthAndHeight) when is_integer(WidthAndHeight) ->
        try
        (erlang:get({This, '$class'})):requireInitialization(This),
        case (erlang:get({This, maxTextureSize}) >= WidthAndHeight) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "GL_VERSION: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, glVersionString})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " GL_SHADING_LANGUAGE_VERSION: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, glShaderVersionString})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " GL_RENDERER: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, glRenderer})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " GL_VENDOR: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, glVendor})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Is Accelerated: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, acceleratedString})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " VBO Support: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isVertexBufferObjectSupport(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Max Texture Size: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, maxTextureSize})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " GL_EXTENSIONS: "),
        try
            Tokenizer = 'Tokenizer':new(erlang:get({CommonSeps, 'SPACE'})),
            List = (erlang:get({Tokenizer, '$class'})):getTokensFromString(Tokenizer, erlang:get({This, glExtensions}), 'BasicArrayListD':new()),
            Size = (erlang:get({List, '$class'})):size(List),
            lists:foreach(fun(Index) ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N72548) -> (erlang:get({Target_N72548, '$class'})):toString(Target_N72548, array:get(Index, erlang:get({List, objectArray}))) end)(erlang:get({This, stringUtil})))
            end, lists:seq(0, Size - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putOE(erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'TOSTRING'}), E)
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

