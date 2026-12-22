Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973880;
	b=hdLDCcZeYZNfkw7fzcXyfbv2S7drdqND6jwTAOTruOoUIy195UOq6B7Rs6RvFlh9WtQd
	 gLi6AH4YRjozj0aVfelvVnqSn+FVUjPGqmvii4IyN9RNXY+iT7OCP9SFk+BKPKpmVi3Ws
	 T1pS649U/XrG7Uqt5ewE0At1v95H2V119JeJH+0efFVQXAyE493/Igg1kZzGk1yaiEHWj
	 WOzv3s1ogKPW43m6vuFdnPDQztpEvSGBqDxYnj9f/O0wKPCuaHlFe5f6gUnfriBcDkn2L
	 5JeDWjiWY+uH4TQHCr6DNaHTixsyN1yy1RgI2fPLTFbAy9LdX2vNVKk7J5xFf+M2r8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7FX8d8tPpiQDPL7ooCMJ5b2tUUcb/wyjVH3S7CK0lCw=;
	b=2ddpTFIIL3s/vsUFIf2AI69ur8BE+GB3OUyF+/+jsnkOLusYlryhdemN9oJEZ5ChF1yH
	 /ZSikhiMIEWQ2+h6taYuwSIwxphu+Z4IW/Jxb9Jb1LtBRUYI0Ui7SpXJm1ZjzS6cTYJ2f
	 4pWfSVXT9X9A+UI4ZI0YtYxHr/TJs0s+F30T8aZUFvpwrQEJd7JxB4xJ9laqbGcGt5zc8
	 dG4YBH5BgcDhlP++8qMKb6FxcOaMy3WjWWpLyQYRDByom4IYcm4AKVZzHP2mvmOUyvcKF
	 y65vsgIsg94XnnwvsSJCjAlqWcDCsZwIw8iwOHXI6WVqYiMPyadDbfi/6fymABhRMOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mRicQ/nP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306BD606A337
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 21:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRicQ/nP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE1021F000DA;
	Tue, 22 Dec 2026 21:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973880;
	bh=7FX8d8tPpiQDPL7ooCMJ5b2tUUcb/wyjVH3S7CK0lCw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mRicQ/nPSLR38L8Xx8Vy+ADPVBWJzxvWXIpKlotevP0soQssk/XtjMjZ/G48MvM0L
	 1qYwF/y3uAe3zz2SjLdBNhfW28Hes6SKxw51R16YxsFGMxFbVkmfsGV8xLJF6L60t/
	 EsNtxHCUTvBhyAMaMErnx+Jv9i4fPL2DflgAxH1xOH1dgVbPOt0VhfDu2DdyKL1YEL
	 e8n4n4e835kA0T1dsnkdny4DYY/wmE60nbIL0xwu/8xV4wexkZW5cx5WT3Yd6yZajH
	 SiFzmCjXYzlAEAQQWLMYanzEcLENUKdKwmdzijPWEhWWUgUj9EccCFk4qnqLU7ehNs
	 ALkVokq+gAykA==
Message-ID: <sashiko-outbox-285016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v2 09/14] can: j1939: transport: set up the
 receive block when the CTS is sent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleksij Rempel" <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-9-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
 <20261222-ore-j1939-rx-fixes-2026-12-13-v2-9-e3a5f622780f@pengutronix.de>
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
Date: Tue, 22 Dec 2026 21:11:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: j1939: RX CTS path in j1939_xtp_rx_cts_one() refreshes
  T2 indefinitely
--

commit 138eb0c9af1f17e7b76b607c2f68b1aee79292a5
Author: Oleksij Rempel <o.rempel@pengutronix.de>

can: j1939: transport: set up the receive block when the CTS is sent

This commit moves receive-block setup from j1939_xtp_rx_cts_one() into
j1939_session_tx_cts(), leaving the !session->transmission path in
j1939_xtp_rx_cts_one() to only restart the 1250 ms T2 timer when the CTS
echo arrives.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index c220f27a97637..abf01db7a7da1 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -1037,6 +1037,11 @@ static int j1939_session_tx_cts(struct j1939_sessi=
on *session)
>  	if (ret < 0)
>  		return ret;
> =20
> +	session->pkt.tx_acked =3D session->pkt.rx;
> +	session->pkt.last =3D session->pkt.rx + len;
> +	session->pkt.tx =3D session->pkt.tx_acked;
> +	session->last_cmd =3D dat[0];
> +
>  	if (len)
>  		/* only mark cts done when len is set */
>  		session->last_txcmd =3D dat[0];
> @@ -1576,6 +1581,13 @@ j1939_xtp_rx_cts_one(struct j1939_session *session=
, struct sk_buff *skb)
>  	if (j1939_session_aborted(session))
>  		goto out_unlock;
> =20
> +	if (!session->transmission) {
> +		/* T2 runs from the time our CTS was on the bus */
> +		if (session->last_cmd =3D=3D dat[0])
> +			j1939_tp_set_rxtimeout(session, 1250);
> +		goto out_unlock;
> +	}

[Severity: Medium]
Can duplicate or spoofed CTS frames now refresh rxtimer indefinitely on an
active receive session?

j1939_session_tx_cts() sets session->last_cmd =3D dat[0] on transmit, and t=
he
new !session->transmission branch leaves session->last_cmd unchanged without
consuming a one-shot echo state, checking dat[1..4], or aborting with
J1939_XTP_ABORT_DUP_SEQ on a second CTS as before.

Because j1939_can_recv() sets J1939_ECU_LOCAL_SRC whenever skcb->addr.sa
matches a local ECU entry rather than checking for local loopback origin, a
remote peer spoofing the local ECU address can keep hitting this path via
j1939_tp_cmd_recv() -> j1939_xtp_rx_cts().

That prevents T2 timeout teardown, pinning the j1939_session and its
pre-allocated reassembly sk_buff in memory and blocking new receive sessions
for that (sa, da) pair until interface teardown.  Tracking a one-shot
CTS-echo-pending state and aborting on subsequent CTS frames would prevent
this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ore-j1939-=
rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de?part=3D9
