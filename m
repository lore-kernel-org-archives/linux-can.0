Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982687;
	b=aSTbUyGRAP5zpCHQn3hvDsY3T3eszKruXK1zyb9Ojpx4u1PTDeiXmfzc9hqXPRSao55g
	 hXh8vUdGcnqweTEvFMi0y1SLcNjjy53DHyMq79Nyw75Ut/AR/R36aDa009HchbLnLbqHO
	 Y3kXphglcOcRCbz8o+rhteNOKkGHde4pOK3u7cMUb3jYnrlQZK3W/QO3VDYpbxfC5dKaQ
	 VTL2dfOgrKk474L+YaTCziMH/IbZabc8gwMChJaJfm1tLogvRdb+T8odFwPbn0niDAAT2
	 l4eDRxRhIGvllZ1XMCf183nIYunXWjCR3Knps5dr0YwAvIaTQzac3/GSzOsW8gfB1Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qs9WSUGJcw5qfhI7qygMAEpa6E5Xnj9wffRxuMLliUw=;
	b=JMxXddv9u2apf71HPeO5e15sEW6Jb4ssZIwqSHG8TSJ8gA6zkCo74JIAMKbf8OeOM0nv
	 hS5UaCz+R9wIGF0sgm6AsmmA9RV/k6pqF8BR5qpQaAateC6TKWTpJY1/0PESonf1NrpRO
	 A4ttBaSMrTfChrlXWnYp2JugijdK0Vcg9lhxkm4qYZlHO1NGHNRtxnEoPwp8Lo/uRBzEf
	 J3E7g69Vs/1Gan0Pf8xRqvRHeOnfgbY2JRwcKV3NmUC0SFErAO3tEa/ZQeae3uXz3bOwu
	 Z/pL0MFztjGP5gw7h4d1Ul/s+gOdLOtqXUFn1tqaUF2TIPNp/gf1c2JcVdj5rMVaBGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=finP+1w1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73816606A329
	for <linux-can@vger.kernel.org>; Fri, 11 Dec 2026 09:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=finP+1w1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFCAD1F0093B;
	Fri, 11 Dec 2026 09:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796982687;
	bh=qs9WSUGJcw5qfhI7qygMAEpa6E5Xnj9wffRxuMLliUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=finP+1w1ifvZV+e9QJ9OwziATcskk/VUyTMLg+yRuKNYkPnBuevRmO919Tq/OhTej
	 5YnRAPUC4oizoCUzEU9H3Cf2QJDZtOOQToVIcRkMPGURS9hSGf2nnNi5/r5YqllL3C
	 GBd8bsAiU2W5NiO+W6sWbHv2+OQdr7pJTFc1brUC3pcONvf6qPTtRu+93Kv+iJzWgF
	 AK2cs7WVZBbB/lfzqlSxblfBfQ7x/O7iLY5VSjJvBiMO/Ox9ItNelPuxshh57diamh
	 0C+V9hdNPQsCA1Xk6J3Eldh7YoOcCG8Dq7Hj5BjVzxoyTND6PRrhpgKRDSoYTVgpN5
	 MebTwD2ymynDg==
Message-ID: <sashiko-outbox-263001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 02/33] selftests: can: add J1939 test helper
 header and library
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261210093211.3771009-3-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
 <20261210093211.3771009-3-mkl@pengutronix.de>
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
Date: Fri, 11 Dec 2026 09:51:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: can: j1939_if_index() returns 0 instead of -1 on
  failure
- [Low] selftests: can: j1939_test_main() avoids ksft_exit_*() and
  allows empty CANIF
--

commit ca7f161c5fbe5efcae038f20a9e81efd9011d9d9
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 test helper header and library

This commit adds the shared C helpers, kselftest harness macros, CAN
gateway setup tool, and shell wrapper library used by the J1939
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
Should j1939_if_index() translate a 0 return from if_nametoindex() to -1
on failure?

The comment at the top of j1939_helpers.h states that helpers returning an
ifindex return -1 on failure.  A caller checking for a negative value would
miss a failed lookup and pass ifindex 0 to bind().  Either return -1 when
if_nametoindex() returns 0, or update the return type and comment.

[ ... ]

> diff --git a/tools/testing/selftests/net/can/j1939_tests.h b/tools/testin=
g/selftests/net/can/j1939_tests.h
> new file mode 100644
> index 0000000000000..dcff7ec5bc6cd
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
instead of fprintf() and returning KSFT_SKIP or KSFT_FAIL directly?

Returning from main() without the kselftest wrappers omits KTAP output on
stdout when a test binary is run directly, whereas ksft_exit_skip() and
ksft_exit_fail_msg() (already available via kselftest_harness.h) emit KTAP
output while preserving the exit codes that j1939_lib.sh expects.

Also, unlike the raw_ifname check below it, the ifname check does not test
for an empty string (!*ifname).  When CANIF is set to "", every subtest
will fail in J1939_SETUP_IFINDEX() instead of skipping cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210093211.3771=
009-1-mkl@pengutronix.de?part=3D2
