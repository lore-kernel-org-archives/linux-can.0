Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594108;
	b=KN0nlLp8oKjL9W+d/FWmvuDwxnFfuAawVidHXYGq++3E9/igE4K5a20/GFOFUSVGlewJ
	 O4RUgyaZhUJ+A0MVlpiN8uEyhMEIN+BfGECY3k2LDK+mv9gmxMKIduU9PMopuB7zsDfLa
	 7QKg7Sk3eEvKV6EgcsPIcvjRPBWOOHIYAdoAPjLYyHaOfINMeYBLpGw/czG1imkee15I4
	 O8Y4u1y+qNNuka0xPSExHo5dohkAaUWIQoSunYCPaTxcFE/2X7uuGIBmFswjS1Ss0+TCm
	 ohEMJmLUYk7tpOoP6pnzSzLC65E70v1isPx3fHRyqRZ5Urv2VImpJitZTLSb2WNxQxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=f+MKbb3Fah5827pPml/Qm5vOogTfWeKxq/RrkFBdZ60=;
	b=4BBcj9PfdnqiEdYOgh9ch7NDcyA5io3ER1/R0/3vPJU1xi/VEkEGS0/4WW0haoi+dIj+
	 w8ODAngCebIhvRLvr0uPi9yELg3hK41Dhco/dHDcPvPdYkzzfsRCy1YR2+mR2PbU0n9Cj
	 slOq02LW2JBbreLAhkmG8T2k7SH8XbMFY0d8gaGwP4pBkSFynOHOQ4WY+1Zx5PmKQLqVD
	 c2oy/L2pgHyceW6m1G3L7keSBFbYj95tSp9d42ruM2T/hPkmgTI0+Yd7JrWykokqXKS4g
	 XK9kdEzM17JQ9h11AkyVgXkPfduqyPbcVtflWQjqqE+U+PJk0RJmHmAyFld17O108/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAnnDzZj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88E4606A31F
	for <linux-can@vger.kernel.org>; Sun,  6 Dec 2026 21:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAnnDzZj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DFBA1F0092B;
	Sun,  6 Dec 2026 21:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594108;
	bh=f+MKbb3Fah5827pPml/Qm5vOogTfWeKxq/RrkFBdZ60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XAnnDzZjY3bWb4ULhxO+MrGxJqZWUJkQ7M+BgBOAlIB3ML10dSQpCuGbSVR0U3hHf
	 nypcz2FSLwu/K0thcPiR1iOCoYYXz7D1kWuFWNzMnyjgSjW9wmc4SKhn00/u1QANRL
	 FDR9FAufIXba0j0wJanGMap6IlrpA9roOTw6GYI9NLYIXGqbjXZEEjsdv5vPuHT1LF
	 TOpE+s3rXrdoyNQ35K6g/BiKxO8KHZxB1ypBSPcQ488Nj5iipJtIIOdixWRTmqCLfQ
	 IK/Xvgz9jbf2eIIDBewWxn3EGhQ/dETKbuKdcQyr65RwNYt0aEt/tzDti5ZaLnsFgm
	 Zvlc7R/VAN3mA==
Message-ID: <sashiko-outbox-252907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 02/24] selftests: can: add J1939 test helper
 header and library
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261206173931.2992820-3-mkl@pengutronix.de>
References: <20261206173931.2992820-1-mkl@pengutronix.de>
 <20261206173931.2992820-3-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 21:55:08 +0000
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
- [Low] selftests: can: j1939_test_main() skips ksft_exit wrappers and
  empty CANIF
- [Low] selftests: can: duplicate if_index() and unchecked lookup in
  open_raw_rcvbuf()
--

commit 10093b5fa6e73a051a62f4b671fcb901332066e9
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 test helper header and library

This commit adds shared C and shell helpers, a CAN gateway setup tool, and
kselftest harness wrappers for upcoming J1939 selftests under
tools/testing/selftests/net/can/.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-2-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.c b/tools/test=
ing/selftests/net/can/j1939_helpers.c
> new file mode 100644
> index 0000000000000..38c584d9c286d
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/j1939_helpers.c
> @@ -0,0 +1,516 @@

[ ... ]

> +static int if_index(const char *ifname)
> +{
> +	struct ifreq ifr =3D {};
> +	int idx =3D -1;
> +	int s;
> +
> +	s =3D socket(PF_CAN, SOCK_DGRAM, CAN_J1939);
> +	if (s < 0)
> +		return -1;
> +	snprintf(ifr.ifr_name, sizeof(ifr.ifr_name), "%s", ifname);
> +	if (!ioctl(s, SIOCGIFINDEX, &ifr))
> +		idx =3D ifr.ifr_ifindex;
> +	close(s);
> +	return idx;
> +}

[ ... ]

> +	addr.can_ifindex =3D if_index(CANIF_RAW);
> +
> +	s =3D socket(PF_CAN, SOCK_RAW, CAN_RAW);
> +	if (s < 0)
> +		return -1;
> +
> +	if (rcvbuf !=3D J1939_RAW_RCVBUF_DEFAULT &&
> +	    setsockopt(s, SOL_SOCKET, SO_RCVBUFFORCE, &rcvbuf,
> +		       sizeof(rcvbuf))) {
> +		fprintf(stderr, "# %s: SO_RCVBUFFORCE(%d) failed: %d\n",
> +			__func__, rcvbuf, errno);
> +	}
> +
> +	if (bind(s, (struct sockaddr *)&addr, sizeof(addr))) {
> +		close(s);
> +		return -1;
> +	}

[Severity: Low]
Can if_index() reuse POSIX if_nametoindex() like j1939_gw.c already does,
instead of opening a CAN_J1939 socket and calling ioctl(SIOCGIFINDEX)?

Also, open_raw_rcvbuf() does not check if_index(CANIF_RAW) for failure
before opening the raw socket and calling setsockopt(SO_RCVBUFFORCE) and
bind().  If the lookup fails, passing -1 to bind() overwrites the original
errno with ENODEV and can emit a misleading SO_RCVBUFFORCE warning.

[ ... ]

> diff --git a/tools/testing/selftests/net/can/j1939_tests.h b/tools/testin=
g/selftests/net/can/j1939_tests.h
> new file mode 100644
> index 0000000000000..df8604d65fa2b
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/j1939_tests.h
> @@ -0,0 +1,99 @@

[ ... ]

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
Should these early exit paths in j1939_test_main() use ksft_exit_skip() and
ksft_exit_fail_msg() instead of fprintf(stderr, ...) and bare KSFT_SKIP /
KSFT_FAIL returns?  When a test binary is run directly without j1939_lib.sh,
the bare returns omit standard KTAP skip and bailout directives on stdout.

Also, the CANIF check tests !ifname without checking !*ifname (unlike
raw_ifname below), so an empty CANIF proceeds into test_harness_run() and
fails fixture setup with ENODEV instead of skipping at startup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206173931.2992=
820-1-mkl@pengutronix.de?part=3D2
