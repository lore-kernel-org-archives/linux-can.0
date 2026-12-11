Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999103;
	b=c7Ec/j/eX8FTM6AmEoJBEKOikmHIgnG+YjGD878Zy866Qp3VZRvorflX9SVVXhwGPD+a
	 z0OqDt1H5g/AMRbAX/2b5hz7bL7ulDrZOKyQdX6bXPiBav1+qwm7UnpXT3x7N60Wo0r0/
	 2pKju9SYmpQpnwNKh7U5iHUA2WzzG88QLittKHWbjZtuc4kJ+3D9eJZq05KCnoITAxd/D
	 mrsuUckGvzwRaHNRjRYEUsxHADnGR/E/4vlR6KwRMnn+Zdgo435hgKnR9VGK5/zkWHhUc
	 J00vFTCGVkw8fOvGYSOet56KwIhe2uJGrfVvhJZd3jeK+mkYqbxYipW8pffcx+CcT4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tK2K2pzwCu4xNB8+zgCSCS7i64jJ5o9yEC8eejFwXIY=;
	b=jj0X5raSQc2hQwsUbifWBxiuYQhzNIIVxKPXJBczpfpT33kAtE8bAyXCqZ/t0FJrwtYX
	 34GyZPtev3D+/6iA0jv2BXq4VvfnuJEmMDmOZIxJnO23ZxLtWPTd465AjJuTf25OMCc4E
	 c0JqKVb/l4WRRMGY5lnD0zeVIMgajJL0pGFgomQ+HPMsQpalSXckensdrgPRsHkD/M93V
	 /fgslXmudDuIf9RZ8baYDqdOUqd2wpiwT3bYg9RX08+yZBvX8U8ijsgDXZu1lcKXe9ph/
	 sXp5qPF9NuIggY2czxAJJj9DCerEG6I1bIUUuf9P2STY6yCvf4viA36xc/8HKAXo3AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1cqYsic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AEC606A339
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 14:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1cqYsic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943521F0156B;
	Fri, 11 Dec 2026 14:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999102;
	bh=tK2K2pzwCu4xNB8+zgCSCS7i64jJ5o9yEC8eejFwXIY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W1cqYsicXOkDu3utIRyRr9bER6cXv8EKPyhnZNxIk+PHjtebYsBYyjFySOHJY8FIs
	 ROJmTIv43qSJbhQnByOjT9TugVKwWIKAiPhj8AGZU5dcRRkQ0NMle/yyPcmSvuS4q3
	 yf/wd45P3WEUMygZ95SOpGlXzxBQbbXw+v8+v7RmXbUPQ2Pxtjz330oyabSaqjxZBJ
	 MP0r16WpOZX0hHabrqguknHFBa97nwaCykDsnUPw+fAfCJuYxI08iymXB8vzkMP+/6
	 0gnsKlckqyxJlAxWwO+SqrHSkK4CjOeWI2a/wId8oGmdRMvNxwL/lza7wj7el/2obB
	 rdCz12+Hn6EmA==
Message-ID: <sashiko-outbox-263667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 2/8] can: gs_usb: gs_usb_get_gs_can():
 consider network interface not setup until GS_USB_BREQ_MODE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261211-gs_usb-new-features-v3-2-7aa56a3ee16f@pengutronix.de>
References: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
 <20261211-gs_usb-new-features-v3-2-7aa56a3ee16f@pengutronix.de>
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
Date: Fri, 11 Dec 2026 14:25:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: gs_usb: open error path races with RX callback on
  can.state and offload
--

commit 76a431d8769c9a5ab9ced2f3c22530281e65d1b7
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_usb_get_gs_can(): consider network interface not setup unti=
l GS_USB_BREQ_MODE

This commit adds a dev->can.state check to gs_usb_get_gs_can() and uses
WRITE_ONCE()/READ_ONCE() on dev->can.state so RX URBs for an opening
channel are ignored until GS_USB_BREQ_MODE is sent.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 02a529f8b0f0a..a5de7f804fe0c 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c

[ ... ]

> @@ -1211,15 +1214,15 @@ static int gs_can_open(struct net_device *netdev)
>  	}
> =20
>  	/* finally start device */
> -	dev->can.state =3D CAN_STATE_ERROR_ACTIVE;
>  	dm.flags =3D cpu_to_le32(flags);
> +	WRITE_ONCE(dev->can.state, CAN_STATE_ERROR_ACTIVE);
>  	rc =3D usb_control_msg_send(dev->udev, 0, GS_USB_BREQ_MODE,
>  				  USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
>  				  dev->channel, 0, &dm, sizeof(dm), 1000,
>  				  GFP_KERNEL);
>  	if (rc) {
> +		WRITE_ONCE(dev->can.state, CAN_STATE_STOPPED);
>  		netdev_err(netdev, "Couldn't start device (err=3D%d)\n", rc);
> -		dev->can.state =3D CAN_STATE_STOPPED;
> =20
>  		goto out_usb_kill_anchored_urbs;
>  	}

[Severity: Medium]
Can an in-flight RX callback clobber dev->can.state here when
GS_USB_BREQ_MODE fails?

CPU0                                CPU1
gs_can_open()
  WRITE_ONCE(dev->can.state,
             CAN_STATE_ERROR_ACTIVE)
  usb_control_msg_send(...)
                                    gs_usb_receive_bulk_callback()
                                      gs_usb_get_gs_can() /* passes */
  /* returns error */
  WRITE_ONCE(dev->can.state,
             CAN_STATE_STOPPED)
  goto out_usb_kill_anchored_urbs
  can_rx_offload_disable()
                                      gs_update_state() <-- clobbers state
                                      gs_usb_rx_offload()
                                      can_rx_offload_irq_finish()

If an error frame arrives while GS_USB_BREQ_MODE is in flight,
gs_update_state() can overwrite dev->can.state below CAN_STATE_STOPPED
after the failure path resets it.  That leaves the closed interface with
a stale state and defeats the new guard in gs_usb_get_gs_can() on reopen.

When parent->active_channels > 0, out_usb_kill_anchored_urbs skips
usb_kill_anchored_urbs() without synchronizing with running RX callbacks
before can_rx_offload_disable().  The callback can then queue SKBs via
gs_usb_rx_offload() after NAPI is disabled, stranding them until reopen.

Even for the first channel, usb_kill_anchored_urbs() runs after
CAN_STATE_STOPPED is written, and dev->can.state is never reset again
afterward.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gs_usb-new=
-features-v3-0-7aa56a3ee16f@pengutronix.de?part=3D2
