Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756480;
	b=JmfYIE7U5bSyT3VV8s7piYfU81aOcTbiQFbTzjKXsBSd0QjCT1qNplY8wHnyUQ/cKBL0
	 5zMuNgCt0aJHP/3i1DPLQtrHqFsDQ5DkjGKOM25VOPiyUqV2us2LcoH8Ekmte9LPYUhcU
	 J+4xS7rgR9nhni1uhaW1KhY9gZkqhokxWqLPIptef4667untyn7x93dKM7lkpgFTtaheo
	 4Gm++f2+jj4Riu7hobiqIun43qkxaQJWNuqgKaEc3CujWLV+2fIGZ3jrwUUo1Z/8YdVWg
	 DRQv13EDpt7z9HmcW7ERD7UzvbgchobRql42pCFSKjTI8XtRcMY7fjZnvfhMjf1xhsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O3H+DRTMrW+4z+utFOtjVdGUq48+ITXC6N1E3XEftVQ=;
	b=ygjy0W9HrE7jhws/AJD9qsyJsHFG7mM96hFki217HUBQl6e/faiJBMvZunKOTdtxBzIc
	 lqp4H/LAiesiTtXMMWvG60Zcvfb9iwY8MpkO0mxtBoOJSSwbLSQBGsPkdMNg2xgZ0+efl
	 RJmJGKCtIETNZvECsIjj6wDKrLaL5tQbVz5MfMGH1RX/iCmek/kxozbZrzDHyp+6vSxki
	 kv7r1TLWvvXzff5ATOxRPtIf6yVIplBPJXEOXH3LSmSF043zTr62SQNUu2iI5JGy12svJ
	 S/KmLAcOh7LxrK/fndA67cMSXxvyIXKXIcu3und3sVqssW/xXFLdegPfKlFOaqGP9Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Guuz3qIq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04608606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 19:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Guuz3qIq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A627D1F0092B;
	Tue,  8 Dec 2026 19:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756479;
	bh=O3H+DRTMrW+4z+utFOtjVdGUq48+ITXC6N1E3XEftVQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Guuz3qIqlGZxtOYfzumiuF7b0aipLKRbWTQAUu0ZvzZ0xmMmO/naKpxzR9+E1WCx1
	 QnnqvXq/OJkws+hyLig9N9RGxUW+mtxIxJ9TiWK9bbKCYmMau+W2nLq26TpYu5y9y6
	 TxAhas5defYu/T6+MQbPSZISx7/gSLr+BeIaAQgoS71aD3cuBaNRife/lViTNgiK1w
	 rvkKE/IMT4pGbWx/ROfy/X4PUVPAiL30PZ72ff2Y+XSd62pfn+y/WL+U/sOpO0bPoe
	 imqN3b9SnfneOevf+KhSUNOKVLkSzff7X5XlcRIlJe127WIX/HNslwKNXnQKbEDpjx
	 YafhO8pQwuvdw==
Message-ID: <sashiko-outbox-257291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 6/9] selftests: can: add J1939 wire-format
 tests against CAN_RAW
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190025.3268261-7-mkl@pengutronix.de>
References: <20261207190025.3268261-1-mkl@pengutronix.de>
 <20261207190025.3268261-7-mkl@pengutronix.de>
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
Date: Tue, 08 Dec 2026 19:01:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/can: j1939_if_index() returns 0 on error, breaking
  setup check
--

commit e702d6ed9680cc71735dbf5c202cad947f09017e
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 wire-format tests against CAN_RAW

This commit adds kselftests verifying J1939 single-frame wire format in
both TX and RX directions against a CAN_RAW socket for PDU1 and PDU2 PGNs
with the DP bit set.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-6-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_wire.c b/tools/te=
sting/selftests/net/can/test_j1939_wire.c
> new file mode 100644
> index 0000000000000..334975425ca85
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_j1939_wire.c

[ ... ]

> +FIXTURE_SETUP(j1939_wire)
> +{
> +	self->j1939 =3D -1;
> +	self->raw =3D -1;
> +
> +	J1939_SETUP_IFINDEX(self);
> +
> +	J1939_SETUP_RAW(self, J1939_RAW_RCVBUF_DEFAULT);
> +}

[Severity: Low]
Can J1939_SETUP_IFINDEX(self) miss an interface lookup failure here?

j1939_if_index() in j1939_helpers.c returns if_nametoindex(CANIF)
directly, which returns 0 on failure rather than -1, while
J1939_SETUP_IFINDEX() in j1939_tests.h checks ASSERT_GE((self)->ifindex,
0).  When CANIF cannot be resolved, setup does not log the lookup error
or abort, opens the CAN_RAW socket anyway, and proceeds with
self->ifindex set to 0 until bind() later fails with ENODEV.

Returning -1 from j1939_if_index() when if_nametoindex() returns 0 (or
checking ASSERT_GT((self)->ifindex, 0) in J1939_SETUP_IFINDEX()) would
catch the lookup failure during setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190025.3268=
261-1-mkl@pengutronix.de?part=3D6
