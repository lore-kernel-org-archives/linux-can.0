Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663489;
	b=sZkSumqcdLesPGpCERQwxzk9RV9krGTfY7PcaLixT+H1GuSypTewsieAiYRYkvod+CZZ
	 JatlRzOsLR7QtLan0QviFrxWO7fxun25ykz72aAqEr4TMNaV0gSsIE/XAw1pSUrB/nIvH
	 SofVwgc6qKH1HkSbyQ9lz2fH9S1PoCS9r/0DSBiXuUKS3LuVBB52ZIJd9IvG9C5q6Ojaj
	 /FNOOlz/Qx8Ewsxcz0OECDh4vIL1UfV1Uw8wEnwJgnesNktOyX2ecLOdFYDF7KCW9/OQo
	 Cy3NbiRz7jUNf2I3OLZ1ZEO4ZrlP1XboJhBK3Xi+LsqIbs+iTP/x5kntFpJa4T5dxmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663489;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=AvxxFNWv7U7X6CG+u/c+mc3XXs20NX8EOB/py8RNDhQ=;
	b=sF5k+5YTXWGspT7XZFpYwd5Edal+3+jM0B/NYXct2P2xu/GHpJ2Dg1OGwOr3VwopSwCU
	 2JaQUqD5LXhaWAee1ODM10cJuyxdGT+iu9l4uD0aNlLimNXF5jSazWU28Ar1TiQ/oboIB
	 Bf1cVqVXyobF6Ah+SBIvdgML54h5TnMihvwgSYiL6QYgrxylsLuDIGC/mmBMqUFKqb8yg
	 wEW/jkcor0N3yHVeXh6Fa1vT8zKiy88WCGeJAti10emmognbrfFa48O+h91e5YLN2AJ4x
	 tpipn5ZcmrjdqPbySvQB1Gttx++3HxOUyAGzMkFsMu3r5MUBrM0QFmMUYY1G8UQQHQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PKMpLRoN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4582606A33A;
	Mon,  7 Dec 2026 17:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4582606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PKMpLRoN
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BE02E201F7C;
	Mon, 07 Dec 2026 18:11:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796663481;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AvxxFNWv7U7X6CG+u/c+mc3XXs20NX8EOB/py8RNDhQ=;
	b=PKMpLRoN9/MzzFxMZc8ptDYNn/7TZrJsp7TMHK6alNxJk6T6Qw+hkPxo4Yq2YWXorwNTKK
	lw9WMZJ+uRHcCggkrmGQTg4hb6wM05KIA+Gd1Z/6YNy9wQaQ5EktrAPeHjU3qG6zq/9qDY
	EXYZYXTfqrvxO+DwXEYMGaw9kcE1gki4ujZXaTXDH+bJM2vdUJqt/OVnZWzbMtRl+vABmg
	KxztvFF3bY6x3wIcdrbRKwpA5/URAP6/I1XY35VLz6zB8I615jsLh86jC0enWnMwBnOVBB
	C9n98ICfAWZUU+tGcnf7uPMMmi4pt6LdOI8LHtVztcujOhCzfHLMPQhpnBwdMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796663481;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AvxxFNWv7U7X6CG+u/c+mc3XXs20NX8EOB/py8RNDhQ=;
	b=Gv+BgigoNOHT4dPZBhSk4lQHQx5s/B2lBLXlLPpZmBqjI5/Z8wKIjxmRrT1eYpBz6wSSHY
	FfAKyQrtsHtJMr4Y9hFzof3qc6BbyFThwaBvE4NpX6vYdtK4A6XZ5xKtQ14Byrv5oEf35G
	2LhLJTBdM1y94cDq90Ng64hbI6jCm/Mgzf2bxMyb06EkKrbDXP20/4gkDqwO/XzOOnSi06
	lXizEqtFB5W6zOVeDB9sv4een9X+16EVRE10HYTmhBG0KAUMD/9y7+QAuMic9B7FmFnMSe
	BiulMaC5Q052G3OYCdVetw9eTk7AngvmjTVExL/vQ2LRdOThPg7Fz7+gIDadWg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796663481; a=rsa-sha256;
	cv=none;
	b=XW3lemrcxeM0Ydlybw7KrADGL5P7DOK3TCEuNosQuaBoALK/zY01rh+/ZZNAPltsxXKFbr
	FwKyig+UDrlh4lEA8sYj9N/1JsIDxHZIMQMOEjx2UAn67ZZnwPDDEVYteG/BadY0V0yoA7
	VwX5iwxIqsJyAvfrnMK+yg6DhMp6GOmIUPMmKe1NU1EhTxA3kQjAYykIl7mksQKuZPXexA
	wL9MF/fRmn1LbyaPVFJOZacFtn+1uVUWERr44P08SwgpjjudO8yeNcukscWKz07CEy+ALq
	h/x0iZFjxm+3Hpbo2ygBDtkvp/CIgbeKJ+Y1aQiU+0T7nEuqzmH8Mgwmfx744A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
Date: Mon, 7 Dec 2026 18:11:21 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: =?utf-8?B?U3TDqXBoYW5l?= Grosjean via B4 Relay <devnull+s.grosjean.peak-system.fr@kernel.org>
Cc: Vincent Mailhol <mailhol@kernel.org>, 
	PEAK-System Linux support <socketcan@peak-system.fr>, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Andri Yngvason <andri.yngvason@marel.com>, Wolfgang Grandegger <wg@grandegger.com>, 
	linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
	=?utf-8?B?U3TDqXBoYW5l?= Grosjean <s.grosjean@peak-system.fr>
Subject: Re: [PATCH] can: peak_usb: ignore the records of a channel that is
 not started
Message-ID: <20261207-curious-laughing-grasshopper-9834ab-mkl@pengutronix.de>
References: <20261207-peak_usb_not_started-v1-1-ba95ea384ee9@peak-system.fr>
 <20261207-innocent-tuatara-of-fury-873439-mkl@pengutronix.de>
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
	protocol="application/pgp-signature"; boundary="tevajlmx3ahpekqa"
Content-Disposition: inline
In-Reply-To: <20261207-innocent-tuatara-of-fury-873439-mkl@pengutronix.de>


--tevajlmx3ahpekqa
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] can: peak_usb: ignore the records of a channel that is
 not started
MIME-Version: 1.0

On 07.12.2026 18:01:19, Marc Kleine-Budde wrote:
> Hey St=C3=A9phane,
>
> On 07.12.2026 16:51:56, St=C3=A9phane Grosjean via B4 Relay wrote:
> > From: St=C3=A9phane Grosjean <s.grosjean@peak-system.fr>
> >
> > The PCAN-USB Pro and PCAN-USB FD decoders only check that the channel a
> > record is for has a device. They still handle the records of a channel
> > that is set up but not started:
> >
> > - since commit fb9ef2260256 ("can: peak_usb: register the netdevs only
> >   once all channels are set up"), all the channels of an interface are
> >   set up before any netdev is registered. Once the first netdev is
> >   registered and opened, its RX URBs may carry a record for a sibling
> >   whose register_candev() is still running: the decoder then changes the
> >   state and the statistics of that netdev, or calls can_bus_off() on it,
> >   while it is being registered;
>
> can you prepare, just in case a v10 of your series, where you squash
> this fix into the problematic patch?

Seems this patch needs rework. I think I'll postpone your peak_usb fixes
until sashiko is happy.

pr-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--tevajlmx3ahpekqa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxbotwAKCRDMOmT6rpmt
0lewAQCsB7/b0RgSTGILhcpoakdyNwae+orvxOJhVXxGiP5pyAD/QP43WuHkDNE+
5dZnDalIsM8J9F1Jk/r7syS7B3veQwc=
=NqyQ
-----END PGP SIGNATURE-----

--tevajlmx3ahpekqa--
