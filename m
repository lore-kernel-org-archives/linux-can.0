Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756479;
	b=KvdM+pbeh3bPK50y+zC4emK4E+MsNoaMX4DNwfqjeuFtbvdRKmKUvsAWjL61PsC3v0eU
	 ZfBgoSlnkM9PdUnDSBLQwcACkDdnF7wuEyC53myjgCeq5wOKDbdUbzSWvYYQr4lKdo1oQ
	 de94D9U6pF2J3Y2OMgJqDqtfKM6EGGMoVUFlZn0/eMl8JDJHOYtOMmWRv7WaqTJGxpmHz
	 Rpm8l2Et0cKvsvVFswp47DW0VsbkieHbbuMnvc6t1jePqnTyXyTxPNMdZL27jBq5VC4TS
	 vZuLNCA1WzsSzCL/tp1bQJikEYdIX6AVFNjyh9ZiQgL8RtIJV3ahicEDYXxav9q3fNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cA1mpAl/vzBMUWqcXwhhdkBbjuknTaxK6/ImTs/qKt4=;
	b=Yv/eFRUGdvo+6QuN54J28WaEeaiR1KQGpBpRpwAMJdKm7S134LU3Vmo0YzKcvgVFsCgX
	 mNDJ8XW/dFTgAl1s2memVANQiTF2bBz7eirTUOjyoG5ozGK/P4T4a6nsG6XLRyrnoWjzc
	 KmHXF0kpVWTKQ0h4hjkKXLpyhTfeq1+YtWIQtlqlveZsP0q4w6wueSUuloIdrAoH3r5tu
	 MzzgRpaLAxkDdnoQNoRkQ/CuAUlXjg6Zch6NODj2/lSgKCNLjaqL+I+XucvjgI9Xvulwt
	 ePDsVd67b3pqvsGC1pVrO/O9xlC09z+3UZkXMEGKin5nbHlkwR13d/Z0Lsm06/tFwXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKDevENK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8553E606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 19:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKDevENK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 027491F0092B;
	Tue,  8 Dec 2026 19:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756479;
	bh=cA1mpAl/vzBMUWqcXwhhdkBbjuknTaxK6/ImTs/qKt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KKDevENKIqIRx7jcj3USeCzUHpddp/VwvQtkFUwhyE+WmXKtdEt8kqLp4JkCsb0Yq
	 5Cx2rhRAzXK47Hoon9de4PAb9IITAKJ1YCMpDGrYia8KGKGrUAtKbHs+mrcZBlgd2R
	 simEkxvexr29FuowqH8L79NH4ouC/l3lX5t+msUNzDgBv9FRM51mKv/wg3nWvvarbD
	 mhiw2qokaM2M+DtKokTEjz3Iwzpvbxga42fSnEZfC46NKink+H2mPiCwXmhOV61SuH
	 BqFmLFshZbLphBP0ocnldH4sQ1ksC5B58jyJCpiLG2VIaHyvDKcfJ/ZTGc/EYblCU0
	 u9wSS6wWsf/+w==
Message-ID: <sashiko-outbox-257290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 5/9] selftests: can: add J1939 addressing and
 concurrency tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190025.3268261-6-mkl@pengutronix.de>
References: <20261207190025.3268261-1-mkl@pengutronix.de>
 <20261207190025.3268261-6-mkl@pengutronix.de>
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
Date: Tue, 08 Dec 2026 19:01:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: can: j1939_if_index() returns 0 on error, bypassing
  setup check
--

commit 575d69a0732457339bb51c387b4ad65bd64f08c9
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 addressing and concurrency tests

This commit adds a J1939 selftest covering NAME binding, source address
handling on the wire, and concurrent transport-protocol sessions.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-5-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_addr.c b/tools/te=
sting/selftests/net/can/test_j1939_addr.c
> new file mode 100644
> index 0000000000000..b73e4b59fbe57
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_j1939_addr.c

[ ... ]

> +FIXTURE_SETUP(j1939_addr)
> +{
> +	self->tx =3D -1;
> +	self->raw =3D -1;
> +
> +	J1939_SETUP_IFINDEX(self);
> +}

[Severity: Low]
Does J1939_SETUP_IFINDEX() catch interface lookup failures here?

In commit "selftests: can: add J1939 test helper header and library",
j1939_if_index() in tools/testing/selftests/net/can/j1939_helpers.c
returns if_nametoindex(CANIF) directly, which returns 0 on error rather
than -1.

Because J1939_SETUP_IFINDEX() in j1939_tests.h checks
ASSERT_GE((self)->ifindex, 0), a missing CANIF interface passes setup with
self->ifindex =3D=3D 0 and skips its TH_LOG diagnostic, leaving the tests to
fail later in bind() with ENODEV.

Having j1939_if_index() return -1 when if_nametoindex() returns 0 would
match its documented error contract and make the setup check effective.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190025.3268=
261-1-mkl@pengutronix.de?part=3D5
