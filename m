Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027412;
	b=pWn34lcAwb8YY6NrPnuOGPCUB+ei/FVaO68aeMIuBZbN19IlkWPjKPjB8Lavm8pAvrba
	 bsxnPGgLgLxm9B/MMt4IzttdcvYDUCsVXgmIf+f54mpwtpI4lUgUW1opGBmzAHKYjqz/g
	 Kn3w43rSzJmtnU4tRzVU8FFjzHA6JXo4MjBGYkfwLAtWy/dKMW6NruIMlv51/J+/5GrBO
	 u52PLZa5V888VpaICcOUzCGgO1uj1STCwubfPecqH6yuphRbNd9MwUKQC9AP9cA3PKZj3
	 8u+hfZdVApplDLzKNIcB0jvH52KNy8NFbftI/+ITI5D45EixpLn1PiPfSWuI638xL2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027412;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ba3X0YVN19zmka6nkIwqFzSoemQXYM2g1R8L6mz+UlA=;
	b=d702cvqR70/HarTG82UMrdWRHhiN9rvhreQDdzrixbZBb9ATh++KeMPyYQDGG68/oIsN
	 jSNiXOFsiTXjh5yu9lEVysllIz5cvH28iMkNlnZ8ki0mU0gGhHVzuEOUTXg2svUgPXJjR
	 237/FHMK1j9vNSZQtcWChThE1hnZcb96KT0TxIpt695fX2YAbbV2pHWXeC9Oo51i8E0I9
	 Hjs2fMBMFlti3jM5UAkwkxBdCNKP6HamBlFoyuyRx65XeKmb6qKzGRC38dxcWs/DySqDj
	 x+oZYEh2CoK8JwL3aWELZu/HAcLojCrZpMT/epPgvvMnDF0oeTq1BOWdr3bkupOU0Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Gi6etfMh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE48606A327;
	Mon, 30 Nov 2026 08:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE48606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Gi6etfMh
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CF5C4201783;
	Mon, 30 Nov 2026 09:30:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796027410;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ba3X0YVN19zmka6nkIwqFzSoemQXYM2g1R8L6mz+UlA=;
	b=Gi6etfMhcb84CLAu+pfbS4Uys6ldyesI/GIAQgODiAwjLx4kWpZX2kNYm/h3MCKwDoBEPF
	B9uD0r+et02IG4MdOfKw/aD1kLW3UfIUSLDr1eM1+UWgUIRT6xqt1njED//vF7Z8hEUo+X
	aqU/1+6B0vVXKAx7PgYrHjxFE01yOI8NpwcfNt5oz6hVb4MupGdqdlZgVkakBbbJr/4Jdj
	9H8wxyeEHmFBmD6p5IRNsAfWMrRX3WIQUIZNOQfDUxej6WYnfBI/CsIBeG/j4TOqbKHE3d
	58zvrhnvlnGQzEmlVRSMyIZ/gvf+khSSVM4NVYPpSHropYQbd164Pns4rJrIQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796027410;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ba3X0YVN19zmka6nkIwqFzSoemQXYM2g1R8L6mz+UlA=;
	b=el/NJOXZ6Oe7scNOlMgjet7I9KlpX0W1rsKy4xQDt+x7/DOgbMnxTri81BREw5vfWv43AR
	MjoG3wg2dKLbWWwTe7iFEhcMmwuBN/l4rXSVbI/AHEleDlyqWudYeTOnTHXJqkaOSssf+f
	selOlISZS+TCTFbMdDxHoKk5Wsw59tD1X11LYOWgoCIbXhPcwslvhfCjcdKap3JuJiA+Xy
	9DfJaecO627O2CdbjwgOzr5RmRwWbe1aVsapQxIVV9jXCH6w9JjKT8Sx6wc7uqHVbBMqo3
	8Be3tcylAURRFhdjW6/nofPrW1luorbOtFnUFQMR95MHVXbR9hF8QmOHz7qTKA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796027410; a=rsa-sha256;
	cv=none;
	b=TUvZgKLkwwjf1IeORbCiWLPaLHh9M4tWWVI/Qcw14QeFI1sYpM1pkstpsO06pljQ0hw15F
	61Ni2f79969Y1GwUCtxaUMgLfTaBme58Ib29gXOPm/qf5vpDS3L+KTkbmu69LaQz2ljdZJ
	1I7d6fxwzw0IwdXoEASk8uEm0E1+5171IqDDqowse/FPmkhlfM1XPDVpw+frHmYBKNpKbb
	BJg0oVTOlYUs9btlG/9aqSbGJubbzYLTGpLNuP1zloojD2Jlys9p/7FGNhtlQEl9+s74GS
	e07DJM8xAfj8l6JdMQdqKg7BvD++p+zrUBS4A66V2/lmjM9QgNYD7jUa9OoxtA==
Date: Mon, 30 Nov 2026 09:30:09 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Zelong Dong <Zelong.Dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-amlogic@lists.infradead.org" <linux-amlogic@lists.infradead.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-can@vger.kernel.org" <linux-can@vger.kernel.org>
Subject: Re: [PATCH 0/3] can: amlogic: add support for Amlogic A9 CAN-FD
 controller
Message-ID: <20261130-wakeful-rainbow-wyvern-dbdfec-mkl@pengutronix.de>
References: <20261120080820.3340646-1-zelong.dong@amlogic.com>
 <20261120-positive-strong-rooster-bb80bf-mkl@pengutronix.de>
 <6dd79fd6-1504-42f7-9600-d915162acf53@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="jx4m7vhszl7o6ff7"
Content-Disposition: inline
In-Reply-To: <6dd79fd6-1504-42f7-9600-d915162acf53@amlogic.com>


--jx4m7vhszl7o6ff7
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 0/3] can: amlogic: add support for Amlogic A9 CAN-FD
 controller
MIME-Version: 1.0

On 27.11.2026 12:09:54, Zelong Dong wrote:
> Yes, A9 CAN Bus Controller is base on FlexCAN, but some registers are
> appended, and not for NXP chip,

Was this done by amlogic or is this a newer FlexCAN core?

> #define CAN_VERSION          0x3800
> #define CAN_TOP_CTRL                            0x3804
> #define CAN_DMA_CFG                             0x3808
> #define CAN_TMTIK_CFG                           0x380C
> #define CAN_TWRAP_INT_CLR                       0x3810
>                                                  /* 0x3814 - 0x3818 */
> #define CAN_TIMESTAMP                           0x381C
> #define CAN_WARN_INT_STS                        0x3820
> #define CAN_MB_INT_STS0                         0x3824
> #define CAN_MB_INT_STS1                         0x3828
> #define CAN_MB_INT_STS2                         0x382C
> #define CAN_MB_INT_STS3                         0x3830
> #define CAN_STS_REG                             0x3834
> #define CAN_ECC_ERR_ADDR                        0x3838
>
> In my opinion, FlexCAN driver is only for NXP chip.

No - spacemit K1 support is currently added.

> Do you think I should update FlexCAN driver rather than a new driver?

Yes, please go ahead.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--jx4m7vhszl7o6ff7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw00DwAKCRDMOmT6rpmt
0rvlAP9Q168HWGGA6poz11FGERCXWY029QIu/3TYseNbmr5oNAEAuwBRrLtBGIkT
SO1/+9YnXoW61OFZ2/UJbSTseieObwc=
=BSU6
-----END PGP SIGNATURE-----

--jx4m7vhszl7o6ff7--
