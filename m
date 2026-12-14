Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285363;
	b=QJq5+6wS4aGKmN06HDvssGZybOd5c9QfbWa1sle7J11XDtTQFd6LdIHAKQ7DZ1QO3pAy
	 I5cq5z4AuwotzNicMUre6rsLMG7CE2Jz+xhIpaaluHRFr7eS2MiqRAjYFMwjOxoSjhbMv
	 m7t2ZOWq1VbbYk3r2goUyPIswTGwY0cbZNqz2YLkObNl8ZRco8Zos0WD6K+nebOA+GamD
	 NdYc4T1YYN5WaOJxrISXy0hpBOaI/FPsiqlsDPmAm7xrdO84RSm6B3sEdkPrO65qm0ePI
	 Rv89Ot21WxDwCBaSsqehSWep8lm1IhoWxLIzy3N+sXbFons+BcYDYEhsOykkS9sCzBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285363;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=nIhLijbQXtqI/zTbTkDw2W/MJNRVfnJZFZzikSCEy28=;
	b=z69c5+28gCSAVQg3OZujcC5gVUHQ6IJjaGxHqZbpWS5IT2vQraHCsGeUbTQQ1xLlEeEs
	 AkBcNb4zH86XsOw2WPUSw1fLQ6TpjywWHqh2y6opvsSucmnePBdGFXLTKQCoYpToPoB4p
	 lupPfmxV5BQuV01TRD0x4YiQJaUsr6BMr9y5KU/c5l1IcIBa7I3tix7jFxhQ65Alh9+jV
	 AQipuTI6AleJSZaRB7e92Wrpv+JGGPheRQNMaS5I4UCuS0hxuF6gt80BFCpzZ9j/u0pYY
	 UIekXohbXXqp2jW4y8msDhl8BNvnI6UmBkpqwQaxf0cSqkTDaj37o/gOp7QOh8BX5Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=emoM7isb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F86606A31D
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=emoM7isb
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A1041201EB5;
	Mon, 14 Dec 2026 22:55:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797285355;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nIhLijbQXtqI/zTbTkDw2W/MJNRVfnJZFZzikSCEy28=;
	b=emoM7isbwjDBjEDM7t15bUS0OENIqt4PYjzBEq7Euoksrr7PX/oKsB5bJKlyWSbfLAGO04
	sqQ0xC2hQkl+8CSBF+J/VVyguFDFi3Y6rbegndhz5xRvPk3fl3IsJTTju5LocQbJOglY3F
	p+dPM1S1adPWohzTKIWOsenEhZjCSzWFPEIUE3fztUOUQaEjFSFdlpbVFaqUcRvvz6d7gu
	+CBcnPxKA18PLvmEa2Gy+NZzdBCADO+Dkq9EW1SaNZ6z076VqvLo3Msq4H7DSobeJTWumv
	xqtFI9IX5U2P71/zH8DlomOci2NkgIrxPVEsIVx9ddtpZuXv5drq9o54sHVb9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797285355;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nIhLijbQXtqI/zTbTkDw2W/MJNRVfnJZFZzikSCEy28=;
	b=Je7WjXhahxZxCtow0t4lAiuDL04vjRuK/ooPGCPiH33wmDK6ieheCurZ++7NRNfZqwLvp+
	lhPDBql2n8cfPwGPeucP8j89n2ypjiu0pUN7EjWEnQ3fWfER/h3q0ijvBksZSc6f/r+OkC
	643mf7S8UKRkH3sxGmssUNZaKZX5+eNWRFHErnfT48DMljDWy2dgpZHDhgwF8DRbyjvDic
	1pwGm6SittewldRfGNYRlNAO+5zyZ81kfRfW6YpJxK4v54fDbQU8rVSev9hXLKvB6Q6c1h
	UYhuYgN91bKMY0FCmKDQBKHhHE9d49pcsTT/e8bt19BJXlT8EeFVNW3ig4Z3dA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797285355; a=rsa-sha256;
	cv=none;
	b=X4KjAp/4z+nI3b/4EpeBWI1IM5Bm9n6mX6x9XgTGBZcSBKuMh43TdzIUQq5Gsqe4vM8BhX
	+T6FaIl3IhSERRwN1QE+nimV8/cRa8NLJXCoybgrKbPSZBUkDkk6xz72Mgl5wrJOIzbJ2Y
	EJ9lMiNeCedLS1BbRX/D1on2zPG7HS1LLBODwyHM9J6uB3QxwFbmxLgF7Ea7ElYGCRRSaJ
	GveQvPb92mNdOhClD2AJfyJrzvdlJPN1LWHdGL4ib8UqdYLptfcEtP5lWZmOxIby/TghW6
	AHyJawb3V09gnlkw51lnNxW8j61B8xGouFc73+1R1QfGAjRP+Qs+R/B1uz1AxA==
Date: Mon, 14 Dec 2026 22:55:55 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: sashiko-bot@kernel.org
Cc: linux-can@vger.kernel.org, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Vincent Mailhol <mailhol@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH can-next v3 2/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
Message-ID: <20261214-cunning-auspicious-taipan-967d51-mkl@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
 <20261214-b4-gs_usb-fixes-part2-v3-2-1844aebdb3da@pengutronix.de>
 <sashiko-outbox-269504@kernel.org>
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
	protocol="application/pgp-signature"; boundary="hh6yryicr5veynqq"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-269504@kernel.org>


--hh6yryicr5veynqq
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v3 2/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
MIME-Version: 1.0

On 14.12.2026 21:43:02, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] can: gs_usb: OOB read in gs_usb_receive_bulk_callback() on
>   invalid DLC

pw-bot: cr

Will fix,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--hh6yryicr5veynqq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayBl6QAKCRDMOmT6rpmt
0m3LAP44pYDy0gviaKfghWIUFtnBoppHXWbp0WjV5yku+3vyUgD/ah/qfsHbPHNY
GB8U/znq7SiCLtt1L3gpf7eiMBbJ0QY=
=xmYB
-----END PGP SIGNATURE-----

--hh6yryicr5veynqq--
