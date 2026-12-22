Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974229;
	b=t65EIWiQWD4WmgIFulMMqP45LUSSLSa3t8P/AWXQcDj7kc15Xto5fcGDahOrup2nJI1O
	 o8U8hWJwJAf+xpES4uV+7BpqlOTfM3dGuPNKNzjpkHXL7UZ8D+VWIBtq214k8iK7IoRR4
	 cGygPPij3L6BX7xsg9Q/gRpxcEFQ5cpBCE3u0kFaIFIB99HQqaGCbqHvBNcrsnSVOpo5P
	 v6aHMcXys4yBrbI5mlazt+iFjXTCv9Pfdarc8G7v8Iq+bv5Wh9WZcM7lKGL+/UWI7VvGA
	 ZL9ygEectYA1c27b0hH8692FEh/MgRMA7j18VIPxgslrkePPWJkzZk3YM0+4un05gdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mwagE4vtv/FSJf/0cE1TdyyANx9LGHBKuXA0ZGVgziw=;
	b=n59j8re9Ftxkve6zb+dcYAe+wMsY0uzBC9zF4jUkbEpbSdueV3/HngK9PLifCi9YRE44
	 5yPwqi0Dwp2jg9cAEmFlm8DQUq74Plu8Xb6LycsSgh/JT1zDINy5VJPoDkexUU5Eq64PN
	 yJMC153LGWujKMLGH/QH7+MdmT2eBDqjVCMFYkMhI6RqQDXEj4BnYavG8iZcFgBeekoms
	 g8UWtmmanlZB5zxGZk9Wazq2TkEj/iGdfjZf4JtJUDHaGACDYwLZ1/g/Si3npChESUKno
	 BymU9AQnyFIe5M4TCphq/UqZJC564bluhtTanHQbKb3EHqovvwmLkodcluPKSt+Tm2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMY9pfAY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE483606A31A
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 21:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMY9pfAY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897271F000D9;
	Tue, 22 Dec 2026 21:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974229;
	bh=mwagE4vtv/FSJf/0cE1TdyyANx9LGHBKuXA0ZGVgziw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dMY9pfAYTsft+GpPcdn38C5noTZbt9pzMwkxiSD6Vxz9Q8Z+xzlQCpGBksiH9ylpl
	 uzx8mICAQLiIGoqHFXBzpl+V0gLZQNV/XxQ/c5jN4ngCD0HTHAXHBz2cnGPagX1jTi
	 TLEWUF5BUlzTgynlTPBFxM5hk746XDx8kQnD7/cfy5eO2vmThXwMvCU5owWUHFA38o
	 3Pp9rF+k0MitJvOYnHoEJoJWG09IkL3Bf6qaAGQ+WE65nbjCBUyU0wepnxLSsBD85G
	 7Hz+vQGqfMLZZ6uHtpLJ6PnLf9ZcDeT09CXW3LM2uwup0nKefpLJDh9kv9YiYjVzAn
	 x0wwG3ajaZ1VA==
Message-ID: <sashiko-outbox-285029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v2 14/14] selftests: can: test the J1939
 transmit session queue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleksij Rempel" <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-14-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
 <20261222-ore-j1939-rx-fixes-2026-12-13-v2-14-e3a5f622780f@pengutronix.de>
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
Date: Tue, 22 Dec 2026 21:17:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests: can: recv_tx_rts_ok() omits CAN frame length and
  PGN_DATA checks
- [Low] selftests: can: new TX helpers duplicate existing
  test_j1939_multi.c helpers
- [Low] selftests: can: tp_tx_two_sockets_parallel() leaves SA_LOCAL2
  session open
--

commit b1fad00ebc2a6e5f4d8be8cae4ec222d4c66bb04
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: test the J1939 transmit session queue

This patch adds three J1939 Transport Protocol transmit queue tests to
test_j1939_multi.c covering queued messages on one socket, parallel
sessions on distinct source addresses, and EBUSY rejection for colliding
addresses.

> diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/t=
esting/selftests/net/can/test_j1939_multi.c
> index 6b2a1532e822f..c54bece1a2d35 100644
> --- a/tools/testing/selftests/net/can/test_j1939_multi.c
> +++ b/tools/testing/selftests/net/can/test_j1939_multi.c

[ ... ]

> @@ -1380,6 +1384,207 @@ TEST_F(j1939_multi, etp_rx_dpo_offset_behind)

[ ... ]

> +static bool recv_tx_rts_ok(int raw, uint8_t sa, struct can_frame *frame,
> +			   int timeout_ms)
> +{
> +	struct timespec t0, now;
> +	long left;
> +
> +	clock_gettime(CLOCK_MONOTONIC, &t0);
> +	for (;;) {
> +		clock_gettime(CLOCK_MONOTONIC, &now);
> +		left =3D timeout_ms - timespec_diff_ms(&t0, &now);
> +		if (left <=3D 0)
> +			return false;
> +		if (!recv_for_peer_ok(raw, J1939_PF(TP_CM), SA_PEER, sa, frame,
> +				      left))
> +			return false;
> +		if (frame->data[J1939_CM_CMD_OFF] =3D=3D TP_CMD_RTS)
> +			return true;
> +	}
> +}

[Severity: Low]
Should recv_tx_rts_ok() check frame->len before reading
frame->data[J1939_CM_CMD_OFF], and should positive callers validate
CAN_MAX_DLEN and PGN_DATA?

Unlike recv_kernel_cm_ok(), recv_tx_rts_ok() does not check frame->len or
get_le24(&frame->data[J1939_CM_PGN_OFF]) =3D=3D PGN_DATA, and none of its
callers inspect the returned frame.  A truncated TP.CM frame or an RTS with
a corrupted PGN would silently pass positive checks such as
tp_tx_two_sockets_parallel().  Because negative EXPECT_FALSE checks also
call recv_tx_rts_ok(), checking frame->len > J1939_CM_CMD_OFF before
reading the command byte and verifying CAN_MAX_DLEN and PGN_DATA on
positive callers would preserve both checks.

> +static bool tp_tx_start_ok(FIXTURE_DATA(j1939_multi) *self,
> +			   const uint8_t *payload)
> +{
> +	struct can_frame frame;
> +
> +	self->j1939 =3D tx_open_connected(self->ifindex, SA_LOCAL);
> +	if (self->j1939 < 0)
> +		return false;
> +
> +	if (!send_all_ok(self->j1939, payload, TP_SIZE))
> +		return false;
> +
> +	return recv_tx_rts_ok(self->raw, SA_LOCAL, &frame,
> +			      J1939_RECV_TIMEOUT_MS);
> +}

[Severity: Low]
Can tp_tx_start_ok() reuse tx_start_session_ok() and
tp_tx_start_session_ok() instead of duplicating them?

Extending recv_kernel_cm_ok() and tx_start_session_ok() to accept a source
address and skip unrelated TP control frames would avoid parallel TX
startup helpers and keep the existing frame length and PGN checks in one
place.  Similarly, tp_tx_serve_data_ok() and tp_tx_send_eoma_ok() duplicate
the CTS/DT/EOMA sequence open-coded in tp_tx_to_raw(), which could share
the same helpers.

[ ... ]

> +TEST_F(j1939_multi, tp_tx_two_sockets_parallel)
> +{
> +	uint8_t payload[TP_SIZE];
> +	struct can_frame frame;
> +	int other;
> +
> +	fill_pattern(payload, sizeof(payload));
> +	ASSERT_TRUE(tp_tx_start_ok(self, payload));
> +	ASSERT_TRUE(errqueue_enable_ack_ok(self->j1939));
> +
> +	other =3D tx_open_connected(self->ifindex, SA_LOCAL2);
> +	ASSERT_GE(other, 0);
> +	ASSERT_TRUE(send_all_ok(other, payload, sizeof(payload)))
> +		TH_LOG("send on the second socket failed");
> +	EXPECT_TRUE(recv_tx_rts_ok(self->raw, SA_LOCAL2, &frame,
> +				   J1939_RECV_TIMEOUT_MS))
> +		TH_LOG("no RTS from the second socket while the first session runs");
> +
> +	EXPECT_TRUE(tp_tx_serve_ok(self->raw, payload))
> +		TH_LOG("the first message did not go out");
> +	EXPECT_TRUE(errqueue_read_ack_ok(self->j1939))
> +		TH_LOG("no TX-completion ACK after the EOMA");
> +	close(other);
> +}

[Severity: Low]
Does close(other) block for the 1250 ms T3 timeout because the SA_LOCAL2
session is never completed or aborted?

tp_tx_serve_ok() only serves the SA_LOCAL session, leaving the active
SA_LOCAL2 session with jsk->skb_pending non-zero.  j1939_sk_release() then
waits on jsk->waitq until j1939_tp_rxtimer() fires after 1250 ms, logs a
netdev_alert() message to dmesg, and cancels the session.  Completing the
SA_LOCAL2 session or sending a peer TP.CM_ABORT for it before close(other)
would avoid the stall and the spurious KERN_ALERT on every passing run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ore-j1939-=
rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de?part=3D14
