Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756482;
	b=cP2TiSNmbOcUSpcpJwC+ZAjIVs8Hj5La5hx71xgvcPsNwlLnqdc48aRO1A9TGycjdZ6c
	 bPxT4rrAeKzMbB7XVzuImz2RJWmJz5cLHdb3uo/lf5YpbXGMmi1UiwgC2mjU446lH9Gf2
	 I69eNsuHcWq6TpuPTEwEbrcr3NhEz2rRn15GGD8c8kmguFIoJwkUFm6yeQBhJ8W/xAgLV
	 GxKTyCoSmWzsYKi+P+BLErXNAk+AN3V5a1ROLS5GgHM51IgeVYxCKizWWiRgYPS0I9XY3
	 BNTqAWw/4Qx7GWJ9ZXsLMUTDirShYETNuvp/G20ADHjKOi86aA5MxDtAji3/XHPHLQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WYB/0S9q5QgRVcCVtreDt236Yb0wE0UzxK5ZHYfBYT0=;
	b=cKKkplO2tuoosZH0dzj1W/fh0pYWViiWD86kBnJhGIwm+V43o+/KUj/adiCFyWsbAB+D
	 CDB/mWTEPIbsenpGTuGKajeQ5keHTrTtUIHCKTy6+2uprU6X/lbjzJ9LqfxiuURukLoYk
	 ckdv7mCjwlVHqbSGZ6t/dpQyKtY4C7pKXEJb+D8WcEn2Xf9dkU6lWQf0V9fgqESy3kUKC
	 1dh/fYY5FQ6LIgMKnfVERHUAnu7CjAZ8baFBYCTNQvNO09w4IJaQHZJTbRPVWCvPUIRsy
	 qRjSQ7Cv8/bMrQAKlcUi+/SwG0ANmeIXyu8oTRSBHfTHoJisL7UIV5Ow6F2ZFdyL5Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oq9eY8CD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A10606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 19:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oq9eY8CD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF971F0092B;
	Tue,  8 Dec 2026 19:01:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756481;
	bh=WYB/0S9q5QgRVcCVtreDt236Yb0wE0UzxK5ZHYfBYT0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oq9eY8CDB4swzlLPPEthXv2RTWYAKuglvg4Ob1UYYQjMCFaIu3gbI5CDGEqTrAdSa
	 ZarmL6i+mYdUbb1J48oiilKoe2nclBhh0qb0LPrw6IGsHjbgaV1b1/s/ZTRg09wPAS
	 fevGCugxP+82K344Vn7HbUUwkViM5+vsnuDRQJ0cPShdiZ8wGmbjg0wDkPx30jw+pS
	 E2X+p20+SkZNMqEMmxk2KrtnrWEcraR6KoJNTExX0IhhjvhfO5GIaTVENdS013/XJ5
	 wBCO6bdwp0a817MmmtHTf08I5Tm7qXfUp+I1gbUuA4f1KrsgfPlv5s86WPeylydQ9Q
	 SKXduNBU1RZdw==
Message-ID: <sashiko-outbox-257294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 9/9] selftests: can: check SO_J1939_PROMISC
 receive effect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190025.3268261-10-mkl@pengutronix.de>
References: <20261207190025.3268261-1-mkl@pengutronix.de>
 <20261207190025.3268261-10-mkl@pengutronix.de>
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
Date: Tue, 08 Dec 2026 19:01:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: can: j1939_if_index() returns 0 instead of -1 on
  lookup failure
--

commit 7ea8903747ea62f77fe7e4881243494cdc3ccec3
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: check SO_J1939_PROMISC receive effect

This commit adds the promisc_receive test to test_j1939_opts.c to verify
that SO_J1939_PROMISC delivers frames with a non-matching destination
address or PGN only while the option is enabled.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-9-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_opts.c b/tools/te=
sting/selftests/net/can/test_j1939_opts.c
> index bba057db9746f..4493304f34c51 100644
> --- a/tools/testing/selftests/net/can/test_j1939_opts.c
> +++ b/tools/testing/selftests/net/can/test_j1939_opts.c

[ ... ]

> +/* SO_J1939_PROMISC delivers frames that do not match the bound (addr, p=
gn). */
> +TEST_F(j1939_opts, promisc_receive)
> +{
> +	const pgn_t bound_pgn =3D PROMISC_BOUND_PGN;
> +	struct sockaddr_can match_src =3D {};
> +	uint8_t match_buf[CAN_MAX_DLEN];
> +	uint8_t tx_buf[CAN_MAX_DLEN];
> +	size_t i;
> +
> +	fill_pattern(tx_buf, sizeof(tx_buf));
> +	memcpy(match_buf, tx_buf, sizeof(match_buf));
> +	match_buf[0] ^=3D UINT8_MAX;
> +
> +	self->rx =3D j1939_open(self->ifindex, PROMISC_BOUND_DA,
> +			      PROMISC_BOUND_PGN);
> +	ASSERT_GE(self->rx, 0);

[Severity: Low]
Can j1939_if_index() return 0 on lookup failure and bypass the error
check in J1939_SETUP_IFINDEX()?

j1939_opts_setup() populates self->ifindex via J1939_SETUP_IFINDEX():

tools/testing/selftests/net/can/j1939_helpers.c:j1939_if_index() {
	return if_nametoindex(CANIF);
}

tools/testing/selftests/net/can/j1939_tests.h:J1939_SETUP_IFINDEX() {
	(self)->ifindex =3D j1939_if_index();
	ASSERT_GE((self)->ifindex, 0)
		TH_LOG("failed to resolve ifindex for '%s': %d",
		       CANIF, errno);
}

Since if_nametoindex() returns 0 on failure rather than -1, a missing
CANIF interface passes fixture setup with self->ifindex set to 0 instead
of aborting with the diagnostic message, so promisc_receive fails later
in bind() with an obscure error.

Returning -1 when if_nametoindex() returns 0 would match the contract in
j1939_helpers.h and let J1939_SETUP_IFINDEX() catch the failure during
setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190025.3268=
261-1-mkl@pengutronix.de?part=3D9
