Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665336;
	b=fE8/LNh1Kfo31+6+pmb+eOs7GOXLBgvliWQAdyaN4VqY+QEDySPS4VqEpnaZ9IgPIuV3
	 ub6yeIuwjuzNq2EC4SPWPg5S6vmAzwUsB1/BF6lDAynPH+ZMu27+cge/sKDKcHIuEv+A6
	 PV9qbOw4MXGi6mkcWPR25ZfNRPgLB3Q2WALG69DuzYhIlqeSEei6XFwqIqxyy/QN9jEWu
	 NnTelCQnUVdoI6j+VVjlzEHFUIgq5zBcstrrk9bVfs5602FuPWZ8cPU/Wqkho7pfw46Ua
	 lcUyPxPX9VXl50Rw3dW8pYZsNYVxS8teaY493JAwGClFfNUrtbm/RaWgNDaL/s9DZZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665336;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gxudJyPbwTIfU8IMcrKScQRHOr7XJ+iQPY5V3wV+sZY=;
	b=XBMljEl3gP1f9BU2x8I+wBLNxloF4pyq1PqXdhxxJ3JetkzJomj20w3qIP3l89xaWKnQ
	 t15SabgewHgX0dphlUUiebq92/YufCngvKg/YfQgbRBfhTdflWDzPs9pHxKLATv2VO+Fg
	 Gh3Ax40/2V1rr0Y42iHPG75KObjKj4HWMqW79qyhoafAupNAg7jO/FCmxW5bUhOVOZ28E
	 aP7H2gwfupOgiGPL99Fs9CEWvYHVosTnKuvrT9BUdEeZ0sR97cQWQbD22ecnOgfn+AKZj
	 tmNEmQY63lclDGI8vOx52ZNiFGM6xj/TF4H7/CmlgF/mDUvWEp+aCt9KW+DsNGdc7pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJL80vUU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9E2606A336;
	Mon,  7 Dec 2026 17:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJL80vUU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94DBE1F00936;
	Mon,  7 Dec 2026 17:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665336;
	bh=gxudJyPbwTIfU8IMcrKScQRHOr7XJ+iQPY5V3wV+sZY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UJL80vUUgKMOhDL5ixZs1mXEqyq5x5zSum9s8MoDRPR8ueshbjbC7pjV5P6DVmL7c
	 Hhh1lDxMyLgZrD3Fh/z/d3ry9+9P1zGD6Beyc8ehcL77o4KWhLRbBNwWX0Ns27cKf+
	 odPNbYXNxyst81eQnckIkkwDmCo+o+8aVEdhP9wHwX5fejRjrknYtc3G+SVCgA494f
	 XQy3AxHhKeIAr7MeM2dDvyyDpgfmmlUO6xmhn2RxO8Il/qO1DxQuvfXm8WMHPe85tK
	 dKPgxvDMBBExgNcEYZMzt3XOf5k0zQm/SOsbWHMNRpYm0b/VwYBMiG8yEX7kLCctZU
	 Zqf9iuWhEJfGQ==
Subject: Re: [PATCH net-next 17/24] can: peak_usb: register the netdevs only
 once all channels are set up
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, kernel@pengutronix.de, o.rempel@pengutronix.de
Date: Mon, 07 Dec 2026 17:42:15 +0000
Message-ID: <179666533514.3148.1632499371940744479@kernel.org>
In-Reply-To: <20261206173931.2992820-18-mkl@pengutronix.de>
References: <20261206173931.2992820-18-mkl@pengutronix.de>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] can: peak_usb: RX decoders race with register_candev() on
  sibling channel
- [Low] This patch moves dev_init(), dev_set_bus(dev, 0) and
  dev_get_can_channel_id() in peak_usb_create_dev()…

Pre-existing issues:
- [Low] On PCAN-USB Pro and the PCAN-USB FD family, the first channel's
  dev_init() changes device state.

--

can: peak_usb: register the netdevs only once all channels are set up

This patch moves register_candev() out of peak_usb_create_dev() and into
peak_usb_probe(). The netdevs are now registered only after dev_init(),
dev_set_bus(dev, 0) and dev_get_can_channel_id() have run for every
channel. peak_usb_disconnect() now unregisters only the netdevs flagged
with the new PCAN_USB_STATE_REGISTERED bit.

Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-7-abe0099b4585@peak-system.fr

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
> index 5dfc2292362da..c243b8f85e32d 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
> @@ -390,9 +390,12 @@ static int pcan_usb_get_can_channel_id(struct peak_usb_device *dev, u32 *can_ch_
>  	int err;
>  
>  	err = pcan_usb_wait_rsp(dev, PCAN_USB_CMD_DEVID, PCAN_USB_GET, args);
> +	/* explicit use of dev_xxx() instead of netdev_xxx() here: this is
> +	 * also called during probe, before the netdev is registered.
> +	 */
>  	if (err)
> -		netdev_err(dev->netdev, "getting can channel id failure: %d\n", err);
> -
> +		dev_err(dev->netdev->dev.parent,
> +			"getting can channel id failure: %d\n", err);

[Severity: Low]
This comment says netdev_xxx() should not be used before registration.
Should the same rule apply to the command helpers that run on the same
probe paths?

With this patch, dev_init(), dev_set_bus(dev, 0) and
dev_get_can_channel_id() all run before register_candev(). Several helpers
they call still log on the unregistered netdev.

In pcan_usb.c, there is pcan_usb_send_cmd():

	if (err)
		netdev_err(dev->netdev,
			"sending cmd f=0x%x n=0x%x failure: %d\n",
			f, n, err);

and pcan_usb_wait_rsp():

	if (err)
		netdev_err(dev->netdev,
			"waiting rsp f=0x%x n=0x%x failure: %d\n", f, n, err);

In pcan_usb_pro.c, the netdev_err() calls in pcan_usb_pro_send_cmd() and
pcan_usb_pro_wait_rsp() and the netdev_info() in pcan_usb_pro_send_req()
are on the same paths. So is the netdev_err() in pcan_usb_fd_send_cmd() in
pcan_usb_fd.c.

These are reached from pcan_usb_init(), pcan_usb_pro_init() and
pcan_usb_fd_init() (firmware info, drv_loaded, clock domain, LED). They are
also reached from the dev_set_bus(dev, 0) callbacks and the PCAN-USB Pro
channel-id read.

If a USB command fails during probe, these messages now print with
"(unnamed net_device) (uninitialized)" instead of the canN name.

On PCAN-USB, a failed channel-id read now prints two lines in two styles:
the netdev_err() from pcan_usb_wait_rsp(), then the new dev_err() here.

The commit message only mentions the PCAN-USB channel-id message. These
netdev_err() and netdev_info() calls are also still unchanged at the end
of the series, in "can: peak_usb: don't send uninitialized heap bytes in
restart commands".

>  	else
>  		*can_ch_id = args[0];
>  
> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> index f5c39b43b0fa1..e5198ec5c760d 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c

[ ... ]

> @@ -1117,13 +1104,40 @@ static int peak_usb_probe(struct usb_interface *intf,
>  
>  	for (i = 0; i < peak_usb_adapter->ctrl_count; i++) {
>  		err = peak_usb_create_dev(peak_usb_adapter, intf, i);
> +		if (err)
> +			goto lbl_disconnect;
> +	}
> +
> +	/* register the netdevs only once all the channels are set up: the
> +	 * channels of an interface share resources (command buffer, firmware
> +	 * info, ctrlmode copied from the 1st channel...) that must not be
> +	 * used through a netdev while a sibling is being initialized.
> +	 */
> +	for (dev = usb_get_intfdata(intf); dev->prev_siblings;
> +	     dev = dev->prev_siblings)
> +		;
> +
> +	for (; dev; dev = dev->next_siblings) {
> +		err = register_candev(dev->netdev);
>  		if (err) {
> -			/* deregister already created devices */
> -			peak_usb_disconnect(intf);
> -			break;
> +			dev_err(&intf->dev, "couldn't register CAN device: %d\n",
> +				err);
> +			goto lbl_disconnect;
>  		}

[Severity: Medium]
With this patch, dev_init() now runs for every channel before any
netdev is registered. On the multi-channel adapters, pcan_usb_fd_init()
and pcan_usb_pro_init() end by publishing the channel to the RX
decoders with smp_store_release() on usb_if->dev[ctrl_idx]. So
usb_if->dev[1] is already visible while dev1->netdev is still
unregistered. Before this patch that could not happen, because
register_candev() completed before dev_init() was called.

This loop then registers the channels one at a time, and
register_netdev() drops rtnl_lock() after channel 0. Can userspace, or
udev/systemd-networkd, bring up can0 before register_candev() has run
for can1?

If so, peak_usb_ndo_open() on can0 submits RX URBs on the shared
bulk-IN endpoint. The decoders only check that usb_if->dev[ctrl_idx] is
non-NULL. They don't check whether that channel is registered or
started. This applies to pcan_usb_fd_decode_canmsg(),
pcan_usb_fd_decode_status(), pcan_usb_fd_decode_error(),
pcan_usb_fd_decode_overrun(), pcan_usb_pro_handle_canmsg() and
pcan_usb_pro_handle_error().

A record tagged for channel 1 then runs can_change_state(),
can_bus_off(), alloc_can_skb() and netif_rx() on dev1->netdev. That
runs concurrently with register_netdevice() writing dev->name,
dev->ifindex and dev->reg_state on the same netdev.

The registration failure path looks worse. can_bus_off() calls
netif_carrier_off():

	if (!test_and_set_bit(__LINK_STATE_NOCARRIER, &dev->state)) {
		if (dev->reg_state == NETREG_UNINITIALIZED)
			return;
		atomic_inc(&dev->carrier_down_count);
		linkwatch_fire_event(dev);
	}

Suppose the decoder sets __LINK_STATE_NOCARRIER before
register_candev() does. Suppose it then reads dev->reg_state after
register_netdevice() has failed in netdev_register_kobject() and set
NETREG_UNREGISTERED. Then linkwatch_fire_event() queues dev1->netdev on
lweventlist with a tracker reference.

register_candev() returns an error, so PCAN_USB_STATE_REGISTERED is
never set on that channel. peak_usb_disconnect() skips
unregister_candev() and calls free_candev() on a netdev that is still
queued for linkwatch. __linkwatch_run_queue() then uses the freed
netdev.

This needs a multi-channel adapter, can0 opened inside this window,
and the device sending a record for a channel that was never started.
That makes it unlikely, but nothing later in the series closes the
window.

Should the decoders drop records for a channel without
PCAN_USB_STATE_STARTED set? Or should usb_if->dev[] only be published
once the netdev has been registered?

[Severity: Low]
This isn't a bug introduced by this patch, but this register_candev()
failure path adds one more way to leave the adapter in its "driver loaded"
state with no driver bound.

On the PCAN-USB FD family, pcan_usb_fd_init() calls
pcan_usb_fd_drv_loaded(dev, 1), pcan_usb_fd_set_clock_domain() and
pcan_usb_fd_set_can_led(dev, PCAN_UFD_LED_DEF). On PCAN-USB Pro,
pcan_usb_pro_init() calls pcan_usb_pro_drv_loaded(dev, 1) and
pcan_usb_pro_set_led().

When probe fails after that, cleanup goes through:

peak_usb_probe()
  lbl_disconnect:
    peak_usb_disconnect()
      dev->adapter->dev_free(dev)

pcan_usb_fd_free() and pcan_usb_pro_free() only release software state.
Only pcan_usb_fd_exit() and pcan_usb_pro_exit() send drv_loaded(0) and
LED-off:

pcan_usb_fd_exit() {
	...
	pcan_usb_fd_set_can_led(dev, PCAN_UFD_LED_OFF);
	...
		pcan_usb_fd_drv_loaded(dev, 0);
	...
}

These exit callbacks are only reached from peak_usb_do_device_exit() at
module unload. That function walks usb_get_intfdata(intf), which
peak_usb_disconnect() has already set to NULL.

The baseline code already did this after a dev_set_bus() failure, after a
sibling probe failure, and on every normal unbind. With this patch, a
register_candev() failure on single-channel FD adapters now also happens
after dev_init() rather than before it.

Should peak_usb_disconnect() call dev_exit() for the channels whose
dev_init() succeeded?

> +		set_bit(PCAN_USB_STATE_REGISTERED, &dev->state);
> +
> +		netdev_info(dev->netdev,
> +			    "attached to %s channel %u (device 0x%08X)\n",
> +			    peak_usb_adapter->name, dev->ctrl_idx,
> +			    dev->can_channel_id);
>  	}
>  
> +	return 0;
> +
> +lbl_disconnect:
> +	/* unregister (if needed) and free already created devices */
> +	peak_usb_disconnect(intf);
> +
>  	return err;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206173931.2992820-2-mkl%40pengutronix.de
