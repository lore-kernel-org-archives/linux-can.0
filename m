Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974053;
	b=WOCXBAFUNU7zwiEVIaLXZDTjTG2BmJv264UpeOCNAve2ftu+cpdtW9zcB/+KGs8poN5o
	 1j2Ls2MqkKGzt8KCFCOcGQcLWyF4s4Jv/KIaK6lIvjU0L7R2bWLmUKjxOwFBjwc5aBNFy
	 TrD7jGGChzvTYYXAR0FMnOMaznuvT+M5zr5Vt81oI76bbH1PQqjvzIrlbNlxcf9ntBq8o
	 ZQ1nrWgmyY4TV3QNjpuVrARzcxQzSiVUcpi8XxFLm88LDgjcTIboRSPQFBLysNUy0NQAz
	 L8OGCKk09KAQYoGxU/VKhw4fvNSLfxf/J6N3NeK7u4HiNwHJpUk/oaPxP3M9zANkqzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974053;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YI+PLdcMSFHkAdyV+HJL0bP/VUYXVmNSdP2L1lPic/g=;
	b=yvV28qPT/EfltCFYnSaOKTDttKoS4NZ/lILNVzy3Wv8wLgd+Pmokv5r8xy69qcHrMqxq
	 lKltCTyh+9eG9Gvp/PJLGnQDisyZqs01MM+kkFUhpMSvUZR8IO6n0bK2MJ5wzAmILrySw
	 qLkibyS9HtncKAt1F0/jr2IVyy1AXlRefdaeGiCWGr6nl30lYhh/74jdm7OS9JtwrY4vi
	 PuSoKaJK9rH1BN6AGQrDB/aaPCfCYvDZTt2AeYKdbR0rJhBBnmN+lU1NcgJB8J1foQQS4
	 eCWj8+Fkdlv1tf0uDW3c1Ao8SYaxPujUfpqRxfp2Xhe0l+hN4EajYuVE2F+JDWYFl5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oab81v62;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C13606A31A
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 21:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oab81v62
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF8B61F000D9;
	Tue, 22 Dec 2026 21:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974053;
	bh=YI+PLdcMSFHkAdyV+HJL0bP/VUYXVmNSdP2L1lPic/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oab81v62Q9GwZ5Q7ngj6T5wwkKKAYHMqWLpiqkhAtsTqHhTS+NkmUc05bp8c0PJQu
	 3iFWEvh6jXKRfNcB9iYWskbd+ZUxQ6/Uty2Id2tfEa0X5niMBQjHEYRoud9pRMlRhy
	 3Vz7X8gsUIDoKcZtGPYEADw+YaHa3pEtP3DnCjPevPp5HYHGqsHniJKAPxlX9JZlUh
	 5Bp+XWCsUNmqM0KMHP5wcr3H/D4MCLAu1y2h2k3f2F6OpybCorOuuUjlrI1cp8o/k6
	 w+HuDx2KKLdmrT9Nq/gZ+i9YYMi82u3NcAj1BTpN6hK6LVgIMYFFxCTaIONszZY0iw
	 eN8UJ5UU1UPbw==
Message-ID: <sashiko-outbox-285019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v2 11/14] selftests: can: test bad and late
 frames in J1939 receive sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleksij Rempel" <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-11-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
 <20261222-ore-j1939-rx-fixes-2026-12-13-v2-11-e3a5f622780f@pengutronix.de>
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
Date: Tue, 22 Dec 2026 21:14:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: can: unsynchronized send_abort_ok() races with socket
  close
--

commit 550b84d9ed204f26784ba0f2efba0f915c6a568a
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: test bad and late frames in J1939 receive sessions

This commit adds five J1939 receive-session test cases to
test_j1939_multi.c covering malformed ETP DPO offsets, early EOMA
frames, and bad or late frames arriving after a session abort.

> diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/t=
esting/selftests/net/can/test_j1939_multi.c
> index ad1085472cbbd..979d66a772596 100644
> --- a/tools/testing/selftests/net/can/test_j1939_multi.c
> +++ b/tools/testing/selftests/net/can/test_j1939_multi.c

[ ... ]

> @@ -958,6 +979,197 @@ TEST_F(j1939_multi, tp_rx_abort_from_raw)

[ ... ]

> +TEST_F(j1939_multi, etp_rx_eoma_without_data)
> +{
> +	uint8_t dat[CAN_MAX_DLEN];
> +	struct can_frame frame;
> +
> +	ASSERT_TRUE(etp_rx_start_session_ok(&self->j1939, self->raw,
> +					    self->ifindex, &frame));
> +
> +	cm_dat_init(dat, ETP_CMD_EOMA);
> +	put_le32(&dat[ETP_EOMA_SIZE_OFF], ETP_SIZE);
> +	ASSERT_TRUE(send_cm_frame_ok(self->raw, PRIO, ETP_CM, SA_PEER,
> +				     SA_LOCAL, dat, PGN_DATA));
> +
> +	EXPECT_TRUE(recv_none_ok(self->j1939))
> +		TH_LOG("socket got a message although no data arrived");
> +
> +	/*
> +	 * End the open session, so that its timeout abort does not reach the
> +	 * next test.
> +	 */
> +	ASSERT_TRUE(send_abort_ok(self->raw, ETP_CM, ABORT_REASON_BUSY));
> +}

[Severity: Low]
Can close(self->j1939) in FIXTURE_TEARDOWN(j1939_multi) beat the abort frame
sent by send_abort_ok()?

send_abort_ok() delivers the abort frame across vcan and can-gw
asynchronously via netif_rx().  If softirq delivery onto CANIF is deferred
(such as under PREEMPT_RT or ksoftirqd load), close(self->j1939) unregisters
CAN RX before the abort arrives without cancelling active RX sessions:

test process                        ksoftirqd / NET_RX_SOFTIRQ
send_abort_ok()
  write(self->raw, ...)
    ... -> netif_rx()
FIXTURE_TEARDOWN()
  close(self->j1939)
    j1939_sk_release()
      j1939_local_ecu_put()
      j1939_netdev_stop()
        j1939_can_rx_unregister()
                                    can_can_gw_rcv()
                                      ... -> netif_rx()  <-- abort dropped
... 1250 ms later ...
j1939_tp_rxtimer()
  j1939_xtp_tx_abort()              <-- unsolicited abort to next test

The orphaned session then stays active on the detached j1939_priv until its
1250 ms T2 timer fires and sends an unsolicited abort onto the bus, causing
flaky failures in subsequent tests.  tp_rx_bad_dt_after_abort() and
etp_rx_bad_dpo_after_abort() end the same way.

Enabling SO_J1939_ERRQUEUE with SOF_TIMESTAMPING_RX_SOFTWARE and waiting for
the J1939_ERRQUEUE_RX_ABORT event before closing self->j1939 would
synchronize session teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ore-j1939-=
rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de?part=3D11
