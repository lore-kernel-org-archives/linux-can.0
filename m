Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848551;
	b=uowS5zPejtQwO/v3UfKtldJULakucMf9c/+lsHneBUCxjD+FJ2AUYJqitHQjuOLYeU+m
	 fgeZYcZ/2QSx8ZzaoLPZWQstJTxnEY9+D1AqP2EIB7IC8wdmF6q5vtdQqJWxD9b8HYVxB
	 Hj3VUHxHy5IXQGrcj0iokdNLV5TwUYK8SYadus2I4E6Hh2exn3rJqKM7my5ICetzY7XHE
	 KBrdaa67ttRO5oLIl+CTBlHIGbPa+4q0UCPdwT1sm6pSi0Yo0DDwh4+izOsAfH1NFYujz
	 p7c/IoZw2hkSdX4KM6CfMhykB5xOKc66I8eJdym+Ta1c3T0cWToNhVLwAhEvf9tygaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P8C4h07iwBq8A8DxeKu/ORLVrCVkNf4GOqsDiOKb+dg=;
	b=jl9HplUKsnbE/P1/348lHW3HdWYbz2++RWLZqP3EzV34N/dMX9Pf+NV3CyApiAslrwF1
	 7UsmQnb3pwww+HBBqe8/NhXPNQksdTooN7P1zSzUDKdjasaZmJaEVGT7EsMt9I2FppLdO
	 GiQSH1ogTRZXv+seGjUexZSK+uMmd0cgopyl88IDchqQwqhRmXuqLLdYSAvNXFM0E/QB7
	 n+geTuW0o+HWWJIq+tEjhHQIVTlHZGtJ9s1eW0pcJU6ivbBCZB9AIWZsoQq4MKpy39swo
	 DTvcz29NqdGNvkRgtwPCDG82EuCjS/ADpTAtQJWZb2gSyUpQP4KsPeWgPSKHbNnm0JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oadt1tQC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B78D606A68D
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 20:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oadt1tQC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5A41F0092B;
	Wed,  9 Dec 2026 20:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848551;
	bh=P8C4h07iwBq8A8DxeKu/ORLVrCVkNf4GOqsDiOKb+dg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oadt1tQCkStQjImkrClAkfSUaiWAqaDU1J49ts4Mi8ZoGCvD/wnl6OOoYiRKjX0Ix
	 O3NeLqvyGlA7y8fUdBuWQL5GiE/9TuOWkoOmyANR540TzJfKJUrOxgQPIU9nm1/NJy
	 /ekMHwIX2Dl8KG9a5D/YfmFzkqk2CHhXLvBpAVDsRfRmEc+0M6UwqN8QJZ+dcotrRm
	 nQ1j/rDNKoQXYdlmDSw4YBPa+vPyDBRmRnG0V5oB34iSczR4KtRiaetSV/aN0F8CmS
	 thatj99c42Zuvemb1y3tvpESgHKn89KiR92ilmGxqK9eD0TXtj49++mimbIV0Hd7l/
	 1cMSqO57Tnt0A==
Message-ID: <sashiko-outbox-259631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 15/33] can: isotp: add the frame transmission
 time to the CF broadcast gap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208203310.3507667-16-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
 <20261208203310.3507667-16-mkl@pengutronix.de>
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
Date: Wed, 09 Dec 2026 20:35:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: isotp: commit message prose contradicts Fixes trailers
--

commit 22be034de201aae235af028705e8f69c870da264
Author: Oliver Hartkopp <socketcan@hartkopp.net>

> can: isotp: add the frame transmission time to the CF broadcast gap
>
> With flow control the gap between the consecutive frames is the frame
> transmission time (N_As) plus the minimum separation time (N_Cs). N_Cs is
> the STmin value from the received FC or the value of the
> CAN_ISOTP_TX_STMIN socket option when the CAN_ISOTP_FORCE_TXSTMIN flag is
> set.
>
> In CAN_ISOTP_CF_BROADCAST mode there is no FC and the gap is set in
> isotp_sendmsg(). With the CAN_ISOTP_FORCE_TXSTMIN flag only the value of
> the CAN_ISOTP_TX_STMIN socket option is used and the frame transmission
> time is missing.
>
> Add the frame transmission time to the CF broadcast gap in both cases
> like in the flow control mode and document the gap in iso15765-2.rst.
>
> This aligns the CF gap of the CAN_ISOTP_CF_BROADCAST mode with the
> ISO 15765-2 behaviour and is no bug fix.
>
> Additionally fix the unit of the values of the CAN_ISOTP_TX_STMIN and
> CAN_ISOTP_RX_STMIN socket options in iso15765-2.rst. Both values are
> handled in nanoseconds by the implementation, as documented in isotp.h.
> As the uAPI header isotp.h has always documented the stmin values in
> nanoseconds, there is no Fixes tag for the documentation.
>
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> Fixes: 9f39d36530e5 ("can: isotp: add support for transmission without fl=
ow control")
> Fixes: 67711e04254c ("Documentation: networking: document ISO 15765-2")
> Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-6-9048c=
0f3919d@hartkopp.net
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

[Severity: Low]
Should the two Fixes tags be dropped, or should the commit message be
updated?

The commit message says the CF broadcast gap change is not a bug fix and
that there is no Fixes tag for the documentation, contradicting both Fixes
trailers.  In networking, Fixes tags queue the commit for automated -stable
backporting, which would pull this timing change into stable kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208203310.3507=
667-1-mkl@pengutronix.de?part=3D15
