Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714256;
	b=B5UATm71ufSKeYAm5E2/d/LEbuX851L1yhT4YJGucSz1IFO8SDsS+aZt5sBHwTqJF3W+
	 H3VOug65ZaINxYsGvvhBeEThCVXsXAP8LIFQfSie9UrqwBz+pInocziEeuNzq5Fg2wpHA
	 SPD7A1oucF1B+MrzLtJph+fdKoWXYjL5v+5Bg14ASqAYIuvTaQ9DpZYv2PEJJejdJTHUt
	 M5khcNFdF5TMRHB6UP9DM+ttx+QPCN819GPHv8pUyGLImmjHFxd1rq99P1kELsciHe0QR
	 eeW0Og8R+ZNf+tjv9wiBqSpn5nlVSd5IdXfUCMlFJi8I7E9WB1DDzI3hxqeVJutn3oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714256;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=oCPVyrxk7kseKgmCocOsJvDDypLDBIINZ5t8anHnuB4=;
	b=CNoZygx+D4tFgEB8I/nUzGwTy6sa9LSLGa6LVrdWfHIwVWOS1r1Bls5FAi6hpNgVUN8Z
	 INoDCzFhRGcQkkN3ni0D2Zl25KPW2+mRBURIpkkMfQEextrDIZTW5ednwV8IsQFYWNcM/
	 J9r0O6M3uLpZvBW6GWvkkkaATSS4GOoqTGlDgPUOdq35zXXaZwb7GN/bPwV5drlxSPQS9
	 Ek+LNXBAWrGY8UG4SCS5EttPE3E2z5FQsVe5zMCDRfcMcX4c2K3LfWYUNvepkKsnDzNyH
	 AOHbcVuG4djMEkrhVeB7k43Qwkp4vgzLG8okaqudKi/HjeVOyYcWdmWqyRFWO9RjFlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=I1WbGQ+B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1786F606A31D;
	Tue,  8 Dec 2026 07:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1786F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=I1WbGQ+B
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6A76D205BD6;
	Tue, 08 Dec 2026 08:17:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796714252;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oCPVyrxk7kseKgmCocOsJvDDypLDBIINZ5t8anHnuB4=;
	b=I1WbGQ+BhveOhPx99XNNUZc1dXZi/URaEN9xhTcqSilKqPHHKGravwkvqGaSetCfidOh9S
	zXpnv8s9Vcf2PK3A5izWMJI9xmWMtUUn0M0ylQLAenYPmcVkGI1AzAkqXp8XZV99Kldj1g
	vqB61Mmb3R0k7JtfikAFOCfkXfCVUlq9jcDL4pc3gJJc58gzIqR4MQiR64Dn7f5YTOK+c9
	zW5zfbwBT6Jv3Np/WVqhBjRYyY391P+PyJZBPIbEsNc7Be0xUFQxHonVgh0c0w/9a34Rhr
	Q6kYDZn6bWt3l7Oeg5mSnNPomfBFk5V93jWiOlYC8vW/KuQgzz632YxUFvtMrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796714252;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oCPVyrxk7kseKgmCocOsJvDDypLDBIINZ5t8anHnuB4=;
	b=O7AwGSINdww08rPzn2HhKqMSrfPSkysBFm/1B/7mLBhv8DdTjunLeEcsUda1sRIn8Vcz34
	78ATQZDG9CvpHYX4n4JcH5f1RQrKjfZzl0adKFdKLcbGiBDN79YheoIQv7lRWdHdon7ZAf
	klY3JD6abONQXg99CKWIqcj9IDVbn+oVMmE9FsWLVWW8UyNJFejSVRf1W/JVJTX4/vctQB
	3REaOC4GG83Fsk7sEpzkRCkX/TqIRPCP99c1xuLtUkHKpHmOPEQ5F+oQh4Tyg1trG8v6+0
	bcSaRIOuBrmBjFXwUPqO1Loptk/YSsd1qe8k6Jn+dS1l58TPtZ6CA5eyZXWGLw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796714252; a=rsa-sha256;
	cv=none;
	b=c+D88kmeOAq8oeRvbr80bxNP5Snnkju6SwI0smyzEumr1WdiUKlMW/3u6ct46NyADMsi9J
	xhSfIyuiUiX7Jc+zqjsSeWlBQxx09NLfGb425qeNQfdnHYMDaROnEj/1uI8HNSEcsuj91q
	OjtK/Juu11YjE6ZQTfYeLUrLPI5S0v2LERg21T9Y/I2K8K+c63rw6P4emvvdcmr3MLJ/yQ
	QWP3McWd5vqZ6fxJH2U89EWcZB/xqwDDyWMzP2QmbhKr0+TWCo+8zUGOKx9LK2u1h9xpwa
	Cv+/qGT/7XNVy3fhpXbdViqIGrzipE5cGXC4tm9a4WdjYGjDTyU7adoO+me0/Q==
Date: Tue, 8 Dec 2026 08:17:32 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: zelong dong <zelong.dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 0/3] can: flexcan: add support for Amlogic A9 SoC
Message-ID: <20261208-solid-adamant-panda-13e51f-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="ya4j6r3mrnx5ms3a"
Content-Disposition: inline
In-Reply-To: <20261208064513.857997-1-zelong.dong@amlogic.com>


--ya4j6r3mrnx5ms3a
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 0/3] can: flexcan: add support for Amlogic A9 SoC
MIME-Version: 1.0

On 08.12.2026 14:45:10, zelong dong wrote:
> From: Zelong Dong <zelong.dong@amlogic.com>
>
> The Amlogic A9 SoC integrates a FlexCAN controller. Besides the standard
> FlexCAN register set it has a second register block holding the top-level
> controls (version, DMA configuration, timestamp and glitch filter), and it
> needs a dedicated "core" clock in addition to the "ipg" and "per" clocks.

Thanks for the patches! They look quite good. Please fix the sashiko
feedback.

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--ya4j6r3mrnx5ms3a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxevCQAKCRDMOmT6rpmt
0v95AQDlz724qOHQg9wRx0cbyu9gQY1sGUbZZPGm2oy8Z8S9agD+LXlDQosEOQee
9go2qHoKtW24I8A+qW9uhdGNqGznXQ4=
=LHVq
-----END PGP SIGNATURE-----

--ya4j6r3mrnx5ms3a--
