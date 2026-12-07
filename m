Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677789;
	b=pa1a2ksZjtAyEb9EtPOG/+CRbyuJWHI4EJdFYd9rXHwkIYTWO1lIBmSAr89BiYoarPf8
	 0IB7srADagKC8u9RAmCKNx0+vuBGlgvt9+imvtIKGenoncQXE8iK99THS17F7eI1gFduP
	 H/K23PJuDgB6HOpMxe2jSS4dQtrzvk5etzJUF9+500FE2Qry0UCMEGTpUXf+pm+VCjEpw
	 vWlxVZ+t0+9otcXRLB0EFfbNj7m4V0imYE8xt6SqrFtXOC97hmq/FlJw8vIva16/Cp2Mo
	 UvqVygWn4LRCq7ULUm+uBi0HXwU32fYD+zYoddRxIVMnMQZz3I+EeJHzV/vZaqOMDcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KDECXp2SWYsf9C54mte2ZEQo89GaAmfJDww9BqfXO3A=;
	b=xSl2oRaZzNpQf4dTL33s0cATcwu8apgAri3S1R4n8VKrUeqeS+afA6YmcK7cc0S5kjbY
	 ZD3M+mIhm5fj9C1IIezDYitjHX9WbYIak46luCce9ilOcCaYlmTubVMVJkVKJnA7foxyi
	 GNC1pT6QOdhD+fCtiIZWxWcpX60PIFT9qqmf0NsSY+F9ChU2JX4JDDC40kaJOEny6dc/6
	 /y8A1f7e7oqIEIJYquDl0WviSjbZHvqLsGRxo8fadq6u8K8LQ0MtaFkiAHCO3r27TFHPL
	 4m2FroBxqvzNzWeqm5U43eqsfumIL0Lf1HVIjBf06JFOLOAKmf8jUv95b7l+BWLMAKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QC+J3SNO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9850606A31C
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 21:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QC+J3SNO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547871F00936;
	Mon,  7 Dec 2026 21:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677789;
	bh=KDECXp2SWYsf9C54mte2ZEQo89GaAmfJDww9BqfXO3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QC+J3SNOZ5T7MlX1bWb21BDkat32owTGyAPR1aMvcHfQE8LuTYMzrSxWdYCtblQIQ
	 0cl1WPPhrT/+BwdtlMrBFTMAcHYehZ9j5E4Pz2l35PU8UTtLCnnUevZ3wBCAI1X/FI
	 K8LVVA/63apSo1tUhcZN9wWp2EiX3gT5W3HqhujKF3FhSUXL3kL0QcUpR1qS6SUZ/o
	 i6Ay74Nqs5pgmS6fGYgpvJVWRXJXTJg45/vtl9T8sCBkdLT7v+4u64chrd3cH42xfJ
	 JvwwLafea+pll8c/7qv0eEAQR66mjatKxSMTAJapdfbwTtU2klj27zkduHGB3XSs8e
	 khDFHjzW/QiFg==
Message-ID: <sashiko-outbox-255111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 4/9] selftests: can: add J1939 socket option
 and metadata tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190408.3269333-5-mkl@pengutronix.de>
References: <20261207190408.3269333-1-mkl@pengutronix.de>
 <20261207190408.3269333-5-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:09:48 +0000
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: can: j1939_if_index() returns 0 on error, bypassing
  ASSERT_GE()
--

commit ce37e2a069e1deb48915be1fa61e16339293ec38
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 socket option and metadata tests

This commit adds a kselftest covering J1939 socket options, PGN filtering,
send priority, unconnected sendto(), wrong-family bind(), and
SO_J1939_ERRQUEUE TX-completion notifications.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-4-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_opts.c b/tools/te=
sting/selftests/net/can/test_j1939_opts.c
> new file mode 100644
> index 0000000000000..bba057db9746f
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_j1939_opts.c
> @@ -0,0 +1,303 @@

[ ... ]

> +FIXTURE_SETUP(j1939_opts)
> +{
> +	self->tx =3D -1;
> +	self->rx =3D -1;
> +	self->raw =3D -1;
> +
> +	J1939_SETUP_IFINDEX(self);

[Severity: Low]
Can J1939_SETUP_IFINDEX() detect a missing CANIF here?

j1939_if_index() in j1939_helpers.c returns if_nametoindex(CANIF) directly,
which returns 0 on error rather than -1, while J1939_SETUP_IFINDEX() in
j1939_tests.h checks ASSERT_GE((self)->ifindex, 0).

When CANIF cannot be resolved, fixture setup continues with
self->ifindex =3D=3D 0, so bind_wrong_family() passes despite the missing
interface and the other tests fail later in j1939_open() with ENODEV
instead of failing fast in setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190408.3269=
333-1-mkl@pengutronix.de?part=3D4
