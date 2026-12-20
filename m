Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797748004;
	b=wPSf+QFnrprf0WPnka8ZNznmPHp85I9yRRMpmnYApoKd1abjYseD/U8ghpqFcZcUpSGN
	 PHgmnfLAL8KX1ClMTpSlR2UMcQ40DO1S0gnV7tUmdxeldDxxhy6p0e1GANyYz9MDzXBax
	 ZnInQfxV/AoBAGxVTq7UKAYGGCqEW2O2LIXwfewDZFkxSR++ttL+25D09JsYNXUt6IpCK
	 +SV6CMfLEYVUdLiy/R3eaKbIkBuYQu15JLIwTAO7K4vfYMpxXs83/oraCWCi+7LWnB5dR
	 MbZ6pmTcHIxLX26n4pEuQInq0lgh4xeZrVt5z2vnMJQshDCi2cOFVne0gWsNLWEo+xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uyJs0NEI0rt5Sjc115ukoJDdMKYjHtHM+pqeoTEVbB8=;
	b=IjKG9ZwyK3CNYSDd1nTizaZFkIPPjH+Mr8U8bjr7YbjLfHsP4k0zCd4/U+8PQI0HlkM2
	 RLmBBGGtLVQpbkqfqSM04Jky9Vh43xVJtMkVO+2eUPCCdra2+M+S3oQ0PQCW0hTOm6EIa
	 Eq8rjLo899ShTNicTupvlWASh9VYmgNy1zL/1Y6z/bOGdeMEqhNhltMtsg2z24NJUdjQ/
	 hvYv1WEG4Mq1bgbffECD4Q7rtG4iFfDBIVi/8ML4gozwwx0lz8fmDTQ0450KsXxQCcuDE
	 k0nyxUmizWOszWg6tNsoqRS2MDX4apA4kum1iwpqVbluoyqCzCoTo0+K/AvPvRee+iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4A2yOM3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0DA606A31A
	for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 06:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4A2yOM3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06F3A1F000D9;
	Sun, 20 Dec 2026 06:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797748004;
	bh=uyJs0NEI0rt5Sjc115ukoJDdMKYjHtHM+pqeoTEVbB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M4A2yOM3JJF6S3/8LAeQiVdr7OjV+3/ewcBUnkxN7hchbwsBtqLn4teGD4krYldoJ
	 ihs/btSwI7ujvsMR5TUnp8S5dQb+Nt2NVdZf4guw2sjUW+ATF1WXKnVUc9XD2BaIwN
	 gI8ccNvDt3ti+9Q0gGO/0TK9iGr1QsXWecHZuVzN2qCaMqsGi/rG96n8/hRugsccVF
	 yRQZia12zu9xU1K9YVmxPK5Kd3RpAgRCgYrEMfRRkp+4BBDUQmY9XjDYpxAw9KlTfC
	 UtK2cLf2h5kMhcs1sDDqUhCBPZqGhK8wkP04He0A2SHYvezI8GPLAcHQUT5vOavln7
	 w83SDdQZvj8gQ==
Message-ID: <sashiko-outbox-280133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] can: mcba_usb: stop the RX URBs when probe fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Chao" <liuc63@xiaopeng.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261220060847.1690659-1-liuc63@xiaopeng.com>
References: <20261220060847.1690659-1-liuc63@xiaopeng.com>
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
Date: Sun, 20 Dec 2026 06:26:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] can: mcba_usb: double free of priv->rxbuf in mcba_usb_probe()
  error path
- [Medium] can: mcba_usb: double-free of rxbuf in mcba_usb_probe() error
  path
--

commit e2cf5408241799a2ed10c0435648a3af9f2b1167
Author: Liu Chao <liuc63@xiaopeng.com>

can: mcba_usb: stop the RX URBs when probe fails

This commit adds a call to mcba_urb_unlink() in the probe error path of
mcba_usb_probe() after unregister_candev() to stop submitted RX URBs
before freeing the CAN device.

> diff --git a/drivers/net/can/usb/mcba_usb.c b/drivers/net/can/usb/mcba_us=
b.c
> index 04170326dc7e1..0171f7dee8fbb 100644
> --- a/drivers/net/can/usb/mcba_usb.c
> +++ b/drivers/net/can/usb/mcba_usb.c
> @@ -884,6 +884,7 @@ static int mcba_usb_probe(struct usb_interface *intf,
> =20
>  cleanup_unregister_candev:
>  	unregister_candev(priv->netdev);
> +	mcba_urb_unlink(priv);

[Severity: Medium]
Can this double free the coherent DMA buffers in priv->rxbuf[]?

mcba_usb_probe() registers the netdev before calling mcba_usb_start(),
so userspace can bring the interface up while RX URBs are being set up.
If mcba_usb_start() then fails partway through, unregister_candev()
closes the interface via mcba_usb_close() -> mcba_urb_unlink(priv).

mcba_urb_unlink() calls usb_free_coherent() on each priv->rxbuf[i]
without clearing the pointer to NULL.  The second mcba_urb_unlink(priv)
call here then frees the same non-NULL buffers a second time,
corrupting the USB HCD DMA pool or slab allocator.

Setting priv->rxbuf[i] =3D NULL after usb_free_coherent() in
mcba_urb_unlink() would make it safe to call more than once.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220060847.1690=
659-1-liuc63@xiaopeng.com?part=3D1
