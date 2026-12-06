Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594110;
	b=Y27EKJbZg0/8RLeuHJGnKMqFjzAD1ZPVEay9LVIpzCI+7tSspksw5NSXclMRyZDBXk3c
	 QydFJ/0hKXlIcqaVfLtli4dlFdj2PZYKjhU+CWD/KnOUBZQeyrKoxDtdiIGwRIbvvSKEa
	 U+quZNPuk5sUeVMQQeYNasD0AT1Mz8tFA0fwBpKChdpvBPQ7dJOGNIv9/F8YLHHk0gFuG
	 f1iVJkNfgoSOqrG6gHWuR99H6uorOKc3CwGGeQhRwYaI5PL0myKQEqaxCuPpurp0y3Pu4
	 moEKeXKfClC8s0T7F/OKc/4t8cJb62N6F3fqdp+VxsEeRd0FjQJq2ZHjBvn0dB6G0Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1sCrWJq4ZdNpgbo6mnxGiR7/4GmiU74wO8oPL6i4EHw=;
	b=vSY+k78W2lDm92ZCivbisLQ7n77jJm2e/6pWN3QtVPpp7eoj5ON98UolJudTIO3T4FiL
	 JJDA1wsloFBaLpveNVLB2+cmgx9tzGHSi5uhBBard9K5bU8HZ2J6GtDSlIkfOS0NvXxxd
	 LPc5Xs6I8B/BXuhRcPCshdCarlRNmMstryU9ivuhrItw9LeQXiClJFpHg8yzbmWdu/4Vw
	 UleHgrjWde2iPWAWdRu8ueinVnoFyrF7ESQrhima0kpsdmJLBMlv0MkS8Y4s8nC+oq1Sl
	 qNrWHPflNC5OWyjkQUqLFFknaDTkT5vLz65kW2RXlps2PbJdfZHI/N2WZbhpl0M3OLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z58u1WJo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAE9606A32F
	for <linux-can@vger.kernel.org>; Sun,  6 Dec 2026 21:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z58u1WJo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D45F11F0093B;
	Sun,  6 Dec 2026 21:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594110;
	bh=1sCrWJq4ZdNpgbo6mnxGiR7/4GmiU74wO8oPL6i4EHw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z58u1WJog/u41ZH9jqmbFTYHD2v7ffXTyt/QyctX6mycJo5CqyynIpL6+mzfcUSv8
	 st0lVFLKkJbkgeUsmcNux/zeX8Bu5AmS13y07v9Aw/G4wPpToikOwWIjZ71I3lY2If
	 GLVKjMvSZr/e97vnrulhEWoe3E0xKSwmBWcPQxeQhxzlQGecECC5c8l/YAskQ/RUXm
	 TXipsMbJp5uQqcQ1zLIGi/O5oULdpEZIPqy/79eWsVoMLEmaRlEnG+vJ53iOmKf96Z
	 II1fkca3SGtPRz4IEZAz8xGhGr3jeJOqI7IkGOwlXAAr0gJs9Fqm+LP/U6AMEv2v39
	 +8KOJfBmsuIpQ==
Message-ID: <sashiko-outbox-252922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 17/24] can: peak_usb: register the netdevs only
 once all channels are set up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261206173931.2992820-18-mkl@pengutronix.de>
References: <20261206173931.2992820-1-mkl@pengutronix.de>
 <20261206173931.2992820-18-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 21:55:09 +0000
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: peak_usb: RX decoders race with register_candev() on
  sibling channel
--

commit d0f1d1ae1db7ccf9a233c39032f796b4f5db0313
Author: St=C3=A9phane Grosjean <s.grosjean@peak-system.fr>

can: peak_usb: register the netdevs only once all channels are set up

This commit defers register_candev() from peak_usb_create_dev() to
peak_usb_probe() so that all channels of an interface are initialized
before any of their netdevs are exposed. It tracks registered channels
with PCAN_USB_STATE_REGISTERED so peak_usb_disconnect() only unregisters
channels that were registered.

Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-7-abe009=
9b4585@peak-system.fr

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/c=
an/usb/peak_usb/pcan_usb_core.c
> index f5c39b43b0fa1..e5198ec5c760d 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c

[ ... ]

> @@ -1117,13 +1104,40 @@ static int peak_usb_probe(struct usb_interface *i=
ntf,
> =20
>  	for (i =3D 0; i < peak_usb_adapter->ctrl_count; i++) {
>  		err =3D peak_usb_create_dev(peak_usb_adapter, intf, i);
> +		if (err)
> +			goto lbl_disconnect;
> +	}
> +
> +	/* register the netdevs only once all the channels are set up: the
> +	 * channels of an interface share resources (command buffer, firmware
> +	 * info, ctrlmode copied from the 1st channel...) that must not be
> +	 * used through a netdev while a sibling is being initialized.
> +	 */
> +	for (dev =3D usb_get_intfdata(intf); dev->prev_siblings;
> +	     dev =3D dev->prev_siblings)
> +		;
> +
> +	for (; dev; dev =3D dev->next_siblings) {
> +		err =3D register_candev(dev->netdev);
>  		if (err) {
> -			/* deregister already created devices */
> -			peak_usb_disconnect(intf);
> -			break;
> +			dev_err(&intf->dev, "couldn't register CAN device: %d\n",
> +				err);
> +			goto lbl_disconnect;
>  		}
> +		set_bit(PCAN_USB_STATE_REGISTERED, &dev->state);

[Severity: Medium]
Can RX URB handlers for an already-registered channel race with
register_candev() on a sibling channel?

peak_usb_create_dev() now runs dev_init() for every channel before the
registration loop, so pcan_usb_fd_init() and pcan_usb_pro_init() publish
usb_if->dev[1] while channel 1 is unregistered. Once channel 0 registers,
userspace can open it and start RX URBs while channel 1 is registering.

The decoders in pcan_usb_fd_decode_*() and pcan_usb_pro_handle_*() only
check READ_ONCE(usb_if->dev[ctrl_idx]) without checking
PCAN_USB_STATE_REGISTERED or PCAN_USB_STATE_STARTED on the target channel:

CPU0 (probe)                      CPU1 (open / RX URB)
peak_usb_create_dev(ch1)
  pcan_usb_fd_init()
    usb_if->dev[1] =3D dev1
register_candev(dev0->netdev)
                                  peak_usb_ndo_open(dev0->netdev)
                                    peak_usb_start(dev0)
register_candev(dev1->netdev)
  register_netdevice()
    dev_get_valid_name()          peak_usb_read_bulk_callback()
    dev1->netdev->ifindex =3D ret     pcan_usb_fd_decode_status()
                                      dev =3D READ_ONCE(usb_if->dev[1])
                                      alloc_can_err_skb(dev->netdev)
                                        <-- data race on ifindex / name
    WRITE_ONCE(reg_state, ...)        can_bus_off(dev->netdev)
                                        netif_carrier_off(dev->netdev)
                                          <-- races on reg_state

On the normal path this causes data races on dev1->netdev->name, ifindex,
and reg_state, and mutates dev1->can.state and stats before registration
completes.

If netif_carrier_off() sets __LINK_STATE_NOCARRIER before register_candev()
and sees NETREG_UNREGISTERED on a failed netdev_register_kobject(),
linkwatch_fire_event() queues dev1->netdev on lweventlist.

peak_usb_disconnect() then skips unregister_candev() because
PCAN_USB_STATE_REGISTERED is unset and frees dev1->netdev via
free_candev(), leaving a use-after-free in __linkwatch_run_queue().

Checking PCAN_USB_STATE_REGISTERED (or PCAN_USB_STATE_STARTED) on the
target channel in the decoders would avoid touching an unregistered sibling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206173931.2992=
820-1-mkl@pengutronix.de?part=3D17
