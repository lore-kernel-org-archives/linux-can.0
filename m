Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517071;
	b=dv3crMj0WJYKys9rj5ILG8Q3z0uFe9p73sDPdjYOrpWIU74YrzkT/SFoNiuPtweu3R7w
	 +ivrfKyP/VV7jarx0Kzka55gbceeVQ6c2vbPWVU1hJJ6rM4ev7OYcKXcWG91uQZZbUT1g
	 iXDT0IBK5gehsCRLlSZKTAncRsVo43GULGOjEIND6Qqyq/iFd251JRmjuXH9nBNlTvcvR
	 pH20SZCzo+Wi0BqicmZM/dkaIW8CrjVWJkwqWa98e79FWUb1eu2cfUXS6AtCBEWs7RnKo
	 aEPBGuX0eNSvdnb/5FPQBgpVW/Zh5hnOZKeRFhCFMvOKxySjV0/VQsCqrO+z5EOpfMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517071;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CZEBzxXS876VoyxMSak3X5+Ql3h6nM3cVsVdmtJ3gBY=;
	b=sO+QTqWKNRYft4K6pu/f5zRZyTGzRmJ394BkCFauWBAlOGDvnRY80A7BxLjPU3snhwtq
	 ntFHpqtXEY8nsQhMSKmaVgREv6hxLN7ZYHKI3P7WjABKxop5U0dH03tbBbD46Bv+2AXS8
	 /uA5bIrFU7biWnTEWGlI5QfDdiwwGVQETkWKjAVTOEVJ3vgmgYoDV4nmLS6b/lnUcSD+O
	 27DKlr3uhTd6/nlbaXtL3njr7AxFdnrHcJtxgbRFaZG/primJX48uE+cKa7m4z4ugHmUX
	 q68SskskXB+87I/AfX/mMUs1RvCN9F/vbifwYNWqaHgBsXb0uuagXR92EMPy1R6rJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAIyyucc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D076606A31D
	for <linux-can@vger.kernel.org>; Thu, 17 Dec 2026 14:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAIyyucc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09EA21F01564;
	Thu, 17 Dec 2026 14:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517071;
	bh=CZEBzxXS876VoyxMSak3X5+Ql3h6nM3cVsVdmtJ3gBY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NAIyyucc6wmUWg7IVl+hgdC19A2MX2Pq+F2b6/T/gryyaV2qJZPgVx9vCvL8hzlMV
	 TEFI7ky4Eu1fVKGvPkAK+1KLiGzIueWgL4AKbG7BE2hrjnN8zFstmEI9PAhxHzWLOw
	 oQ+Csy93N00Qzfyh8o8tEvWx7eklB3gC2WAhn0ppE8qC1Waz50YMUS47MfyH7bYi+m
	 FiHSbxfFgpUQmEjSUFsQ6wjlubV/dfLrg7nBeZUEMo69SZyzkcjLMmpsBjl3M+e/aQ
	 2TCnBLBP29Ie+rMVYXlcozAnL5aSOqRUXXnNtmOKwWKe+QLsE5I8+e+jgLHx7s7uDs
	 05VuUNTWDqHKw==
Message-ID: <sashiko-outbox-275465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 08/15] can: peak_usb: register the netdevs only once
 all channels are set up
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3TDqXBoYW5lIEdyb3NqZWFu?= <s.grosjean@peak-system.fr>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261217-canfd_check_channel_idx-v12-8-adc1da3ca7b8@peak-system.fr>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
 <20261217-canfd_check_channel_idx-v12-8-adc1da3ca7b8@peak-system.fr>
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
Date: Thu, 17 Dec 2026 14:17:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] can: peak_usb: deferred STARTED bit widens RX packet loss on
  open
- [Low] can: peak_usb: unconditional synchronize_net() in
  peak_usb_ndo_stop()
--

commit 22a0c4fa53799e696163f013bd81399237de47a7
Author: St=C3=A9phane Grosjean <s.grosjean@peak-system.fr>

can: peak_usb: register the netdevs only once all channels are set up

This commit defers register_candev() until all channels of a peak_usb
interface are initialized, ignores RX records for channels without
PCAN_USB_STATE_STARTED set, and synchronizes peak_usb_ndo_stop() with RX
decoding via RCU.

Link: https://lore.kernel.org/r/179633953785.3146.2072007949033451924@kerne=
l.org
Link: https://lore.kernel.org/r/sashiko-outbox-252922@kernel.org
Link: https://lore.kernel.org/r/179713761617.3133.10991727130789855106@kern=
el.org
Link: https://lore.kernel.org/r/179713761896.3133.14123232738441270694@kern=
el.org

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/c=
an/usb/peak_usb/pcan_usb_core.c
> index 4d508c68de2c7..2b2ffa2f908f7 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c

[ ... ]

> @@ -539,8 +547,6 @@ static int peak_usb_start(struct peak_usb_device *dev)
>  			goto err_adapter;
>  	}
> =20
> -	set_bit(PCAN_USB_STATE_STARTED, &dev->state);
> -
>  	/* can set bus on now */
>  	if (dev->adapter->dev_set_bus) {
>  		err =3D dev->adapter->dev_set_bus(dev, 1);
> @@ -550,6 +556,16 @@ static int peak_usb_start(struct peak_usb_device *de=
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
Does deferring PCAN_USB_STATE_STARTED past dev_set_bus(dev, 1) widen silent
RX packet loss for already-open sibling channels?

peak_usb_start() submits PCAN_USB_MAX_RX_URBS bulk-IN URBs on ep_msg_in
before calling dev_start() and dev_set_bus(dev, 1).  On multi-channel
adapters, all channels share ep_msg_in, so while the opening channel blocks
in dev_set_bus(dev, 1), its URBs compete with an already-open sibling.

When a packet lands in one of those URBs, peak_usb_read_bulk_callback() sees
PCAN_USB_STATE_STARTED clear and skips dev_decode_buf(), silently discarding
sibling frames and status updates.  Before open, the closed channel had no
RX URBs submitted and did not steal sibling packets.

On single-channel PCAN-USB, pcan_usb_write_mode() also sleeps for 10 ms
after enabling the bus, so frames arriving during that sleep are now dropped
as well.

> @@ -637,6 +653,20 @@ static int peak_usb_ndo_stop(struct net_device *netd=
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
Can this synchronize_net() be skipped when no sibling channel has active RX
URBs?

__dev_close_many() calls ndo_stop() per device under rtnl_lock(), so
synchronize_net() always escalates to synchronize_rcu_expedited() and sends
broadcast IPIs across online CPUs, scaling per open channel on teardown.

The wait is unnecessary on single-channel adapters, when no sibling is
started, and in peak_usb_disconnect() where peak_usb_stop_rx() already
poisoned rx_submitted on all siblings.  Gating it on
PCAN_USB_STATE_CONNECTED and a started sibling avoids those extra barriers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-canfd_chec=
k_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr?part=3D8
