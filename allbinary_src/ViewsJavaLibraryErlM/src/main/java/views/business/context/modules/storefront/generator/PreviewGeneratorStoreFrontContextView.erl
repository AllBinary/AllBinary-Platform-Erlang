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
% package views.business.context.modules.storefront.generator
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.TransformInfosData
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PreviewGeneratorStoreFrontContextView').
-allbinary_package('views.business.context.modules.storefront.generator').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GeneratorStoreFrontContextView']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GeneratorStoreFrontContextView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'GeneratorStoreFrontContextView':'$init'(This, TransformInfoInterface),
        init_fields(This).

% throws Exception
view(This) ->
        try
        try
            HttpTransformInfoInterface = (erlang:get({This, '$class'})):getTransformInfoInterface(This),
            (fun(Target_N66102) -> (erlang:get({Target_N66102, '$class'})):put(Target_N66102, erlang:get({'TransformInfoData':getInstance(), 'PARTIAL'}), (erlang:get({'CommonSeps':getInstance(), 'SPACE'}) + erlang:get({'TransformInfosData':getInstance(), 'PREVIEW'}))) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface)),
            throw({'$return', (erlang:get({This, '$class'})):view(This, erlang:get({'TransformInfosData':getInstance(), 'PREVIEW'}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66264) -> (erlang:get({Target_N66264, '$class'})):contains(Target_N66264, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66323) -> (erlang:get({Target_N66323, '$class'})):put(Target_N66323, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

