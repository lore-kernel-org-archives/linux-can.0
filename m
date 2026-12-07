Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677793;
	b=D17rUpckUgLQnS5JEQnX5PoI45Un3/Hq+lM1LsQl7lKePlX53rcsYITcDscsKxW3tHkD
	 BeHX/4+0zJF9svnLcw4kwvv68NTF0CUaQuJSyEWFNCxlzSihM3PR69lNx+vQJeZMWHO4o
	 09kW1CpUohmxgxiMnVQE9mlfO2d3VtRc1Z8xnszv5ntNd5L3Hs0vatAa4AxEfSqZj2y4a
	 XVnihVPBAfZndfh75vm8xtvwHaLzzd34IV9Kpa+kNQyGopE/7CCU6PDqDbJMgU28oH/Bc
	 5zAc4v5teJXiZ3uH/UPhkvH63KE6HCAsOOJ8yXYsA+sf/6YtWVKN0R8BTYD0XmGUZDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6fIrWKWAxacK/BT8l2U+RVZOaoYhIVpaZb2pmmJBWSI=;
	b=riAsOLWD0fY4hzSk/Xj1aoZUgE5A0cBZvAss5w3cvrnDsZldA3cqtXxDqbucsfQVSYhX
	 k/vRcWuk2w2qbxCTKzhYtBT+3b/1xqynS5Y51nwW2+l4EL5+S4RePLm+HyVi0aXhFx2q+
	 yicgg6dn0kvQnN/p2o1Z8I/M1AZkPNfETAeE8IvBeARjLSBgct5Jc5AJfo1Q7H6YggSgA
	 kBc3CNoVa8QiAe7w+H4pnDKFt3PhOEgEzIxUiwIjeo7ooJbhGFpEBH1KbA8v3ENytKlKB
	 EkuMyOsSKvm+HbA6ilAksRYLZ3n6L1rHZU5UylVr7VeiOn5tEf+B9qTesDxzlTufcsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0fd2wF+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEBE606A32D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 21:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0fd2wF+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01C01F00936;
	Mon,  7 Dec 2026 21:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677793;
	bh=6fIrWKWAxacK/BT8l2U+RVZOaoYhIVpaZb2pmmJBWSI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P0fd2wF+uvyk07mv3Yd0UiYopD4wgCB/qOJBxQHIMvDBkrCEufMBpHn/ibvV5Xu4E
	 YoLetUZRDDeEyILXz9cbMnTsc3N3sHun94Hry1xThkC9d0jzrOsfv4d9CwbxF1Mv6j
	 p6H760X2m1N6UWqK6wdd79gNsA7yOikzIoxK1i3ZefA6JhEYBAvWsvIUxVoV+RD/qz
	 G3GkgTTyEW0eQJe6gAbdX5JgWBe4E0bEzCzZqmQ0GvDZviqwvTp+8dyOTtpatfvXe+
	 tOE8VV87dO/QBW8UvvyQdnd5Yem+lGKQDgE7Y7G+IcZzGinpaTDKEI7LF/x6TzrDW2
	 RfqtQsscj934w==
Message-ID: <sashiko-outbox-255116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 9/9] selftests: can: check SO_J1939_PROMISC
 receive effect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190408.3269333-10-mkl@pengutronix.de>
References: <20261207190408.3269333-1-mkl@pengutronix.de>
 <20261207190408.3269333-10-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:09:52 +0000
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

commit ad85608221abb49a3caa7ca6de4c0723c1340b97
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: check SO_J1939_PROMISC receive effect

This commit adds the promisc_receive test case to test_j1939_opts.c to
verify that SO_J1939_PROMISC delivers frames with a mismatched destination
address or PGN only while the option is enabled.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-9-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_opts.c b/tools/te=
sting/selftests/net/can/test_j1939_opts.c
> index bba057db9746f..4493304f34c51 100644
> --- a/tools/testing/selftests/net/can/test_j1939_opts.c
> +++ b/tools/testing/selftests/net/can/test_j1939_opts.c

[ ... ]

> @@ -167,6 +172,135 @@ TEST_F(j1939_opts, filter_pgn)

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
Does j1939_if_index() bypass the ASSERT_GE() check in J1939_SETUP_IFINDEX()
when CANIF does not exist?

In commit "selftests: can: add J1939 test helper header and library",
j1939_if_index() returns if_nametoindex(CANIF) directly, which returns 0 on
failure rather than a negative value:

tools/testing/selftests/net/can/j1939_helpers.c:j1939_if_index() {
	return if_nametoindex(CANIF);
}

tools/testing/selftests/net/can/j1939_tests.h:J1939_SETUP_IFINDEX() {
		(self)->ifindex =3D j1939_if_index();
		ASSERT_GE((self)->ifindex, 0)
}

Because 0 >=3D 0 is true, FIXTURE_SETUP(j1939_opts) neither logs the
resolution error nor aborts when CANIF is missing, leaving self->ifindex as
0 until j1939_open() later fails in bind() with ENODEV.  Returning -1 from
j1939_if_index() when if_nametoindex() returns 0 would match the contract
documented in j1939_helpers.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190408.3269=
333-1-mkl@pengutronix.de?part=3D9
