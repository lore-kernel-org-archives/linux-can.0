Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975614;
	b=fk1ddn0CW2u18qheompU5FJHYreGIFl2mSHgkNYZIEOc8ajj35oheOwRNoj7H6gr1Z8t
	 HcEY7GZzSyMHk7SEg3nFX8Y/Bd+daMjafGZFS4s9Uwmwz12D8GLxRgnwMoOcTxvjRWiix
	 juvOXoE58hzs3aAE4DFRrj7VnGbjiCN3AJ3at62W0eJqlK3VTNpE1vpqFX8GaHqX4pwYV
	 RffgeX03Vp/RgsgCE7j+p3po9aL6Uilvh+hATn9EjJnpcKEAKKKaW83wj7f6XDDp/MbzP
	 cB0ZmnjUh+tdlqN3sqXTtFJ98dMyV4c3ml6Xhzx5lkTZos5sarVUJo0pspq6SrV/JGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975614;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=kHk3nc6i5RX5PWXB8Z7/Yzf9hr5uMVV1GBcowlhsqOo=;
	b=csFPlUNOEBB8W9iDoxsnjw5+PIHnSULDDKbmCpGYYHZjgKnsdrZt96bMp/ADkK8olwdV
	 bnQEScR4vEopGZsty/aTKJykxVp+3dHmbba9p7ILY8a+YFIu6RjFv2r9gtKT9X3AC8pso
	 LISfnf7aVUKRQcR+Aavlcjg5lV21pr+kZoJsfkrQT2z36WUg6ALhwKnBQjgTdkPV8bXzi
	 LJBh/W/WBuGSwS8oarto7wJbyg7TJH6oErd2l1iCdj3//JpqEOjNgZY9BbjM3DlLf4KCR
	 cWxePdqA2sOXGt2IIgm7knwoqQlgRn0c7j8NN2T8yMMIuBc0mjbEp6Aml0sWKb5nlwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KxQP4BTS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29981606A31D;
	Fri, 11 Dec 2026 07:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29981606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KxQP4BTS
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 88C32200B8F;
	Fri, 11 Dec 2026 08:53:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796975604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=kHk3nc6i5RX5PWXB8Z7/Yzf9hr5uMVV1GBcowlhsqOo=;
	b=KxQP4BTSIZtBuwnV2KHL3MgG8HAq5Pyl3U69rSiHde0G6U9E+ReGd9RbCcMcpzFfvpW7Ys
	I9OEKqO6hSxmUKvwrWYsifj3rO0q2P+B1ZER0vmxjyF3bkuxWPNKbsVbobOKO/obE4uPuH
	CndV+w3GTIFO3c2ORP45OnjNlLWb1+pf2tzbabKeGTr5TJxAvJdP9PfOzmKM8my8wOCUEk
	DlU3INiCzyun+sSfMl+W0MuAzzjGpjKMczQZHuT2C6dRlrLwZnbvqjk+Z+GMX2tzHhM/ym
	LyeVY07z1YC7BJ4erqGqj5eJh5glXLrZdDxZ3K54qP3o09LScszWLHCORKVdxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796975604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=kHk3nc6i5RX5PWXB8Z7/Yzf9hr5uMVV1GBcowlhsqOo=;
	b=O1IKUU4XG6XFkQUqNLJhnwvU7eUA9CaK/Q6tc4Ymiju5CocdFJeSpWoOMvSEL80UP1VwYv
	j2zB8zfR2n2X2yWLqnJ5lumQj9aZV9PMJUNARdjhEKsiZg/kt0RkgT/WdZpwFGyN9PJeL7
	uOrH0ArZZZso/EZn5mTcP2FfPOGRSb2w9zrSy3eIbfxU8PdPOVqSNzJjX+tgLpbiPEyO03
	cSwafsNdTuyb23sQ8J3yLKBPftu56Rb4WxhaJEx121LONCVstzRQMGvedAVlMk9x0yRb0P
	8mpyxPAx4qQ+VAaF+GO3n5I62sbzRaPA9weCEr0AbShdX7nHizsGsYuEIzCJdg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796975604; a=rsa-sha256;
	cv=none;
	b=ZzBWmpFqm3CfBt5v9mr6sAyuP/zmPSx3adNkNNnPg5Bo4vwdEOuoyfkmHXdSlZgFJYJR+X
	qMu9kRXGkWanaNBpGiRFUa0+ykWNWtxmmYoDACXT6Vu7sVxbs4gzlcxVzpyfcgfT0eUVnG
	ThMJRDgCYMy7lqWEZwOZ7+pJaHFv47TDxLPY2TfznOZGcSLMTF7LSsOoJ9n8Oo6FGeG0GO
	kcXJji0rwxA2nY/hTFCsVrx1BoY3qh/y1uF1s4cMhJxg3GlsOPe5qYEYlixBJmwu2WWWX0
	XSNZcKHYDf8QsYzgrwztRWWRzAv+nmTkiLW2melHTJRkSqT+zzJ7uiaShWH0xQ==
Date: Fri, 11 Dec 2026 08:53:23 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Zelong Dong <Zelong.Dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-amlogic@lists.infradead.org" <linux-amlogic@lists.infradead.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-can@vger.kernel.org" <linux-can@vger.kernel.org>
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
Message-ID: <20261211-amphibian-giga-bloodhound-2f73c8-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
 <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
 <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
 <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
 <8bd70600-dd5e-4c01-9753-ef2f7944c0c2@amlogic.com>
 <20261209-courageous-auspicious-hound-9ec504-mkl@pengutronix.de>
 <c1cf4239-3f44-49ff-9e5f-cf21d949820a@amlogic.com>
 <20261210-solemn-benevolent-zebu-ee0538-mkl@pengutronix.de>
 <8b53db4f-678d-48c4-8740-6dd627833bbd@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="bxpf5nu6a6a5impc"
Content-Disposition: inline
In-Reply-To: <8b53db4f-678d-48c4-8740-6dd627833bbd@amlogic.com>


--bxpf5nu6a6a5impc
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
MIME-Version: 1.0

On 11.12.2026 07:27:42, Zelong Dong wrote:
> =E5=9C=A8 2026/12/10 19:17, Marc Kleine-Budde =E5=86=99=E9=81=93:
> > On 10.12.2026 02:51:41, Zelong Dong wrote:
> >>>>>>> Please define a constant for the "2"
> >>>>>> sorry, this is a bit misleading, it should mean a count for glitch,
> >>>>>> which is a pulse width which will be filtered.
> >>>>>> so I update this macro name to FLEXCAN_TOP_CTRL_GLITCH_FILTER_CNT.
> >>>>> That makes sense. How did you come up with the value 2 here?
> >>>>    =C2=A0count =3D <3n * filter_clk_period>
> >>>>
> >>>> For example, filter clock is 80Mhz, filter_clk_period =3D 12.5ns, co=
unt =3D
> >>>> 2*3*12.5ns =3D 75ns.
> >>>>
> >>>> value 2 is a typical value.
> >>> So the value depends on the filter clock rate?
> >> yes.
> > Then you should calculate the correct value depending on the filter
> > clock rate.
> >
> >>> At 8mbit/s a 75ns glitch filter would be half the bit time, right?
> >>> Should it on the bit rate, too?
> >> yes, at 8m bit/s, the half of bit time is 62.5ns (125ns / 2), they are
> >> close.
> > I'm not an expert, when it comes to glitch filtering, but I think a
> > glitch filter >=3D half of the bit time is to big.
> >
> > So should the filter width also depend on the (data) bit rate?

I think that in the medium term, we'll need a user-space interface to
configure this - but that change is outside the scope of this patch.

> The filter width only depend on filter clock.
> so, should I update the value to 1 (37.5ns) ? or close it?

Why do you think now that "1" is correct, when you said previously "2"
is correct?

If you say, the filter width depends on the filter clock rate, you
cannot use a fixed value, but calculate it on the rate of the filter
clock.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--bxpf5nu6a6a5impc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxur8QAKCRDMOmT6rpmt
0pr5AQDxDi1rDytsaTAFgvp6XShx16ez+jV4wSpNyG7kEW+QwgEAw8+Y7L7s4k43
HVbO1iXnaS2sOzB8WQHkEYlV0rsOQQw=
=iCw0
-----END PGP SIGNATURE-----

--bxpf5nu6a6a5impc--
