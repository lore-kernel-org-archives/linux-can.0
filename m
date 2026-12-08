Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756480;
	b=fiBaGIDnizhh3maCGS98uomqH5mYSOL/L/EBYq6Z8VqSr/5Z8p/Zk4HeNNFZuvqdbDO7
	 2IyXnUNjjjJ43gUgmVEc4SrseXjM7K9qUTxBCYobZa+M3JkwcQRXR8n7q2uXZcTxR5nLF
	 jn4saBw9NjkJVhoqtXsnB6toS9xKJ3vTcaIKKzEntmfsxlfsK0k0sj20dfCwG3ScoPBSd
	 GzgCl6yac6gxicricBfSxdLzgiKuBH5bk7xhSdoGUtEUEh9MNT33f3bOmF3MmvQs9cnQv
	 3M+yIufrKRrXiAome82zl8lWNfpCND8CWPr9GEDVUFdI8Z/la4ZdE1E9J//y+haK+BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4pWzmYBlVaY6/L+FMgVrJCgZ5pBnS1Dq3IPJ4kxWKbE=;
	b=VdGl7OGulmgXfc32T3qBNlBBKhZyVoUDnshAQcVGjH7z44pcRGtqcwIfkSRmSuO6V1qO
	 agZruIpKR9QbkspcB6uR49MhZyuev3TGowCZLgMS6nr4meN+eLt0eW9FMM4/gLuWxmuum
	 upKakAO2HmMFIj06SuIqpH9qCFuD2H06Bj/ddkb+lTnh7Vs+ts3cFDxPa+loFe8/r1O4t
	 JISNSk4Ft4DuDgZ6oynGsEZC2pzRXdmHS2e1gucdbjvM+dvLJYXQFBNFZl4NfSs1dvEFv
	 4dLKqDCNo/d2QQU1PhcA034i62aT37DesdOAb/nTn/4fZUbCjg6Ggz2+8S6c6ztqQEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClsAwmxl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44F5606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 19:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClsAwmxl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51D8E1F0092B;
	Tue,  8 Dec 2026 19:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756480;
	bh=4pWzmYBlVaY6/L+FMgVrJCgZ5pBnS1Dq3IPJ4kxWKbE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ClsAwmxlJTGaPlEz5Az8n1vCsedQfplEIHzKzx3JNYIvSJFY6itpEfSISbHzho6gD
	 r1yUJgvJ6lmviwuaFDS+/Gf/zczRqVc7Jxbj9YBDqlA7jP+cf16C6vA+BCCVOVbM6O
	 qQ5jI1c+sc3HGnlZcvhE7Twongasz3ljBVKkzKq3elj2T+fUjncIKCA1Lk38cdU9c6
	 Gn2t4j7E9IP4H1bzFhjuVwAgiHe/lyNXDP0U3cAcV+iydUdPAaOnOP2wz2baeDsyNr
	 nQdLE7uAUqd0+JYSL3kAQzOuh07GMnVop4tBdtP/FV6fsZjUiwUTuLA7IUhJk19kh0
	 8Kqsd6HANp8tg==
Message-ID: <sashiko-outbox-257292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 7/9] selftests: can: add J1939 TP/ETP
 multi-frame tests against CAN_RAW
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190025.3268261-8-mkl@pengutronix.de>
References: <20261207190025.3268261-1-mkl@pengutronix.de>
 <20261207190025.3268261-8-mkl@pengutronix.de>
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
Date: Tue, 08 Dec 2026 19:01:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: can: j1939_if_index() returns 0 on error, bypassing
  setup check
- [Low] selftests: can: errqueue_enable_ack_ok() called after send in TX
  tests
--

commit 49bb610e36bc66dbffdf2719bfb2b35d38ff9324
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 TP/ETP multi-frame tests against CAN_RAW

This commit adds Transport Protocol (TP) and Extended Transport Protocol
(ETP) multi-frame round-trip selftests in both directions using a CAN_RAW
socket as the transport peer.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-7-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/t=
esting/selftests/net/can/test_j1939_multi.c
> new file mode 100644
> index 0000000000000..410e602a475c3
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_j1939_multi.c

[ ... ]

> +FIXTURE_SETUP(j1939_multi)
> +{
> +	self->j1939 =3D -1;
> +	self->raw =3D -1;
> +
> +	J1939_SETUP_IFINDEX(self);

[Severity: Low]
Does J1939_SETUP_IFINDEX() catch a missing CANIF interface?

j1939_if_index() in j1939_helpers.c returns if_nametoindex(CANIF) directly,
which returns 0 on failure rather than -1, so ASSERT_GE((self)->ifindex, 0)
still passes.  Fixture setup then continues with self->ifindex =3D=3D 0 ins=
tead
of failing with the lookup diagnostic, and the test fails later inside
j1939_open() when bind() rejects can_ifindex =3D=3D 0 with ENODEV.

Returning -1 from j1939_if_index() when if_nametoindex() returns 0 would
match the documented helper contract and fail immediately during setup.

[ ... ]

> +TEST_F(j1939_multi, tp_tx_to_raw)
> +{
> +	unsigned int num_pkts =3D J1939_NUM_PKTS(TP_SIZE);
> +	uint8_t dat[CAN_MAX_DLEN];
> +	uint8_t payload[TP_SIZE];
> +	uint8_t rx_buf[TP_SIZE];
> +	struct can_frame frame;
> +
> +	fill_pattern(payload, sizeof(payload));
> +	memset(rx_buf, 0, sizeof(rx_buf));
> +
> +	ASSERT_TRUE(tp_tx_start_session_ok(self, payload, sizeof(payload),
> +					   &frame));
> +	ASSERT_TRUE(errqueue_enable_ack_ok(self->j1939));

[Severity: Low]
Should errqueue_enable_ack_ok() be called before send_all_ok() in
tp_tx_to_raw and etp_tx_to_raw?

Both tests enable SO_J1939_ERRQUEUE and SOF_TIMESTAMPING_TX_ACK only after
tx_start_session_ok() has already sent the message and waited for the RTS.
Per Documentation/networking/timestamping.rst, changes to
SOF_TIMESTAMPING_TX_* bits apply only to newly created packets, not packets
already in the stack; this works today only because __j1939_sk_errqueue()
reads jsk->state and sk->sk_tsflags lazily when the session ends.

Any spurious errqueue event emitted before errqueue_enable_ack_ok() runs is
also silently dropped and missed by errqueue_empty_ok().  In addition,
calling setsockopt(SO_J1939_ERRQUEUE) while the TX session and its T3
rxtimer are active writes jsk->state concurrently with timer abort paths in
j1939_sk_send_loop_abort() that read jsk->state without lock_sock() or
READ_ONCE().

Calling errqueue_enable_ack_ok() before send_all_ok(), matching
test_j1939_opts.c, would avoid all three.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190025.3268=
261-1-mkl@pengutronix.de?part=3D7
