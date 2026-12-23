Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798015848;
	b=2CToNQuDoi9Y128Fx4Ck3rKjzmzjQ5IlphXmbs0waEFNHm2rAhVT7O42EtoENO5E6EJS
	 dMmW37/iPM/pL4E4QR0vPx+LoyhV4BU98RSxiGQ6s+eZOK6wtXy7q/dNBM96zUKf+xlUL
	 HzHfSyJw0WJ1tR+MhF1LMSGz9zQY5To5OYl+qL+GYu5FIR4jZ5QOxq7tIybvPtlClSiyI
	 DX46OdaauutCIYJPRFNnQ8elJj8bFAQrGtpj567ytONny+tTkU4rT9+kb3PnHZn4S+Nn2
	 F538/aMp1cgReN2GqRDCqninD2TOxVHIUivoGNN0X73wZKi1Xn7nnmWJGljp0i8mSjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015848;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sf2jPjL4NqJH+92Xjam3HxzaS5qAFz8oRgsyZcS0acI=;
	b=R1XHLiMoZ/uQ/l/eCUg2BdZ9H+cm3QryuGNywsF/0YJMQMPLpr6kAxjWdhWQRHdpU50/
	 zp0HcD842cxGzUBW5ziQxV3hStrp669BT0fGG0+Sh6rB1VAaO8XYm1WB6P7rYIMUa6dpW
	 hvMITUwxOY2S+id1pZ7uvSL3OSK7ozhyajQzpP+0gxlRqC3NoTwuMNsOUETUHeloczlY6
	 IoNQpBrHniNdhB8I5589esG4e5BQMTTh+LoQjjwk6sqb22Nu2rUKx9h6ixNhTUf2+wXnT
	 wTku3jFox2y9GulthNPJS5lv3w4COfovZQh0npBk/E8f6XQL9Wzq47yjGKLg7WEG6Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=S+j0oYq2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5147606A31A;
	Wed, 23 Dec 2026 08:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5147606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=S+j0oYq2
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1E26A20044D;
	Wed, 23 Dec 2026 09:50:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798015844;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sf2jPjL4NqJH+92Xjam3HxzaS5qAFz8oRgsyZcS0acI=;
	b=S+j0oYq2wC0G4QtdUO7+lgQ4b6k+Ir19hxzWkMOp4wI8CqrCTkASi2g9veoTnY3COc2CIt
	zcJmSohwZ6IpGqFVNQlsRzZWQBR8Ov+MfAqLbaLcofQuIxdBkfuBx6lGngABqaPXeNXTDd
	XbMxY6D/nIRtDbfgAiotjbaDkcZdMVQLkgMBrDIoQQ1i1un6Lp8P7f+E9d37Q+y15YVnXT
	oznNuphHevP+Tvbw3WNr7BQfFCrxUg9pCjpRsVtLjTHswmqvni+5puqrwdpurIiJIhS8jk
	uxiWWtKoUi81dUqjJvFzvQknwCrb9kGnvxQFGfqYnTRjA+y/e8xchRd5sEQ7tg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798015844; a=rsa-sha256;
	cv=none;
	b=IhqsqWGBmqc3u9leCs0MkyGY1LIy2fGmDge90S06dwIcl2L2t/NYXHjD7Jf5uH43mEQ2zM
	iO37f8CzdTyNOBsEPBzMvdAG/bsfT22QePjbOwmIWBB0VQKQ9tAcIX++7AuOlKb8XdGlc1
	XTYb6wMCibpK9vBhVdlq94DC5ox1Xut+QVbhs+5+Aw3iQWtsAZuvoTkXjiNESljyVmts2M
	AJWwJ8Yz4n5WNAQxEJxjpnPZxhWtTVKdoQ3sLxwuvy0eXUbJldFQOa79dvADi/PPIw7dNj
	eZhHwNoTFxJ7NqnWJHwDReV/Hr7/DRLv1utVnEjPX2ss4aS7L0EOrn1WwnYA9A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798015844;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sf2jPjL4NqJH+92Xjam3HxzaS5qAFz8oRgsyZcS0acI=;
	b=dD32YZD8YO+C8DYD5dcVL7Hwjv/tha8WWaag5N8NjzmNNFAmaqdv8hLF9wL9N8qAhLj4cV
	7kvdtKxQhaHpf3weG2BxU9wU9pIrqxoriuvG8RosnDFenMAiulHCB0dH9UmOpg3hEsvLrp
	A7fJtF0R84CuYH3f2Y8tk2DqLgJNBH8W0cWXtCJQc/ZFPFXMcEOwbR6jgiqyF6HQX9C1ji
	eaXZ5x7Z92Ca21WCRiHqfUVtYFg+afUbl9I1QVUocKnIbYrvDwP8q5Oy7MZFHj6s4s1Ve3
	kbeMmBckpVIKZ+eGjp+gI7xy36zlb3OjpTC/1GFooFu3ff9dQDCGNQ3ID2dAKw==
Date: Wed, 23 Dec 2026 09:50:43 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: mailhol@kernel.org, pengshun2007@gmail.com, angelo@kernel-space.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, kernel@pengutronix.de, 
	linux-can@vger.kernel.org, devicetree@vger.kernel.org, ciprianmarian.costea@oss.nxp.com, 
	haibo.chen@nxp.com, eballetb@redhat.com, andra.ilie@nxp.com, larisa.grigore@nxp.com, 
	conor.dooley@microchip.com, kuba@kernel.org
Subject: Re: [PATCH v8 1/6] can: flexcan: use dedicated IRQ handlers for
 multi-IRQ platforms
Message-ID: <20261223-puzzling-starfish-of-happiness-42e206-mkl@pengutronix.de>
References: <20261221-flexcan-s32-v8-1-8c9c843df9ea@pengutronix.de>
 <179799729402.3130.7962609592565151960@kernel.org>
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
	protocol="application/pgp-signature"; boundary="l4trfigr3brcf5dv"
Content-Disposition: inline
In-Reply-To: <179799729402.3130.7962609592565151960@kernel.org>


--l4trfigr3brcf5dv
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v8 1/6] can: flexcan: use dedicated IRQ handlers for
 multi-IRQ platforms
MIME-Version: 1.0

On 23.12.2026 03:41:34, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 3 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [High] The split handlers still run concurrently on separate IRQ lines,
>   and all of them write to offload->skb_irq_queue without a lock that=E2=
=80=A6
> - [Medium] The combined handler flexcan_irq() now reads FlexCAN ESR1
>   twice per interrupt, which loses bus-error details.
> - [Medium] flexcan_irq_berr() is described as 'bus-error-only', but it
>   calls flexcan_do_state() whenever FLEXCAN_QUIRK_BROKEN_PERR_STATE is=E2=
=80=A6
> - [Medium] On multi-IRQ platforms with FLEXCAN_QUIRK_BROKEN_PERR_STATE,
>   the error state is no longer re-read on mailbox interrupts, so=E2=80=A6

Valid findings, will fix.

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--l4trfigr3brcf5dv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayuLYAAKCRDMOmT6rpmt
0leCAP9kle0E3DcosCzT5DlTjhA4HKw9E3cEwe6xyk4lOJ+zEQD+Ics406CSEbwT
vVvPS+oL8VuWN1o/GryXwaomoADC1wQ=
=WxL7
-----END PGP SIGNATURE-----

--l4trfigr3brcf5dv--
