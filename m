Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677790;
	b=LeeuWEZewnktmoShEfgarSvtnNKauqfBenfj/9Z0UB4GqtzDiME4Vbi7hnLh9cOpP7IF
	 AVG1wBmYDucshfU4glp/0EmeUWgdrjFbORHhglX+rZWpHGMOEcen/1wE7qlXRR4jUmTYK
	 wwzp5hL1Gx6jJbKzu+JVR0RAU8FHpF/2/OFkr5goobTYithDtSARoFbH+oZX+Mw8hAiOr
	 k+h605fsqItt8nnWGx67mJwvmu761SYaaeAwOLWu4ggAf08GgRcj3G4KjP+A6ykuz8cBD
	 sW5B+t5z6rXUmH0LjYvRG2c67G16H73VQ3y6/uKFfDQhTuP4S+gtLp8pvgeG7kdBlcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VtUAbSkeOuSUHfCPNiL4yyZKqX88CWA4DXHvKaGmFyk=;
	b=OoG3PUPrZao+6KmDdkCnDj1GVVGJa0JhyujVXJGSQQolTGBIPHCiJ9+vfzNqpq/KnlJe
	 64/ao3w9SwsVIL2eChL+bGxV4rPsITJI9/GgLniRA1eb6GmP1DQ9MqadBxMtQbHWaJmC2
	 AxrgLbuAfc/BulJzJK5FJSb3bgTtGUFXvEKc2Jckz6hCdc0FMM6M/at0/mMfeuij05PpF
	 Xs1KVO4a128TjIi5OVMiBL/gPV+eJ3y38QctszSX+5S1LWA8YbhXMkcXlyYAWoL44Va8F
	 0RTsfhqq0XIv1h6d1TWIuBzXSpwJokcItKAzugWQ7AcNhcJRUiLzhi5nEWRdLBABYuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3dl2IsO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4EA606A336
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 21:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3dl2IsO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076F01F00936;
	Mon,  7 Dec 2026 21:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677790;
	bh=VtUAbSkeOuSUHfCPNiL4yyZKqX88CWA4DXHvKaGmFyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y3dl2IsObWLqE2JEUaBzUJKRBXcBvAdFazKoeJBPDdPSJKbl4rP3wTwtqsc+Mkke5
	 AcEnf0sadqIriYImBoMKh7K8UN4Kj2Wvv7L6I4qgXPUKNv1B+pqKDmc0RuSpLCAMzT
	 2GXNdso1m0EBTPGO+z6mh+hZsQXWQ3joumEpslAJpX5haAY9bqGkw9xpmMxFV7fSPe
	 edekMKVVGCLxksx7Iu4WyokJ9o5d0gleECv5mediKXb+CCCa31iXVXr9DdUJoqGe31
	 VD9EqCZJL7Kx7WoLjovSKIAjxb0jCL8izDxU+wINCIGKYMDjKMpc3SNyQ857QlvEEA
	 VZ1HQv7Hg+pAA==
Message-ID: <sashiko-outbox-255112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 5/9] selftests: can: add J1939 addressing and
 concurrency tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190408.3269333-6-mkl@pengutronix.de>
References: <20261207190408.3269333-1-mkl@pengutronix.de>
 <20261207190408.3269333-6-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:09:49 +0000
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

commit df926af1af66b6c5c8875070a82f1b9ba1ab8f1c
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 addressing and concurrency tests

This commit adds kselftests for J1939 NAME binding with getsockname(),
bound source address verification on the wire, and concurrent TP sessions.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-5-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_addr.c b/tools/te=
sting/selftests/net/can/test_j1939_addr.c
> new file mode 100644
> index 0000000000000..b73e4b59fbe57
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_j1939_addr.c
> @@ -0,0 +1,233 @@

[ ... ]

> +FIXTURE_SETUP(j1939_addr)
> +{
> +	self->tx =3D -1;
> +	self->raw =3D -1;
> +
> +	J1939_SETUP_IFINDEX(self);
> +}

[Severity: Low]
Does J1939_SETUP_IFINDEX() abort fixture setup when CANIF cannot be resolve=
d?

j1939_if_index() in tools/testing/selftests/net/can/j1939_helpers.c returns
if_nametoindex(CANIF) directly, which returns 0 on failure rather than -1.
J1939_SETUP_IFINDEX() in tools/testing/selftests/net/can/j1939_tests.h chec=
ks
ASSERT_GE((self)->ifindex, 0), so a failed lookup passes the assertion.

If the test binary runs against a missing CANIF, setup succeeds with
self->ifindex set to 0 instead of failing with its TH_LOG message, and the
test only fails later in bind() with ENODEV.  Having j1939_if_index() return
-1 when if_nametoindex() returns 0 would fail setup as intended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190408.3269=
333-1-mkl@pengutronix.de?part=3D5
