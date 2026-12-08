Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689171;
	b=N92SRlCFuGlA7e52nYxPeBWG0bRsjEzXnsVNgiJjY+zAK/G3I6he7OLMKTXI7kHvE0Hz
	 HhaPftTUXWNRru6n+tDBDWS7+3uUsWQDesAu9PZwetpBIgxm0eNXDEurVgavdrwD5Mc3h
	 vOzMHRRCd1xfwjw2Bc1/SxIZr4XueH47EcI+N8pj6u/h4PI/kk5xPr79YPkn4CUW9Rn7N
	 Qb7q1GZILk5esDSa6ZzdRNyfdQ9f+J1ApntcSiYGO1Uad+fKpd0SmIXvB8HPzHYyGZpOa
	 SDyOTSWlbGhqtH7kcKo9PyI+11jo3HkE4GF4T66cwM2njRxpn7qI+Wl1nXW+7qj64Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689171;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=cmPpOhrYhGL/aN6ztuEi3ny+r4USLRhhBWdjeUp274Q=;
	b=DMHWyv4iw17Upu2XkuPfmK1Lp9OWWNaa2TePB1jV6cv1vvGlEIxOnSjC84j5+Flhi14e
	 cg02E2nNjK3zTImI/JV2AJ4dyjB0Dnv3lgOtwE80Lt8+6q1eS/Sj/jWxT4BastMDhghM0
	 Zx2/4YHT+UWnTrGtqhm/SP5JvIEez06VuKALUsDXFUKKljc+Hc/rFKHJJmZjyS7fkghNE
	 JdN86mWy59Wri8jve/Nho2YvCXjNhe+gATU+wAnqaKpVc8Bq3DmjJhg3gVSrF1HIPUUMt
	 rTQR/DPpaloLpecyKykaYTOnD6OPLAWtLA5OtXVqL9Uvor4qo3RzfQHFq/CSvoX5FLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ObTwNSa9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30BD606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 00:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E30BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ObTwNSa9
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0BF102022D4;
	Tue, 08 Dec 2026 01:19:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689165;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cmPpOhrYhGL/aN6ztuEi3ny+r4USLRhhBWdjeUp274Q=;
	b=ObTwNSa9Wv0fubPxETPeR+sUz1gYWBj6zgwddsGwcWgKWCeX3Onb3g5jlFuakx/kROoV7E
	yVu8f7TZFrty5xOVXFaOoyjB9Nne/JhrcPmm1dqbuca2fiTz8ZIgn4CRtW/zs9uhJkFree
	WzIao7yj3ZOLYrgDBUaf5Qq0fmhzgOZ5TM7zAMIqB+TDnS9b1gf2a3n9pL9NYf+XCX1fY5
	pp77IyCITtM4UW5S76HI/6rP6OFVVjL+RVX19mGTBQdvgV3tT3CCMd48Of/noTpPLwzFKk
	WNwpT8oyGlxUvUDsQCRsHNE0oEjyAnRjB+jySOmQmS8kus2upXOolISVhMzz1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689165;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cmPpOhrYhGL/aN6ztuEi3ny+r4USLRhhBWdjeUp274Q=;
	b=JhA2wxxRND3mBpfYDEGIMUofAB7Es9qlOJUaC+TQ80zwgbuoB7m4+9bLwBSnKjzzLwt7gl
	Pc7YId+HWVUs/KWyTQt6Orhx4ioSbZpguTfkE2QUrG7LvvSmJoIwnQhTgAXHWWmGY81bZy
	vUrOfOqQkwfVhYJPnRqb4+MIFDp4AxRVLOkLZ/yUC8hIrIDeacbhPUHgE8QVE5rJqIFXDt
	zDkqCB97h+b0JI8MNpmLPLSsMSYEC4NQGJTK1Aw23/4e8Ec7fdgzzJM8GoXodLWOyQ0SvT
	pbn0fLuj4Nx/L/7/aMw1KnbBAKIgPVLr6zBuOjWkIfGoGfMKvOXGqw3Vo7S09Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796689165; a=rsa-sha256;
	cv=none;
	b=D12A8Vy5f2JGGJ5CaYWkc/gojdKi/xBJQqet/AvpZN46PYOz0eq722k7Nyi53wtdS0UBLS
	DNkd4W/vJlJ3ZNlt+eXXRFvW68jUscvKSzj2ZLBRDAAnD60WQWZNcILgPZ97a4IgR/CqJk
	kwPDbRkou0j/EmJvMX7129hk6TrfCDxYayoUf0tR7Z7c/h9MBFwNAwKHYsnLANvIbcWY2d
	m4qePwkfjoF8YuOx5H3ZVpVQ4Xfmgq00RODIaVDAICElreSloSELEGkCpcQNJOvjLgYcZy
	FaV75lKzhVLFdAKEJB2+nakxvest2VTbvACNCWX3DbLz8fqKAnACAQsbUwa0EA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
Date: Tue, 8 Dec 2026 01:19:24 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: sashiko-bot@kernel.org
Cc: linux-can@vger.kernel.org, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Vincent Mailhol <mailhol@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH net-next 2/9] selftests: can: add J1939 test helper
 header and library
Message-ID: <20261208-hallowed-hairy-loris-11bff9-mkl@pengutronix.de>
References: <20261207190408.3269333-1-mkl@pengutronix.de>
 <20261207190408.3269333-3-mkl@pengutronix.de>
 <sashiko-outbox-255109@kernel.org>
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
	protocol="application/pgp-signature"; boundary="bgelutwvsnld3d4v"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-255109@kernel.org>


--bgelutwvsnld3d4v
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 2/9] selftests: can: add J1939 test helper
 header and library
MIME-Version: 1.0

On 07.12.2026 21:09:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] selftests: can: j1939_if_index() returns 0 on error, breaking
>   setup assert
> - [Low] selftests: can: j1939_test_main() skips ksft_exit helpers and
>   empty CANIF check

Will fix!

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--bgelutwvsnld3d4v
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxdNCgAKCRDMOmT6rpmt
0tsvAQCrXdmZY6Rro2sJjMTLjwHdjJlexLjRc8vXwURKUElOdwD/f7BB3Xi4pTsx
ek7k/wBWDLThyZXW8dWranSP+RBU0wM=
=lVqf
-----END PGP SIGNATURE-----

--bgelutwvsnld3d4v--
