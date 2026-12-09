Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816058;
	b=gtFkHGMXDIuDopZu6fdCafkVNJe2CJNvH13bklDFol+avg5Qq/NIlOoOCbKf2OkX3g0/
	 fNH2cHTHNP0qsy6XK+s1Ec8nkdLQ4BfPOUWacZEvrHHvhnmIC2ceCcbIq/q+5BXItyrdi
	 oARUfkARnyuAB1WiSczyLwBSraieJrjdPP5dETe2vlXtysndyBjPuHAKdYJQFBdHblCiH
	 muXHYBdnvVunWguHeY51lCrLOzWEZ2u64ppOYt1a9h1O8ft3iOJe7wYaXuozj0JXPBefQ
	 hC3lixMsgPXgqX9MNlV3aOywVJp2L+szMyTD9AAn74j1NRs1Jd0DM/N/aX+pXXHqr2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816058;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=TP4Xz+EmNuBgc8td508Te5Xu3xs+UPhF/sNORvvWvL0=;
	b=s8aibgqUGvs3e9Ec5CGNch6cB9XjRFttGVEYtxhWNC9jJsJwuRV21XD55v06woTst3CI
	 zV3OcWWHm+DGTAWaf2ktL1bYiet96T4w5xf72erIWSKXeMr1NHAmNo38QDUzN6P4JyFSS
	 ++WZ0LYhQZFCkcfg/Mu8XRp4ociPnuWM+F+tvKZR2VrVLDACNEjQ15q4Q8bQBxdzIXh9a
	 bUa9qnQ/34Swo+uZ2xKTUenVcJJw0mujOESPqrkQlE1kDL9dMzcHZNKiQflC5bgYkUwTu
	 eYtsWlAx6PX0Z9A46R2yy1KQ2zd65K3VdXEVo4sE2MIZ68KfL97Qcc05l1upbuICMzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FTqdx4SG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25E2606A32D;
	Wed,  9 Dec 2026 11:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FTqdx4SG
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 88FBF201460;
	Wed, 09 Dec 2026 12:34:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796816054;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TP4Xz+EmNuBgc8td508Te5Xu3xs+UPhF/sNORvvWvL0=;
	b=FTqdx4SGpmNxyEU2D6YnlwiH+4sYz+bQ06/wqmyQSUHsluKDMvkK0WRMr4zaK4UqHe0qZw
	GaUUEot10pfClBT9BrzT/Kt9o7X8xvZAdPF96ltqRlIpF1SOhsFnoGwPtOTqiKM6+NDgYs
	0kWXErax0q9JnXNPmaHJwTrQ24j/N8DWKNEvU4jpkvMaS7j01Rmvr4KI0NN12eZ6dWuUJf
	Hvkbp97oV1+/V3jUYX+4mWelMf3MMHSzwqOdGU5PMGWAaGX7cjEaGk7P4gGpZY1JmV0deh
	d37Tp39kh3zMq+AeJDW7VJLdtNjw5frOp8xO2VncPVdEsqbriM7tIDsiatrw8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796816054;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TP4Xz+EmNuBgc8td508Te5Xu3xs+UPhF/sNORvvWvL0=;
	b=HZX7zVpjk9JYenTP6XFttpZlRwa3zR1piBaGC84xJd3eDEKvUvFxS4f8eV/ZrvwYOc22T0
	e+sWTXjKOz+UfI3LNM/jKI/TYVzAPQ6y/6KPldlnGSjImMq36PWlVKldA6HRiy/II/WmVg
	n4514LpIVYTnZFoREqpo8QVmXVGryR9Z32It/QrUhj7lOezW/pzk1WXY6kgmRlqDm0hPBR
	DprW3J6MpB7GC66m25SkjWdQIck5boEM1PrRYM7cdWRCFlO/tvTqR4odN878UIi3dCL1SO
	U6YSS6lXU36xes8Pi7mgAXFwflcBseNkXTQfSQq2WiauBhP1zedb5VSKtDWnww==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796816054; a=rsa-sha256;
	cv=none;
	b=X80jtzpw6MKnQSMd5kIbD4tKjp+VcvMYMpIu+xqzuxvqxbEYvaXrtp+Cczk72nKEG9ovJr
	R+bRzTEOHAD1sw1xbzJnrRxIhpJd/Iyy2CUy2WMcgB+9/NGJgY3kc4eKM05+BI7Z6isFpH
	ktErWjuj6YYGwxk+Np6z7Dtm/HWDqzWTp7nrxkDn3XD6xsXUFqT+NZC2VYHUkyJHHDabdn
	bPNr4HtYoNrfTBat4nPtHkB4SISV8FMQE3pyC9wMgnZdbj6mJe7hjOkra0TdbGwshoPHwW
	OfPqE1/g70a43kCmloLuJgLdGt91RsSzdLBpE7FFxC5rDzYQX99V0QJ4RC7giA==
Date: Wed, 9 Dec 2026 12:34:14 +0100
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
Message-ID: <20261209-courageous-auspicious-hound-9ec504-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
 <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
 <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
 <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
 <8bd70600-dd5e-4c01-9753-ef2f7944c0c2@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="gkfritk3zjevvtij"
Content-Disposition: inline
In-Reply-To: <8bd70600-dd5e-4c01-9753-ef2f7944c0c2@amlogic.com>


--gkfritk3zjevvtij
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
MIME-Version: 1.0

On 09.12.2026 11:07:45, Zelong Dong wrote:
> =E5=9C=A8 2026/12/9 18:42, Marc Kleine-Budde =E5=86=99=E9=81=93:
> > On 09.12.2026 10:37:24, Zelong Dong wrote:
> >>>> +static void flexcan_top_level_init(struct flexcan_priv *priv)
> >>>> +{
> >>>> +	u32 reg;
> >>>> +	struct flexcan_top_regs __iomem *top_regs =3D priv->top_regs;
> >>>> +
> >>>> +	reg =3D FLEXCAN_TOP_TS_EN | FLEXCAN_TOP_TS_EXT_TICK_EN |
> >>>> +	      FIELD_PREP(FLEXCAN_TOP_TS_TICK_VAL, 10);
> >>>> +	priv->write(reg, &top_regs->ts);
> >>>> +
> >>>> +	reg =3D priv->read(&top_regs->ctrl);
> >>>> +	reg &=3D ~FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 0x7);
> >>>> +	reg |=3D FLEXCAN_TOP_CTRL_GLITCH_FILTER_EN |
> >>>> +	       FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 2);
> >>>                                                                 ^
> >>> Please define a constant for the "2"
> >> sorry, this is a bit misleading, it should mean a count for glitch,
> >> which is a pulse width which will be filtered.
> >> so I update this macro name to FLEXCAN_TOP_CTRL_GLITCH_FILTER_CNT.
> > That makes sense. How did you come up with the value 2 here?
>  =C2=A0count =3D <3n * filter_clk_period>
>
> For example, filter clock is 80Mhz, filter_clk_period =3D 12.5ns, count =
=3D
> 2*3*12.5ns =3D 75ns.
>
> value 2 is a typical value.

So the value depends on the filter clock rate?

At 8mbit/s a 75ns glitch filter would be half the bit time, right?
Should it on the bit rate, too?

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--gkfritk3zjevvtij
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxk8swAKCRDMOmT6rpmt
0qdMAP9bYNZ1ngVrUtOAWtwtbHNooLwk8CUa3znTAH2AXUM3zgD/Xc7Xzlo9k9sy
1LFTAKLbYO6O16CeacRfwUe12WtyjQk=
=8SIX
-----END PGP SIGNATURE-----

--gkfritk3zjevvtij--
