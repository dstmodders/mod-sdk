----
-- Handles RPC functionality.
--
-- **Source Code:** [https://github.com/dstmodders/dst-mod-sdk](https://github.com/dstmodders/dst-mod-sdk)
--
-- @module SDK.RPC
-- @see SDK
--
-- @author [Depressed DST Modders](https://github.com/dstmodders)
-- @copyright 2020
-- @license MIT
-- @release 0.1
----
return function(SDK)
    local _RPC = {}

    local _SendRPCToServer

    --- General
    -- @section general

    --- Checks if `SendRPCToServer()` is enabled.
    -- @treturn boolean
    function _RPC.IsSendToServerEnabled()
        return _SendRPCToServer == nil
    end

    --- Disables `SendRPCToServer()`.
    --
    -- Only affects the `SendRPCToServer()` wrapper function Utils.and leaves the `TheNet:SendRPCToServer()`
    -- as is.
    function _RPC.DisableSendToServer()
        if not _SendRPCToServer then
            _SendRPCToServer = SendRPCToServer
            SendRPCToServer = function() end
            SDK.Debug.String("SendRPCToServer: disabled")
        else
            SDK.Debug.String("SendRPCToServer: already disabled")
        end
    end

    --- Enables `SendRPCToServer()`.
    function _RPC.EnableSendToServer()
        if _SendRPCToServer then
            SendRPCToServer = _SendRPCToServer
            _SendRPCToServer = nil
            SDK.Debug.String("SendRPCToServer: enabled")
        else
            SDK.Debug.String("SendRPCToServer: already enabled")
        end
    end

    --- Actions
    -- @section actions

    --- Walks to a certain point.
    -- @tparam Vector3 pt Destination point
    function _RPC.WalkToPoint(pt)
        SendRPCToServer(RPC.LeftClick, ACTIONS.WALKTO.code, pt.x, pt.z)
    end

    --- Lifecycle
    -- @section lifecycle

    --- Initializes.
    -- @tparam SDK sdk
    -- @treturn SDK.RPC
    function _RPC._DoInit(sdk)
        SDK = sdk
        return SDK._DoInitModule(SDK, _RPC, "RPC")
    end

    return _RPC
end
