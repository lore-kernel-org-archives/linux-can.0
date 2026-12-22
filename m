Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912489;
	b=1kaeZeOgL//vvdjtIYr9p5gbsYnn6wHq93Z6DyZd9Da44lWOWwqjJ2gdQDzW9jIl0Vz4
	 xUMr7e2BMme7QR0iUl7dUZOudJfqlxRNXwL6dRL7jPwpCne4fyU3DNSRqcrMTQT/arZdh
	 CRjmsVTJZNq3/+BcUD2VGwwWI6gWkdxnYeffhT3xcDttsfuOSFxTPUhHQDnMObbjp4jeU
	 cM6BSJxJc09LJsO2lxSQABzv8L2T+/6sBWvtdM4swVw4Vqrao2j+sX4SAvp34IqMvuEtu
	 qaXfv8kFQn5GXwBBvTGpGVe3u5pcZK6Bysxeh+VIgNS+Sy9ULk0lV/UoMwg8YGecsAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912489;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l4s/Dougr+rqOQWaYC6SYPd8DN16wZbWxTNXbAI5xi8=;
	b=NwENXPn2AVSYjpI6eQqugvboUUN+kYwteL6GoL52U2i5Y0Ho2jkZeuHKrqVnF+pBascU
	 KJtvKQrlNEvvAO4dklIqqVDnhgu2au1dRAeyS+GONlmfAQMVoLw9QLRNuk73JUDE27ioN
	 uM/Skqj3DjiI9udt839nrq/3RGz2oZ6LLiXGdOlSUfkrvdXY7B9R0hLIDCFgyZqeldLo3
	 Ni5pT/YwaEV9Azv41+OdKkfjr+w6yrkvRVsm1PekIPuJrsAWBPpiwde0WmzLqdWhAlQh6
	 nWhb4vTaXmevRlUrLNhYqH4k85SG2o3RvjdvTNZlAkXcL+0OsRD8yCp1DrND86Hk6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgdznGuL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6686606A336
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 04:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgdznGuL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A3CF1F000DA;
	Tue, 22 Dec 2026 04:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797912489;
	bh=l4s/Dougr+rqOQWaYC6SYPd8DN16wZbWxTNXbAI5xi8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KgdznGuLsw9EDGIBvb8ViDJk8irklO0tCMOiY0yUw+qLS9DMThTcxFot09sEWW0BQ
	 41Fg5Gai6YMEo9XjrxVdar7gn8Iy3boMxgI9dKEIDH+U1zrb0QptIuwb4psUY2HO84
	 l522tgFTRVSzuNly8XfGGG5CLDEU44yNf39tX62obg+yTvSTa2sV/kNJ4wBcSVRJ8v
	 STAYXqfazwY5drwx2QDugv6+/M7KTIQCvfI5d6DR8ir2zIOMQrSBKHMEcwBbMiPWAs
	 xaW7QzGeg1g59nkEjP9FrBohnnyNMdgRiiArPWoMHvyan5g1me2D4stGpVnofqEfIo
	 Sk23zNyoHghIw==
Message-ID: <sashiko-outbox-283754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] can: hi311x: fix deadlock in hi3110_open() error path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <179791186952.243262.14859141430025933332@whu.edu.cn>
References: <179791186952.243262.14859141430025933332@whu.edu.cn>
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
Date: Tue, 22 Dec 2026 04:08:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: hi311x: level-triggered IRQ storm and dirty hw state in
  hi3110_open()
--

commit 83ca290c2f8d66cd785a99b11ba2dc5fcef1c95c
Author: Keqin Zhang <2024302183046@whu.edu.cn>

can: hi311x: fix deadlock in hi3110_open() error path

This commit sets priv->force_quit before unlocking priv->hi3110_lock in
the hi3110_open() error path and defers free_irq() until after the unlock.

> diff --git a/drivers/net/can/spi/hi311x.c b/drivers/net/can/spi/hi311x.c
> index ae90e6716de5b..461f5a7737684 100644
> --- a/drivers/net/can/spi/hi311x.c
> +++ b/drivers/net/can/spi/hi311x.c
> @@ -746,6 +746,7 @@ static int hi3110_open(struct net_device *net)
>  {
>  	struct hi3110_priv *priv =3D netdev_priv(net);
>  	struct spi_device *spi =3D priv->spi;
> +	bool release_irq =3D false;
>  	unsigned long flags =3D IRQF_ONESHOT | IRQF_TRIGGER_HIGH;
>  	int ret;
> =20
> @@ -787,13 +788,21 @@ static int hi3110_open(struct net_device *net)
>  	return 0;
> =20
>   out_free_irq:
> -	free_irq(spi->irq, priv);
> +	/* The IRQ thread may already be waiting on hi3110_lock, while
> +	 * free_irq() waits for the handler to finish. Set force_quit so
> +	 * hi3110_can_ist() exits immediately upon acquiring the lock, and
> +	 * defer free_irq() until after hi3110_lock is released.
> +	 */
> +	priv->force_quit =3D 1;
> +	release_irq =3D true;
>  	hi3110_hw_sleep(spi);
>   out_close:
>  	hi3110_power_enable(priv->transceiver, 0);
>   out_close_candev:
>  	close_candev(net);
>  	mutex_unlock(&priv->hi3110_lock);
> +	if (release_irq)
> +		free_irq(spi->irq, priv);
>  	return ret;
>  }

[Severity: Medium]
Can unlocking priv->hi3110_lock before free_irq() trigger a level-triggered
IRQ storm if hi3110_set_normal_mode() fails?

hi3110_set_normal_mode() enables interrupts via HI3110_WRITE_INTE and TX via
HI3110_WRITE_CTRL1 before its mode readback can return -EBUSY.  Unlike
hi3110_stop(), out_free_irq does not clear CTRL1 or INTE, does not read
HI3110_READ_INTF to clear latched flags, and does not disable the IRQ line.

hi3110_open()                       irq_thread (SCHED_FIFO)
  hi3110_set_normal_mode()
    enable INTE and CTRL1.TXEN
    <INT asserted high>
                                    hi3110_can_ist()
                                      mutex_lock(&priv->hi3110_lock)
    returns -EBUSY
  priv->force_quit =3D 1
  mutex_unlock(&priv->hi3110_lock)
                                      skips while (!priv->force_quit)
                                      mutex_unlock(&priv->hi3110_lock)
                                      returns IRQ_HANDLED
                                    irq_finalize_oneshot() unmasks IRQ
                                    <INT still high -> re-fires>  <-- storm
  free_irq()  <-- starved

Because hi3110_can_ist() returns IRQ_HANDLED, spurious IRQ detection does n=
ot
shut the line down and irq_finalize_oneshot() unmasks it.  The SCHED_FIFO
thread then saturates the CPU and starves hi3110_open() (holding rtnl_lock)
until RT throttling kicks in, or indefinitely if RT throttling is disabled.

Leaving HI3110_WRITE_CTRL1 and HI3110_WRITE_INTE enabled with uncleared INTF
flags also leaves the hardware in a dirty state after a failed open.

Requesting the IRQ only after hi3110_set_normal_mode() succeeds (or using
IRQF_NO_AUTOEN and enabling it on success), along with clearing CTRL1, INTE,
and INTF on failure, would avoid both the deadlock and the IRQ storm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179791186952.243262=
.14859141430025933332@whu.edu.cn?part=3D1
