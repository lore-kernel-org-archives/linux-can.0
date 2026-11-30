Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044050;
	b=WR0F0g3VgiQ+k7SlG5ZKHP2WRQhdtD+PFxp7Dj1YdWOTRQ9HAA8KB/Gjxfm2sA0Vm/Hw
	 3OJ1E40vyCl1oGC4rslCCS67BrMxhJ/nAk0cpkZ6ZXoN3q7OaaaVYsa8wAEr9ERCdz9NY
	 iLnL2tsHKjck7R+OoRCxPx+UArKuv/iymHMh6Q+Kra8D0/gPZa0U5MVcQJXb1wJBUDw9B
	 6JgRxkw2kgAUCNfqh4x0kyVO6QpfBQRBdaydNNCRetLmRG2+BEZWp07Y2UZol0YCSLcUB
	 RamFUUoU/tPgec0nY/+0StE8TEdK0+NTROJ9USyDL/khGiu9w9snA/tGgNArbdH1GgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044050;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Wql8Ag91UmmsiRLGUdrVjGIjVaBDZJsGm979yfq3fl8=;
	b=s4z84WfwzWL3RllKMImfcUJJwRsxqJQ4Wo+pfs/OlchOTcowWUQNJwHwWANgKQuJkU/P
	 e0Pp9bYHyZxl3NiJOobefFef8ATDkAdkLgJhQcvcm62QVukLXSOXXlRfHHFip/SyBr3Ax
	 qOf99sGETIGYFBE8k7F4BpPqBhh1L1wzx5Q1FMCHMh7Xh+a5jOTR17CfRWe/jMHrZoaEi
	 8ctY/+sq1RM1ZnV9NDusjWez/RHlWjP2EXkfhGapMYEnFt6isqLdwAlOZ+VMj0ylak6CX
	 HBHDHedp8xAMPY5iZ9nQRBY3WUXYYww3budKnoDWLoYEBdaD5FfS+UFdqWKkZH7fNpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gajwCK2n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD9B606A31C
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD9B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gajwCK2n
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BF543205BA6;
	Mon, 30 Nov 2026 14:07:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044047;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Wql8Ag91UmmsiRLGUdrVjGIjVaBDZJsGm979yfq3fl8=;
	b=gajwCK2n2l72bLIhCreWXSntiTWg3Yknq1w6a/egYtiONlWHk9gIT6phokqMxlkK46Nv3C
	2coFa/HSwefCtmeDZ9uFsOGUksdDjlZWW35Ifral+CvfNZLaOcT3oFV03g4e1GCU3hHw7L
	6PvKuLJvMFL65CuJrZ95soR4EWFJuJABtasENomnND349BIwocol7oXQxun4eZBgATfnvN
	OmbaX6xyKhC/JWW4Kpdl0L7pIgbmADoaQQ/ti44NAWXACivV9jhx+/hbXpuh1CtLZ13jrQ
	Jhp9lyVTQs5cXv/GmSkpQsFAFFFNEj6J4aA0q+pu2aVL3O0zIHd+nxTVdkq98A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044047;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Wql8Ag91UmmsiRLGUdrVjGIjVaBDZJsGm979yfq3fl8=;
	b=XcIDyx3CqM4ACnOhMMWj3S51PK5WGHDov7Y0lCpH5Anx+MAZQ2E3HNKxpkEfJGa7rvWfyx
	Cqvsf/RC+c9biVirVwalCjlD3SQkS9r+bY2hEUCrFwxKorGuZlCsKtOaZdIIAxGlTMuULd
	U1twsnLOnstvfNo+/9DNv4e6Qy6Z2DWkukEM9PHHCryNhXavdY1g53ilfNui8OH8ZypP2c
	U1OFYaN4ci0CjplLqqzo+HcmvQ4Nlyo8FSnGPPtXggKrJbnvEWoXOsUHOYx1SIB0P2OrvU
	/XVogUd/lynGSrXleDqIj1W9PgLvaxNR29l9XkOO0o+DSMGiSkXTiM2O07pG4A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796044047; a=rsa-sha256;
	cv=none;
	b=Ka2voVt8LdEP4JpAkKoIFWvtcFo57F347SF6r8DUBh9vcIpnyR5IuuFfXhacDOY/sx+/WZ
	pTG4rjAe1iKTBWjJXrW0zh2eCIZpsRSRRenmkn0ozP4edkxnErz8Jpu8ItTPbzEirZmHPd
	V7y7QnalSOZW2BpNaFOW8zHt3PUQmrO8jiFS5iLVF+WwfxbrpZBxT/5j2DAw+c6G6YQdig
	JQh1Gim75b7JKNkM6v4WS1ORt6Uzilk4GC/SWBNUD7t6MkCEtra/pl+MmeznBX869sOJdv
	2rvUrgcR0mkTyW5qtqKCixcliLMF4j/iqJjs4fPPifSM43dUzdW4zhOBndUYqQ==
Date: Mon, 30 Nov 2026 14:07:27 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: sashiko-bot@kernel.org
Cc: linux-can@vger.kernel.org, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Vincent Mailhol <mailhol@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH can-next v2 4/4] can: dev: reject unusable bit-timing
 constants
Message-ID: <20261130-lumpy-agama-of-defiance-576b8a-mkl@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v2-0-36e8a0275923@pengutronix.de>
 <20261130-bittiming-fix-conversion-v2-4-36e8a0275923@pengutronix.de>
 <sashiko-outbox-240949@kernel.org>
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
	protocol="application/pgp-signature"; boundary="so5vsnii5kgobrx3"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-240949@kernel.org>


--so5vsnii5kgobrx3
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v2 4/4] can: dev: reject unusable bit-timing
 constants
MIME-Version: 1.0

On 30.11.2026 11:25:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] can: dev: unbounded brp_max in can_bittiming_const_valid()
>   allows divide by zero

will fix.

Marc

pw-bot: cr

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--so5vsnii5kgobrx3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw11DQAKCRDMOmT6rpmt
0r18AQDQeRnn9PoNi+Dn1V75/f1p02pmQ0d+iLVZgHCw3JP2NgEA9jAbI5j5FPFb
M4vnj+iVNG1g3C2Cv4OBsxHyEiRwmQQ=
=jRY1
-----END PGP SIGNATURE-----

--so5vsnii5kgobrx3--
