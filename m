Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109844;
	b=so2c5ZveDKcCJyD9AQ0qX7VzhgUaGE0/dDFj5zXo2Mu6AYaGivMsL7fvyZCNKWXPt8XC
	 QYeVMrNh302mRl0RMDsrA4eUtMHIdR855yOlRef3VMCGH6g2Svo+WGftEMdF14ULuvx38
	 xroiqXVv0TEC6VEGuVl4AK6zRyCjguxtlzYfzaBs7TAGFxYqhEHLXlOk/z2pbwnCcB1IL
	 jZvVdHtFDutWjnVx/vjyFMyql/9a7oKUSr4NC+mCV/NbrnzRVyet1y+3qc7dzp/j8mUTn
	 6UW23lzCGEE1yfijgDOn/UOJ4ByycPM+wtwiZvGt+w2RGRnkuP7pqn33BOeTcNaQjQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109844;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cikQLznJ2wOXgFZP/j8WkaFdZkUl48FLMcu/QfcUndg=;
	b=l3pvM8BMmKFwKcCUL1MjqiDUtvy4xkZPy5w7ZJLybdpXYqVYfGs7ZaWi8fXa8YcNf+fU
	 iN21u6IiQNnWLI7mrnsRCdMljOs8vJlzTEeH3Ne3wNBYyQosM8LgcHGmPT2tm2EnWbgpB
	 hMesmYpS9Z50BVQlO4y3icmAbZUb7kFtlcVg7fYbzWu7O5eSxUhRy8jxZJJM2VGC1LnNq
	 2Mehp74zO/t6/AL32GH04edMvnbm3DUiMGsvcjE0SWMyu2h5k9p5GYJKzZ0D+ytvP0XDm
	 BLFojaTWBV5iol01eul33L+y0cr1rl0w2Lhx+bwKsqt7njAqJXWiR8ybdBbr/86G8ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2IqGlj4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9123E606A321;
	Thu, 24 Dec 2026 10:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2IqGlj4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7E971F000DA;
	Thu, 24 Dec 2026 10:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109844;
	bh=cikQLznJ2wOXgFZP/j8WkaFdZkUl48FLMcu/QfcUndg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=D2IqGlj4B3gQ5zf+ZLDIldfj6ChqMmC0j0G2PCqihqo//IqgHgeK2cIAu3YtuMZMO
	 94Yka6Zk2+ViPsjLCbupxSSOSr28Rxvgx+5Cy/IZCU8ce9cloAGy+6zzmg+PqdVzIN
	 21MJHPySaST5QN3Ck7ckRNakP0JrvdHmQFCWkvMtTDOX/t4p6shrsD8qYLy0bIHWRu
	 f2Fef9HEZQl3w6i/r22l0E49yLwkJP7N89VsJ8DabuCZ9llKVLJ+v+ZltI7ifV5glq
	 MWZ7OYKzHvmJnwAc0WoQiijcGRBvkwNsb14sFxAx3LFW18BaVVR2SQZCcOXQ55I24D
	 CfeRCwXOV+gqw==
Subject: Re: [PATCH can-next v2 11/14] selftests: can: test bad and late
 frames in J1939 receive sessions
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, socketcan@hartkopp.net, robin@protonic.nl,
 shuah@kernel.org, penguin-kernel@I-love.SAKURA.ne.jp,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel@pengutronix.de, kuba@kernel.org
Date: Thu, 24 Dec 2026 10:57:23 +0000
Message-ID: <179810984332.3130.4126701382037727483@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-11-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-11-e3a5f622780f@pengutronix.de>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] tp_rx_data_after_abort
  (tools/testing/selftests/net/can/test_j1939_multi.c) does not detect a…
- [Low] tp_rx_bad_dt_after_abort, etp_rx_bad_dpo_after_abort and
  tp_rx_data_after_abort…
- [Low] tp_rx_bad_dt_after_abort, etp_rx_bad_dpo_after_abort and
  tp_rx_data_after_abort…
- [Low] tp_rx_data_after_abort
  (tools/testing/selftests/net/can/test_j1939_multi.c) checks that the…
- [Low] The new receive tests in
  tools/testing/selftests/net/can/test_j1939_multi.c end the kernel's…
- [Low] selftests: can: unsynchronized send_abort_ok() races with socket
  close

--

selftests: can: test bad and late frames in J1939 receive sessions

This commit adds J1939 selftests in which a CAN_RAW peer sends frames that
the kernel must reject or ignore in a receive session. They cover a bad ETP
DPO offset, an EOMA without data, and bad or late frames that arrive after
the kernel has aborted the session.

> diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/testing/selftests/net/can/test_j1939_multi.c
> index ad1085472cbbd..979d66a772596 100644
> --- a/tools/testing/selftests/net/can/test_j1939_multi.c
> +++ b/tools/testing/selftests/net/can/test_j1939_multi.c

[ ... ]

> @@ -958,6 +979,197 @@ TEST_F(j1939_multi, tp_rx_abort_from_raw)

[ ... ]

> +TEST_F(j1939_multi, etp_rx_eoma_without_data)
> +{

[ ... ]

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
Is this abort guaranteed to reach the J1939 stack before the teardown of
etp_rx_eoma_without_data (test_j1939_multi.c) closes the J1939 socket?

send_abort_ok() only does a write() on the raw socket. The frame then
passes through netif_rx(), can-gw and a second netif_rx() on CANIF
before j1939_can_recv() sees it. If NET_RX_SOFTIRQ is deferred, for
example to ksoftirqd or on PREEMPT_RT, write() can return before that.
RPS on CANIF can have the same effect, as j1939_lib.sh turns it off only
on CANIF_RAW.

FIXTURE_TEARDOWN(j1939_multi) closes self->j1939 right after the test
body returns:

j1939_sk_release()
   j1939_local_ecu_put()
      SA_LOCAL is no longer a local address
   j1939_netdev_stop()
      __j1939_rx_release()
         j1939_can_rx_unregister()

Nothing in this path cancels an active receive session. The wait in
j1939_sk_release() does not help either, because a receive session has
no session->sk.

If close() wins the race, the peer abort is dropped and the session
stays active. j1939_tp_rxtimer() then sends its timeout abort up to
1250 ms after the CTS, which is what the comment above this line wants
to prevent. In a following test, recv_kernel_cm_ok() can fail on the
unexpected command byte, or a check that expects no TP.CM frame can see
this abort. The result would be a rare failure in an unrelated test.

tp_rx_bad_dt_after_abort and etp_rx_bad_dpo_after_abort end in the same
way.

Could these tests wait until the kernel has processed the abort before
the socket is closed? One option may be to enable SO_J1939_ERRQUEUE with
SOF_TIMESTAMPING_RX_SOFTWARE and wait for J1939_ERRQUEUE_RX_ABORT. If
the abort moves into the fixture teardown, it would need the same wait
before close().

[Severity: Low]
Should this cleanup live in FIXTURE_TEARDOWN(j1939_multi) in
test_j1939_multi.c instead of at the end of the test body?

If an ASSERT fails after the RTS was sent, send_abort_ok() is skipped and
the teardown only closes the sockets:

FIXTURE_TEARDOWN(j1939_multi)
{
	if (self->j1939 >= 0)
		close(self->j1939);
	if (self->raw >= 0)
		close(self->raw);
}

Closing the sockets does not end an active receive session, so
j1939_tp_rxtimer() can still send its timeout abort up to 1250 ms later. A
following test can then receive that abort on its raw socket.

For example, tp_rx_start_session_ok() returns false at once when the CTS
asks for an unexpected packet count. The ASSERT_TRUE() in the caller then
leaves the test with the session still active.

The same pattern is used in tp_rx_bad_dt_after_abort and
etp_rx_bad_dpo_after_abort. Would sending the TP and ETP aborts from the
teardown cover both the success and the failure paths?

[ ... ]

> +TEST_F(j1939_multi, tp_rx_bad_dt_after_abort)
> +{

[ ... ]

> +	/* a DT whose sequence number is past the last packet */
> +	dat[J1939_DT_SEQ_OFF] = J1939_NUM_PKTS(TP_SIZE) + 1;
> +	ASSERT_TRUE(send_raw8_ok(self->raw, PRIO, TP_DT, SA_LOCAL, SA_PEER,
> +				 dat));
> +	ASSERT_TRUE(recv_kernel_cm_ok(self->raw, TP_CM, TP_CMD_ABORT, &frame,
> +				      J1939_RECV_TIMEOUT_MS))
> +		TH_LOG("no abort from the kernel after the bad DT");

[Severity: Low]
Can this assertion in tp_rx_bad_dt_after_abort (test_j1939_multi.c) pass
when the kernel did not reject the bad DT?

recv_kernel_cm_ok() checks the control byte, the frame length and the PGN,
but not frame.data[TP_ABORT_REASON_OFF]. J1939_RECV_TIMEOUT_MS is 2000 ms,
which is longer than the kernel's own receive timeouts:

  - 1250 ms after the CTS, armed in j1939_session_tx_cts()
  - 750 ms after an accepted DPO, armed in j1939_xtp_rx_dpo_one()

If the kernel silently ignored the bad DT, j1939_tp_rxtimer() would still
send an abort with reason 3 (timeout) inside that window, and the assertion
would pass.

The same applies to the first abort check in etp_rx_bad_dpo_after_abort and
in tp_rx_data_after_abort. For ETP, etp_rx_dpo_offset_too_big already checks
for reason 12, but no test in this file checks that the bad TP DT itself
caused the abort.

Could the TP tests check that the reason is not ABORT_REASON_TIMEOUT, and
the ETP test expect ABORT_REASON_BAD_EDPO_OFFSET?

> +
> +	/* the same DT again, while the kernel holds the aborted session */
> +	ASSERT_TRUE(send_raw8_ok(self->raw, PRIO, TP_DT, SA_LOCAL, SA_PEER,
> +				 dat));

[Severity: Low]
What ensures that the kernel still holds the aborted session when this
second DT is sent in tp_rx_bad_dt_after_abort (test_j1939_multi.c)?

j1939_session_cancel() arms the hold timer before it sends the abort:

	j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);
	__j1939_session_cancel(session, err);

J1939_XTP_ABORT_TIMEOUT_MS is 500. If the test process is delayed for longer
than that between the abort and this send, j1939_tp_rxtimer() has already
deactivated the session.

The DT is then dropped because no session exists, the new RTS works as
usual, and all assertions pass without testing the aborted-session state.

The second DPO in etp_rx_bad_dpo_after_abort and the DT burst in
tp_rx_data_after_abort rely on the same timing.

Would it make sense to take a CLOCK_MONOTONIC timestamp before the first bad
frame, and retry or skip if the follow-up was sent too late?

[ ... ]

> +TEST_F(j1939_multi, tp_rx_data_after_abort)
> +{

[ ... ]

> +	/* every packet of the message, while the kernel holds the session */
> +	ASSERT_TRUE(send_tp_dt_burst_ok(self->raw, SA_LOCAL, SA_PEER,
> +					TP_FIRST_PKT, num_pkts, payload,
> +					sizeof(payload)));
> +
> +	EXPECT_FALSE(recv_for_peer_ok(self->raw, J1939_PF(TP_CM), SA_PEER,
> +				      SA_LOCAL, &frame,
> +				      J1939_NEG_RECV_TIMEOUT_MS))
> +		TH_LOG("the kernel sent a frame for the aborted session");

[Severity: Low]
Could a socket error be counted as silence by this EXPECT_FALSE() in
tp_rx_data_after_abort (test_j1939_multi.c)?

recv_for_peer_ok() returns the result of recv_match_ok() in j1939_helpers.c,
which is false for a timeout but also for a poll() or recv() failure:

		if (poll(&pfd, 1, remaining) <= 0)
			return false;
		if (recv(raw, frame, sizeof(*frame), 0) < 0)
			return false;

If the peer interface goes down after the DT burst, raw_notify() sets
ENETDOWN on the CAN_RAW socket. The wait then ends at once and the check
passes.

recv_none_ok() accepts only a real poll() timeout. Can this check make the
same distinction?

> +	EXPECT_TRUE(recv_none_ok(self->j1939))
> +		TH_LOG("the socket got the aborted message");
> +}

[Severity: Medium]
Would tp_rx_data_after_abort (test_j1939_multi.c) notice a kernel that
accepts DT frames for an aborted session?

>From reading the code, the test still passes if this check is removed from
j1939_xtp_rx_dat_one() in net/can/j1939/transport.c:

	if (j1939_session_aborted(session))
		goto out_unlock;

The sequence would then be:

j1939_xtp_rx_dat_one()
   copies the whole burst into the aborted session
   j1939_session_txtimer_start(session, 0)

j1939_tp_txtimer()
   j1939_session_aborted(session) is true
   goto out_unlock, no EOMA is sent

Without an EOMA there is no TP.CM frame and no delivery, and those are the
only two things the test checks.

tp_rx_bad_dt_after_abort and etp_rx_bad_dpo_after_abort do not seem to depend
on the per-handler checks either. A second bad DT or DPO would only reach
j1939_session_cancel(), which leaves the timers alone and sends nothing when
the session is no longer active.

So the DT and DPO handler checks added by commit 5a28a23bd0e2 ("can: j1939:
transport: ignore frames for an aborted session") appear to be untested.

Could a test send an EOMA with a local source address after the burst, or
send the remaining DT frames of a BAM session that timed out? Those are the
failures which that commit describes.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f%40pengutronix.de
