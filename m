Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109845;
	b=F7QyF4LKfEgN95X3TXFtUATxxwzA9/+cE03rV85FAzBXukFn3Lo8oiFobyXYqua/X8ea
	 /tWTAhqoQGth/5dsigBKqiXiuFg4lGoMUjeH5Mn/ed9sqvWPLvM1I0wzcu8VHGTzLrEG2
	 jA8iBEBafnr/zLvYiyO1rJLn8qq9jWwNlN/CO5S2/ZO49TxuEAc5YmlXLMAIXpBBoAP7u
	 gzdmZCo6scz/OyCTcQWuYZIZ9JivJ9RPfPoz/YliMShayWnTObmMp41Y3lMPwBbjGCQyH
	 B+bYRwTLgYnTQ17NpI6hFxGytT5QtFr374aBIRJscXQcF9DE6tKucwVECzVdUlGQqMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109845;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MwjIecZztey8Z4YVf1ZUiPiorBYmEjBhiueimVAX30E=;
	b=gGEQlWJPQHUSp9zDoj9mmwfcjc/8B1fy7K/Y717qm5RvVMzkko1VrCj/H4PVGEA+S3HF
	 RipY0nsNsu8bcCrODzGP5lhGfqa2yESoD4TRcfD9nR2nMo57btMurdKSEyYJ+QyqCYWUz
	 O6U9q2zg3m5+ZoOCex5rWF7h5Tghrf8Y2WcgcOZ9gFb9/AHPyTknegpmhS67iQ1R6wjkp
	 pwu4FQN9naJgBen7gzdl+GWGF6FjyEdw14P3mUZlWljzJZp8fSC8VaceGTUJwyEqLCPqh
	 bSmVq/KIdxA/EMe/f8VbPiGkLiogDzG2WhnYCkZ3CwjhpBpFdf2XB6Qt4TqCbpI8JSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceHTspOu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7078C606A33B;
	Thu, 24 Dec 2026 10:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceHTspOu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB44A1F008B4;
	Thu, 24 Dec 2026 10:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109845;
	bh=MwjIecZztey8Z4YVf1ZUiPiorBYmEjBhiueimVAX30E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ceHTspOu7D/kcgmxKTQrWQy810+zIFAyD5G9yA0Y3XXaDrvagddjsYBbydiSDlaL/
	 ivug9a9cqM4DCgoA0NA+aTeT3dFBogbQXJvzA135e7IhrJ45RZnHmXk4sU/72jiJdJ
	 rxq+nXTUfNIAUecmhy2HR+flgG9ieFIgvZu6YlER6oRd9skKe+oeoVX3tsSNp/cJi5
	 q02fLb+xFE645aI1iUNFh4wRvSs3ePLKn87Z2HpScKshwR6i5DrFKqf9w4hdBwOu8H
	 r/tB6CkNDBNiup4lSP0omHCXGsSDpgv0XE/Ljh41QZh996kxT8kRSNrvBs1ec0GPHr
	 KmGe4SdLNSggg==
Subject: Re: [PATCH can-next v2 13/14] selftests: can: test packet counts and
 DPO offsets in J1939 receive
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, socketcan@hartkopp.net, robin@protonic.nl,
 shuah@kernel.org, penguin-kernel@I-love.SAKURA.ne.jp,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel@pengutronix.de, kuba@kernel.org
Date: Thu, 24 Dec 2026 10:57:24 +0000
Message-ID: <179810984441.3130.17359845106408755479@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-13-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-13-e3a5f622780f@pengutronix.de>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] tp_rx_rts_short_total and tp_rx_rts_zero_total_eoma in
  tools/testing/selftests/net/can/test_j1939_multi.c are introduced as…
- [Medium] etp_rx_foreign_dpo_after_abort in
  tools/testing/selftests/net/can/test_j1939_multi.c must deliver the…
- [Low] selftests: can: missing frame length check in
  etp_rx_foreign_dpo_after_abort()
- [Low] selftests: can: duplicate ETP DPO and abort helpers in
  test_j1939_multi.c

--

selftests: can: test packet counts and DPO offsets in J1939 receive

This commit adds J1939 receive tests in which the CAN_RAW peer sends a
TP.CM_RTS or ETP.CM_DPO that the kernel must reject. They cover an RTS whose
packet count does not fit its size, a DPO for another PGN while an aborted
session is held, and DPO offsets that are too far ahead or behind.

> diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/testing/selftests/net/can/test_j1939_multi.c
> index 0e4e1bf766dda..6b2a1532e822f 100644
> --- a/tools/testing/selftests/net/can/test_j1939_multi.c
> +++ b/tools/testing/selftests/net/can/test_j1939_multi.c

[ ... ]

> @@ -1209,6 +1219,167 @@ TEST_F(j1939_multi, tp_rx_data_after_abort)
>  		TH_LOG("the socket got the aborted message");
>  }
>  

[ ... ]

> +TEST_F(j1939_multi, tp_rx_rts_short_total)
> +{

[ ... ]

> +	ASSERT_TRUE(send_tp_rts_ok(self->raw, PRIO, PGN_DATA, SA_LOCAL, SA_PEER,
> +				   TP_SIZE, TP_RTS_MIN_PKTS, TP_CTS_ALL));
> +	if (recv_kernel_cm_ok(self->raw, TP_CM, TP_CMD_CTS, &frame,
> +			      J1939_RECV_TIMEOUT_MS))
> +		ASSERT_TRUE(send_tp_dt_burst_ok(self->raw, SA_LOCAL, SA_PEER,
> +						TP_FIRST_PKT,
> +						frame.data[TP_CTS_PKTS_OFF],
> +						payload, sizeof(payload)));
> +
> +	EXPECT_TRUE(recv_none_ok(self->j1939))
> +		TH_LOG("socket got a %d byte message from %d packets",
> +		       TP_SIZE, TP_RTS_MIN_PKTS);
> +}

[ ... ]

> +TEST_F(j1939_multi, tp_rx_rts_zero_total_eoma)
> +{

[ ... ]

> +	ASSERT_TRUE(send_tp_rts_ok(self->raw, PRIO, PGN_DATA, SA_LOCAL, SA_PEER,
> +				   TP_SIZE, 0, TP_CTS_ALL));
> +
> +	cm_dat_init(dat, TP_CMD_EOMA);
> +	put_le16(&dat[TP_EOMA_SIZE_OFF], TP_SIZE);
> +	dat[TP_EOMA_PKTS_OFF] = 0;
> +	ASSERT_TRUE(send_cm_frame_ok(self->raw, PRIO, TP_CM, SA_PEER, SA_LOCAL,
> +				     dat, PGN_DATA));
> +
> +	EXPECT_TRUE(recv_none_ok(self->j1939))
> +		TH_LOG("socket got a message although no data arrived");
> +}

[Severity: Medium]
Do tp_rx_rts_short_total and tp_rx_rts_zero_total_eoma in
test_j1939_multi.c verify that the kernel rejects the RTS? The commit message
describes these as frames "the kernel must reject", but both tests only
assert that the J1939 socket stays silent for 300 ms in recv_none_ok().

It looks like both would still pass if this check were removed:

net/can/j1939/transport.c:j1939_xtp_rx_rts_session_new() {
    ...
		else if (dat[3] != (len + 6) / 7)
			abort = J1939_XTP_ABORT_OTHER;
    ...
	session->pkt.total = (len + 6) / 7;
	session->pkt.block = 0xff;
	if (skcb.addr.type != J1939_ETP)
		session->pkt.block = min(dat[3], dat[4]);
    ...
}

The total always comes from the message size, so without the check:

- tp_rx_rts_short_total gets pkt.total = 43 and pkt.block = 2. The CTS asks
  for 2 packets, the test sends 2, and the session stays incomplete.

- tp_rx_rts_zero_total_eoma gets pkt.total = 43 and pkt.block = 0. The EOMA
  is ignored in j1939_xtp_rx_eoma_one() because pkt.rx < pkt.total.

The tests would also pass if the kernel ignored the RTS or sent the wrong
abort reason. In tp_rx_rts_short_total, anything other than a CTS just skips
the DT burst, and tp_rx_rts_zero_total_eoma never reads the raw socket.

That seems to leave the abort added by "can: j1939: transport: abort a TP
receive session with a wrong packet count" untested.

Could both tests require a TP_CMD_ABORT on TP_CM for PGN_DATA with reason 250
after the bad RTS, and keep the no-delivery check as well?

[ ... ]

> +TEST_F(j1939_multi, etp_rx_foreign_dpo_after_abort)
> +{
> +	struct can_frame frame;
> +	bool got_abort;
> +
> +	ASSERT_TRUE(etp_rx_start_session_ok(&self->j1939, self->raw,
> +					    self->ifindex, &frame));
> +
> +	ASSERT_TRUE(send_dpo_past_end_ok(self->raw));
> +	ASSERT_TRUE(recv_kernel_cm_ok(self->raw, ETP_CM, TP_CMD_ABORT, &frame,
> +				      J1939_RECV_TIMEOUT_MS))
> +		TH_LOG("no ETP abort from the kernel after the bad DPO");
> +
> +	ASSERT_TRUE(send_etp_dpo_ok(self->raw, PGN_FOREIGN, 1, 0));

[Severity: Low]
This isn't a bug, but could the existing code in test_j1939_multi.c use
send_etp_dpo_ok() and recv_etp_abort_reason_ok() too, instead of keeping
its own copies?

The ETP.CM_DPO frame is already built by hand in two places earlier in
this file:

- etp_rx_serve_cts_ok(), which is equivalent to
  send_etp_dpo_ok(raw, PGN_DATA, cts_pkts, next - 1)

- send_dpo_past_end_ok(), which is equivalent to
  send_etp_dpo_ok(raw, PGN_DATA, 1, J1939_NUM_PKTS(ETP_SIZE))

Both send through peer_send_cm_ok(), which ends up in the same
send_cm_frame_ok() call with PGN_DATA.

Similarly, etp_rx_dpo_offset_too_big() open-codes the abort reception
and the ABORT_REASON_BAD_EDPO_OFFSET check that
recv_etp_abort_reason_ok() now provides.

That leaves three copies of the DPO construction and two of the abort
reason check, so a later change to the frame layout or to the error
reporting has to be made in each of them.

Would it work to define send_etp_dpo_ok() above etp_rx_serve_cts_ok()
and recv_etp_abort_reason_ok() above etp_rx_dpo_offset_too_big(), and
convert those callers?

[Severity: Medium]
Can etp_rx_foreign_dpo_after_abort in test_j1939_multi.c fail on a correct
kernel if the test process is delayed here?

The PGN_FOREIGN DPO has to arrive while the aborted session is still held.
That hold lasts 500 ms and starts before the first abort is sent:

net/can/j1939/transport.c:j1939_session_cancel() {
    ...
		j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);
		__j1939_session_cancel(session, err);
    ...
}

The test then has to wake up, receive that abort and send the second DPO
within the same 500 ms, but the elapsed time is not bounded or checked.

If it takes longer, for example on a loaded host or a slow VM:

j1939_tp_rxtimer()
    session->state == J1939_SESSION_WAITING_ABORT
    j1939_session_deactivate()

j1939_xtp_rx_dpo()
    j1939_session_get_by_addr() returns NULL
    logs "no connection found" and returns without an abort

The test would then report this as a kernel failure at
ASSERT_TRUE(got_abort).

Would it work to send both DPOs back to back before reading the aborts? The
loop below already skips aborts for PGN_DATA. Alternatively, could the test
measure the elapsed time and retry or skip once it reaches
KERNEL_ABORT_HOLD_MS?

> +
> +	/* skip aborts for PGN_DATA, from this or an earlier session */
> +	do {
> +		got_abort = recv_cm_cmd_ok(self->raw, J1939_PF(ETP_CM), SA_PEER,
> +					   SA_LOCAL, &frame,
> +					   J1939_RECV_TIMEOUT_MS, TP_CMD_ABORT);
> +	} while (got_abort &&
> +		 get_le24(&frame.data[J1939_CM_PGN_OFF]) != PGN_FOREIGN);
> +	ASSERT_TRUE(got_abort)
> +		TH_LOG("no abort for the DPO with the other PGN");

[Severity: Low]
Should etp_rx_foreign_dpo_after_abort() also check frame.len before it
looks at the abort?

The other control frames in test_j1939_multi.c are received through
recv_kernel_cm_ok(), which requires a full 8 byte frame:

	return frame->len == CAN_MAX_DLEN &&
	       get_le24(&frame->data[J1939_CM_PGN_OFF]) == PGN_DATA;

That helper hardcodes PGN_DATA, so this test calls recv_cm_cmd_ok()
directly. recv_cm_cmd_ok() in j1939_helpers.c only compares the command
byte and never looks at frame->len.

The loop then reads the PGN from bytes 5-7, and the final check reads
the reason from byte 1, without knowing that the frame really carried
those bytes. If the kernel sent this abort with a short length, the test
would not report it as malformed, while the other tests in this file
would.

Would it make sense to add something like this after the
ASSERT_TRUE(got_abort) check?

	EXPECT_EQ(frame.len, CAN_MAX_DLEN);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f%40pengutronix.de
