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
% package org.allbinary.opengles
% import java.nio.Buffer
% import java.nio.ByteBuffer
% import java.nio.ByteOrder
% import java.nio.FloatBuffer

-module('GLUtil').
-allbinary_package('org.allbinary.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GLUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'BYTES_PER_FLOAT'}, 4),
    erlang:put({This, 'NULL_FLOAT_BUFFER'}, (fun(Target_N65823) -> (erlang:get({Target_N65823, '$class'})):asFloatBuffer(Target_N65823) end)('ByteBuffer':allocateDirect(0))),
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
        erlang:get(allbinary_java:static_key('GLUtil', instance)).

makeFloatBuffer3(This, P_a, P_b, P_c) when is_number(P_a), is_number(P_b), is_number(P_c) ->
        B = 'ByteBuffer':allocateDirect((3 * erlang:get({This, 'BYTES_PER_FLOAT'}))),
        (erlang:get({B, '$class'})):order(B, 'ByteOrder':nativeOrder()),
        Buffer = (erlang:get({B, '$class'})):asFloatBuffer(B),
        (erlang:get({Buffer, '$class'})):put(Buffer, P_a),
        (erlang:get({Buffer, '$class'})):put(Buffer, P_b),
        (erlang:get({Buffer, '$class'})):put(Buffer, P_c),
        (erlang:get({This, '$class'})):position(This, Buffer, 0),
        Buffer.

makeFloatBuffer4(This, P_a, P_b, P_c, P_d) when is_number(P_a), is_number(P_b), is_number(P_c), is_number(P_d) ->
        B = 'ByteBuffer':allocateDirect((4 * erlang:get({This, 'BYTES_PER_FLOAT'}))),
        (erlang:get({B, '$class'})):order(B, 'ByteOrder':nativeOrder()),
        Buffer = (erlang:get({B, '$class'})):asFloatBuffer(B),
        (erlang:get({Buffer, '$class'})):put(Buffer, P_a),
        (erlang:get({Buffer, '$class'})):put(Buffer, P_b),
        (erlang:get({Buffer, '$class'})):put(Buffer, P_c),
        (erlang:get({Buffer, '$class'})):put(Buffer, P_d),
        (erlang:get({This, '$class'})):position(This, Buffer, 0),
        Buffer.

makeFloatBuffer(This, ByteBuffer) ->
        B = 'ByteBuffer':allocateDirect(((erlang:get({ByteBuffer, '$class'})):limit(ByteBuffer) * erlang:get({This, 'BYTES_PER_FLOAT'}))),
        (erlang:get({B, '$class'})):order(B, 'ByteOrder':nativeOrder()),
        Buffer = (erlang:get({B, '$class'})):asFloatBuffer(B),
        erlang:put({local, ?MODULE, 'N66651', unsigned}, 0),
        erlang:put({local, ?MODULE, 'N66651', v}, 0.0),
        (fun Loop() -> case (erlang:get({ByteBuffer, '$class'})):hasRemaining(ByteBuffer) of true ->
            erlang:put({local, ?MODULE, 'N66651', unsigned}, ((trunc((erlang:get({ByteBuffer, '$class'})):get(ByteBuffer))) band 16#FF)),
            erlang:put({local, ?MODULE, 'N66651', v}, ((float(erlang:get({local, ?MODULE, 'N66651', unsigned}))) / 255.0)),
            (erlang:get({Buffer, '$class'})):put(Buffer, erlang:get({local, ?MODULE, 'N66651', v})),
            Loop();
        false -> ok end end)(),
        (erlang:get({This, '$class'})):position(This, Buffer, 0),
        Buffer.

position(This, Buffer, NewPosition) when is_integer(NewPosition) ->
        (erlang:get({Buffer, '$class'})):position(Buffer, NewPosition).

rotateUVs(This, Uvs, AngleDegrees, PivotU, PivotV) when (is_tuple(Uvs) orelse Uvs =:= undefined), is_number(AngleDegrees), is_number(PivotU), is_number(PivotV) ->
        erlang:put({local, ?MODULE, 'N67240', uvs}, Uvs),
        try
        AngleRad = ((AngleDegrees) * math:pi() / 180),
        CosA = math:cos(AngleRad),
        SinA = math:sin(AngleRad),
        lists:foreach(fun(I) ->
            U = array:get(I, erlang:get({local, ?MODULE, 'N67240', uvs})),
            V = array:get((I + 1), erlang:get({local, ?MODULE, 'N67240', uvs})),
            Du = (U - PivotU),
            Dv = (V - PivotV),
            Ru = ((((Du * CosA) - (Dv * SinA))) + PivotU),
            Rv = ((((Du * SinA) + (Dv * CosA))) + PivotV),
            erlang:put({local, ?MODULE, 'N67240', uvs}, array:set(I, Ru, erlang:get({local, ?MODULE, 'N67240', uvs}))),
            erlang:put({local, ?MODULE, 'N67240', uvs}, array:set((I + 1), Rv, erlang:get({local, ?MODULE, 'N67240', uvs})))
        end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N67240', uvs})) - 1, 2))
        after
            allbinary_java:publish_array_update(Uvs, erlang:get({local, ?MODULE, 'N67240', uvs})),
            ok end.

