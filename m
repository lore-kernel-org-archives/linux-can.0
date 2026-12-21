Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847664;
	b=By5Ecw7inLat+6aiNY+o9gdp9ENd06W0rIvIvsHYAF3FamUooBO4J4t3qbfIJqrIg46D
	 LRodhwYetc7PFsOkSxLkGHJ3rG0cuGIHRKQnVoUKGN7VCtDWcZvPS3n64ICJ4VUAPnX/z
	 hAUWHz17wRf6UTeVpkzoOTxBfF2keVfFOg39oF7hBgjobT+EVlEDeBV753+Mj+AFzXWXA
	 iWRjtcqnLvMS3Mh9Mrlxf798gJQxkA8KyofqJIOK4f8ibeMopDtQWVMGlgWCCZqa/v+BF
	 HGwvR0GypAiviLVf2FNX+lgIyJHeyxuTZ9hZ1WL4feYBqbA947pMeqZl/4vQ/RM8aOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847664;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Z2Ps+yWlFuf3VEygm5FSUGnazDPxad5j5TFmcJGdIKA=;
	b=uxfuKqzElTW0G4h8m2Jepu6ZRgYKyv1FzgwULONkCQzS5GHFdWb3ufBpEYfHz97KQaQi
	 ye5r9XABWPZA4ve48psCobRyzJ6EWPzSjtZGO3u6oBIduuqsEke1PsF9ckgVkNCAXwkA+
	 uUxoRsOabOW3BLYn57Q0N0cDzz9fUqHyj6YyC839AKoXyPFmSVThvFxg9lyAGimTpbLkY
	 p65qFORR2tK7q+EfuozbMaiPWhsRbrJqE88jHX0uHR88UaS8TQQWLaFfwg1dxvN0uCfwV
	 P5LsIr6rGdukMod1vb3Yw1Kf/Ys9uvof8V8dmh8dDpd5U3meroWBRzbGS58mTH7h8wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KhFBm3Ry;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9654C606A334
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 10:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9654C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KhFBm3Ry
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 364BE2021DB;
	Mon, 21 Dec 2026 11:07:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797847661;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z2Ps+yWlFuf3VEygm5FSUGnazDPxad5j5TFmcJGdIKA=;
	b=KhFBm3Ry5DJE3FCggQrr96jFQkYUykMMec83i54SK4Evb2y1kNShIozD+WU6KOBjwBiw0E
	ov/bsuYj7ElOzwaj7lGDnv7XcdErMQcV1rn3+uf+gAtonddazVSCmwz2ZBxKpQ3O1oInyu
	wPeFLcinuP34xMmqu/WYYrBbUe19mawyvOw/m2mH2+kF2ePa+IpTd9NlRLIx4bxEGn+5qd
	0mKNFTAMyPgw6U/fthP7tU5LQ2OicGTLaddCfMeypho2iXULLtNka5ufeQHHqzKp0V+HTW
	7tvWLs0jiyH41EVeZVHY67kqEbRUcPczSoQMWmn4zEmjt/x5K3mJqzC6JMDmgQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797847661; a=rsa-sha256;
	cv=none;
	b=YNMC3Mr33bRHgz1i0ssJwMeaBbZv9lEJKSElZBiLZm00vtkBfHSnco2HVNVe8HM1mqzDcn
	Rz6k0sYewDFjhr/gcO2F9kax8YfH8QKX508J+R96QLawpdX8dyXR/ZjbY0/pK1jNFs30Tf
	2xfru/NOJrOn21pkD5qjJk3rqW7bKdBupe9qyRJTTWiz+CyeyX4H+3faMMhMk7frkFa1ZN
	ZeKFIuzYpisO5ZuEOOvNmxFc1Zk3xs1ly+M60krpBen4c4JNPitP7gL1p8iZ2RrfH4rX8k
	fAKXTNgBysN7I6QvQOJubKc9cqxS3Qz8JftztPCoWN3bzdBHXMD8tP+Z+2QXGA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797847661;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z2Ps+yWlFuf3VEygm5FSUGnazDPxad5j5TFmcJGdIKA=;
	b=AyPIJe0i8LZaAEGcVDI0jl+zPZrJZU41oRtE8yHfdp6s99xSRdDAWULUgzbvS+/Xso9bw8
	SGcn8eALzqNZPSVNG9vhZvUxuGXR4HX/pOD8adMH3LuBspwW2KaVHg6WkrFuZQGOD7rrR2
	cNwYJ79FRXmWw2E0+/a6cyPBobcX0w37n2HwQ2zoQNd/WZ1a8IiQlSjC9Bt1/Qx+g/5JFc
	m3c+rMu5j8BTzuBsoLcfKgx5P8qw+ZxeDJy0RC7lOYp+OXAQvCGKL9NALx5Um9PPxlYRLW
	X8SJQjzKdDsyBx/EZldt9pEWWAWCOJgRL/u1GLMn7WMuwJJq/IodgAGFK73AyA==
Date: Mon, 21 Dec 2026 11:07:40 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Cc: arina.kharlamova@mbzuai.ac.ae, Manivannan Sadhasivam <mani@kernel.org>, 
	Thomas Kopp <thomas.kopp@microchip.com>, Vincent Mailhol <mailhol@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Gregor Herburger <gregor.herburger@ew.tq-group.com>, 
	linux-can@vger.kernel.org
Subject: Re: [PATCH] can: mcp251xfd: remove the gpiochip before freeing the
 candev
Message-ID: <20261221-versed-mature-emu-330f88-mkl@pengutronix.de>
References: <20261129-s2p-d92-v1-1-3344fe3dca9c@mbzuai.ac.ae>
 <43cea1a5-fed3-4a04-b1af-834387435853@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="cxswtpp2xwpbqy7b"
Content-Disposition: inline
In-Reply-To: <43cea1a5-fed3-4a04-b1af-834387435853@oss.qualcomm.com>


--cxswtpp2xwpbqy7b
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] can: mcp251xfd: remove the gpiochip before freeing the
 candev
MIME-Version: 1.0

On 21.12.2026 15:25:23, Viken Dadhaniya wrote:
> Acked-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
>
> On 11/29/2026 1:01 PM, Arina Kharlamova via B4 Relay wrote:
> > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> >
> > The gpio_chip is embedded in struct mcp251xfd_priv, which is the
> > private area of the CAN net_device, but it is registered with
> > devm_gpiochip_add_data(). mcp251xfd_remove() and the error path of
> > mcp251xfd_probe() free the net_device with free_candev(), and only
> > after that the devres release calls gpiochip_remove() on the freed
> > gpio_chip.
> >
> > Register the gpiochip with gpiochip_add_data(), remove it in
> > mcp251xfd_unregister() before the interface goes away, and add the
> > missing removal to the error path of mcp251xfd_register().
> >
> > Fixes: c6106336ec2b ("can: mcp251xfd: add gpio functionality")
> > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > ---
> > Found by checks derived from the spec2patch kernel API specifications,
> > with the help of an AI coding assistant (Claude); I reviewed the
> > analysis and the fix.
> > ---
> >  drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c | 13 +++++++++++--
> >  1 file changed, 11 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c b/drivers/n=
et/can/spi/mcp251xfd/mcp251xfd-core.c
> > index f441f2265299..9f9e58fcc6d7 100644
> > --- a/drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c
> > +++ b/drivers/net/can/spi/mcp251xfd/mcp251xfd-core.c
> > @@ -1983,7 +1983,13 @@ static int mcp251fdx_gpio_setup(struct mcp251xfd=
_priv *priv)
> >  	gc->ngpio =3D ARRAY_SIZE(mcp251xfd_gpio_names);
> >  	gc->names =3D mcp251xfd_gpio_names;
> >
> > -	return devm_gpiochip_add_data(&priv->spi->dev, gc, priv);
> > +	return gpiochip_add_data(gc, priv);
> > +}
> > +
> > +static void mcp251fdx_gpio_remove(struct mcp251xfd_priv *priv)
> > +{
> > +	if (priv->gc.parent)

Why is gpiochip_remove() not called unconditionally?

> > +		gpiochip_remove(&priv->gc);

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--cxswtpp2xwpbqy7b
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayj6ZwAKCRDMOmT6rpmt
0ipuAP9xWrW3WzPdXwfcmSMXYVrMg61LOKHdXedf8k41+uBlswEA6ewa263UYexS
5zCMDCE5VJ3hKIW1CUvjbBZiHBUtZwM=
=IBLT
-----END PGP SIGNATURE-----

--cxswtpp2xwpbqy7b--
