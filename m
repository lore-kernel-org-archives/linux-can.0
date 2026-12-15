Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348933;
	b=x6ME5V99ToZJNJAbc6AHHiagfXg/kBy4OwWLlLdTpr+9t9X9YHcX95RYrbxi4//SeOZk
	 4WFHp34GZR6TiKFtSQrBsdzhL93o2RLjaP/rpdGbuB/D1hO2YhQsIE+MSvLk9WX2KeiOJ
	 zyjp427GNv7qnht08cqkTvf/tn4L3FK7NkPZ9FrqYm3NLcSXFLriZz0YE3v4X5gA+XA3F
	 eBS76/TpWtooQigCaH6X+ypAqqYj6YceUTFG2/dXhhuXu5Gz2LMYvQMh7yct+pp0aodYX
	 s7AmGnN9CfQjpRkgosOws25PW4SJ97pCwgJZwspzKHLf9kJL3AdZ6Lrg2r7W32kq8wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5RJLCdTRDmpn6plozO7rxOYCz1bMqoRJ8/lgNksylvM=;
	b=TsPzQdqRp4Dst8RPWmAbKiY8TH9yN8uo3H7oyDoXJSuERa0nfsDI5xWKIxBTr4Ddq8cx
	 jKZniEJlNJqyrIrTl51HqcpGo/3zEr+GWkFXNFcJDHkK68a5sLmfr2t9eRvC467rYdJZd
	 0vEHwPNqfsVq6KrSBC+nDH9gmNzEie43VZzSu35o/ZAD72PhYA4kMiGpPuWpZleBbYcny
	 fBaVF6xgPXWutKE5A1L1CheQuwBdUPaEgPGFzHTDkaPkqgtAsko/W6RNd1XUhtnyObg8h
	 L20py+318L4tjGYFzQhVIMR9cYB87MkchMwz6YAAX1Wk0dmvqwuBidvlJOzOxgnReFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZXdhuuJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626C3606A31D
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 15:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZXdhuuJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E32211F00936;
	Tue, 15 Dec 2026 15:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348933;
	bh=5RJLCdTRDmpn6plozO7rxOYCz1bMqoRJ8/lgNksylvM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OZXdhuuJJKPgIHB8BkxlWiXVZQ/inyRDjOeIjEgV7xcP2KaWuvhQPLT7Yzcn4cM0Y
	 BnBPM53RgqLVuc5eHPnSGR/JT6F/WMmVmhQ0MHQUNNOcJEpDcAlNSmASscNXSsmwm0
	 EOQaIlKmj/Vgs/DFbuckQXW5ZWNi0VxVIr0gnr6JGGYbUOpAEmCkcI5y8g5PVCPSYx
	 MXnCofYkevFBScKTqbaWjEMbhEor1Zpmq4w9V4eIGAz0JoNHj0Uy0XO9901fJqsTcq
	 k9LcQZ3tjm/VKAmf/aO9O3oLZ8J3KU/mc8AJpiVNiliR/0JdwCeZHbgl3t+q3+cuks
	 WTMP9Ie0eSigg==
Message-ID: <sashiko-outbox-270978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 08/15] can: peak_usb: register the netdevs only once
 all channels are set up
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3TDqXBoYW5lIEdyb3NqZWFu?= <s.grosjean@peak-system.fr>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-8-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
 <20261215-canfd_check_channel_idx-v11-8-f90986b7ff65@peak-system.fr>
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
Date: Tue, 15 Dec 2026 15:35:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] can: peak_usb: deferred STARTED bit widens sibling RX drop
  window on open
- [Low] can: peak_usb: unconditional synchronize_net() in
  peak_usb_ndo_stop()
--

commit dda7df52d44fa5e17fb7f6b1c296e8875250e43d
Author: St=C3=A9phane Grosjean <s.grosjean@peak-system.fr>

can: peak_usb: register the netdevs only once all channels are set up

This patch moves register_candev() from peak_usb_create_dev() to the end
of peak_usb_probe() so netdevs are only exposed after all channels are
initialized.  It also defers setting PCAN_USB_STATE_STARTED until the end
of peak_usb_start(), checks it in the multi-channel RX decoders under RCU,
and adds synchronize_net() and early RX URB killing in peak_usb_ndo_stop().

Link: https://lore.kernel.org/r/179633953785.3146.2072007949033451924@kerne=
l.org
Link: https://lore.kernel.org/r/sashiko-outbox-252922@kernel.org
Link: https://lore.kernel.org/r/179713761617.3133.10991727130789855106@kern=
el.org
Link: https://lore.kernel.org/r/179713761896.3133.14123232738441270694@kern=
el.org

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/c=
an/usb/peak_usb/pcan_usb_core.c
> index f5c39b43b0fa1..4d77cfd6b2f1b 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c

[ ... ]

> @@ -538,8 +546,6 @@ static int peak_usb_start(struct peak_usb_device *dev)
>  			goto err_adapter;
>  	}
> =20
> -	set_bit(PCAN_USB_STATE_STARTED, &dev->state);
> -
>  	/* can set bus on now */
>  	if (dev->adapter->dev_set_bus) {
>  		err =3D dev->adapter->dev_set_bus(dev, 1);
> @@ -549,6 +555,16 @@ static int peak_usb_start(struct peak_usb_device *de=
v)
> =20
>  	dev->can.state =3D CAN_STATE_ERROR_ACTIVE;
> =20
> +	/* mark the channel started only once its open can no longer fail,
> +	 * so that the decoders never handle the records of a channel whose
> +	 * open has failed (the records received until then are dropped, as
> +	 * before the open). Make what dev_start() did and the state above
> +	 * visible to the RX decoders before they see this channel started
> +	 * (paired with test_bit_acquire()).
> +	 */
> +	smp_mb__before_atomic();
> +	set_bit(PCAN_USB_STATE_STARTED, &dev->state);
> +
>  	return 0;
> =20
>  err_adapter:

[Severity: Medium]
Does deferring PCAN_USB_STATE_STARTED past dev_set_bus(dev, 1) widen the
window where already-submitted RX URBs silently drop sibling channel
packets?

peak_usb_start() submits PCAN_USB_MAX_RX_URBS bulk-IN URBs before calling
dev_start() and dev_set_bus(dev, 1).  On multi-channel adapters, both
channels share ep_msg_in, so while the opening channel blocks in
dev_set_bus(dev, 1), its URBs compete with an already-open sibling.

Because PCAN_USB_STATE_STARTED is still clear on the opening channel,
peak_usb_read_bulk_callback() discards the entire USB packet (including
sibling CAN frames, status events, and calibration records) and
immediately resubmits the URB.

On single-channel PCAN-USB, pcan_usb_write_mode() also sleeps for
PCAN_USB_STARTUP_TIMEOUT (10 ms) after turning the bus on, so frames
arriving during that sleep are now dropped too.

Submitting the RX URBs only after dev_set_bus(dev, 1) succeeds would avoid
pulling sibling packets off the shared endpoint while unstarted.

[ ... ]

> @@ -636,6 +652,20 @@ static int peak_usb_ndo_stop(struct net_device *netd=
ev)
>  	struct peak_usb_device *dev =3D netdev_priv(netdev);
> =20
>  	clear_bit(PCAN_USB_STATE_STARTED, &dev->state);
> +
> +	/* the RX callback drops the URBs of a channel that is not started,
> +	 * though on a multi-channel adapter they also carry the records of
> +	 * the other channels: kill them right away
> +	 */
> +	usb_kill_anchored_urbs(&dev->rx_submitted);
> +
> +	/* the RX URBs of a sibling channel may be decoding a record for
> +	 * this one: wait for them to see that it is no longer started, so
> +	 * that no bus-off record re-arms the restart work after
> +	 * close_candev() has cancelled it
> +	 */
> +	synchronize_net();
> +
>  	netif_stop_queue(netdev);
> =20
>  	close_candev(netdev);

[Severity: Low]
Should synchronize_net() be skipped when no connected, started sibling
channel exists?

peak_usb_ndo_stop() runs under rtnl_lock(), so synchronize_net() always
calls synchronize_rcu_expedited() and sends broadcast IPIs across online
CPUs while holding the global RTNL lock.

No sibling RX callback can be running on single-channel adapters, on
multi-channel adapters when no sibling is started, or during
peak_usb_disconnect() after peak_usb_stop_rx() has poisoned all siblings'
rx_submitted anchors.

Gating synchronize_net() on a sibling having both PCAN_USB_STATE_CONNECTED
and PCAN_USB_STATE_STARTED set would avoid these redundant expedited grace
periods.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-canfd_chec=
k_channel_idx-v11-0-f90986b7ff65@peak-system.fr?part=3D8
