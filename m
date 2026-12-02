Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796254148;
	b=jRLFmZRPSh+XFmz8Gys6wffBdVHcFUrtfNj5bZzoWVup8arEun4Ykwu77wEV5ZRSYgi2
	 gEoPYoVh4Q26oqnLn76Sn2kMl8hlfo21M+7kB51Nrw/OzT6xwYwCCHKvrsjmGxVNAt7VO
	 vinvuvWyftIQSlawHFNxRSmz8e9vzXWU2sQ2nBfFCSbxkmSwWr2toWO54Fg9MppQHiXvO
	 tf0AmlaAHzujOMXHBeX4WBlMao41xD+ywc97NKJt76dn9jxZ7q26Zpa5zSX0C6pSXJg3G
	 TfnTfQXJ6nIKmWsY/Hh15if1cJNlMyZ5ykqZh0737gJtwLAutMa6CCE5b10ezUbNjQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254148;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=HnqSqB8fpAJ2rAnTOpgleYy7cJ1cuhGlORv84G37Z5c=;
	b=GrIbaQ00mVxwHLJAiM4xecuRSjS14z1bMkSkbeZqaudv4mVdNOYNKlbFiJ8m3n5e4rHa
	 eI1o53h/AX6nlddtlJpVgCt2EZMT85LKjLZB4NurVyhoRTOmh0t/UDGsK0jz8joYvD1mR
	 bnJhthIpO+4cl7gTC1vzXkhbkAKWGfsB1rtPmAyJW6I3+hoighMYhishB2J8fB0XLaZjv
	 6iLKZibL+8+o/EhfleaSOpcQdttuBrxbTzFa6/0GqQ6u6sQIJVjTL0waRz/ye298zfN3y
	 tL1JBugafNhdJV3PSPcyX7pJE7H8sfw9jyS2BfjwlSciawXUC9ki4JestYCmww/N3Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PKuPEwA8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40BC606A322
	for <linux-can@vger.kernel.org>; Wed,  2 Dec 2026 23:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PKuPEwA8
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8E739201EB4;
	Thu, 03 Dec 2026 00:29:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796254140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HnqSqB8fpAJ2rAnTOpgleYy7cJ1cuhGlORv84G37Z5c=;
	b=PKuPEwA8aP6ICcKBbmFqzMzapXtmIKTsCXSjY1q3oJwSRh8NHD6hVBziYEmjIORADEevDO
	UOK+0IQ9AXZ1cjLZc3y5FbE2/xOpY5b5YcvE5fd2vQr0CDgE2K6xUnFjgXQYyj2q860/gG
	68deJZe0Xk4b09Ysdp20NrICgXnVhPeYPNbfqheWREjcdUBpVHTouwkCug96Yzzck2DDY7
	G5cdlgI/PwFlIE5NHRlYQjFe4nE+0pni+QFx0Azk/fn0LWFSpbgCOEYRqcHwa2XChSmKSM
	v9L7KCOey6+05iyGBUoujyZhGOC3qN99JzZ2xg8F/g6c/8mGSfuWXOtLCRvsqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796254140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HnqSqB8fpAJ2rAnTOpgleYy7cJ1cuhGlORv84G37Z5c=;
	b=HaqjbJWzJZ3vaLmxK5K2FesbfUPzd2lZrngktL6JF8QBT4Ozv83D6scuBVLjCoRGDR4qfx
	SNyniaIBX+ZBkCKse4jtwCQFFxof1wBBT1vAkJFbeJGXv6xiXrKNh279UG8xmy7odHSWUh
	s/YHDFvKlOP9A3VZvsDt8W7AE0Ht0Uzy3zoL4EQR7hsdNK9mPbkg4O2ReaGv2LtAXTAOr9
	YMB8yfqzWUJlZUg+8/goPrBINrpDGHk5gtmRIX8SnkPZr20CgC/czfL3sayTmKzFGsh8f8
	MbBGlkI2YRaF0epJU6sFUitYuEZ4x2PLbisvJZLsiNQl3h+7dSoSGOV0meFAbg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796254140; a=rsa-sha256;
	cv=none;
	b=PbOAOG4mgFw7MqNcUEv0l/7A8bAK2rAF0XWQEPZtApHszjyT9t2L9/6hWtBrHxEWpvSg6X
	5sfgp4GeVdc31P4U0g27rPxvEm9lGRW5qxWIuc9KikOYieKMh2EokFef4KKENw1uR8FQ8F
	Zv6+Xv982i36XA0jYLdR9xyaCM5wUMVvCBmtQQAtzts7U0wwM9/AQruaMiOPNe1q07MLyN
	f38dvOefiZw14O8yoKb1tEdU296cxb/eFJZ3Jh3o5oKaLOgCxSOs0ph/bn1C5cCvss/YGw
	mXEI204VF2B7kd5iuoYo2l+IgEpKPLUUwqi7U3YlfzyYOov/TfQj7YiyR/HvSw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
Date: Thu, 3 Dec 2026 00:29:00 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: sashiko-bot@kernel.org
Cc: linux-can@vger.kernel.org, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Vincent Mailhol <mailhol@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH net-next 02/23] selftests: can: add J1939 test helper
 header and library
Message-ID: <20261202-flying-kind-bulldog-94330d-mkl@pengutronix.de>
References: <20261202230853.2665144-1-mkl@pengutronix.de>
 <20261202230853.2665144-3-mkl@pengutronix.de>
 <sashiko-outbox-246713@kernel.org>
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
	protocol="application/pgp-signature"; boundary="6h77mfocpqhwoss7"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-246713@kernel.org>


--6h77mfocpqhwoss7
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 02/23] selftests: can: add J1939 test helper
 header and library
MIME-Version: 1.0

On 02.12.2026 23:26:46, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests: can: undeclared static_assert() in j1939_gw.c due
>   to UAPI header

will fix

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--6h77mfocpqhwoss7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxCpuQAKCRDMOmT6rpmt
0kYgAP0dbN3BWmWrgfHxFzs8VkEtWyZFa9A7o5dHIsH7JGJivgEAqmQ6Yj/DLNql
mydvl61MwRyg+P22TcayuEiNo3suDAU=
=NzVj
-----END PGP SIGNATURE-----

--6h77mfocpqhwoss7--
