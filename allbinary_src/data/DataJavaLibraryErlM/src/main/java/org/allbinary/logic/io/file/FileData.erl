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
% package org.allbinary.logic.io.file

-module('FileData').
-allbinary_package('org.allbinary.logic.io.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'FileData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NAME'}, "FILE_NAME"),
    erlang:put({This, 'ISFILE'}, "FILE_ISFILE"),
    erlang:put({This, 'ISDIRECTORY'}, "FILE_ISDIRECTORY"),
    erlang:put({This, 'ISHIDDEN'}, "FILE_ISHIDDEN"),
    erlang:put({This, 'ISABSOLUTE'}, "FILE_ISABSOLUTE"),
    erlang:put({This, 'ROOT_NAME'}, "FILE_ROOT_NAME"),
    erlang:put({This, 'PATH'}, "FILE_PATH"),
    erlang:put({This, 'ABSOLUTE_PATH'}, "FILE_ABSOLUTE_PATH"),
    erlang:put({This, 'CANONICAL_PATH'}, "FILE_CANONICAL_PATH"),
    erlang:put({This, 'PARENT'}, "FILE_PARENT"),
    erlang:put({This, 'MINLEN'}, 1),
    erlang:put({This, 'MAXLEN'}, 120),
    erlang:put({This, 'MAXIMAGEFILESIZE'}, 1048576),
    erlang:put({This, 'MINIMAGEFILESIZE'}, 32),
    erlang:put({This, 'MAXDOWNLOADABLEFILESIZE'}, (1048576 * 20)),
    erlang:put({This, 'MINDOWNLOADABLEFILESIZE'}, 1),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('FileData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

