Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425663;
	b=4F0TM6qxzZOn3hwqy71WnRTg9CDLPO88QlULPI5aURthsfwSog27YrbGUSmt2IeGEQV0
	 iKEIYIyvMeUWlcgAO0Hbhcl4/pVH5Q/TkZPqlXbeeNDtOgJCH87QVf1wZFnj72fZS/2EL
	 HKH7w+rjr31/RSt/Y14CCLozK9VQbKaW7YiSj7OI7hZ1QkyoLmfd8cWnMWHd+OFHRlDId
	 9f+gHEQKdT76Cydi+RFRyC9oJsS+KlUMeNQbvjVn9wZxuHKh4BoWpMdW7HWOCGv6XwJah
	 IBDYyq25hAPMaVkV54E2qhZ0RYfv7NmPOOCjGXOJMr6NayzwBeCNmk7Tb/C4xu68cPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425663;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=4uR7Fo3tBVRKpOj62LoiCdvTdJTzWCBLf94/GjKIiD0=;
	b=REueIiyiOkSdpS3MmEYEVwpbjoOHC0/FaHrn5s0dHFDoc808ioamKZkv6hRiYqVdWDlI
	 l8DyIYL/pNE+1LPs8BAEk97shhAMz46nyBvLshT5ga92yw15c1hTDYEMc3s3SNdbVFSdD
	 UzXV4AshXcQvFKVCQQs2PKThBMbSx/9yUFnYFC+DnIIr/2HJicGFWcEr0Sox1KzUpRkv8
	 H4eSdJEPYkx3JBbjGgzGgDB8jpAwYRb0UH+exgIsMDf3xaLJVXcjIVhyBkFbN10auV558
	 9Bft9aJY+clfkNzme09fdSywmVJ7SvYAMFKl9kqnw6LMeOQj6SRRxu13Dchj4H6+saA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IvzX65dz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182BC606A31D
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 12:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IvzX65dz
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DB0FC2001F6;
	Wed, 16 Dec 2026 13:54:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797425650;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4uR7Fo3tBVRKpOj62LoiCdvTdJTzWCBLf94/GjKIiD0=;
	b=IvzX65dzmy20cPFgYTwRSeUVXqCmvjWka6Yzhqyoluqa/KDeuCrAS+vSsCpPfizqdMidBc
	kJ/zlTJduo3yPCvos3ANxHds/OUWMcOGRZSTZLMN9B3cfm7KCxb2DqbkfgMvm+8rdUAH04
	5bZzM5VR9dAG9gjZUyAN5smmyKCidGcuZ8hZ9t7cLGw8ujT7JITiZQw74ghWJ+CrJ10Gos
	sOJEuun57RmvsI6IJcuiemanSAJ1M0sCqWwTKxcIS/S1v5gHYH/efv2rhOZJ8pC19r7wUd
	LHoAF2zvWaWwQbmz2pzLLo1fOHocnnPBEfjrpxm3/IW+vzdrJQfe3EWpfV9W+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797425650;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4uR7Fo3tBVRKpOj62LoiCdvTdJTzWCBLf94/GjKIiD0=;
	b=OQbO1PvGq5yZ3QRTMGts6QrkdWzoxt5jd5FFY/yd2xuqFtIXoWZcRFDLUAlYHg6i1O9+8T
	TEOz6LuO2+rZZkBEI02AjrOzRVvYYg2ntbRruyX43kvGrTDQ9OKXo4J3Xj44yIBlR9yY6Y
	B+UwvGEbzeoxET3KSZxP7qohSyxw1kyh2tflZcnv9FcD8Xy+k6cTPKMIyFdFOuZqe5nVlc
	K1gZWPytg0Se4aRBlt8YUBJpJwp9NDFgq4XMXckdpFiY4P74+1QVoC1zk6pwis5qma1uaW
	vxxXZTlXH/Ke/JJQDVie4jSt3b1fUa1z6TIj+mf6xScD05QlGEc6IVadY+p6jQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797425650; a=rsa-sha256;
	cv=none;
	b=EO255Ry8D+Q99gBJpRvWm2+meuTcqsbZNYUQv7xfIbOKO7PjpLK+7mPcoIDqNdBTH1gV2O
	rU1cqZnVdG7C41yix1utBSE/L38bDKC5omYBPxPDD4rP9RiAHuz8h5IOYNbDdOy0SevjJf
	NJc7iyFOBHYtT9wUmAxSLFdvMpWnVQ1wC2fjC6pAz2yYctrHzIRIPCdqQ8xB3UQRStfHK4
	GIsOj0VCmhKZUzj+ANe8InN/jKy8BlrzVVD40PKV24nhXrvznFqsJjsAfLP66hq1Qa5Z4L
	FaytSbLOUYL//tmqfVSP7e2jVTiEILlhgP5/2FzVB+ZzUlSvdbBbcFodh8S+Kw==
Date: Wed, 16 Dec 2026 13:54:09 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: mailhol@kernel.org, max@schneidersoft.net, wg@grandegger.com, 
	kernel@pengutronix.de, linux-can@vger.kernel.org, kuba@kernel.org
Subject: Re: [PATCH can-next v3 2/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
Message-ID: <20261216-quizzical-finicky-seriema-12a280-mkl@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-2-1844aebdb3da@pengutronix.de>
 <179742556915.3133.731436649626743969@kernel.org>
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
	protocol="application/pgp-signature"; boundary="5adutq7tpgnqtbtp"
Content-Disposition: inline
In-Reply-To: <179742556915.3133.731436649626743969@kernel.org>


--5adutq7tpgnqtbtp
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v3 2/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
MIME-Version: 1.0

On 16.12.2026 12:52:49, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [High] This fix opens a new path where a frame whose length was never
>   checked reaches the HW-timestamp read, which allows an out-of-bounds=E2=
=80=A6

pw-bot: cr

will fix

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--5adutq7tpgnqtbtp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayKJ7wAKCRDMOmT6rpmt
0lMiAP9b6JvLKtR3Gq4Nn0q4o/RVIiQkSb+iS5ww4Ln7gixaIgEAgcy4bntBhJqC
GpoexeTnUUgtUC+/JsEPPZZ0T5hOZAI=
=JFoZ
-----END PGP SIGNATURE-----

--5adutq7tpgnqtbtp--
