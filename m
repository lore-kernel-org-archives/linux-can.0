Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796758047;
	b=IPzdst0RaKs1ZuyjCaEVklH94jgzLsHbFy1+w8Rts1BpLqc5RgeNTdKNJU/C8BPXmK67
	 LPahZm63FJXi3piJqSSkEgSQ7OumWeqPNOZ8Agj8DNxVIilqJi8x7b6GmPggQNIfVSl3W
	 cvYtpMpR/x150k7I9BHc4Q6YPO8f21bnUgp5tMzvDIwCnDYVc0z94BNQJbMMEQzXJfH38
	 LFR+GSunJI8ox5eDxD2xWcrx08D7VglZdi7eBWspXEcfXAQqcNuNxGAUzTpNkFGwlIBg1
	 U4iKbuA/U82l8Ut6Lgs8I7Aq2zsNAyPPTGR018N8Yb/O29jyNkDpgyI2NRh9gjo1Tug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758047;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=YyO8P3EYHEm3a26TWLGtZkPjbjqK8Lo24ZAlxRf0jTs=;
	b=eAww23rRPO0/WlPvoEoUS8HyFEVMG8rDSur6H8VSkOXdBjuw70rEjMNbseP+UNI14eVh
	 fwaqIiFdFKHKGh7OzIdYb3SLsaJyHdneWW/M0awiHpCVc3vHyj7D0qapbrKlgcQwsOlAa
	 1SyCcYi0bYI1kZaCDqSX98y3j7lEuTnbmntusYQl/O+zHfMntIwSSeoTvSesRZjqQxdbJ
	 bU3dqGcPlXlyAM7ThyQ6hTg/WB97sY+TzVd0staYOUQ+gZTliloi+zzRHy+yId9zaw+1H
	 TnYIf7t3Pamc8GifayQycZVZDcz5veRyGyZmSJAj7veV8m4zbCrHQmhYyu3s4ZPZynQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HuyJA4aJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371D5606A31D;
	Tue,  8 Dec 2026 19:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 371D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HuyJA4aJ
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D569E200F7A;
	Tue, 08 Dec 2026 20:27:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796758034;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YyO8P3EYHEm3a26TWLGtZkPjbjqK8Lo24ZAlxRf0jTs=;
	b=HuyJA4aJ1IU0ZjswBWKLgYy91G9gD13X1U6e35isNK05t/GrJIgPcNIQGYCCdFYTu/tTWj
	w1dqidy/IP3hNgGt5sM3uhRBNQfkBa7+Lsg8+ZM/dxw6LgYTGOuSqJkPxuRvQY9GkjUdBc
	YQg3mPIM65etVT/zqv5LZgNg+XaDSkUZGZOgWGHOZcopZm+v43pDKckGavdHsYNzVjDt9S
	lUXDzai+PV039XpqTr+Ok0T2YPpiL0CxyS2fjeWeIpJMiDyEiJEOruMDU6aWL3c9eRl2aG
	cJwfFWVNNbJa4He6yWUcBPwDHPAYh+nR7yX+LUFFfxqL/6YNGa9NDxg+aLx8SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796758034;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YyO8P3EYHEm3a26TWLGtZkPjbjqK8Lo24ZAlxRf0jTs=;
	b=KB7UKLX65y28V4BPaO6FOf4xSzB8Nnwd/X4CuxXFTAQ8S9041cj8SFBG59OUtYY+xVpVbS
	VYjQQOCSX4zfEgdVxU9a+qkhQi2O7NRUK/Ao8VgLsrdsst9RXKOU13MI6cU10KO5B39UZs
	+jxbjj5+0oxC0IHTi6unY764xvES+HTr+ah8YF3FMUwX/y00cOfWpRxWBV5hjptQ2Zjdur
	9A+6G+3qHsIk8sgeAAlffUpN4OOZVdn2nwhYHPs3MIpshVsnYyVElyhy/3uTJxxrcHP80g
	nHZ93eXIullCHMZWtw54Z0FRvhk/3BBR8wNyPSwM4jIr6CWlCe2Fnm9052VlXg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796758034; a=rsa-sha256;
	cv=none;
	b=Ls3QE1HYonvSfR0Bk7GzfRMhneUr4ieDzxlNflPPAIJs0Rr7LMQfxFTnMt6gjIVBACY3C7
	48qjkNFatVjcfgWx9AS8q3l5gHmjrxEMLS5ND4xKjPLdlIdsHu0HX7XP41Wf1sioYxetDo
	bUFHy3ilnx/tDYUoYpUSCA8cDc7B2Y6Tsy6ghgDB8xypsebbh3YugR/Xg2uiUZ1nEqw3G4
	IksRZ5hoSRU/V1ld5QFOhK9cQMSds+a810mcLSGPAqqGSdX952nOsn98dm4iQCkKMgkfY6
	Qak6GO5ygy8CnPuvDrel39tO/fqH9VviAGbdukWvQNAumBauDbui4xGXyfmOlQ==
Date: Tue, 8 Dec 2026 20:27:13 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: zelong dong <zelong.dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 0/3] can: flexcan: add support for Amlogic A9 SoC
Message-ID: <20261208-enlightened-stalwart-trout-9a49e9-mkl@pengutronix.de>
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
	protocol="application/pgp-signature"; boundary="ik5ulhrfhcv5xzdl"
Content-Disposition: inline
In-Reply-To: <20261208064513.857997-1-zelong.dong@amlogic.com>


--ik5ulhrfhcv5xzdl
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
>
> Changes in v1:
> - update FlexCAN driver rather than a new driver

Please rebase your series on top of

https://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git/log/=
?h=3Dflexcan-spacemit

pr-bot: cr

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--ik5ulhrfhcv5xzdl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxhaDwAKCRDMOmT6rpmt
0vRfAP9rEQzEZslX2SHNfMm4TNJprU07D9iOq04oD1gpaOpPrAD7BckLVX7E8o0T
Wt+T55zfXTp0KNthhYs3p28viulrEAY=
=wzld
-----END PGP SIGNATURE-----

--ik5ulhrfhcv5xzdl--
