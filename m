Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109846;
	b=O4/6DqM95CMrE61awJjdaMZtIwPQQCLssYfl/eMZo/2T7BsD6xE/HQYIoglHwNhcZfZP
	 pn/gFvzRkd9olLTX4R2lG5rRylBME5HCJS9Vz7nAFKmd2r1mU9GvGMn9kLJ9jvDGUqOtb
	 om3sKg6BHwIPmKsecCwWWLh++EtfSrKgMM+hDQ+AaMKFg7oxPIzYo/KUqeZnDS8c8RGtE
	 cLGK6z3Wa3CFe+G92quJcGe8/vQk9qFBRupbhiRia+Ogwh3FsNSKXLKRG44OHX6NRegjf
	 Uqi7iCNShF26a9I1i+Y+0yhTyxxpgeEyDb/rY490OiqviaOGqVXccMC/mGOIol1Pdqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109846;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=udDz9nE2Y86Bpovq0j9KG2jDzk0VCUnJZzxaEXtZwCg=;
	b=3yNfyCu/MF6Mv+HAgtiDivRNsGx3o7JIXfsx08hS6aJn2y4lGGA3ZbLbQiMdWtyA8nhX
	 aWWT65+DYCulCKNW9yQuVLfDba/UJ6MbTngmW5QoB3jEPCzHGllBVnQ4Ks6MHssmLyuIN
	 ryR7XBQ9nBgK1uGDkNo2/7mzDRmtxs2dtP/0BeLBoPJcP7aqOAyme8ZTbwyPAW5ZpPFhD
	 360SEVuicRhfMF55gLiw2QcxfcKI/TR8Gzv4TE50kXSAHUB+1GfGBH8XYJWDLkf09+1Eg
	 RbXRo4fFRV1a4sVM8W7cZAS72XSGkDRHJ8eDplMzegfZ/oVi4G/W1U84+nqxT/xaYgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RagAC7bG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7583606A320;
	Thu, 24 Dec 2026 10:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RagAC7bG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC4E1F000E4;
	Thu, 24 Dec 2026 10:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109846;
	bh=udDz9nE2Y86Bpovq0j9KG2jDzk0VCUnJZzxaEXtZwCg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RagAC7bGSqp78gaSFFzHo3TwU+w3XmEHW47pCjntNnb3VxLqTG4EVODgyuChhpI5M
	 OukbuTz1scuZ9pNPC+5p95pshc85iCpfigzC2lyhkDQf0vZz4Y7fY4WFkdNay2pvC9
	 VoJg0TfHE4qjq3nN2FuaTGPxI4TwxQIQ0qX1yj4XAmhhIOju2/Wv3ev1yuV70+0rBG
	 PRnRTR0ezojHoTJYW1tY8zzXdS4r02ZSPoS89tzZQUcUXn4PY2u8drkEvSjLrHg5wN
	 tGpp36gh8iZDr8/ktlXFc3bPza/FgPj7TQEC4fMr8io7thFgcEEgEFsnaXeczzs/37
	 md80SxVSPGkkg==
Subject: Re: [PATCH can-next v2 14/14] selftests: can: test the J1939 transmit
 session queue
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, socketcan@hartkopp.net, robin@protonic.nl,
 shuah@kernel.org, penguin-kernel@I-love.SAKURA.ne.jp,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel@pengutronix.de, kuba@kernel.org
Date: Thu, 24 Dec 2026 10:57:25 +0000
Message-ID: <179810984548.3130.2511105276113651623@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-14-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-14-e3a5f622780f@pengutronix.de>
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

- [Medium] tp_tx_queue_one_socket in
  tools/testing/selftests/net/can/test_j1939_multi.c states that the…
- [Low] The comment on recv_tx_rts_ok() in
  tools/testing/selftests/net/can/test_j1939_multi.c says an earlier…
- [Low] recv_tx_rts_ok() in
  tools/testing/selftests/net/can/test_j1939_multi.c accepts a frame as…
- [Low] tp_tx_two_sockets_parallel in
  tools/testing/selftests/net/can/test_j1939_multi.c waits up to…
- [Low] selftests: can: tp_tx_two_sockets_parallel() leaves SA_LOCAL2
  session open
- [Low] selftests: can: new TX helpers duplicate existing
  test_j1939_multi.c helpers

--

selftests: can: test the J1939 transmit session queue

This commit adds three J1939 selftests for a message that is sent while a
transmit session is still open. They cover two messages queued on one socket,
two sockets with different source addresses, and two sockets with the same
addresses, where the second send must fail with EBUSY.

> diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/testing/selftests/net/can/test_j1939_multi.c
> index 6b2a1532e822f..c54bece1a2d35 100644
> --- a/tools/testing/selftests/net/can/test_j1939_multi.c
> +++ b/tools/testing/selftests/net/can/test_j1939_multi.c

[ ... ]

> @@ -1380,6 +1384,207 @@ TEST_F(j1939_multi, etp_rx_dpo_offset_behind)
>  					     ABORT_REASON_BAD_EDPO_OFFSET));
>  }
>  

[ ... ]

> +/*
> + * Wait up to timeout_ms for the TP.CM_RTS of a transmit session from sa to
> + * the peer, and skip other TP control frames on the way. An earlier test
> + * can leave a receive session behind, and its abort comes later.
> + */

[Severity: Low]
Is skipping the late abort in recv_tx_rts_ok() (test_j1939_multi.c) enough to
isolate these tests from a leftover receive session?

The helper only hides the abort from the CAN_RAW peer. The kernel also
receives the loopback of that frame, which goes from SA_LOCAL to SA_PEER with
PGN_DATA. Since the new test has bound SA_LOCAL, the abort is applied to the
new transmit session with the same addresses, type and PGN:

j1939_tp_rxtimer()                      leftover receive session times out
  j1939_session_cancel()                sends the abort

j1939_tp_cmd_recv()                     loopback of the abort
  j1939_xtp_rx_abort(priv, skb, true)
    j1939_xtp_rx_abort_one()            matches the new transmit session
      j1939_sk_queue_activate_next()

In tp_tx_queue_one_socket this would end the first session and start the
queued one. The first negative check would then fail with "RTS for the second
message while the first session waits for its CTS", although the queue behaved
correctly.

In tp_tx_two_sockets_parallel and tp_tx_same_addresses_busy the first session
would disappear, so the serve and ACK checks would fail.

This needs an active TP receive session for PGN_DATA to be left over, for
example when an earlier test stops at an ASSERT with its session open. The
earlier tests that were checked do not leave one behind when they pass.

Would a separate source address or PGN for these tests, or ending leftover
sessions first, isolate them?

> +static bool recv_tx_rts_ok(int raw, uint8_t sa, struct can_frame *frame,
> +			   int timeout_ms)
> +{

[ ... ]

> +		if (!recv_for_peer_ok(raw, J1939_PF(TP_CM), SA_PEER, sa, frame,
> +				      left))
> +			return false;
> +		if (frame->data[J1939_CM_CMD_OFF] == TP_CMD_RTS)
> +			return true;

[Severity: Low]
Should recv_tx_rts_ok() (test_j1939_multi.c) also check the frame length and
the embedded PGN before it accepts the RTS?

match_peer_dest() compares only the PF, destination and source fields of the
CAN identifier, and this helper adds only the control byte. The existing
recv_kernel_cm_ok() in the same file also checks:

	return frame->len == CAN_MAX_DLEN &&
	       get_le24(&frame->data[J1939_CM_PGN_OFF]) == PGN_DATA;

In tp_tx_two_sockets_parallel this RTS is the only check on the second
session, so an RTS from SA_LOCAL2 with a wrong length, PGN or size would still
satisfy the test.

tp_tx_to_raw already validates the contents of an RTS built by the same kernel
function, so the gap is small. Could the helper keep skipping other control
frames, but require CAN_MAX_DLEN and PGN_DATA on the RTS it accepts?

> +	}
> +}

[ ... ]

> +TEST_F(j1939_multi, tp_tx_queue_one_socket)
> +{

[ ... ]

> +	EXPECT_FALSE(recv_tx_rts_ok(self->raw, SA_LOCAL, &frame,
> +				    J1939_NEG_RECV_TIMEOUT_MS))
> +		TH_LOG("RTS for the second message before the EOMA of the first");
> +	ASSERT_TRUE(tp_tx_send_eoma_ok(self->raw));
> +	ASSERT_TRUE(recv_tx_rts_ok(self->raw, SA_LOCAL, &frame,
> +				   J1939_RECV_TIMEOUT_MS))
> +		TH_LOG("no RTS for the second message");

[Severity: Medium]
Can tp_tx_queue_one_socket (test_j1939_multi.c) pass even if the kernel
ignores the EOMA of the first session?

The echo of the last DT frame arms a 1250 ms timer in j1939_xtp_rx_dat_one().
After the silence check, about 950 ms of it remain when the EOMA is sent. If
the EOMA had no effect, the timeout would start the queued session anyway:

j1939_tp_rxtimer()
  j1939_session_cancel(session, J1939_XTP_ABORT_TIMEOUT)

j1939_xtp_rx_abort_one()                echo of the abort
  j1939_sk_queue_activate_next()        next session starts 10 to 25 ms later

The second RTS would then arrive about one second after the EOMA, inside the
2000 ms of J1939_RECV_TIMEOUT_MS. recv_tx_rts_ok() skips the abort frame that
would show the failure, so the ASSERT passes.

The two sibling tests prove completion with errqueue_enable_ack_ok() and
errqueue_read_ack_ok(), but this one does not.

Could this test check the TX-completion ACK of the first message, fail on an
abort from SA_LOCAL, or bound the RTS wait below the remaining session
timeout?

> +	EXPECT_TRUE(tp_tx_serve_ok(self->raw, second))
> +		TH_LOG("the second message did not go out");
> +}

[ ... ]

> +TEST_F(j1939_multi, tp_tx_two_sockets_parallel)
> +{

[ ... ]

> +	ASSERT_TRUE(send_all_ok(other, payload, sizeof(payload)))
> +		TH_LOG("send on the second socket failed");
> +	EXPECT_TRUE(recv_tx_rts_ok(self->raw, SA_LOCAL2, &frame,
> +				   J1939_RECV_TIMEOUT_MS))
> +		TH_LOG("no RTS from the second socket while the first session runs");

[Severity: Low]
Does tp_tx_two_sockets_parallel (test_j1939_multi.c) leave the
SA_LOCAL2 session open when it calls close(other)?

The test receives the RTS of the second session, but then serves only
the session from SA_LOCAL. The SA_LOCAL2 session never gets a CTS or an
abort from the peer, so it still holds a pending skb on the socket and
close(other) has to wait for the session timeout:

j1939_sk_release()                  waits until skb_pending is 0

j1939_tp_rxtimer()                  1250 ms timer expires
  netdev_alert()                    "rx timeout, send abort"
  j1939_session_cancel()            sends the abort

j1939_xtp_rx_abort_one()            loopback of the abort
  ...
    __j1939_session_drop()
      j1939_sock_pending_del()      close(other) can continue

So every passing run stalls in close() for the rest of the 1250 ms and
leaves a KERN_ALERT message in dmesg. That slows down the suite and can
trip CI runners that watch the kernel log, although nothing is wrong.

Other tests in this file abort their open session before cleanup. Could
this one do the same for SA_LOCAL2, or serve that session to the end?
Serving it would also show that the second session can complete, but
tp_tx_serve_ok() and peer_send_cm_ok() only target SA_LOCAL, so they
would need the destination address as an argument.

[Severity: Low]
Can this wait in tp_tx_two_sockets_parallel (test_j1939_multi.c) outlive the
first session?

The first session is still waiting for its CTS here. Its timer is armed with
1250 ms in j1939_session_tx_rts(), and again in j1939_xtp_rx_rts() on the RTS
echo:

	j1939_tp_set_rxtimeout(session, 1250);

The wait for the second RTS can take up to 2000 ms. If that RTS is missing,
which is the regression this test looks for, the kernel aborts the first
session in the meantime.

As the check is an EXPECT, the test continues and also reports "the first
message did not go out" and "no TX-completion ACK after the EOMA". That
wrongly suggests that the first session broke as well.

An RTS that arrives between about 1250 ms and 2000 ms would pass this check,
but the first session would already be aborted.

Would it make sense to bound this wait below TP_T3_MS, or to stop the test
when the RTS is missing?

> +
> +	EXPECT_TRUE(tp_tx_serve_ok(self->raw, payload))
> +		TH_LOG("the first message did not go out");
> +	EXPECT_TRUE(errqueue_read_ack_ok(self->j1939))
> +		TH_LOG("no TX-completion ACK after the EOMA");
> +	close(other);
> +}

[ ... ]

> @@ -1380,6 +1384,207 @@ TEST_F(j1939_multi, etp_rx_dpo_offset_behind)
>  					     ABORT_REASON_BAD_EDPO_OFFSET));
>  }
>  
> +/*
> + * Ask the TP transmit session from SA_LOCAL for all packets in one CTS and
> + * check the DT frames against payload.
> + */
> +static bool tp_tx_serve_data_ok(int raw, const uint8_t *payload)
> +{
> +	unsigned int num_pkts = J1939_NUM_PKTS(TP_SIZE);
> +	uint8_t dat[CAN_MAX_DLEN];
> +	uint8_t rx_buf[TP_SIZE];
> +
> +	memset(rx_buf, 0, sizeof(rx_buf));
> +
> +	cm_dat_init(dat, TP_CMD_CTS);
> +	dat[TP_CTS_PKTS_OFF] = num_pkts;
> +	dat[TP_CTS_NEXT_OFF] = TP_FIRST_PKT;
> +	if (!peer_send_cm_ok(raw, TP_CM, dat))
> +		return false;
> +
> +	if (!recv_dt_block_ok(raw, TP_DT, rx_buf, sizeof(rx_buf), TP_BASE_PKT,
> +			      num_pkts))
> +		return false;
> +
> +	return memcmp(rx_buf, payload, sizeof(rx_buf)) == 0;
> +}
> +
> +/* Complete the TP transmit session from SA_LOCAL with EOMA. */
> +static bool tp_tx_send_eoma_ok(int raw)
> +{
> +	uint8_t dat[CAN_MAX_DLEN];
> +
> +	cm_dat_init(dat, TP_CMD_EOMA);
> +	put_le16(&dat[TP_EOMA_SIZE_OFF], TP_SIZE);
> +	dat[TP_EOMA_PKTS_OFF] = J1939_NUM_PKTS(TP_SIZE);
> +	return peer_send_cm_ok(raw, TP_CM, dat);
> +}
> +
> +/*
> + * Serve a TP transmit session from SA_LOCAL whose RTS the peer has received:
> + * ask for all packets in one CTS, check the DT frames against payload and
> + * complete the session with EOMA.
> + */
> +static bool tp_tx_serve_ok(int raw, const uint8_t *payload)
> +{
> +	return tp_tx_serve_data_ok(raw, payload) && tp_tx_send_eoma_ok(raw);
> +}
> +
> +/*
> + * Open a J1939 socket bound to sa with no PGN and connect it to the peer.
> + * Return the socket, or -1.
> + */
> +static int tx_open_connected(int ifindex, uint8_t sa)
> +{
> +	int s = j1939_open(ifindex, sa, J1939_NO_PGN);
> +
> +	if (s >= 0 && !j1939_connect_ok(s, ifindex, SA_PEER, PGN_DATA)) {
> +		close(s);
> +		return -1;
> +	}
> +	return s;
> +}
> +
> +/*
> + * Wait up to timeout_ms for the TP.CM_RTS of a transmit session from sa to
> + * the peer, and skip other TP control frames on the way. An earlier test
> + * can leave a receive session behind, and its abort comes later.
> + */
> +static bool recv_tx_rts_ok(int raw, uint8_t sa, struct can_frame *frame,
> +			   int timeout_ms)
> +{
> +	struct timespec t0, now;
> +	long left;
> +
> +	clock_gettime(CLOCK_MONOTONIC, &t0);
> +	for (;;) {
> +		clock_gettime(CLOCK_MONOTONIC, &now);
> +		left = timeout_ms - timespec_diff_ms(&t0, &now);
> +		if (left <= 0)
> +			return false;
> +		if (!recv_for_peer_ok(raw, J1939_PF(TP_CM), SA_PEER, sa, frame,
> +				      left))
> +			return false;
> +		if (frame->data[J1939_CM_CMD_OFF] == TP_CMD_RTS)
> +			return true;
> +	}
> +}
> +
> +/*
> + * Open the fixture's J1939 socket on SA_LOCAL, send a TP message of
> + * payload and wait for its RTS.
> + */
> +static bool tp_tx_start_ok(FIXTURE_DATA(j1939_multi) *self,
> +			   const uint8_t *payload)
> +{
> +	struct can_frame frame;
> +
> +	self->j1939 = tx_open_connected(self->ifindex, SA_LOCAL);
> +	if (self->j1939 < 0)
> +		return false;
> +
> +	if (!send_all_ok(self->j1939, payload, TP_SIZE))
> +		return false;
> +
> +	return recv_tx_rts_ok(self->raw, SA_LOCAL, &frame,
> +			      J1939_RECV_TIMEOUT_MS);
> +}
> +
> +/*
> + * TP TX, two messages on one socket: the second one waits in the queue of
> + * the socket. The kernel must not send its RTS while the first session
> + * waits for its CTS or its EOMA, and must start it when the first session
> + * is complete.
> + */
> +TEST_F(j1939_multi, tp_tx_queue_one_socket)
> +{
> +	uint8_t first[TP_SIZE], second[TP_SIZE];
> +	struct can_frame frame;
> +	size_t i;
> +
> +	fill_pattern(first, sizeof(first));
> +	for (i = 0; i < sizeof(second); i++)
> +		second[i] = ~first[i];
> +
> +	ASSERT_TRUE(tp_tx_start_ok(self, first));
> +	ASSERT_TRUE(send_all_ok(self->j1939, second, sizeof(second)));
> +
> +	EXPECT_FALSE(recv_tx_rts_ok(self->raw, SA_LOCAL, &frame,
> +				    J1939_NEG_RECV_TIMEOUT_MS))
> +		TH_LOG("RTS for the second message while the first session waits for its CTS");
> +
> +	ASSERT_TRUE(tp_tx_serve_data_ok(self->raw, first))
> +		TH_LOG("the first message did not go out");
> +	EXPECT_FALSE(recv_tx_rts_ok(self->raw, SA_LOCAL, &frame,
> +				    J1939_NEG_RECV_TIMEOUT_MS))
> +		TH_LOG("RTS for the second message before the EOMA of the first");
> +	ASSERT_TRUE(tp_tx_send_eoma_ok(self->raw));
> +	ASSERT_TRUE(recv_tx_rts_ok(self->raw, SA_LOCAL, &frame,
> +				   J1939_RECV_TIMEOUT_MS))
> +		TH_LOG("no RTS for the second message");
> +	EXPECT_TRUE(tp_tx_serve_ok(self->raw, second))
> +		TH_LOG("the second message did not go out");
> +}
> +
> +/*
> + * TP TX, two sockets with different source addresses: while the session of
> + * the first socket waits for its CTS, the second socket must start its own
> + * session. The first session must then still complete.
> + */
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
> +	other = tx_open_connected(self->ifindex, SA_LOCAL2);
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
> +
> +/*
> + * TP TX, two sockets with the same addresses: while the session of the
> + * first socket runs, a send on the second socket must fail with EBUSY. The
> + * first session must then still complete.
> + */
> +TEST_F(j1939_multi, tp_tx_same_addresses_busy)
> +{
> +	uint8_t payload[TP_SIZE];
> +	ssize_t ret;
> +	int other;
> +
> +	fill_pattern(payload, sizeof(payload));
> +	ASSERT_TRUE(tp_tx_start_ok(self, payload));
> +	ASSERT_TRUE(errqueue_enable_ack_ok(self->j1939));
> +
> +	other = tx_open_connected(self->ifindex, SA_LOCAL);
> +	ASSERT_GE(other, 0);
> +	ret = send(other, payload, sizeof(payload), 0);
> +	EXPECT_EQ(ret, -1);
> +	if (ret == -1)
> +		EXPECT_EQ(errno, EBUSY);
> +
> +	EXPECT_TRUE(tp_tx_serve_ok(self->raw, payload))
> +		TH_LOG("the first message did not go out");
> +	EXPECT_TRUE(errqueue_read_ack_ok(self->j1939))
> +		TH_LOG("no TX-completion ACK after the EOMA");
> +	close(other);
> +}
> +
>  int main(int argc, char **argv)
>  {
>  	return j1939_test_main(argc, argv, J1939_NEEDS_RAW);
>

[Severity: Low]
Could tp_tx_start_ok() (test_j1939_multi.c) reuse the session start
helpers that this file already has?

tx_start_session_ok() and its wrapper tp_tx_start_session_ok() do the
same steps: open self->j1939 on SA_LOCAL with J1939_NO_PGN, connect it
to SA_PEER and PGN_DATA, call send_all_ok() and wait for the RTS on the
raw socket with J1939_RECV_TIMEOUT_MS.

The only functional difference seems to be that recv_tx_rts_ok() skips
other TP control frames, while recv_kernel_cm_ok() does not. With two
parallel paths, the older TX tests do not get this protection from a
late abort, and the new tests lose the frame length and PGN_DATA checks
of recv_kernel_cm_ok().

tp_tx_serve_data_ok() and tp_tx_send_eoma_ok() have a similar overlap.
They repeat the CTS, recv_dt_block_ok(), memcmp() and EOMA sequence that
is still open-coded in tp_tx_to_raw().

Would it work to extend recv_kernel_cm_ok() and tx_start_session_ok()
with the source address and the skipping of unrelated control frames,
and to convert tp_tx_to_raw() to the new serve helpers? Then all TX
tests would share one set of helpers and the same checks.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f%40pengutronix.de
