Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797701037;
	b=Zk8bXw6qii1Y672nHQx4b0XKL7ln/5QnVNlUITEmn8Hhj2bvUY/CTYFQVbJuBLaUAubb
	 OniXaNJXjQXTGPYmUEtsVqe0GYjLBopIyknDk6eJfYM/WnY19jIFXaeafIUcWhtc7K2Mu
	 q9JSzWRMqgd8abq6XceDWQpsD7sf+/sZMGOUDuvHyGbykg3R3lCSa2DsJwTxukGewAqvZ
	 ps1cSfPCHTrdyJCmgO4lWkRAd/Gxi39XMknKF+Tagx9Royyo3udrOUheUqUkxpzGVp7J0
	 YLrk9y1BqIz3uMkg8rFh4KbTTEZQGcXIulxNOCPJ/E1UL73hdEbU7LsbHS+SzHUSnbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701037;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=0HE9MAVJzr5OH44j6B4omG0WN36XpY//ftQnodekkpw=;
	b=oeYVDNzL4L5aNaUDo0VU5kEBOlbi3fzfeyV65Rzf7QGDR43e4n3o15arXy71jIzFFZ6M
	 mvM+lv3bdjR7y9SLIw6cxH5yiuvcIubh1tNRh8ctXZiudIKiThYKBYdC2oRP8atN6KqUI
	 D6xUxHLOGfFrDk+4IN+9VCpI4i6GfXbjszYiwAEfUxm2lclcB785PdSDeV41RQoUqgi9X
	 vnAiFtMfsH41wa9b5pfwbhG24dg0wtnvNcqnd5IYYXIJG4RayZjlHEziXmExKnaGHL7Dp
	 gBTof4WexgkmucSk8BDSpoc3KyAlWaY41nd6LVn+ll2S/b09SOVCynPaC89QLNcRzvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=G5yYUaZL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E878606A32F
	for <linux-can@vger.kernel.org>; Sat, 19 Dec 2026 17:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E878606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=G5yYUaZL
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1DBA02001FC;
	Sat, 19 Dec 2026 18:23:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797701027;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0HE9MAVJzr5OH44j6B4omG0WN36XpY//ftQnodekkpw=;
	b=G5yYUaZLV4FOkSPOPYWgUfgq60Ze4mcDO1TiEUzbcP2lJeV4CSVYvrnuRNyIc3BAyjSHde
	33Db6CLVsCkJtcA+NGgeycYVq/LNqSspSL/VQ2RQheT6nh6XRo3/CxvtQE6eHtBTmCInDQ
	ncUYObzp91jxFjtcBn7v94Y9LDfNSHTC8rDtof2ZEW9TMLtA3w8kqIdwn1AkZpyn0cGbem
	Ct4yFCV6ZSftVjWLwV59nQvdS1B2m8m+6uBW8E5UmA0f5SOileF3kVfUjbNCM+IY4QkhUF
	ecXpL/9DEjJv2F+bvVQIW9C4scKkyLzh7yhtVLVCjhTOHDaCVDaOcFeMNyeKkQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797701027; a=rsa-sha256;
	cv=none;
	b=VJZK4mDPLUSN56EBbjyEwM54JaL5Bfquho09lWIePBahF/X5l9LhC7PLdcyY8EcGLMAHUn
	C28vWIrz+gf3gxnl9OReCU3ilQE4aZ9aQELcVc9lsrxVAvecFYupYdaKSQkeR8+TttLCjc
	jDOT4s+SU86ftNJqD5D73jfZbTnhHYQbyZP9U3l9aE0WExbmVD3gVVCBxD7m02SxkSgu48
	pp2fX5pZqYYQq/VFltEvtvRYmGiqFr2dvNPZ6Dhir6Dc+N/C7NuCs1gwOQnbG4Qv/pQR58
	GIo0ArdLqD+6WCYiPSipj/w0Nw4SMN2qL/lnNuUp/XuX6jTLb5VN7KGnQmDdtw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797701027;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0HE9MAVJzr5OH44j6B4omG0WN36XpY//ftQnodekkpw=;
	b=KhVO7FqcB6JE+4xiQAhq4V+O+z3ynZCmWuHGCgXKdAB4CbYiBtV2BLoxXPux6+xQ0TcBGt
	AkaOxgkL+/p9A07MYdvfDVMyypNr58+rhiYbVRL6l5Zd1s5wAuSxk4ndBb8LoqLZv1vWAV
	4DyMo1qmsg6dddocYDxDGWcZ0KO+dwnXNwiRFMvFWFAA0jeAuZQb1MxunJ4cEIIOmeFPz5
	WW2AmB5NuS6EuIIGayNUaD9lC7smtWP1uSUr4MPLDY7FUX4fS09nKQoGvID0b6e2NuwIhC
	Ptx0WitGFvGVvWP+VcGPmIrSuCtPGz179eW7GJs6H8qtpxsjdCExmWTGcBX0sQ==
Date: Sat, 19 Dec 2026 18:23:29 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Vincent Mailhol <mailhol@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, linux-can@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH can-next] can: sun4i_can: add system suspend and resume
Message-ID: <20261219-satisfied-wolf-of-popularity-9b3b94-mkl@pengutronix.de>
References: <20261219171547.1341911-1-angelo.compagnucci@gmail.com>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="fwhhwwjggz6a7574"
Content-Disposition: inline
In-Reply-To: <20261219171547.1341911-1-angelo.compagnucci@gmail.com>


--fwhhwwjggz6a7574
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next] can: sun4i_can: add system suspend and resume
MIME-Version: 1.0

Thanks for you contribution!

On 19.12.2026 18:15:47, Angelo Compagnucci wrote:
> The driver has no PM callbacks. If the interface is up during a system
> suspend, the controller keeps running with its clock on, and nothing
> stops the network queue.
>
> Add suspend and resume callbacks:
> - on suspend, stop the queue, put the controller in reset mode, gate
>   its clock and assert its reset. Any frame still waiting in the TX
>   buffer is dropped.
> - on resume, release the reset, enable the clock and start the
>   controller again with the same bit timing.
>
> An interface that is down is left alone: it is already off.

Can you tell us, how you've tested the patch?

> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  drivers/net/can/sun4i_can.c | 66 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 66 insertions(+)
>
> diff --git a/drivers/net/can/sun4i_can.c b/drivers/net/can/sun4i_can.c
> index 7765f4ef6ac89..227d0e7bac98a 100644
> --- a/drivers/net/can/sun4i_can.c
> +++ b/drivers/net/can/sun4i_can.c
> @@ -911,10 +911,76 @@ static int sun4ican_probe(struct platform_device *p=
dev)
>  	return err;
>  }
>
> +static int sun4ican_suspend(struct device *device)
> +{
> +	struct net_device *dev =3D dev_get_drvdata(device);
> +	struct sun4ican_priv *priv =3D netdev_priv(dev);
> +
> +	if (!netif_running(dev))
> +		return 0;
> +
> +	netif_stop_queue(dev);
> +	netif_device_detach(dev);
> +
> +	sun4i_can_stop(dev);
> +	clk_disable_unprepare(priv->clk);
> +	reset_control_assert(priv->reset);
> +
> +	/* A frame still in the TX buffer is lost */
> +	can_free_echo_skb(dev, 0, NULL);

Can you use can_flush_echo_skb()?

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--fwhhwwjggz6a7574
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaya9iwAKCRDMOmT6rpmt
0kCbAQDH6nOD1m+iyW+mNQg+tMahfesimzOjdAfpNRF7M3XXtQEA9BtRnSj+/O9H
gDOxQYLtl4c/XJyGfClvksHVbKOdZws=
=7acG
-----END PGP SIGNATURE-----

--fwhhwwjggz6a7574--
