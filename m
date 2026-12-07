Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677792;
	b=ySl4yxFZA/0jxQN66nHk99/957NiwWT9SzMZEzdhKHXyeyMgm0h4hU/IHdYAEnxQ/g6P
	 wZLCwqFc1IS9By18YUNuXNVE7ARqSDB/O1r5FdukmykIvVn/ZKhdAi+XDlFWkxuTQ3e6N
	 +OVvQnKFvfrV4iYE9jt3KgeKEmpHvCBYiD2HFIlKm1PRNnqrmeUjPla/Ot8FtQUbwyakJ
	 xD4erCj9W8MEbXpJ/YKz1N178OxRxtjd8OXg79rO7oMwlk8Hcnjuqk9yFslSPWPKwTfBn
	 M566TRIYl0fj08wNzx04djTe55NShqjomq26QyA5FhIAwYvifb96CoQR9EQWoem/fLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=b3p0XdZMqHxetJy8QN1ldRnQRPeGS+ofnwYpiwIb7Cw=;
	b=5IKuOkwx4NtCLgGcBONI79ls3j5zVH584hM5mB2O6QYITOYXh3IXY0LDIlU3vB+L+o/c
	 Q1TKmCDRt8euiRURrz56L1fMLSX3V/GD54O3vYI+iYe6LA08JtYdUWYEUnLq/51cXrIxu
	 tZvHy4LwSXCYXVE0RiG0deBwNanaw0lbbNu5FHylmw7h6SsxHSPlP014nCDf+q4jfDpf1
	 Vuo9bA96tMj6xIWnXG4bpK1JYloP0fayjy9hN6302OYS6nnf3VbHgZE+gl7q3HOHUbfMH
	 JAbKyKg8z6dqn3S3T1qsEGPCPX0CDy/HFdmK1oRlBthIuVsIHu4yl0XMSwp8r550RKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBoqXGUu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65683606A32D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 21:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBoqXGUu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02CF51F00936;
	Mon,  7 Dec 2026 21:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677792;
	bh=b3p0XdZMqHxetJy8QN1ldRnQRPeGS+ofnwYpiwIb7Cw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OBoqXGUukM0b7mmH36REZI4t1bYoxBAmzSOG78sGE969fOqWeFyB4LDFHqz8ItJm9
	 7PojUSoIr14D8evxsTCxT4zCbF+aKAHNMZX1iBhugSQUfZzpJe4Ni6fp251I3YAM5+
	 xInBQmEub1WmX0tTcWhD4cEtd4VWb0UC8bDRvP7SAeyYD8VURgADSJFPnaPD3R7c5y
	 WzDQugox3YPVUFnw7Na0wV5rUWhOPCpkBEnU3LxoytZoMlejubYpNBifD5j1KlmWH4
	 G8S+7AvOmz/bwMQyfT9VoT1G6Uk4AkZKcC5wIB2C1tZ/tIQ89WTxPxJoklHH3pwI9I
	 WSz3bsYsowaHw==
Message-ID: <sashiko-outbox-255115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 8/9] selftests: can: cover J1939 transport
 abort and timeout paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190408.3269333-9-mkl@pengutronix.de>
References: <20261207190408.3269333-1-mkl@pengutronix.de>
 <20261207190408.3269333-9-mkl@pengutronix.de>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: can: j1939_if_index() returns 0 instead of -1 on
  error
--

commit a382efd39f49a23f485c4e2ced1025ecac3baf9c
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: cover J1939 transport abort and timeout paths

This commit adds TP CTS block-limit, T2/T3 timeout, and peer abort tests to
test_j1939_multi.c, and updates the timing-mode note in j1939_helpers.h.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-8-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/t=
esting/selftests/net/can/test_j1939_multi.c
> index 410e602a475c3..ad1085472cbbd 100644
> --- a/tools/testing/selftests/net/can/test_j1939_multi.c
> +++ b/tools/testing/selftests/net/can/test_j1939_multi.c
[ ... ]
> @@ -118,6 +121,67 @@ static_assert(J1939_NUM_PKTS(ETP_SIZE) % ETP_CTS_MAX=
_PKTS !=3D 0,
[ ... ]
>  FIXTURE(j1939_multi)
>  {
>  	int ifindex;

[Severity: Low]
Does j1939_if_index() return 0 instead of -1 when CANIF cannot be resolved?

In tools/testing/selftests/net/can/j1939_helpers.c (from commit "selftests:
can: add J1939 test helper header and library"), j1939_if_index() returns
if_nametoindex(CANIF) directly, which returns 0 on error rather than -1 as
documented in j1939_helpers.h.

Because J1939_SETUP_IFINDEX(self) in FIXTURE_SETUP(j1939_multi) checks
ASSERT_GE((self)->ifindex, 0), a missing interface passes fixture setup with
self->ifindex =3D=3D 0 instead of aborting with its diagnostic message, cau=
sing
later bind() calls to fail with ENODEV.

Returning -1 when if_nametoindex() returns 0 (as open_raw_rcvbuf() does)
would match the documented contract and make the assertion catch missing
interfaces.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190408.3269=
333-1-mkl@pengutronix.de?part=3D8
