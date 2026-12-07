Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677791;
	b=ovOx9QXzWxB59Alu6sH5f8iZDlCPOZyEwyqtea0AXtYDWEPX35ulp99KcQlP1HBMUbTd
	 8SLGkbtKBP5foRr0JsYc5bdTka4tEDJKYNTpHxY9D1wSuemhJeYwH4Au35OBXA0JM+tOX
	 Wc3zssk8Ayj9FAIMVqcO6Hr2tyBhIaMhtbDLljig8tihzdgmeNd23EXeLnLbco+9Ya/XE
	 n3Kgla79Ew5QixJfuN+Q8JLlc7nAwLJ/ChcAU4hCnveXbvXv5JGwejMv18hfu1I1cyn0K
	 XkPzcF+Dt6ijLd4X/NWYsXeQffsiuflCxR896oSVsIyWTHiEBxizSfNJdBkYJ8NzyOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Oe7cvL+cPt+Q4WYFgL19PS5mGTydxDFtrST3CGvLDWI=;
	b=21Cu1be+HdI+hiwt8cbWGVRKrnuh4loewlKMgL98FWPZVG/6iKRJp6qSYcsjLEeXxovs
	 pfD9KPq9VX/2VpZmfMoEgIX/d4A1rdpqotGCfwt5DukSqGPPcRH75tzMn9eloGaC+xNbi
	 /UpSQC3qckHvb/e5520O+Dmv9sSoatBSiV3bL0HmwA2s6sC4GoXLY728+R3s9MU336fwC
	 Neu2TAclqJcvGOGrzIn+saSLqWa5KO0i/ebToHyDZ5o5E07VYHp9sQuFD5IA7isBp6Az9
	 9Ahz+IC66W7Zx1zS11sseBbbhu9RxtZT1SVD0oJF3dT3DETpYPU25U/LUZIrBUGHJNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTlxayqX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4054A606A338
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 21:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTlxayqX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4771F00A07;
	Mon,  7 Dec 2026 21:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677790;
	bh=Oe7cvL+cPt+Q4WYFgL19PS5mGTydxDFtrST3CGvLDWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oTlxayqXAvDPrZaLHtbzh6UK4LWBSbd5foFsCSH1Tc5hUAPvTPwxLX9exRe3Kyjty
	 H5D0nGeaeDLcFql0UwdadyblH54cCXTgvYZ7auLqw/I+OkjHD95UOajwRBvH7b3knJ
	 bimUrp5wsieieba7sI1Dvm1oRLTJYb+Tq4CGMIxE3CWih6VNf7WdZekV4l77A1eDDp
	 NGfOy4GO9Rk2gZMogwX+lqckUaYhozSt4Bv1U2yG04DKKLtC6u2QoSz6JFSlRB9j1D
	 m1SDTYYhxl7l0cDe8gXES9Eliv3zs4d4BPAafK3hZUIts+Cvmmcg9swF0F84uf1s2Y
	 ISPiJpvplL6eg==
Message-ID: <sashiko-outbox-255113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 6/9] selftests: can: add J1939 wire-format
 tests against CAN_RAW
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190408.3269333-7-mkl@pengutronix.de>
References: <20261207190408.3269333-1-mkl@pengutronix.de>
 <20261207190408.3269333-7-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:09:50 +0000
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
- [Low] selftests: can: j1939_if_index() returns 0 instead of -1 on
  lookup failure
--

commit 16840c364701795264b9d1b8412e66f3ceb3ff4a
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 wire-format tests against CAN_RAW

This commit adds J1939 wire-format selftests that validate single-frame
PDU1 and PDU2 transmission and reception against a CAN_RAW socket.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-6-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_wire.c b/tools/te=
sting/selftests/net/can/test_j1939_wire.c
> new file mode 100644
> index 0000000000000..334975425ca85
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_j1939_wire.c
> @@ -0,0 +1,202 @@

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
Does J1939_SETUP_IFINDEX() catch interface lookup failures when CANIF
cannot be resolved?

j1939_if_index() in j1939_helpers.c returns if_nametoindex(CANIF)
directly, which returns 0 on error instead of the -1 documented in
j1939_helpers.h.  J1939_SETUP_IFINDEX() in j1939_tests.h then checks
ASSERT_GE((self)->ifindex, 0), which passes for 0.

If CANIF does not exist (e.g. when running the binary without the
wrapper script), setup skips the TH_LOG message and continues with
ifindex 0 until a later socket call fails with ENODEV.

Returning -1 from j1939_if_index() when if_nametoindex() returns 0 (and
checking ASSERT_GT((self)->ifindex, 0)) would fail fast as intended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190408.3269=
333-1-mkl@pengutronix.de?part=3D6
