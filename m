Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756478;
	b=F9siR/ZnPB+U7iJa9xuvBHn1O52MlggO/qZyqluyZrb8U6ELYZvum3SOGyxSLOioMFMX
	 uJ+zZrer+1Zq98qBOirz74xu2tBTNa1YyyRO7b4VWjbZb48P6CBo2Co/sGJ8s0yullT71
	 vgAX8tM/C+sT3tUvewB9y9yu5RiV4KQlvkBh7t6z3cVVzwQs2dq4yFBWMC9Z6P0UxQDzO
	 HBDrhMQyOX5BSXNPaHJZJMtPmb9OoKyfO7495/6KcISozViXkrM8dY+c7uLArJLyVhR54
	 55HGPR3i8ZgmD4j2dTnsW1PT99nkFsrSuvTxXr/wOEVOYUm6Q4Jeo3jmAeTjF2+UAAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756478;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YiIRGiU7KqOLtuQeWeu6lq6LvW56WqIy/IlnfPh9ZJ8=;
	b=lWc/OvIwrxPi3n8OcdG7JWzHzychsvB5nyZscv1UJHglJv+ck0Gs/iiBk1l1XYKZ1HNg
	 JXrvDicw/MOTJJu4ZFSGumLlqUk8DKKZItvn/YDTFS3UT3k06SgmkEWx8MzBmfsXSoyIu
	 p3g7SNsToEX3BOGy7SBXjRMZ+rRhoeFczJ5S8RQez0jPi9h9+nhcW+vT8AfgEtL4P42f3
	 ShUHQC2gWDyjD+zy1xnP+9E3iwfOyMZQsqMJ3MiXyxYkXh/U2bYM9VzVyCALOD25oiFEp
	 2vAHZaQ1wnYBtWbX47ACqVqkrtAZkGxaZmdIHKRENsXmTO6GkFApo8Y/WEKvwoISHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I12zZk+b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B70B606A330
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 19:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I12zZk+b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F92B1F0092B;
	Tue,  8 Dec 2026 19:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756478;
	bh=YiIRGiU7KqOLtuQeWeu6lq6LvW56WqIy/IlnfPh9ZJ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I12zZk+bW723mxLRveTYOLy7UufY/m4fWtKXLgB8d2rqcKJbK5eqcbpCKtBQUETU/
	 EDeXdMs2IOrwSUbmorP7Kfd1rXe8haGqNRz2DZ3Jx64PtoPsjKVquID5v41vyIAR8h
	 bDsGJXeXpSbMWQTYOryQi0onObum6eTLadU5A0fcUL3wVlI8dX6Rxe6krEvA156pno
	 cQK155l0vxgbN+GEGxItaFp7Akwqgm/W5hQDgCwxWQeqIpthSjCjnHpk7EjMOTunAx
	 q2pK/gfOtj2qgz+2VyaLT6KSqns0vqR3c360Wsfc5N9/oIfCVfTlxw2Yp9+cZTJBK0
	 cj3kfU2wpujkQ==
Message-ID: <sashiko-outbox-257289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 4/9] selftests: can: add J1939 socket option
 and metadata tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190025.3268261-5-mkl@pengutronix.de>
References: <20261207190025.3268261-1-mkl@pengutronix.de>
 <20261207190025.3268261-5-mkl@pengutronix.de>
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
Date: Tue, 08 Dec 2026 19:01:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: can: j1939_if_index() returns 0 on error, bypassing
  setup check
--

commit c58f1565f4187f18a1c1f32036756637f279dad5
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 socket option and metadata tests

This commit adds a selftest covering J1939 socket options, send priority,
PGN filtering, unconnected sendto(), wrong-family bind() rejection, and
error-queue TX-completion notifications.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-4-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_opts.c b/tools/te=
sting/selftests/net/can/test_j1939_opts.c
> new file mode 100644
> index 0000000000000..bba057db9746f
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_j1939_opts.c

[ ... ]

> +FIXTURE_SETUP(j1939_opts)
> +{
> +	self->tx =3D -1;
> +	self->rx =3D -1;
> +	self->raw =3D -1;
> +
> +	J1939_SETUP_IFINDEX(self);

[Severity: Low]
Does J1939_SETUP_IFINDEX() catch a missing CANIF during fixture setup?

j1939_if_index() in j1939_helpers.c returns if_nametoindex(CANIF) directly,
which returns 0 on lookup failure rather than -1.  J1939_SETUP_IFINDEX() in
j1939_tests.h checks ASSERT_GE((self)->ifindex, 0), so 0 passes the check
and the diagnostic is never reached.

When the test binary is run without CANIF present, setup proceeds with
self->ifindex =3D=3D 0; most tests then fail later in bind() with ENODEV, w=
hile
bind_wrong_family spuriously passes.  Returning -1 from j1939_if_index()
when if_nametoindex() returns 0 would make the setup check fail as intended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190025.3268=
261-1-mkl@pengutronix.de?part=3D4
