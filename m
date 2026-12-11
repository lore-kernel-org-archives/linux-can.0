Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006671;
	b=YiW/5EqPRmjvkr4PSs0OHafKel2fsee4yzKOyIipHu5PIn+mZJ7uNUKg5WTYa1unmI1C
	 UtmBUJZaOIYjHycKOxqz1Lq1fsRWCPG6mruD3xqmYGvvGNV5iC3p1Q1XqmaPjkg//HJzm
	 WiNFsYR5zDO4ILk6B1mnzfGIX50tPNg8dYAkgL4wScmJb86jXc5NB9S/o3MV5auA/zHYG
	 E6fYtnRsrsoquroMcxZ5fHcXchh/2rtgFPKhY2Gn6owadL0gF8dAtq/jDtJeYXvlVSnyC
	 39pjpD3t5FK76QyTM07Y96voa3rvWo4m/pWs4SeqmaLsVzkrOCs5exRz3qHabJ5bTVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006671;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=AZYi8E7dQMyiaPm9Ivy+YyWdSeiiAM2pB6UdJIoNzHA=;
	b=m0JQmni7bAOSuaECfRS8ZlJF0x0kH3RC0v64b3PL7yAqxvK9Mo3x2Ih2YbBRI+ckO8T3
	 CBPjIdj/Jotquyt9BwUE8jFG3QfPPIL9qmHww+O8WWd7BvVabtBzmmNIx9Q/nQJj8IB4m
	 HyJX+fOY62Jfk6Xp0SHnPNRJ74ErwGqe1MWA0me0UD2sQ8gAXYKJS0bQ0+LCTqx/kXD+w
	 j03S1osJTBCJUEoCRapmqMDhipL1qq3DzE1YCfX7tIf6nig0iQQwSh18jUp80hOAnynJV
	 iDWRsas9vC5BgcKvsGnshsN18BLbKL3TnxbtzxZbV748dFlbTl/Q+Lvw+ZTctIYjbVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=CdQG3ata;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C22606A31A
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 16:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=CdQG3ata
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C8A9320215E;
	Fri, 11 Dec 2026 17:31:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797006663;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AZYi8E7dQMyiaPm9Ivy+YyWdSeiiAM2pB6UdJIoNzHA=;
	b=CdQG3ataMRKzOVTHSXOpIVVKWKlc2i7217CpaFEeImUo1Sz6TDNFbVj+KGm/DisiXsVTm0
	r8f7gLBBm4AHbRF7I7yQ6alABdYEfoZE/T7noyn5nUi4ckUUGAMzUiVUzydLIE9zheiXxP
	xyHSK3+rj3Z6GJhRieDu96m73pN1Cw6RzBRY+IOgE/I+mDjEXetCWRyOBKtLFUREymR3oT
	F8wtSX1smn1LR4nW+xS6EIC5zSobMI0sIyweR912cA0p/Ak0/Rz/f8I/YydqSCS7wmYi8z
	R74HjQ6HNmrDLBqJaEgb+wz7J8mtq8W4iyX1EOfcVpaDaPSYxRh8Et3QIIshcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797006663;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AZYi8E7dQMyiaPm9Ivy+YyWdSeiiAM2pB6UdJIoNzHA=;
	b=MocZ8u8VluIpH0vd9RotPJaG3Y21fz992gpKfuzzvu7Fx5CmXTBitwLUU0A7zTaSoKeaHX
	OCHEChcUV1IOl7gYQDBbFxbWnNNnlpOGFqXHPUXIs1grLkeqkkCAJA60VpQFbWmg+XvMqy
	Z9i+dkQznab/m4ePb8ZeRZ+3O422wzXLY+hzxVF620Y29KcxScBqD7T4CyBvx68RtbHfpC
	mHSVmLej/ppA9vyGpY105rgQAmioynd+5nVgY+CGCakc0QK4Fgd4VZqz9GjYO7Ymj3EUB/
	idwUmUzl7LhMLRzsXJCeArIo03CFvk/Y1Bl0kbRt7gcgZVMs6d47PnVs8zpsCA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797006663; a=rsa-sha256;
	cv=none;
	b=Lo4D+Movbk8zoK4neacIOaenPq2ILa4vzeog8uumQDRRnx5lIbm4Rd95EN9Tef+u6xRCQs
	HZtId96N7EUn5UZtvYIkgKMrBuHE2hYru9Ufk5wmx5xMw1UrLt1j3yBO4tLEU2U3SQrqHI
	/9NHYLnDgh8aUeARyQAAHvF1+mdNTWAvBqZVfF49+ip8eSfHGFZn+n9/UHx0pG8J9Ww5/f
	tru5k1Fc8Lbl8sN+oPk2RDHuI8QeelBPR9hFz6zeiyxYxnKDuG5yv6w+JKiAyAjMSoHR4d
	jryuYUd6mRIMrAnAC/TYNsq0NWmr08mRJTaQ6DLhFnxxZJGMgCv6LksMPt085A==
Date: Fri, 11 Dec 2026 17:31:03 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: sashiko-bot@kernel.org
Cc: linux-can@vger.kernel.org, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Vincent Mailhol <mailhol@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH can-next v2 2/7] can: gs_usb: gs_update_state(): convert
 CAN state handling to can_change_state()
Message-ID: <20261211-outgoing-electric-ringtail-1018c7-mkl@pengutronix.de>
References: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
 <20261208-gs_usb-new-features-v2-2-11a4a1c62dc1@pengutronix.de>
 <sashiko-outbox-257574@kernel.org>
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
	protocol="application/pgp-signature"; boundary="gcapkgxi7diqrb5w"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-257574@kernel.org>


--gcapkgxi7diqrb5w
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v2 2/7] can: gs_usb: gs_update_state(): convert
 CAN state handling to can_change_state()
MIME-Version: 1.0

On 08.12.2026 22:00:15, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] can: gs_usb: gs_update_state() breaks CAN_ERR_RESTARTED
>   handling
> - [Medium] can: gs_usb: gs_usb_state_get_by_hf() misparses overflow-only
>   CAN_ERR_CRTL
> - [Medium] can: gs_usb: unsynchronized can.state TOCTOU between
>   gs_can_open() and RX URB
> --

Will fix.

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--gcapkgxi7diqrb5w
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxwlRQAKCRDMOmT6rpmt
0hlqAQC7FA8vDrCcL41d4LkaDLFpkFPV6KEbg1ect6PBNHQ93gD/TehuH9YbhdQ9
JOjY/kNGSJYuT3x6NPIa6v8cozN46AI=
=fm69
-----END PGP SIGNATURE-----

--gcapkgxi7diqrb5w--
