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
% package org.allbinary.logic.visual.transform.info

-module('TransformInfosData').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'TransformInfosData':new()),
    ok.

init_fields(This) ->
    put({This, 'NAME'}, "TRANSFORM_INFOS_NAME"),
    put({This, 'GROUP'}, "TRANSFORM_INFOS_GROUP"),
    put({This, 'ALL'}, "TRANSFORM_INFOS_ALL"),
    put({This, 'PREVIEW'}, "TRANSFORM_INFOS_PREVIEW"),
    put({This, 'SMALL_PREVIEW'}, "TRANSFORM_INFOS_SMALL_PREVIEW"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance() ->
        get(allbinary_java:static_key('TransformInfosData', instance)).

