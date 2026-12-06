Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594109;
	b=QNIcn69BDW1yO0PuUZj+pDUE3SuJYisZ5TlRYy30fvkipJeK2oOSZODoFCBi1soBXPad
	 zLkdudWxHwqhGM++AiboNQl4pSzbjbeTjvVeJPiuWWSZo0GUEAOuSRbUpWsg4ycmvu3a0
	 Ae3E8f43H5FRO7BFUROYh1hHbZ/gqrgTSHbGzOcKvA3/CFsS7y9NaDg3VYwz96E1HmQQH
	 F1dlkL7rTrrumj2nBkcjaXJxFzM0W0QL92yGzgpBQ1z7jEFMnrU1RaZegu5Fm6UTT4CGU
	 xJqfA9Ve84sc/sPSA3bskTEiSWEbGDoqOTRwKMAq9J3IMXUghVZeJAqtLes+sL4YKAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iUwyoUI2p3022jbsQEtOp4mKSTHd/460H4bGVeyk+ZQ=;
	b=seQxAplDK63ks/oIHlWRKcPxy1+glDFxtF29mK+uD1naSWju9vqniq8rS931hjFFbFRx
	 xZ5JGZlTKCMGJdtnKkeNKd+2DXRm/kl5BvnciuJOGlnKKZ6HvE3KfCvDK0uP+NhY+rJeS
	 TBzP9ZWECocxG2mUQ5S5WFw5ODHYC5utN57tVxdhrmPBwQA6JUuwZnkdUVC+efjdhnvNG
	 6XA+2s5A1dMtloY0NfyKzBiEvvsIwSOpauwleN2FWFAoxeIKAayqbCFJdO4l8UMa9lhrR
	 KtnE/RnIijdgLpom1EjAJ3sJD63ETggcp6pZFfTXH/YyXZoFHqA7Zba9pEHs0aSZ+Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fza6k2eU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C87606A31F
	for <linux-can@vger.kernel.org>; Sun,  6 Dec 2026 21:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fza6k2eU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DB091F00A07;
	Sun,  6 Dec 2026 21:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594109;
	bh=iUwyoUI2p3022jbsQEtOp4mKSTHd/460H4bGVeyk+ZQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fza6k2eUxeS2VsrJES4eBH+3QHhaZstUBqwIh/gEn7z1vk/BCvZKt6X2nQYQycF8H
	 BprijAGHONSp5Lo5rW34/cfsyu2yp9GiJvanTlLDomU5ydRKJUcd0Q1/i9LfDR2Fue
	 jVI56iUpjbiSOLxR7I88D/FHJXw8R2LFevUWW+RmSihj5vwqZX2FF0oxKwnAQNE39+
	 qb8T3nrAHYF+CQesRYQSZSVDKOZ1GFiHtnWNMvpzB2y1XkhQFJjtJJpKboM6LD+kc7
	 nehhdTWl0muSuEA8Tqm1MXKK+/NB81TsLxf438J6y12P7NTJ6Z+qc2bJ379Neojawe
	 kYcK4gtjh3hxw==
Message-ID: <sashiko-outbox-252909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 04/24] selftests: can: add J1939 socket option
 and metadata tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261206173931.2992820-5-mkl@pengutronix.de>
References: <20261206173931.2992820-1-mkl@pengutronix.de>
 <20261206173931.2992820-5-mkl@pengutronix.de>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: can: obsolete setsockopt workaround in
  j1939_set_flag_ok()
--

commit 5b36962a80d7823a8be8acb07bb909e3e34337c9
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 socket option and metadata tests

This commit adds a selftest for J1939 socket options and send metadata,
covering SO_J1939_FILTER, SO_J1939_SEND_PRIO, unconnected sendto(),
wrong-family bind(), SO_J1939_ERRQUEUE TX-completion ACKs, and
getsockopt() round-trips.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-4-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.c b/tools/test=
ing/selftests/net/can/j1939_helpers.c
> index 1045575a8a4ef..c705a89577760 100644
> --- a/tools/testing/selftests/net/can/j1939_helpers.c
> +++ b/tools/testing/selftests/net/can/j1939_helpers.c
> @@ -503,6 +503,65 @@ bool recv_cm_cmd_ok(int raw, uint8_t want_pf, uint8_=
t want_da, uint8_t want_sa,
>  	return frame->data[J1939_CM_CMD_OFF] =3D=3D want_cmd;
>  }
> =20
> +bool j1939_set_flag_ok(int s, int optname, int val)
> +{
> +	return setsockopt(s, SOL_CAN_J1939, optname, &val, sizeof(val)) >=3D 0;
> +}

[ ... ]

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.h b/tools/test=
ing/selftests/net/can/j1939_helpers.h
> index 0235d8ce2a8e7..bc4ffeea06c4a 100644
> --- a/tools/testing/selftests/net/can/j1939_helpers.h
> +++ b/tools/testing/selftests/net/can/j1939_helpers.h

[ ... ]

> @@ -279,6 +281,30 @@ bool recv_for_peer_ok(int raw, uint8_t want_pf, uint=
8_t want_da,
>  bool recv_cm_cmd_ok(int raw, uint8_t want_pf, uint8_t want_da, uint8_t w=
ant_sa,
>  		    struct can_frame *frame, int timeout_ms, uint8_t want_cmd);
> =20
> +/*
> + * Set the J1939 flag option optname (SO_J1939_PROMISC or SO_J1939_ERRQU=
EUE)
> + * to val. A stack bug makes setsockopt() return val instead of 0 on suc=
cess
> + * (j1939_sk_setsockopt_flag()), so any value >=3D 0 counts as success.
> + */
> +bool j1939_set_flag_ok(int s, int optname, int val);

[Severity: Low]
Is this workaround in j1939_set_flag_ok() still needed?  Commit
f8308e0e3715 ("can: j1939: return 0 instead of user value in
j1939_sk_setsockopt_flag()") already fixed j1939_sk_setsockopt_flag() to
return 0 on success in this tree.

Accepting any return value >=3D 0 (and special-casing flag options in
sockopt_roundtrip()) prevents the selftest from catching a regression of
that fix and leaves the comment contradicting current kernel behavior.

Requiring setsockopt() =3D=3D 0 uniformly removes the special case; if
tolerating older unfixed kernels is intentional, the comment can note
that the bug has been fixed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206173931.2992=
820-1-mkl@pengutronix.de?part=3D4
