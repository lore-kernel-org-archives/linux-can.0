Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677789;
	b=SqaMT94IrpMZlcu3qMfSWe2UEXCY6BhdjD9ouAwwMGGxYgZLXoEWIwwmY3Bebx1/OkUU
	 Mbyu9kMO0Anwo1mpaBlTRCW1WIRPE/urClfaBETSbPKjPwUfRZkZOTBaLYVzq6V+aqdOU
	 yGMnT34d0EOP1MQzl4qXGSxHMaxlJyf9FTqPZAzY3wT5OZLw1kPpeKo7IzZtpHbi0DhsM
	 XGkfMwkVlZImca2uXBv7jhHaslnG1yi0wsP/yIPLa1SC+L0hXuv3alyzvadOr3tTYIAqw
	 A8o4z33pw5+wiFH2AVwllslOXobaDR2U8Cajau8rUgjVsKK77uexbsV0IyvqckSfVhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=PZvA4lTCbkaNndOCBXI16+wS4dvXmEdMD87eIKTVdSU=;
	b=Wv9cbKyKzJYSQctlehNr1F0/mNiWqzk0w6yQ6/8QCA92pQ6f6Xa9eitu9vpAV+7BVI0z
	 XdftOg+nMfto1av1i7bx3eRqe3200/m/CfGK9+yGw7SOkA/PSR26GMaWUNocJj8xRopuF
	 ylU5cb0XmTyGhO0B+Hrz+yOZDKHhnVZeLqGO27uO4++dB0XawrgkPTzMNwO4hD04rK+DC
	 YA2ZcA1NNVVbDwjz8FSnpkZguerbg8WeW/FTCGONXHqfEV31z9dGLfrsPJ29SmjvaaJ22
	 T9YwSg6fIkoDvG07XqBkXbLxNHn+E5g5fw2BuQsbveOc4c9sZGBR4QMma33b0Svu0wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uxp4Xis6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D2B606A31C
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 21:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uxp4Xis6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A39871F00A04;
	Mon,  7 Dec 2026 21:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677788;
	bh=PZvA4lTCbkaNndOCBXI16+wS4dvXmEdMD87eIKTVdSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uxp4Xis6mIOc14+r/6Deqqcp9R7Ir4QtHmr8epe1X32WgijoGPwBu7P/6Jxz0ZbEj
	 xxyoiUaXXyWJ0tSjqz7wYjkFH5VNC1NfR/jOvizBHlo07Hzie7e77SlqkcvVIyS1Bf
	 Ee8ho/dkW8ZzbjRfrRK1tW6nzsZNfFHiPK/4nQuXeAH4QlsRvIW62+j0iyeYBze/08
	 pxbPsv21ZOqCCKdmaziMiIMTxxI9dLBOTOsIxBXgAOjto+Blgrgk5DQVM78090HQ5J
	 8DzuUoNwcJ3JKjPWEpi7cQFxfgUFfHMqzj5qpZVJWl9vrdS4zoZvfa3jN73pzPgBPY
	 vv3Cfrwxh/eCA==
Message-ID: <sashiko-outbox-255110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 3/9] selftests: can: add J1939 base functional
 tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190408.3269333-4-mkl@pengutronix.de>
References: <20261207190408.3269333-1-mkl@pengutronix.de>
 <20261207190408.3269333-4-mkl@pengutronix.de>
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
  ASSERT_GE
--

commit f3fdf14fb8dd7bb58f6d92d737b48e248b1c5b9f
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 base functional tests

This commit adds the base SAE J1939 functional selftest covering
single-frame, TP, ETP, and broadcast transfers over vcan, along with the
recv_none_ok() helper and test build/config updates.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-3-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_base.c b/tools/te=
sting/selftests/net/can/test_j1939_base.c
> new file mode 100644
> index 0000000000000..e36f5117a54ec
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_j1939_base.c
> @@ -0,0 +1,241 @@

[ ... ]

> +FIXTURE_SETUP(j1939_base)
> +{
> +	self->tx =3D -1;
> +	self->rx =3D -1;
> +	self->rx_no_bcast =3D -1;
> +	J1939_SETUP_IFINDEX(self);
> +}

[Severity: Low]
Will J1939_SETUP_IFINDEX() catch an unresolved CANIF here?

j1939_if_index() returns if_nametoindex(CANIF) directly, which returns 0
on failure rather than -1 as documented in j1939_helpers.h:

tools/testing/selftests/net/can/j1939_helpers.c:j1939_if_index() {
	return if_nametoindex(CANIF);
}

tools/testing/selftests/net/can/j1939_tests.h:J1939_SETUP_IFINDEX() {
	(self)->ifindex =3D j1939_if_index();
	ASSERT_GE((self)->ifindex, 0)
		TH_LOG("failed to resolve ifindex for '%s': %d",
		       CANIF, errno);
}

Because 0 >=3D 0 is true, fixture setup silently succeeds with ifindex 0
when CANIF is missing or invalid, and the test only fails later with
ENODEV from bind() in pair_up_ok().

Returning -1 from j1939_if_index() when if_nametoindex() returns 0 (or
using ASSERT_GT((self)->ifindex, 0)) would catch this during setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190408.3269=
333-1-mkl@pengutronix.de?part=3D3
