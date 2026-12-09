Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796812935;
	b=Ozb4fqA+OtSJYmoy67eYEYmLKbEVCEo4jhi6IgvWx2LqNKmR1h5WWJGQuGYomTgG0PKz
	 t5z8QINdO/osnin2Pe0fHmm93RS8nLilfeIYF5rz1G4/WOC5Je4nTONGh+PcEXHlKGBI9
	 gUyuEysjkSc00mcLKvSrWvDCsra6KJh8a4BTcgBfk1DUJ7wj0dJ4J4Fc9cuEngSbF6EpD
	 h6GagaQvef9G9wbJry3fSDUXDBNxTEI4s3y9cQE9/bTKm9CvNzbiB+MJP3bPVBKV3Kdzh
	 +0/mOJCDss7Zmnb58c3pPxZoz6l+sYeD0DTN4/1YJ9SjEW1k+XjWgJa3/haNuTEasbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812935;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=TOSjt/uY3NT7iBCYDCq00DsEtSGSn0NvGs0TKTaQzJI=;
	b=h751Ld5aGBmJ/RqIDQaziLu8yUCzvomJvX0d2GxksJuyTLBnauijdW3WHv/JXy7t/0Jh
	 Emd5JTlgOHQHXcCWOLsb0vdQkAVS56OhhM9oUNU2qVFZ/BZWBlGjUKUOkN/aCLhV/scbO
	 vDMLU+9hFpPbXVv4GtHiiOj1c08ZOAddSXiVvk63n4IM6I8x4KntJqlFtTzWfgtX6NNYj
	 FgzULYrfN83QWysznDRLl/hLUVuC+yJxRbi7xmISfiW1CpeBeaFX75HZ5vq1mNDPTp6Yt
	 6ta3u0Z0ETiZT/JhpHnxjs+IHKrONu3qLpC2sHvclZLLWcSuiEHw3HxqZYjG8Xfqu+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=e+Ryx08J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622EB606A31D;
	Wed,  9 Dec 2026 10:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=e+Ryx08J
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9962520003B;
	Wed, 09 Dec 2026 11:42:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796812931;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TOSjt/uY3NT7iBCYDCq00DsEtSGSn0NvGs0TKTaQzJI=;
	b=e+Ryx08JDViLRHlejshKMs5x6uxpjV6bvfIPEfc+R1njo5TGsno6jYg1SGbfsIo2rNq7zO
	jOE4kN5eK6rCc2zNjpapcN8ugbyuuKRpqTcKVQvg1/EZ2siVPQRQIxGQp5jiVCnQA5/KG1
	M7Sl7y0rX4h7hFJIq6qmUSjwuvDX/VE08sAxs8KS/SNfKc9OeJirzxwIzwnnYJOQuwMigt
	uPyeIV2kr09SMycmgBIAjuH2LfM4LDPlpchPUrmrO9bSfwWxpG2uvctG9QgvuGmqQn4060
	h4Pd1m3r0YVyD0yB47J3Osv7S7ymIi/+YqQv2N7BoxUetbLKNv2UAw/u/MeIEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796812931;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TOSjt/uY3NT7iBCYDCq00DsEtSGSn0NvGs0TKTaQzJI=;
	b=N6hbQy+2qUe9YM+kQ1LH3GhVc8rTolf4W51PEEMJ1e6YoXkMAx7uRP/wmiKlPwl+7a59M0
	KYET4XyQA8zynD3wJqKf9LpNdUCwurr9cliUTYX8JKUa61Nhy4g2xO4d8FaU3Qkd7eX25u
	7vuQEiVf80T3UghJIQ1MX5Z+M8ZnIf6/t1uuM+Ji9B1f5nCp8hPgH5mqUGIngQeg9lW/ap
	1pz9OolDtWQQScLy/2nTSmUvZaeMyxqsBFo7psp9yqWXmQBoRP3mKUcT8SJyaEjnKiVRcD
	ggNX/DXhwCEWMlI2Z7Ist9xeMOAE0SP1tBTdkl2kVNyBq71rzWhXmCAYsZcCOA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796812931; a=rsa-sha256;
	cv=none;
	b=OAy/7MFggdMSWIXyEm7y/goZEY+JR4PPYOU6jqaxeMw0DxriCJuUq/mUUhKHtjCqlp7ugd
	Hlnf5GDqMgUSf1AAQa6Z3or8tH6DsB4UCazubxrZB2a9QRG+I6R6G8/r5CQQRVmItvFfG7
	LY6LZwHsVIdJulriZDEtikG/fThtymFkmaKOMqF6s1Srz0ogrJUifk3OS9TJ3PylW3Iilz
	Tgg9Crgzp9lB8VsLea9BgGB/Pna5OxiqjhRLn3dOAgJABbI19lH1y9kH/s6SXIyiAPws/e
	NQSqt9HJs0Zro1iVJTH2ZlPF24YgYp7upVDnZrJx1ns2GasjU3plVAP4iSkLNA==
Date: Wed, 9 Dec 2026 11:42:11 +0100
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
Message-ID: <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
 <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
 <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="5h22eunerpt5ukcp"
Content-Disposition: inline
In-Reply-To: <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>


--5h22eunerpt5ukcp
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
MIME-Version: 1.0

On 09.12.2026 10:37:24, Zelong Dong wrote:
> >> +static void flexcan_top_level_init(struct flexcan_priv *priv)
> >> +{
> >> +	u32 reg;
> >> +	struct flexcan_top_regs __iomem *top_regs =3D priv->top_regs;
> >> +
> >> +	reg =3D FLEXCAN_TOP_TS_EN | FLEXCAN_TOP_TS_EXT_TICK_EN |
> >> +	      FIELD_PREP(FLEXCAN_TOP_TS_TICK_VAL, 10);
> >> +	priv->write(reg, &top_regs->ts);
> >> +
> >> +	reg =3D priv->read(&top_regs->ctrl);
> >> +	reg &=3D ~FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 0x7);
> >> +	reg |=3D FLEXCAN_TOP_CTRL_GLITCH_FILTER_EN |
> >> +	       FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 2);
> >                                                                ^
> > Please define a constant for the "2"
>
> sorry, this is a bit misleading, it should mean a count for glitch,
> which is a pulse width which will be filtered.

> so I update this macro name to FLEXCAN_TOP_CTRL_GLITCH_FILTER_CNT.

That makes sense. How did you come up with the value 2 here?

[...]

> >>   		clk_ipg =3D devm_clk_get(&pdev->dev, "ipg");
> >>   		if (IS_ERR(clk_ipg)) {
> >>   			dev_err(&pdev->dev, "no ipg clock defined\n");
> >> @@ -2145,6 +2210,12 @@ static int flexcan_probe(struct platform_device=
 *pdev)
> >>   	regs =3D devm_platform_ioremap_resource(pdev, 0);
> >>   	if (IS_ERR(regs))
> >>   		return PTR_ERR(regs);
> >> +	top_regs =3D devm_platform_ioremap_resource(pdev, 1);
> > Add a quirk to indicate that you need the top registers. Use
> > devm_platform_ioremap_resource_byname(), adjust the bindings dts, too.
> ok.
> > Is there a more descriptive name than top available from the data sheet?
> "top-level" is form <FlexCAN Controller Integration Guide>.

Thanks, is this document openly available? If so, please add a link to
the commit message.

regards,
Marc

--
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--5h22eunerpt5ukcp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxkwfwAKCRDMOmT6rpmt
0h1qAQCovwqTCXtzJpIDpsHQYK99sCvbAC3Rto58G70MRcbULwD9EJ0AEH+neo99
SSSUWsYS2Bvr76PMd+7AR/oOkfosdwU=
=N9E/
-----END PGP SIGNATURE-----

--5h22eunerpt5ukcp--
