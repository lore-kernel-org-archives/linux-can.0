Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690765;
	b=v5i8huTuHAtQOX+Fjj+jVjtFEFd+liGQspm1ttXk5pVhWZv+i9OBfRBNPoGJyPVjvEGI
	 ipf2AiLEwhPmqwLGbEfF1KaGRO3iZN+pWAI39BdDLxzY3zaxQ5kXC0X4UtaYo/YJwZQib
	 cF2mbloFXnwDEjS3vZ25mhg6b8WNta2Q0jPAEOd5Ko6oiYcNtKBjhaqRnnAxYv9czgOr7
	 kCcNf0ygYfPHSQkwjlsCJlDIQN63+Dhf14pGiGf0Rr3ZDzeZCCnTORlt9aD1sL1VyU1tT
	 MyYinPjPwOHEL7Uv6aupGM4JWu+8E+MX7zB3Jb9mYIAGd193m+221bZ6i9ihPqYxScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dNeIhbKs/7GZgscgtkyS2vjTfpgTXgGIGBB5uBQra8Q=;
	b=k0l6UCjFRJkj6J6sxJmVnnOOCPVH+6RqE8Ulpz2w5Oizj94YzBg4t5J0Hsr2hEbDBwlv
	 hWfoaEYjyCSdr4CsjrOLLx03p5lloq0w6If4daNCS/M7vE/iTt0pgw9g+91scuym/bgDt
	 mxB9906SaeWbspiKv2E8jai81s2Wq1TlytXhkNMVqqxP1GCYsiTVz10Anw/iz59aQCJPf
	 kH1JavZz9tSSWk3Ul/npvQxlkzPc4Uds4IlGJUT2U3iGXnlXp7I0W2YWN2EHCz0+3YKuc
	 6RdHLzRbVLPfUtcSCVM2z2GARfafOyst/ORkpwm8M5ttwNDa2vUOOtFWlexQUPme/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNmYfyFA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA79606A32F
	for <linux-can@vger.kernel.org>; Sat, 19 Dec 2026 14:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNmYfyFA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDF541F000D9;
	Sat, 19 Dec 2026 14:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797690765;
	bh=dNeIhbKs/7GZgscgtkyS2vjTfpgTXgGIGBB5uBQra8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gNmYfyFAj1xWbh8yaeyLQqha9BHHWx19Gik1Xnu95eVj6WiJ2aIFgJhafp/1aU1xX
	 d0yKi7KwvUogKlLcW97ZubZnOmeii0k1eiR4C40UtX51IlHNiC6ZZVXnjyeny1QMOM
	 DHFDITc2jyUxETHGJcwHTBYM4neDLXa5AelIVdLjP7eJup7mCAc50CM9wcKMQ76K5z
	 D7/Wr6surobg3LyD0PZpWOxcsEvuZVHrnS7wg31J/j4Anx9YglY3jtxrjIoITx2qTH
	 mFPQtgxa6u5sNy2P16J9sf3C4wonjnE8S/0hw8dsEs7BGlmiSqIxSWC44oNtlyjN3W
	 v2W3LP/+Oiedg==
Message-ID: <sashiko-outbox-279525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/8] can: bittiming: can_calc_bittiming(): fix
 potential divide-by-zero
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261218143146.824403-3-mkl@pengutronix.de>
References: <20261218143146.824403-1-mkl@pengutronix.de>
 <20261218143146.824403-3-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 14:32:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: bittiming: overflow skip discards odd-tseg brp =3D 1 near
  4.08 GHz
--

commit 6c54969447fc7a9e5c1cbdabc59575203731d3aa
Author: Sureshkumar S <ssureshmsd7@gmail.com>

can: bittiming: can_calc_bittiming(): fix potential divide-by-zero

This commit checks for 32-bit unsigned multiplication overflow in
tsegall * bt->bitrate before dividing priv->clock.freq by the product
in can_calc_bittiming(), skipping the iteration if it overflows.

Link: https://patch.msgid.link/20261206-bittiming-fix-conversion-v5-2-ad91d=
197836f@pengutronix.de

> diff --git a/drivers/net/can/dev/calc_bittiming.c b/drivers/net/can/dev/c=
alc_bittiming.c
> index 42498e9d3f38d..8889d55fea652 100644
> --- a/drivers/net/can/dev/calc_bittiming.c
> +++ b/drivers/net/can/dev/calc_bittiming.c

[ ... ]

> @@ -117,10 +118,15 @@ int can_calc_bittiming(const struct net_device *dev=
, struct can_bittiming *bt,
>  	/* tseg even =3D round down, odd =3D round up */
>  	for (tseg =3D (btc->tseg1_max + btc->tseg2_max) * 2 + 1;
>  	     tseg >=3D (btc->tseg1_min + btc->tseg2_min) * 2; tseg--) {
> +		unsigned int div;
> +
>  		tsegall =3D CAN_SYNC_SEG + tseg / 2;
> =20
> +		if (check_mul_overflow(tsegall, bt->bitrate, &div))
> +			continue;
> +
>  		/* Compute all possible tseg choices (tseg=3Dtseg1+tseg2) */
> -		brp =3D priv->clock.freq / (tsegall * bt->bitrate) + tseg % 2;
> +		brp =3D priv->clock.freq / div + tseg % 2;

[Severity: Low]
Can skipping on overflow discard a valid brp =3D 1 on odd tseg iterations?

The commit message states that a divisor exceeding 32 bits yields a
quotient of 0, which is not a valid value for brp.  When tseg is odd,
however, 0 + tseg % 2 gives brp =3D 1, which is valid when brp_min =3D=3D 1.

Because register_candev() allows priv->clock.freq up to UINT_MAX, a clock
above ~4.08 GHz can hit a bitrate within CAN_CALC_MAX_ERROR using brp =3D 1
even when tsegall * bt->bitrate overflows (e.g., clock.freq =3D 4294967295,
tsegall =3D 5, bitrate =3D 858993460), returning -EINVAL instead.

If skipping is still preferred given real CAN clocks are far below 4.08 GHz,
the commit message could note that caveat; if the overflow path instead sets
brp =3D tseg % 2, abs(bt->bitrate - bitrate) would need abs_diff() for
bt->bitrate > INT_MAX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218143146.8244=
03-1-mkl@pengutronix.de?part=3D2
