Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797238755;
	b=tlavrZFU50Z3G+c/m8jHqPrId8fO1Gl8RErwld0e3efV47RD5o5MXOOW9G+Q+P2spQbZ
	 xJhsHqjBuIaKum75hqJc4ts0NxzK3t/2kLBqM/kNcLaB+arfkCLa3M65mt914roIHxFM9
	 fVG9djWsLXIJxEyLdQF8bWbXY/pWWnndQKnns86C6Gzdi5EiIIk+jQUpVAw5IiWKNgLrL
	 gE75/IjegWLPupVjUSe29HyGC2L86hFLXJ3XCKieS21Iih3iV5ySIs0CTxOsclmbUf7Ep
	 YYYcMVwZy40ecQ0xMqVY3j+lDqJTK3gUvNTSh3KctUXtpc7qbgbggNtnTfe43gk36Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238755;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=HKrWxZA9LTjfsCySy/Yd8onYY/c0nyAQyFNUyZrcLqw=;
	b=YMjRP2+fulUZW0lHpU5UXdy7/Qi4o9fLOtmuXngQol0TkAOdYMW6NEdBkwBRPNIvTjKj
	 I6pQvKVtlyYioJqhl/YsxwIq/pAl1VB/m5EN+bH0y3i15veGJ76tgiXL2JdzsrE23KbXj
	 n8bN7d+UIDWUDekD7POpdCluypwV6aVS4iJEFg/fdX3g0Rp9CKVvHt/jPSdHgzJnYnu4F
	 3Pa9A/TAHpvtjHOtstYtu9Dc0MzoeWEcRPjU92p1RV4VOVM4PAJ0Iy67v5oLWg1oaMkQa
	 ZIUQI3e1+phqhe9Hagsm8P7MF1ty6CgzzvG8arClZH/7+ApGtP+ljG2D82wdR5/XTQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="U3u/YGfi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8140E606A327;
	Mon, 14 Dec 2026 08:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8140E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=U3u/YGfi
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2750B2009B9;
	Mon, 14 Dec 2026 09:59:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797238745;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HKrWxZA9LTjfsCySy/Yd8onYY/c0nyAQyFNUyZrcLqw=;
	b=U3u/YGfi66nTMne7RNP0a2ixssfWHAS3onZI978iRLIOSzOVJ5buX2X84nodjzwSPYOHwY
	FuDrU88eImijXWf1NmvqniQDlfewyTpP3/WdO7eo2JOP4hEbJGCOqSsyB97cGJ+XjkqRwf
	0IJq0Z0Xou16Li1udm8/HcsW+pSxH88KxdVapGP9ViBzn83E9EYUQitP9AV7nZrtlVJzOJ
	u509rkY8HtbeD7dzYsxouNjNe98ik2ddjjM+zefKp7t5/0b27oEkwhCTd3M7M+hQn9rer1
	plqyJCIWiZdqhV6zUFldPKPXI36ePkPWk0JRaBXs68YfQ8pWfiVCC9kwHH9BfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797238745;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HKrWxZA9LTjfsCySy/Yd8onYY/c0nyAQyFNUyZrcLqw=;
	b=QudYJ5rdbolAajLIAJqRiaNAKIBp3gNM8SFYsoVte761SyaWzhEjjE8x+nX1D4SlYV/dnC
	Za1lrp+DfPVP0mdj1B88rnoDeqplxbLz7LQJPUKn6Bm3MIZVIQhovHyVh7dRcvwm0PGAhF
	3hSXzHrXGsMzuvEd1ErHN76ZNcnfxOaUamUlr6yhram+0HEEdMTvLu+PLPKSZnbejhSFcA
	6ohhCrdhxMDyxp37fh7DBm3uAdXs7JzQm92BWuZlaZPmZc53VbpvlS3UONJZmKWZxWZIeB
	zUOYkYiVcDIlC8YWfCNRqdhicaaJk9Tittg207fW45klQC0JXyqqVcfLiKGXkQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797238745; a=rsa-sha256;
	cv=none;
	b=XEu8ojxggAKA3D8UNFpsO0N7BP+YGodekMmMZc4T7vLcyO2VMKnYEx9tuHaj8S/twDGruI
	WfIg16+lG3DNNhYiRveFpbGG/zomiyBBlUqDmFhgbnbaO/jNUiOfoJWuyQkhn+mXh8gZfE
	oRpK0jrdN3kicyUNr+iYI4LsY3q1iEuwgoEw7Xs241X6QsQhXwC5e2fv8qIyL9eBlbTaZA
	YkLqHnIKEJU7NmbUAvr+uiPKyMtMk+BSVOj4ky2EsiwCNA5LGyLpMGBpSqm5obj/xJ9XbS
	i1DY5XvshVRVjmBqivZCUjxiGXPejMWb9ChK/iioP7d8J/R+LJS1YCW3aGsESw==
Date: Mon, 14 Dec 2026 09:59:04 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net, 
	kernel@pengutronix.de
Subject: Re: [PATCH net-next 04/15] can: gs_usb:
 gs_usb_host_frame_header_valid(): new function to validate the host frame
 header
Message-ID: <20261214-horned-orange-peccary-5c6dda-mkl@pengutronix.de>
References: <20261211164003.4117333-5-mkl@pengutronix.de>
 <179709380361.3148.17194720820967069095@kernel.org>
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
	protocol="application/pgp-signature"; boundary="cqtqjxjd5zynnfvk"
Content-Disposition: inline
In-Reply-To: <179709380361.3148.17194720820967069095@kernel.org>


--cqtqjxjd5zynnfvk
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 04/15] can: gs_usb:
 gs_usb_host_frame_header_valid(): new function to validate the host frame
 header
MIME-Version: 1.0

On 12.12.2026 16:43:23, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> With the id < GS_MAX_TX_URBS check gone, gs_get_tx_context() indexes
> dev->tx_context[] directly with an id supplied by the USB device.
>
> This can't be reached today.

ACK

> The only caller is
> gs_usb_receive_bulk_callback(), and it calls
> gs_usb_host_frame_header_valid() first. That function rejects echo_id
> values in [GS_MAX_TX_URBS, GS_HOST_FRAME_ECHO_ID_RX), and
> GS_HOST_FRAME_ECHO_ID_RX takes the RX branch. This is still true at the
> end of the series: gs_get_tx_context() has no check of its own, and the
> validator is still the only guard.

I plan to replace TX context handling altogether, so there will be no
future users of that function.

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--cqtqjxjd5zynnfvk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCax+v1gAKCRDMOmT6rpmt
0jrjAP9MNcvcL3gSC84dh4lKvi5Iss8U1f/6wMdxWT6IB/L4ogD/WyPm/C3Adnhk
+/f8bp2p/BqGzx2zrpllamSne87thQU=
=OSub
-----END PGP SIGNATURE-----

--cqtqjxjd5zynnfvk--
