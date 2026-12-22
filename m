Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974017;
	b=poMgNNl5x1zo/OsEHzCuVqg4CnMMi65ayAg9Gcnq8vQ2EJ111vMpiA9q0lKZuxmtrkN3
	 rq3w0oiU1oAoYtCj1RTj4Suy9ZK5h3EK0xYTFC2gyS6cmUjO94G9JpfUEsy2YNqvkr3U2
	 7czGotb0vrxm+LouOGlKecQUmQuBiNC+6GdSfpjpjGlQ8k9y12a4MqL9/BOgHPSh//a1e
	 Nz4b2Cny7+vKap6VEvNXFOwlF0dQkR+jByDwup36jNK+mW31qXe4viMhVm2p8gO2TKFwu
	 5CbcwhwwxXhUAsLyuKRb/klCFZ6T/0thCo9+NMaVH/0H6dlinJDUOf+5GZpElPbwVIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jANvfuQFgqsyFUPaal/xWI1E1sYDeabBTAM3lK8FF/g=;
	b=gcdOGvH9+NYFkdEJSpBdGeINXpwbfdIVr9kkSgoaDmd0Ys8xkyz0wD42vRpASLjz9NDO
	 hQHwx7XyQ5SRdDS4S2okPf8Kv3999DET/+tU1/eqA3Xr7Eh7d+5ecA9ExmMSuGNsO97Xg
	 V+cfAdOKXo4foKF0lts14HibYJgPrmfYoPQCwNoD/MpcteXg/ry4C5/Md8HccXGaf45Ip
	 wL/T68lPFQkTi+iKnE6HOoAN1gz8sINLApkHJ1pMyrEAO9B1hmTQl9Q1h6y/gJwyjehwZ
	 HP8l4NuBfXQHak8jVQfTDdtnbJWHWK2RJFO1d/FgZ/qtZ4vZ5LQU/Z2n8hbn8JRtztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MZcpc/cY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6935606A31A
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 21:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZcpc/cY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C7D11F000D9;
	Tue, 22 Dec 2026 21:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974016;
	bh=jANvfuQFgqsyFUPaal/xWI1E1sYDeabBTAM3lK8FF/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MZcpc/cYwKURdlNIgVDWVydwhkbbyNOwg2D86PH4MZQY4ofmr2wxgJZ21yL7yMdyg
	 com0TjZHEwKhIjU//jvwU9T2gYVSx6EWG4qsmg+c366hq3ItMnLLDrBGd67kG5IFXS
	 4qi+wHC2DWNLuC8eujn3m5PW5Udy4Kr23pwHgL+XySTr/2Q4dt2UyqwW7OdxkDZdKk
	 c9jx0+GX57M5miwvHrf1r944ny8UZCJOlSXlJkOr5JSTx1metzwsx7r3lKyCQTqNXS
	 WNXxhK7o31ukXY+Aw+QdDFQMkl1T3RB9ExFDRObzdo2tY9nLEm1rU+hqEw00CBcdRN
	 Se5xFsWRWBcFg==
Message-ID: <sashiko-outbox-285018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v2 13/14] selftests: can: test packet counts
 and DPO offsets in J1939 receive
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleksij Rempel" <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-13-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
 <20261222-ore-j1939-rx-fixes-2026-12-13-v2-13-e3a5f622780f@pengutronix.de>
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
Date: Tue, 22 Dec 2026 21:13:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: can: duplicate ETP DPO and abort helpers in
  test_j1939_multi.c
- [Low] selftests: can: missing frame length check in
  etp_rx_foreign_dpo_after_abort()
--

commit 88953a2afc8164e60b0a980b2a3b3771f8098e91
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: test packet counts and DPO offsets in J1939 receive

This commit adds five CAN_RAW peer test cases to test_j1939_multi.c
covering invalid TP.CM_RTS packet counts, foreign-PGN ETP.CM_DPO after an
abort, and out-of-range ETP.CM_DPO offsets.

> diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/t=
esting/selftests/net/can/test_j1939_multi.c
> index 0e4e1bf766dda..6b2a1532e822f 100644
> --- a/tools/testing/selftests/net/can/test_j1939_multi.c
> +++ b/tools/testing/selftests/net/can/test_j1939_multi.c

[ ... ]

> @@ -1209,6 +1219,167 @@ TEST_F(j1939_multi, tp_rx_data_after_abort)
>  		TH_LOG("the socket got the aborted message");
>  }
> =20
> +/* Send an ETP.CM_DPO for pgn: pkts packets after the first base packets=
. */
> +static bool send_etp_dpo_ok(int raw, pgn_t pgn, uint8_t pkts,
> +			    unsigned int base)
> +{
> +	uint8_t dat[CAN_MAX_DLEN];
> +
> +	cm_dat_init(dat, ETP_CMD_DPO);
> +	dat[ETP_DPO_PKTS_OFF] =3D pkts;
> +	put_le24(&dat[ETP_DPO_BASE_OFF], base);
> +	return send_cm_frame_ok(raw, PRIO, ETP_CM, SA_LOCAL, SA_PEER, dat, pgn);
> +}
> +
> +/* Receive an ETP abort from the kernel and check its reason. */
> +static bool recv_etp_abort_reason_ok(int raw, uint8_t reason)
> +{
> +	struct can_frame frame;
> +
> +	if (!recv_kernel_cm_ok(raw, ETP_CM, TP_CMD_ABORT, &frame,
> +			       J1939_RECV_TIMEOUT_MS)) {
> +		fprintf(stderr, "# no ETP abort from the kernel\n");
> +		return false;
> +	}
> +	if (frame.data[TP_ABORT_REASON_OFF] !=3D reason) {
> +		fprintf(stderr, "# ETP abort reason %u, expected %u\n",
> +			frame.data[TP_ABORT_REASON_OFF], reason);
> +		return false;
> +	}
> +	return true;
> +}

[Severity: Low]
Can send_etp_dpo_ok() and recv_etp_abort_reason_ok() be moved up and reused
by the existing ETP helpers instead of duplicating them?

etp_rx_serve_cts_ok() and send_dpo_past_end_ok() already open-code the same
ETP.CM_DPO frame construction for PGN_DATA, and etp_rx_dpo_offset_too_big()
performs the same recv_kernel_cm_ok() abort reception and reason check.

[ ... ]

> +	/* skip aborts for PGN_DATA, from this or an earlier session */
> +	do {
> +		got_abort =3D recv_cm_cmd_ok(self->raw, J1939_PF(ETP_CM), SA_PEER,
> +					   SA_LOCAL, &frame,
> +					   J1939_RECV_TIMEOUT_MS, TP_CMD_ABORT);
> +	} while (got_abort &&
> +		 get_le24(&frame.data[J1939_CM_PGN_OFF]) !=3D PGN_FOREIGN);
> +	ASSERT_TRUE(got_abort)
> +		TH_LOG("no abort for the DPO with the other PGN");
> +	EXPECT_EQ(frame.data[TP_ABORT_REASON_OFF], ABORT_REASON_BAD_EDPO_PGN);

[Severity: Low]
Should this check frame.len =3D=3D CAN_MAX_DLEN before inspecting the PGN a=
nd
abort reason bytes?

Unlike recv_kernel_cm_ok() used by the other control-frame checks in this
file, recv_cm_cmd_ok() does not validate frame->len, so a truncated
ETP.CM_Abort frame would go undetected here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ore-j1939-=
rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de?part=3D13
