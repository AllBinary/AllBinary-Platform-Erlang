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
% package org.allbinary.logic.io.path
% import org.allbinary.logic.io.file.FilePathData
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps

-module('AbPathData').
-allbinary_package('org.allbinary.logic.io.path').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AbPathData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'EXTENSION_SEP'}, erlang:get({'CommonSeps':getInstance(), 'PERIOD'})),
    erlang:put({This, 'SEPARATORCHAR'}, $/),
    erlang:put({This, 'SEPARATOR'}, erlang:get({'CommonSeps':getInstance(), 'FORWARD_SLASH'})),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AbPathData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

