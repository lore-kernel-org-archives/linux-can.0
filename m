Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999757;
	b=XvoCO1FQEWl1Ti25Z5zyeKaV2Gt3Y2Ia8XM9SzUTvtpbr+7gml5Xq7KW7RNt3lHuRl65
	 ifPs1cHQPlHwj8i3/AQ3UMFqq0p3cQNSPgaWz5xL5ddt8O1drdiqsAXZ19r/mjhuqzZKc
	 E5neuzq1A/afCcJLgty4bIim7fZ0msVpqlrygtkg5t/joP4ljgSCnVRn1gr3dtSeYj0tz
	 QWupCCgXSZAqTrEVsGdKs39s0SthRs7PIlD9fhpwLWJMosU9AJSJFoGn4CSp9Lp+SUpC2
	 +LOnYUNO5DC0oukT1uJMQjVUtteVNIdz/8FUhSm6suAvfajhVXjs/3RNXcklY3FPCvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=10gJRRAh5jdr2oEW/dh+Bd3ZXOXvv8zz82bAjMA7kKE=;
	b=CVoEAt58DZxUtDCZe542yZ8ehvil4WVA8Dh+iiGDBzEiph6BMJQbt58lwCcGV/bLnqgc
	 QDa/TP7966pEzwIm0OpnA739BGej8fUIK/LoKqHPd6hO08oB7pdKcRG1PFBAgokIcVScs
	 bIfshkABmBjeLbVMqgSRWycw3Ds8hyYq10Jz3V4/Z9RcTup1qL8ALrXH9eOaUjA835ZV0
	 2ecru+bZFCJp263Qabfcvkb1qbqjrE79iZQZxLNPFP4c3S0QvqTmY29rUv7Eh0UiYIY89
	 i4tGWu5Jr4v9gNfl0ZJ80JojZF+Sj6rOnxdTsI+ODSHp/ox5bc9RZiEwZBX/13QaEiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjRxj89w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE36606A68A
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 14:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjRxj89w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4353B1F01562;
	Fri, 11 Dec 2026 14:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999757;
	bh=10gJRRAh5jdr2oEW/dh+Bd3ZXOXvv8zz82bAjMA7kKE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UjRxj89wln4RznrF0N/MJb1Dh1YMFIt6fR8jManggSeQSIAn2+vt0y75GVSnOZjRi
	 Lq9eYA8UmM6C2QgxjcI9vZcnTNzWs5HeUIwUYxPcvlduepZRWeP9S1lZRY4g+weF1g
	 mImVT35abtRForNMdv0UPL24wLcpXxgiNy+jsJviEF7LJOuImoe3bmJomKaROLEXct
	 nvA/ztCRQ69oX/adieijb1mLZCBf2NdvB3ZSX99x440bKTVKGYp0uE4Gp+oqCy3pMQ
	 oyLKzKtovJvhQKdejUtQi5X4grVqWvX5H9AXU/z/Nnrw3RcvBR7bJIS632V8dzML2w
	 PF7bLOO4qsXyg==
Message-ID: <sashiko-outbox-263702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 8/8] can: gs_usb: implement CAN bus off
 recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261211-gs_usb-new-features-v3-8-7aa56a3ee16f@pengutronix.de>
References: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
 <20261211-gs_usb-new-features-v3-8-7aa56a3ee16f@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:35:56 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] can: gs_usb: missing TX cleanup and queue wake in
  gs_usb_set_mode()
- [High] can: gs_usb: restart_work races with teardown in gs_can_close()
- [High] can: gs_usb: echo_skb UAF/double-free race during can_restart()
- [Medium] can: gs_usb: gs_usb_set_mode() leaves CAN_STATE_BUS_OFF after
  CAN_MODE_START
- [Medium] can: gs_usb: shared RX URB can arm restart_work after
  close_candev()
- [Low] can: gs_usb: unreachable return 0 statement in gs_usb_set_mode()
--

commit eeec0c3c509560860981df7e3364058a82ca802a
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: implement CAN bus off recovery

This commit adds host-controlled CAN bus-off recovery support for gs_usb
devices advertising GS_CAN_FEATURE_BUS_OFF_RECOVERY by enabling the feature
flag on open, invoking can_bus_off() on bus-off state transitions, and
implementing gs_usb_set_mode() via GS_USB_BREQ_BUS_OFF_RECOVERY.

Link: https://github.com/candle-usb/candleLight_fw/pull/317

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 3e9209e3a3fcd..9750feef9143c 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c

[ ... ]

> @@ -579,6 +586,13 @@ static void gs_update_state(struct gs_can *dev, cons=
t struct gs_host_frame *hf,
>  	}
> =20
>  	can_change_state(dev->can.dev, cf, tx_state, rx_state);
> +
> +	/* If device supports explicit CAN bus off recovery by the host, use de=
fault CAN bus off
> +	 * handler. Otherwise the device will recover itself.
> +	 */
> +	if (new_state =3D=3D CAN_STATE_BUS_OFF &&
> +	    dev->feature & GS_CAN_FEATURE_BUS_OFF_RECOVERY)
> +		can_bus_off(dev->netdev);
>  }

[Severity: High]
Can dev->can.restart_work scheduled by can_bus_off() race with teardown in
gs_can_close() and cause a double free or use-after-free of echo_skb[]?

CPU0 (gs_can_close)               CPU1 (kworker)
usb_kill_anchored_urbs()
  gs_usb_xmit_callback()
    can_free_echo_skb()           can_restart_work()
      read priv->echo_skb[i]        can_restart()
                                      can_flush_echo_skb()
                                        kfree_skb(priv->echo_skb[i])
      dev_kfree_skb_any(skb)      <-- double free / use-after-free
gs_cmd_reset(dev)
...
close_candev(netdev)
  cancel_delayed_work_sync(...)

close_candev() is the only place gs_can_close() cancels priv->restart_work,
and it runs at the end after usb_kill_anchored_urbs(&dev->tx_submitted) and
gs_cmd_reset(dev).  Because can_restart_work() runs without rtnl_lock,
can_flush_echo_skb() can race with gs_usb_xmit_callback() freeing the same
echo_skb[] slot.

If can_restart_work() runs during or after gs_cmd_reset(), it also turns
carrier back on and sends GS_USB_BREQ_BUS_OFF_RECOVERY to a stopped channel.
Cancelling restart_work (after preventing RX callbacks from calling
can_bus_off() for this channel) before killing TX URBs and resetting the
device would close this window.

[Severity: Medium]
On multi-channel devices, can an in-flight shared bulk-IN URB callback
re-arm dev->can.restart_work after close_candev() has cancelled it, leading
to a use-after-free on gs_usb_disconnect()?

CPU0 (gs_can_open / disconnect)   CPU1 (<softirq>)
gs_can_open(can1)
  WRITE_ONCE(state, ERROR_ACTIVE)
  usb_control_msg_send(MODE)
                                  gs_usb_receive_bulk_callback()
                                    gs_usb_get_gs_can() -> can1
  (fails) WRITE_ONCE(state, STOPPED)
  close_candev(can1)
    cancel_delayed_work_sync(...)
                                    gs_update_state()
                                      can_bus_off(can1)
                                        schedule_delayed_work(...)
gs_usb_disconnect()
  unregister_candev(can1) /* !IFF_UP, skips close_candev */
  gs_destroy_candev(can1)
    free_candev(can1)             <-- restart_work still armed

When another channel is already open (parent->active_channels > 0),
parent->rx_submitted is not killed on gs_can_open() failure or
gs_can_close().  Because gs_usb_get_gs_can() only does unlocked checks on
netif_running() and dev->can.state, an in-flight RX callback can still reach
can_bus_off() after close_candev() returns.

The same race can occur in gs_can_close() when the channel uses a noqueue
qdisc, because dev_deactivate_many() skips synchronize_net() when
qdisc->enqueue is NULL.  Once restart_work is left armed on a closed
channel, gs_usb_disconnect() calls free_candev() without cancelling it
again, causing a use-after-free when the timer or work item runs.

[ ... ]

> @@ -1459,6 +1476,27 @@ static int gs_usb_get_state(const struct net_devic=
e *netdev,
>  	return 0;
>  }
> =20
> +static int gs_usb_set_mode(struct net_device *netdev, enum can_mode mode)
> +{
> +	struct gs_can *dev =3D netdev_priv(netdev);
> +
> +	switch (mode) {
> +	case CAN_MODE_START: {
> +		struct gs_device_bus_off_recovery bus_off_recovery =3D { 0 };
> +
> +		return usb_control_msg_send(dev->udev, 0, GS_USB_BREQ_BUS_OFF_RECOVERY,
> +					    USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
> +					    dev->channel, 0,
> +					    &bus_off_recovery, sizeof(bus_off_recovery),
> +					    USB_CTRL_SET_TIMEOUT, GFP_KERNEL);
> +	}

[Severity: High]
Does gs_usb_set_mode() leak dev->tx_context[] slots and leave the TX queue
stopped after bus-off recovery?

Before calling do_set_mode(dev, CAN_MODE_START), can_restart() calls
can_flush_echo_skb() and netif_carrier_on(), which does not clear a queue
stopped by netif_stop_queue() in gs_can_start_xmit().  Here
gs_usb_set_mode() sends GS_USB_BREQ_BUS_OFF_RECOVERY without unlinking
dev->tx_submitted, resetting dev->tx_context[] and dev->active_tx_urbs, or
calling netif_wake_queue().

If the firmware discards pending TX frames on bus-off or recovery, their
echo frames never arrive, so dev->tx_context[] slots and dev->active_tx_urbs
stay leaked until gs_can_close() and transmission wedges permanently once
GS_MAX_TX_URBS slots are occupied.  Conversely, if the firmware echoes
pre-bus-off frames after recovery, dev->can.echo_skb[] has already been
flushed, so gs_usb_receive_bulk_callback() drops the loopback echo and
increments tx_packets with zero bytes.

[Severity: Medium]
Does leaving dev->can.state at CAN_STATE_BUS_OFF after CAN_MODE_START allow
repeated IFLA_CAN_RESTART calls to re-enter can_restart() while TX and RX
echoes are active?

can_restart_now() gates manual restarts solely on
priv->state !=3D CAN_STATE_BUS_OFF.  Because can_restart() turns the carrier
back on and gs_usb does not block TX or echo handling in CAN_STATE_BUS_OFF,
a second manual restart logs a carrier-OK error, emits duplicate
CAN_ERR_RESTARTED frames, and runs unlocked can_flush_echo_skb()
concurrently with live TX and gs_usb_receive_bulk_callback(), which can
cause a use-after-free or double free of echo_skb[].

In addition, if the controller recovers and re-enters bus-off without an
intermediate non-bus-off state frame reaching gs_update_state(), the
new_state =3D=3D dev->can.state check skips can_bus_off() and breaks subseq=
uent
automatic restart_ms recovery.

> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Is this return 0 unreachable?  Both branches of the switch statement return
directly.

[ ... ]

> @@ -1867,6 +1905,9 @@ static struct gs_can *gs_make_candev(unsigned int c=
hannel,
>  		dev->can.fd.do_get_auto_tdcv =3D gs_usb_get_auto_tdcv;
>  	}
> =20
> +	if (feature & GS_CAN_FEATURE_BUS_OFF_RECOVERY)
> +		dev->can.do_set_mode =3D gs_usb_set_mode;

[Severity: High]
Can can_restart() race with active USB bulk IN and OUT callbacks on
dev->can.echo_skb[], causing a use-after-free or double free?

CPU0 (kworker / netlink)          CPU1 (<softirq>)
can_restart()                     gs_usb_receive_bulk_callback()
  can_flush_echo_skb()              txc =3D gs_get_tx_context(...)
                                    skb =3D dev->can.echo_skb[id]
    kfree_skb(priv->echo_skb[id])
    priv->echo_skb[id] =3D NULL
                                    gs_usb_get_echo_skb(dev, skb, hf)
                                      gs_usb_set_timestamp(..., skb, ...)
                                        <-- use-after-free write

can_restart() calls can_flush_echo_skb() without locking under the
assumption that no frames can be in flight during bus-off.  In gs_usb, bulk
IN URBs, in-flight bulk OUT URBs, and dev->tx_context[] remain active across
CAN_STATE_BUS_OFF because gs_usb_get_gs_can() only filters out
CAN_STATE_STOPPED and higher.

A delayed TX echo in gs_usb_receive_bulk_callback() can therefore write
hwtstamp into or re-queue an sk_buff freed by can_flush_echo_skb().
Similarly, an in-flight bulk OUT URB completing with an error in
gs_usb_xmit_callback() can call can_free_echo_skb() on the same slot and
double free it, and gs_can_start_xmit() can still race with
can_flush_echo_skb() before linkwatch deactivates the qdisc.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gs_usb-new=
-features-v3-0-7aa56a3ee16f@pengutronix.de?part=3D8
