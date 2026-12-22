Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929724;
	b=Yku+QN9+eSFei2OO3urlZw7JFYLrl3y4GZpWlQZ9lhfFbAPndU3jpmVqzP4cRRxTB1Bt
	 yQ+gWXwza15HrHAkXRhxnJFj+J3yK97sYn6Jacv+7vTm4+DnPQGUW1rKYTYUyzfSTB7Kr
	 gpz/ECLU5Qrku6Ym3nUcrXmgXvk3RRx38cxgW9As1DAkULDCv6boNBadTr7xHTMII9yBO
	 oJIYcZTrDqjlSX5kRE0RrJN4M/DF/SOTouZx6wyyNasT/RAoyNL3C29qaj8OmhohbIFJJ
	 AS/QLBS4iwW+G7JuOMaD/FQ5DB74ZtGp9L4E2Fo2zMixJb53pmaXx7w5+KIwbE6B2pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929724;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Kcuepb+SoPKqM8VusDG4MNEu9rIQ7TVZp53TAQ+H8d8=;
	b=RX01dH8t2ajYDYuv4VeuEUPl5HGdN9sStn/WkHfrl5djKubFZr3SrQMOXRy/oqGirhBe
	 RHHwEr+LQ0B9kNA+TC7VDrXiXQtzZwxju+JGIIopmjTMf0nVZdEUezBnfH4XqMg4/XseI
	 Fg2tMQX/GBOm4tfozcomUupt7jDn8VNCOUvZrTxBswkkmIBDG/zlfcKMOLw7f2aNKHnJ0
	 0QiVjyCCZqKSKmtkpDbHuekg3LGXj/s+mlRmDEUyUGcK5LR0Bz8kw3TRzE6lEhQKGrKnS
	 8KOaxWeLTNMpzMw1wbVmHcU4KkKSKP18uLLGYM6GtrlOF41u7L6ryrQAp0VQYfroLgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=E+4HK9X6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DCE606A681;
	Tue, 22 Dec 2026 08:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72DCE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=E+4HK9X6
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8FCE620013A;
	Tue, 22 Dec 2026 09:55:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797929715;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kcuepb+SoPKqM8VusDG4MNEu9rIQ7TVZp53TAQ+H8d8=;
	b=E+4HK9X6bQGzid9BtvplIokwHkxtSxza90cBLPs9viFY3p0E9yaiImPCQJ8jnB0zuycNsP
	Qb8sc8BFy4HzfVI55SbkabQNNXAd7u68zSERp/rxcLDyAsDzWu3ey/jiaCOZhxTkRqvOOE
	CmE/6I1WJ+WgIse9oYycuYQvpNlxZbes3Bgi18sIO78bESt7JIjio8dLuEcF4xnGqxc/y9
	cYXgcQGD9Yy+MWJvkJCO3ig/BTzwU9PkvIEZ6ngUrIRd+X8DxaCpFedm5W3KBNA2olCAnP
	jc87QW/7qN8kdapeS1hlx3VbyF0IWXBE69bNTEUyD/JamfpJUoSxU3CXeswTaQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797929715; a=rsa-sha256;
	cv=none;
	b=NcsBSYmMGo4vLSzuJCM2k7Np0CG657BETE1HYw9GG1pVdApIRfpZIVQTy1C/amT+/QOkdN
	ADpiACqFXSbPxj8iqZzbszitNua1AuykVPTSCBhQkVKZOQ/uFhdQ2zzsQHDHra2EFeESqO
	8l0SkShd+rkaNB/s/MWX74Gljw2fAh2QyJHNbR0GnpCW+odb/wi7W6Atmo0W+HRtgIg0bz
	iXeb31aKgE0ApbMGkJQFRkLBqXQR4dzIpOQ+fS/uTZdfzIo/OsOHfy0CXlIPE/p7ajLABE
	MvLSulMnyP75wM8qtYu5seW3QETtnatbff02vl26vgOl5EjZctOP2PsF3VI/RA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797929715;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kcuepb+SoPKqM8VusDG4MNEu9rIQ7TVZp53TAQ+H8d8=;
	b=Z7VuCee9TgIiPcrG5Yfo/5JCArPt7LhsQpd/NYxFAfE0PGTOcDhe5kaD8h/+gC+KOBGi1x
	3RWoO6m5YnBwJy0KeDh9l2E4hGDj27WOihrpufYEYf/kyS1e3kia/d4jMprdNXlSsD9B8b
	xBWWXkYE2cPvijoYCr7oC3E1ndTJ+CV3MqDbVZ7fdbsMrHMZmcnhg7P7PuhBcj6tMlVcOi
	iwl/kXfAAzYAKlEevvmZ8HHPaqQAfmWOsyZclRyUB5xqxrywRlulVPN6eLLqvsDZoL0Gz9
	/UkNlVXgZ6WxfG70xP9GQ6Y/w8+Q2ZDNRCiA/jdOC9ILi09/wSAbaMr+/YdgMQ==
Date: Tue, 22 Dec 2026 09:55:14 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: shun peng <pengshun2007@gmail.com>
Cc: Vincent Mailhol <mailhol@kernel.org>, 
	Angelo Dureghello <angelo@kernel-space.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, kernel@pengutronix.de, 
	linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>, Haibo Chen <haibo.chen@nxp.com>, 
	Enric Balletbo i Serra <eballetb@redhat.com>
Subject: Re: [PATCH v8 1/6] can: flexcan: use dedicated IRQ handlers for
 multi-IRQ platforms
Message-ID: <20261222-smooth-sly-cassowary-01d89c-mkl@pengutronix.de>
References: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de>
 <20261221-flexcan-s32-v8-1-8c9c843df9ea@pengutronix.de>
 <CAAYdFTeaWLKq+=aJaPki8iioubmrCwpWpfxfSjmfA5UUnO_whA@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="ism3d7gxtzg4hmjz"
Content-Disposition: inline
In-Reply-To: <CAAYdFTeaWLKq+=aJaPki8iioubmrCwpWpfxfSjmfA5UUnO_whA@mail.gmail.com>


--ism3d7gxtzg4hmjz
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v8 1/6] can: flexcan: use dedicated IRQ handlers for
 multi-IRQ platforms
MIME-Version: 1.0

On 22.12.2026 12:55:36, shun peng wrote:
> Hi Marc, Ciprian,
>
> > The combined flexcan_irq() handler is preserved for single-IRQ
> > platforms with no functional change.
>
> While testing the series on a SpacemiT K3, I was able to reproduce
> the ESR double-read issue reported by Sashiko, including in the
> combined flexcan_irq() handler.
>
> K3 has two IRQ lines, so for this test I registered the combined
> handler on both lines. Only the error IRQ fired during the test.
>
> With CAN0 running at 50 kbit/s and berr-reporting enabled, I
> provoked bit0 errors by muxing only the RX pin and leaving TX
> unmuxed. I sent a single frame and let the controller retry until
> it went bus-off.
>
> Two consecutive reads of ESR returned:
>
>     0x00044042
>     0x00040042
>
> BIT0_ERR was cleared by the first read.
>
> I then compared the original driver, the driver with just patch 1/6
> applied, and a local change passing a single ESR snapshot to both
> helpers:
>
>                             IRQs    BIT0 error frames
>     Before patch 1/6          32                   32
>     With patch 1/6            32                    0
>     With a single ESR read    32                   32

Good work!

> "Single ESR read" means reading ESR once in flexcan_irq() and passing
> the value to both helpers.

Can you send an incremental patch against patch #1 of v8?

> I ran each test twice with identical results. Warning, passive and
> bus-off were reported correctly in all runs.
>
> I also reproduced the same issue in flexcan_irq_esr() from patch 5/6.
>
> These tests were done with the FlexCAN driver built as an external
> module against the K3 vendor kernel (6.18.3-generic).

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--ism3d7gxtzg4hmjz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayo68AAKCRDMOmT6rpmt
0i3rAQCb5ifURF5jNZr4LcjP2lKBPLZd+T8Txf3l2VQnmeovpwEAx3994k83XPB6
zJKxpnzScAYdaw4jCGSXSb5/ojFIngo=
=z/Ew
-----END PGP SIGNATURE-----

--ism3d7gxtzg4hmjz--
