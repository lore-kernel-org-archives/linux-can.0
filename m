Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677788;
	b=z6YT4T9Tzn2Oeb10G7gC3HZrPAvMcKm3z0kA1O52AAIGjyms5A+3/YJh/Biam11NedMW
	 FZIuEuteJOTa0I6IY/We78n1LiRDCtLDEj4LVIHEJTxq9lFND1jcuWGqWZ4qzFck6hYgV
	 xq8Z+QIHwMpPpaV4V5wPBpkdq2ta8JCuW3PKtgWK9xeO9tLIE185Y9qCgCX4KS3Oa6hXM
	 3VYBbHObOWGldFrWDeCyXUZdsivM5+R9GaDebj37QH6l4qzXv+pErr+jh/Pq+KO8fU6KI
	 HuAWQ6BHNNjtcolbOd/3cieJbEcvMJOM6MNcUPdoNOfH2M/LpVD3xy1iMnHTjAoBAzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7i8wSOMvMKtEB1Ta0EULdad3erz+NgQ/n92JCxmf1SY=;
	b=CJ+wIf9oQ+0LkMHT47BpBbMRMjUJyxfGO3SeYiyxMmPEX9w50xvRouSrc+ewb+CBcuhp
	 4aaFPgkxZOXvShm1LqHtX+ZX8AH8+bO0bjD7gO7dC9tjxGehwH9u71jejKVa467csWbbe
	 rSwf5J7SPRvRvF8xRrSviQ5Xp7B1YBiZ45kvDFTBEd/A1ZCWdhDpFy3AONGa1mr7UvpTN
	 0E7yydzDe6XnOmpDA9EabxLcHSeP51X8kVvnKlqW7SVolGInY+cfc8LnxVA+Py9AZrRJx
	 UvXri0qadf7IVHhI+b0R2VxPQwWwNiI5XOuZLS2VgukrHWYfI0mwk6l3rngUEd03EQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0iykYoP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8BA606A31C
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 21:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0iykYoP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3A2D1F00936;
	Mon,  7 Dec 2026 21:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677788;
	bh=7i8wSOMvMKtEB1Ta0EULdad3erz+NgQ/n92JCxmf1SY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C0iykYoPxCis5xyx2zViAgzQHuN5KcGlXl4qvAqbnIlJMWPZtiTJTmmi/dG2PCvTd
	 341k3srIQF3ku1bvzH8hexXwsWUJTRUXd7J9P0tj+ECZr62YfcOO0cGDd1V8zV2bLw
	 KxgwX0/dEetMmJ/5KoZGPbpireBibWh1hWuXnvyNSwaL1ZPKTf5TYw2WnHDV3wh5EN
	 8sXXiDfTSQ0Z9+uO5Bhq63jjXNPd7fPvtjjP6Ort8xQiThPiNKuCuC9wjn6zdJeXJH
	 Cp/h/EkQb5crcXAvjnQug19VTxA+5gXyynELyZ9qn6Ak+tbJRo/Zre+dgYp5vQS5xP
	 S+G65S4G7NFSQ==
Message-ID: <sashiko-outbox-255109@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/9] selftests: can: add J1939 test helper
 header and library
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190408.3269333-3-mkl@pengutronix.de>
References: <20261207190408.3269333-1-mkl@pengutronix.de>
 <20261207190408.3269333-3-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:09:47 +0000
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: can: j1939_if_index() returns 0 on error, breaking
  setup assert
- [Low] selftests: can: j1939_test_main() skips ksft_exit helpers and
  empty CANIF check
--

commit 101d18a65f8a7233c02e8d637dd19876253a17d9
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 test helper header and library

This commit adds the shared C helpers, kselftest harness macros, CAN
gateway setup utility, and vcan shell library used by the J1939
selftests.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-2-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.c b/tools/test=
ing/selftests/net/can/j1939_helpers.c
> new file mode 100644
> index 0000000000000..5cbeb26d8404e
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/j1939_helpers.c
> @@ -0,0 +1,506 @@

[ ... ]

> +int j1939_if_index(void)
> +{
> +	return if_nametoindex(CANIF);
> +}

[Severity: Low]
Should j1939_if_index() return -1 when if_nametoindex() returns 0?

if_nametoindex() returns 0 on error rather than the -1 documented in
j1939_helpers.h.  Because J1939_SETUP_IFINDEX() checks
ASSERT_GE((self)->ifindex, 0), a missing CANIF silently passes fixture
setup and only fails later in socket calls with ENODEV.

Returning -1 when if_nametoindex() returns 0 (or checking ASSERT_GT()
in J1939_SETUP_IFINDEX()) would catch the lookup failure during setup.

[ ... ]

> diff --git a/tools/testing/selftests/net/can/j1939_tests.h b/tools/testin=
g/selftests/net/can/j1939_tests.h
> new file mode 100644
> index 0000000000000..df8604d65fa2b
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/j1939_tests.h
> @@ -0,0 +1,99 @@

[ ... ]

> +static inline int j1939_test_main(int argc, char **argv, unsigned int fl=
ags)
> +{
> +	const char *raw_ifname;
> +	const char *no_peer;
> +	const char *ifname;
> +
> +	ifname =3D getenv("CANIF");
> +	if (!ifname) {
> +		fprintf(stderr, "# CANIF must name the test interface\n");
> +		return KSFT_SKIP;
> +	}
> +	strncpy(CANIF, ifname, sizeof(CANIF) - 1);
> +
> +	raw_ifname =3D getenv("CANIF_RAW");
> +	if (!raw_ifname || !*raw_ifname)
> +		raw_ifname =3D ifname;
> +	strncpy(CANIF_RAW, raw_ifname, sizeof(CANIF_RAW) - 1);
> +
> +	j1939_needs_raw =3D flags & J1939_NEEDS_RAW;
> +	no_peer =3D getenv("J1939_NO_PEER");
> +	if (j1939_needs_raw && no_peer && !strcmp(no_peer, "1")) {
> +		fprintf(stderr, "# J1939_NO_PEER=3D1, but CAN_RAW peer needed\n");
> +		return KSFT_FAIL;
> +	}
> +
> +	if (can_proto_missing(SOCK_DGRAM, CAN_J1939)) {
> +		fprintf(stderr, "# kernel lacks CAN_J1939\n");
> +		return KSFT_SKIP;
> +	}
> +	if (j1939_needs_raw && can_proto_missing(SOCK_RAW, CAN_RAW)) {
> +		fprintf(stderr, "# kernel lacks CAN_RAW\n");
> +		return KSFT_SKIP;
> +	}

[Severity: Low]
Should j1939_test_main() use ksft_exit_skip() and ksft_exit_fail_msg()
here instead of printing to stderr and returning KSFT_SKIP or KSFT_FAIL
directly?

Calling those helpers from kselftest.h emits standard KTAP skip and
bail-out lines on stdout while preserving the exit status expected by
j1939_lib.sh.

Also, the CANIF check only tests !ifname, unlike CANIF_RAW below which
also checks !*raw_ifname, so an empty CANIF=3D"" bypasses the skip and
runs the harness with an empty interface name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190408.3269=
333-1-mkl@pengutronix.de?part=3D2
