Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013641;
	b=tnnnOVKBiGjWauKxUzVn8QnmKLen6o9Uv1R570OkyJhYEE/e1OAZV9HygpPMFankxfso
	 hlO8kpmQ4H8MoKS5AuhemVax5lrgHUSR9TRtXOPVqwQF0HdNYuaxGUpvkLzLqC3q63Vzo
	 MSKm+rXCOzZPgTxAr8Z9hadpTOgfzz4tuKr3Venn13o77dmXSaaoG0xqxKNes/4qtN6Bf
	 +Mx/rm4JTAklirIDlkYzR+czo1Qg7z2iSpfvSLHaAzh9cZ5u8a3NTy0t3qg0yKa+fL1sW
	 yEUsftPTG4B3SCJDMQsDNbFMes+5fczWKEE4cjqcoddDcPKJ3OIqrFg0I4H/sB8PVjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013641;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=UAxPOuY2y2GmZBJYMTnm3wzZdz9B5HLWXTvnkk1KIIg=;
	b=bKqvI975pecTvU+S2FWi8c8dJII+ddF6LvbWAajQRPmhPysW/I94PwR9PIAc1GaLUa8g
	 Rx0mfvon2FXOgvmRe+c4lqTF2KJrThQQ4HwIhZWpEkniunXNXv5b2+JqO2rNNjVhhW1nu
	 KDkVjGW61+ZSMwp84m/gBAFG4xKJ33QHYkZMjcRdVZbjLqv0j7VwHij99Ro+cz70xKeb7
	 /ewYcAy16INg7JzZQy+5jLGKQDfAzl7YZ6TrC0dm3OsbuL20d29Kud/mVIdsME8tjYk0L
	 TXOk/olX8xk7abwG2K+TGkRo89JltlTHmqIYsPBpIvR1TT4zQ4tdRPNNyOg2re934lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EAxGJkIO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274BC606A31A;
	Fri, 11 Dec 2026 18:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EAxGJkIO
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E619E2022C4;
	Fri, 11 Dec 2026 19:27:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797013634;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UAxPOuY2y2GmZBJYMTnm3wzZdz9B5HLWXTvnkk1KIIg=;
	b=EAxGJkIOtsep9Rdii3Cgb5Q85AEjGsl5+MpwnsJjv2FD4oVQm6dpwgzwbXmetQRJ6qIDeN
	78vFgZpXnw8Nud9qWhe18d6txrWMiXNyY2W6k3u1ql79UYIW9hiLlFk2NS/NovpuGEKByl
	BkUzdUvlBz5JuaHEkCwiC8YrVYXLoSie81zIoEs+F9qnFCiMJ+Zm6JNGsVSuWTty7nq29B
	lGGiCziM++J1zyUTeDb6EOxKrtTeP9wqMZNLSzYY96rs+eQRIk0HjzOpjev5Iw5gX1tWXO
	noxwqB7IslwxXXa3SEG4mOObTMnPRKf5MdRGSQLB1EZbrST/Qs1w2OhZXAhEbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797013634;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UAxPOuY2y2GmZBJYMTnm3wzZdz9B5HLWXTvnkk1KIIg=;
	b=PLB2SR6Vx9s8Ly5k6X2Z8yyfqcmB4TUmU/HUhTdErGJtHtRVrspflQ7Tc2A1l/NENU/GuU
	q4XL53KeEvPN8mYBLcv3uDplyqMzFUldqg/RkxvwYRnfiypqRdi7nCB+dPRQyS7KSRuBad
	vKH7RPP2d1sru0QWfBhxeTuL9PK0J8DPwVlBPjSjwc71L9A78WyF+4DsEC1wzV2uYFgkUx
	VvIgYnw9/So2IwIL4LK4bd2RRIVTZ96ILAs/qdOOiK2xy8RNEhQgPGa2LNLHzyNdLdd6nj
	e+MqvmTq+R4wM0nuRYGVCUZZAM05d/zRZWOX+Xk9u9IVhPrWIvHkwyZYl9i4Ew==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797013634; a=rsa-sha256;
	cv=none;
	b=EZ+M5kHnBzgkZyPXuDUzuBpX+saV55dqj+cmg0UYDHTwuV+JjXJgugLbYYsby+OjNmKtrc
	n0KC4PptReq+486Bet6K7+A9UWM5+N4dCL3/ClnfcdSqiO9qZdvtD7a/tx7LEmn+K6D+J5
	wNXhPzlsfVHMfanOSl14H+XxZLOVqQbGzmKNacpxEG2QlDkcc2OlPbnQQ2mW4LkX/ncfmr
	U6znKS0vXACZOpKSdZ3xNWmHwp4kRcG4BTHEuuj7Il3lJ+ThD4zaGHrFF/s50+R+TP7pTo
	avjQqKSk6LizCKAlrhc98tjXo3EsXMX5xEN5TVeKHoOsiawYX5IhBk/m0s3nVg==
Date: Fri, 11 Dec 2026 19:27:13 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net, 
	kernel@pengutronix.de, kernel test robot <lkp@intel.com>, 
	Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH net-next 01/15] can: gs_usb: gs_usb_probe(): fix return
 value check of gs_make_candev()
Message-ID: <20261211-essential-jolly-toucan-991cc2-mkl@pengutronix.de>
References: <20261211164003.4117333-1-mkl@pengutronix.de>
 <20261211164003.4117333-2-mkl@pengutronix.de>
 <179700737270.3307.302438633896491852@kernel.org>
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
	protocol="application/pgp-signature"; boundary="44qsbnbhy67c5qrl"
Content-Disposition: inline
In-Reply-To: <179700737270.3307.302438633896491852@kernel.org>


--44qsbnbhy67c5qrl
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 01/15] can: gs_usb: gs_usb_probe(): fix return
 value check of gs_make_candev()
MIME-Version: 1.0

On 11.12.2026 16:42:52, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.

The fist 8 patches fix issues found by LLM review, non of them reported
by any users. The remaining patches are general code cleanups in the
driver.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--44qsbnbhy67c5qrl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxxAfgAKCRDMOmT6rpmt
0jU6AP9ZhPSaVYmMytumwboqnY44xeY6PQI6+gsnqYgAaTXk8gD/RsoG0frvDncF
lfIMe+RxS8tCpqPmPKEvVhXoao/7wg0=
=KneS
-----END PGP SIGNATURE-----

--44qsbnbhy67c5qrl--
