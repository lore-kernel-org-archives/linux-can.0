Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677791;
	b=AvjZJEvtiI7GT93WqqUA/jL6Bbn7RQh1LIppDLqBfmbCOpD9ZtPHxrFgDHJ8qKoub1AI
	 a4cfpGUNI6wBaXUlPpbEvNUvOBKRmOoR8ogUDPoTPMjki3LCDWhs3fbRGlnfaBUdXnNmG
	 ENTZeioPVzIaFBERwvT/ypRKfnGdzfd8Xr1fj4jizdV1K8g77WPrpfEzhEsov8bb+Zgvv
	 kQx6NWhRqaw0VYOl/MITKclu+9/V1Z44fLKjNq6RJA/oJAcj6BusaeiXTgzAW5ZE5YRRD
	 lGPRQAwJLSds617bzBc2IQrpJ6V1QzaacRB2LzTWr6dGDImNWKEUceydmsH+lnWT7rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8fS2nyDEZaL3bBw4CvASUnv1PehQMS/j+Tq2v7U3tHs=;
	b=HwI5+oscECIwdfH1gGe+a6eOvc6vdqdf4+1E70xkjv46S84uT744Vm/uFnBXWSuS7Y6J
	 YKDE5MAtDhAcF9q2Zh+9Jqw6vxUl5sgo66aESj3vY9DCN1ANN4N94/PFLKh4KWBCtAVQC
	 VHlBZZ/XYOPwQY7oMHBCUr4asnSIL0Y7oHHYYswodqDUpkherb8IBjAOty+KHgbZSsbEr
	 I7vUgBAOGCF5Yqyy4UN/NA5blZVEBP9DQJM5rp44nXbLsaNnEYNWYKfKE0lGk7K33KYX6
	 /30+jQ0psLXZ6Xt/Sur+V5LWom5/I3cV6lgUmqy8sgoGiXhpxQNL5vDYWJs4lNF/a+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZ6Fj1yf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86D9606A31C
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 21:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZ6Fj1yf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56A531F00936;
	Mon,  7 Dec 2026 21:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677791;
	bh=8fS2nyDEZaL3bBw4CvASUnv1PehQMS/j+Tq2v7U3tHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RZ6Fj1yfFEHNsxciNlWPr0+iTZ6XU9QT79oYht8SErg7bH9VXObrfRK4pACQ2UN/D
	 litprpEWbf/RAyWSdVxUwvkBEFt5v7LE3xpvVP9EukTFMSJD3EKTg6ugFE37lFP+Gs
	 CVqXJcoWnhEuiB7kixsbo2clzjjkqqLCTfPSRhpfQnPAEUKIbf023FL/Pi5sWqQEan
	 rSeV0eBQr7NnCroNKHzy2HaAG9UwrOgQVWcMnFLdyTNFo5IE6+Z8AuCEU8dTTyYX0I
	 dDGqk6YBQhGFuxejz07K4T50NhsPIx7/Bkd9PHMMkhKuUS7w4CF+mbwwpZAs9ROacc
	 RomaZsiKK3SvQ==
Message-ID: <sashiko-outbox-255114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 7/9] selftests: can: add J1939 TP/ETP
 multi-frame tests against CAN_RAW
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190408.3269333-8-mkl@pengutronix.de>
References: <20261207190408.3269333-1-mkl@pengutronix.de>
 <20261207190408.3269333-8-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:09:51 +0000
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
- [Low] selftests: can: j1939_if_index() returns 0 on failure, breaking
  setup guard
- [Low] selftests: can: errqueue_enable_ack_ok() called after send in TX
  tests
--

commit 688fdd421c529867ab6e4444c9ea51946e221dbb
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 TP/ETP multi-frame tests against CAN_RAW

This commit adds J1939 Transport Protocol (TP) and Extended Transport
Protocol (ETP) multi-frame round-trip selftests in both directions using
a CAN_RAW socket as the peer, along with an errqueue_empty_ok() helper.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-7-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/t=
esting/selftests/net/can/test_j1939_multi.c
> new file mode 100644
> index 0000000000000..410e602a475c3
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_j1939_multi.c

[ ... ]

> +FIXTURE_SETUP(j1939_multi)
> +{
> +	self->j1939 =3D -1;
> +	self->raw =3D -1;
> +
> +	J1939_SETUP_IFINDEX(self);
> +
> +	J1939_SETUP_RAW(self, J1939_RAW_BIG_RCVBUF);
> +}

[Severity: Low]
Can J1939_SETUP_IFINDEX() actually catch a missing CANIF here?

j1939_if_index() in j1939_helpers.c returns if_nametoindex(CANIF)
directly, which yields 0 rather than -1 on failure.  Because
J1939_SETUP_IFINDEX() checks ASSERT_GE((self)->ifindex, 0), setup
passes with ifindex 0 and only fails later at bind() with ENODEV.

Converting a 0 return from if_nametoindex() to -1 in j1939_if_index()
would match the documented helper contract.

[ ... ]

> +TEST_F(j1939_multi, tp_tx_to_raw)
> +{
> +	unsigned int num_pkts =3D J1939_NUM_PKTS(TP_SIZE);
> +	uint8_t dat[CAN_MAX_DLEN];
> +	uint8_t payload[TP_SIZE];
> +	uint8_t rx_buf[TP_SIZE];
> +	struct can_frame frame;
> +
> +	fill_pattern(payload, sizeof(payload));
> +	memset(rx_buf, 0, sizeof(rx_buf));
> +
> +	ASSERT_TRUE(tp_tx_start_session_ok(self, payload, sizeof(payload),
> +					   &frame));
> +	ASSERT_TRUE(errqueue_enable_ack_ok(self->j1939));

[Severity: Low]
Should errqueue_enable_ack_ok() be called before send_all_ok() submits
the payload, here and in etp_tx_to_raw()?

tx_start_session_ok() sends the payload and waits for the RTS before
SO_J1939_ERRQUEUE and SOF_TIMESTAMPING_TX_ACK are enabled.  Per
Documentation/networking/timestamping.rst, timestamp generation bits
apply only to newly created packets, not packets already in the stack.

This works today only because __j1939_sk_errqueue() reads jsk->state
and sk->sk_tsflags lazily at session completion, so the tests will
break if J1939 ever snapshots timestamping flags at sendmsg() time, and
any error-queue event before this call is missed.

Enabling the error queue inside tx_start_session_ok() before
send_all_ok() (for example via a boolean parameter, matching
errqueue_tx_completion() in test_j1939_opts.c) would test the
documented contract instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190408.3269=
333-1-mkl@pengutronix.de?part=3D7
