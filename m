Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805644;
	b=MKBAGO+2QEOnHEay9vF8D+TaaLBvsuYb6TJsvxhlr0s+wVF5Ds19xgWK8mom4wcJ1IGf
	 mXcKDM2MRno0++uKxRH6BF86Oo/dKJm4nWOwwfxu2UImqlup7CGHLwfFI1X0QogjBUT8j
	 EzkNuivrbufkcZjvvPZ+rLNsIL2G1WBc0fvYEKMYP0VT6ePNEYjyYW8uPfByJPTD5hwmp
	 eDGHkRm1Bqo0Jid8qOCTOps9pMzyhxACu+uwYSQorge2NOu9F+hePYetsWShFxK7zg0pb
	 qnWw2lrQ0UyzWE3sFZhgtxTEqTC7srGwsXE8RcSNYsAEaw+QPLLO8EnzrOFSJBahoqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805644;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZmFnHYYQEnI8bQL5BCcQIdsksc6Fi+GZLUOrLQIylfs=;
	b=1I1TiUS20ub84kRBu5rTPgn1FDxY6wFKX1qu5vHBYgIVkVIoAOqIq6MAOdAVBp+goovL
	 9iZ/cSAfJdDvdf5NK+1tdOeok4JdT0tMxQESo2oNzHDvly7DKslU/GnFG5CBYYMrTZieA
	 w4oHRbTo3qRanFJQiV2rV7cnOjdAvnK2GXpJR7JBsB/x9XFXtP9C6eU2Oabg8kZbj3ork
	 Op0n2vPeQBxu6FctaXDeP4UND50jTPFBlMfJ/RQUopytSMjJa7hBvVTLy5AgGGpkkIPep
	 MZNYwak/UoWBS7+uoDe+0ybUVhmQ347bAIiLs9h7Tf1umqBxZ8uerPo72sfc+TeLPxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7UA228b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23C0606A32F;
	Wed,  9 Dec 2026 08:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7UA228b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4D6A1F00A15;
	Wed,  9 Dec 2026 08:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805643;
	bh=ZmFnHYYQEnI8bQL5BCcQIdsksc6Fi+GZLUOrLQIylfs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A7UA228bMnHUMhTXL3l9vQi2Qas/CzNvCMP4uutOddqN/FgxIVmB8FhCxBuSRn+Bq
	 OYdIjX/f4NreCIAl7Ltn5PuYKfWfFOZzW2NHyji0KqID5CS7kywOADppNoKsqFgqtf
	 0LRd5/N1t+JKZO80QCd8TdHiq3UAowK7ERXDC/c5PeN9zEOtVErDe2COdStlGOM1tp
	 CdN/CdD4TbrWXQaYzJC1POrIVf/ojjg6w+v/hGWnrg7V8eQHZJRVbQlUp4LPpJ3JT4
	 iQrwLOo3GSEFsWOi/i6FWPFlDrhHdYUMTdF6KE0AG8rKjbMbL+TcX9eIW1mP/FcK7+
	 oZQJHa/y19fEg==
Subject: Re: [PATCH net-next 8/9] selftests: can: cover J1939 transport abort
 and timeout paths
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, kernel@pengutronix.de,
 linux-kselftest@vger.kernel.orgd, fmaurer@redhat.com, o.rempel@pengutronix.de
Date: Wed, 09 Dec 2026 08:40:42 +0000
Message-ID: <179680564245.3144.13123116665815366807@kernel.org>
In-Reply-To: <20261207190025.3268261-9-mkl@pengutronix.de>
References: <20261207190025.3268261-9-mkl@pengutronix.de>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] With the default relaxed bounds, the new T2/T3 timeout tests
  (tp_tx_rts_cts_timeout and tp_rx_timeout in…
- [Low] selftests: can: j1939_if_index() returns 0 instead of -1 on
  failure

--

selftests: can: cover J1939 transport abort and timeout paths

This adds TP edge cases to the J1939 multi-frame selftests: a CTS block
limit below the message packet count, the T3 timeout after RTS, the T2
timeout after CTS, and an Abort from the peer. The timeout tests check
the time to the kernel's Connection Abort against relaxed bounds by
default, or strict bounds when J1939_STRICT_TIMING is set.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-8-2491693ccb8d@pengutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/testing/selftests/net/can/test_j1939_multi.c
> index 410e602a475c3..ad1085472cbbd 100644
> --- a/tools/testing/selftests/net/can/test_j1939_multi.c
> +++ b/tools/testing/selftests/net/can/test_j1939_multi.c

[ ... ]

> +/*
> + * Bounds for the time from before the test opens its socket to the kernel's
> + * abort.
> + * The values below are guesses, not spec values.
> + */
> +
> +/* relaxed (default, for slow VMs): catches a timer that fires early or never */
> +#define TP_RELAXED_EARLY_MS	450
> +#define TP_RELAXED_LATE_MS	1250
> +#define TP_RELAXED_MIN_MS(t)	((t) - TP_RELAXED_EARLY_MS)

[Severity: Low]
Can the default relaxed bounds tell a 1250 ms T2/T3 apart from the 750 ms
receive timeouts that net/can/j1939/transport.c arms in other places?

With TP_T2_MS and TP_T3_MS at 1250, TP_RELAXED_MIN_MS() gives a minimum of
800 ms. j1939_timing_ms() uses that value unless J1939_STRICT_TIMING is
set.

transport.c uses 750 ms in several places, for example:

net/can/j1939/transport.c:j1939_xtp_rx_dat_one() {
    ...
	j1939_tp_set_rxtimeout(session, 750);
    ...
}

In tp_tx_rts_cts_timeout() and tp_rx_timeout(), t0 is taken before the
socket is opened and before the RTS/CTS exchange:

	clock_gettime(CLOCK_MONOTONIC, &t0);
	ASSERT_TRUE(tp_rx_start_session_ok(...));
	...
	ASSERT_GE(elapsed_ms, min_ms)

Suppose j1939_session_tx_rts(), j1939_xtp_rx_rts(), j1939_session_tx_cts()
or j1939_xtp_rx_cts_one() wrongly armed 750 ms instead of 1250 ms. The
abort would then arrive at about S + 750 + D ms. S is the setup time up to
the last timer restart, and D is the time the abort takes to reach the raw
peer.

ASSERT_GE(elapsed_ms, min_ms) would only fail if S + D stays below 50 ms.
That margin is easy to exceed on the slow VMs the relaxed mode targets.

Only strict mode, with its 1150 ms minimum, reliably catches that case.
Should the relaxed comment be narrowed so it does not claim to catch "a
timer that fires early"? Alternatively, could TP_RELAXED_EARLY_MS be
lowered, or the early check be measured from the last timer restart
instead of t0?

> +#define TP_RELAXED_MAX_MS(t)	((t) + TP_RELAXED_LATE_MS)
> +
> +/* strict: also catches a doubled timer */
> +#define TP_STRICT_EARLY_MS	100
> +#define TP_STRICT_LATE_MS	200

[ ... ]

> @@ -689,6 +863,101 @@ TEST_F(j1939_multi, etp_tx_to_raw)
>  		TH_LOG("no TX-completion ACK after the EOMA");
>  }
>  
> +/* Send a TP.CM_Abort control frame from the peer to the kernel. */
> +static bool send_abort_ok(int raw, uint8_t reason)
> +{
> +	uint8_t dat[CAN_MAX_DLEN];
> +
> +	cm_dat_init(dat, TP_CMD_ABORT);
> +	dat[TP_ABORT_REASON_OFF] = reason;
> +	return peer_send_cm_ok(raw, TP_CM, dat);
> +}
> +
> +/*
> + * Open a TP RX j1939 socket, send an RTS that allows all packets in one CTS
> + * and check that the first CTS asks for all of them.
> + */
> +static bool tp_rx_start_session_ok(int *j1939, int raw, int ifindex,
> +				   struct can_frame *cts)
> +{
> +	unsigned int sent = 0;
> +
> +	if (!tp_rx_open_and_send_rts_ok(j1939, raw, ifindex, TP_CTS_ALL))
> +		return false;
> +
> +	if (!recv_kernel_cm_ok(raw, TP_CM, TP_CMD_CTS, cts,
> +			       J1939_RECV_TIMEOUT_MS))
> +		return false;
> +
> +	return cts_accept_ok(cts->data[TP_CTS_PKTS_OFF],
> +			     cts->data[TP_CTS_NEXT_OFF], sent,
> +			     J1939_NUM_PKTS(TP_SIZE), TP_CTS_ALL);
> +}
> +
> +/*
> + * TP RX timeout: the CAN_RAW peer opens a session with RTS but never sends the
> + * data; the kernel's T2 timer must abort the session and emit a TP.CM_Abort.
> + * The kernel starts its receive timer when it gets the RTS
> + * (j1939_xtp_rx_rts()). It starts it again as T2 when it sends the CTS
> + * (j1939_session_tx_cts()) and on the CAN echo of that CTS
> + * (j1939_xtp_rx_cts_one()). The wait is timed from before the socket is
> + * opened.
> + */
> +TEST_F(j1939_multi, tp_rx_timeout)
> +{
> +	struct can_frame frame;
> +	struct timespec t0;
> +	int min_ms, max_ms;
> +	long elapsed_ms;
> +
> +	tp_abort_window(TP_T2_MS, &min_ms, &max_ms);
> +
> +	clock_gettime(CLOCK_MONOTONIC, &t0);
> +	ASSERT_TRUE(tp_rx_start_session_ok(&self->j1939, self->raw,
> +					   self->ifindex, &frame))
> +		TH_LOG("failed to open and start the TP rx session");
> +
> +	ASSERT_TRUE(recv_abort_timed_ok(self->raw, &t0, max_ms, &frame,
> +					&elapsed_ms))
> +		TH_LOG("kernel did not abort the stalled rx session");
> +
> +	/* the T2 timer has to run before the abort */
> +	ASSERT_GE(elapsed_ms, min_ms)
> +		TH_LOG("abort after only %ld ms, expected at least %d ms",
> +		       elapsed_ms, min_ms);
> +	EXPECT_EQ(frame.data[TP_ABORT_REASON_OFF], ABORT_REASON_TIMEOUT);
> +}
> +
> +/*
> + * TP RX abort: the CAN_RAW peer aborts an open session; the kernel must cancel
> + * it and deliver nothing to the J1939 socket.
> + */
> +TEST_F(j1939_multi, tp_rx_abort_from_raw)
> +{
> +	unsigned int num_pkts = J1939_NUM_PKTS(TP_SIZE);
> +	uint8_t payload[TP_SIZE];
> +	struct can_frame frame;
> +
> +	fill_pattern(payload, sizeof(payload));
> +
> +	ASSERT_TRUE(tp_rx_start_session_ok(&self->j1939, self->raw,
> +					   self->ifindex, &frame))
> +		TH_LOG("failed to open and start the TP rx session");
> +
> +	ASSERT_TRUE(send_abort_ok(self->raw, ABORT_REASON_BUSY));
> +
> +	/*
> +	 * Send all DT frames anyway. A kernel that ignored the abort would
> +	 * deliver the message.
> +	 */
> +	ASSERT_TRUE(send_tp_dt_burst_ok(self->raw, SA_LOCAL, SA_PEER,
> +					TP_FIRST_PKT, num_pkts, payload,
> +					sizeof(payload)));
> +
> +	EXPECT_TRUE(recv_none_ok(self->j1939))
> +		TH_LOG("socket delivered data despite the abort");
> +}
> +
>  int main(int argc, char **argv)
>  {
>  	return j1939_test_main(argc, argv, J1939_NEEDS_RAW);

[Severity: Low]
This patch does not introduce the problem, but the new
tp_rx_start_session_ok() passes the fixture's ifindex straight into
tp_rx_open_and_send_rts_ok(), so I'm raising it here.

Does J1939_SETUP_IFINDEX() ever catch an unresolved CANIF?

j1939_helpers.h says that helpers returning a file descriptor or an
ifindex return -1 on failure. j1939_if_index() in j1939_helpers.c is
just:

tools/testing/selftests/net/can/j1939_helpers.c:j1939_if_index() {
	return if_nametoindex(CANIF);
}

if_nametoindex() returns 0 on failure, not -1. J1939_SETUP_IFINDEX() in
j1939_tests.h then checks ASSERT_GE((self)->ifindex, 0). That check is
always true for 0, so the "failed to resolve ifindex for '%s'" message
is never printed.

With a missing or misspelled CANIF, FIXTURE_SETUP passes with
self->ifindex == 0 and every test runs into its body. The failure then
shows up later as ENODEV from bind(), because j1939_sk_sanity_check()
rejects can_ifindex == 0. Here that happens in
tp_rx_open_and_send_rts_ok(). A simple setup mistake then looks like a
J1939 transport failure.

Should j1939_if_index() map a 0 return to -1? open_raw_rcvbuf()
already does this with its "if (!if_raw) return -1" check.
Alternatively, J1939_SETUP_IFINDEX() could use ASSERT_GT(..., 0). The
helper came in with an earlier patch in this series, so the fix
probably belongs there.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207190025.3268261-1-mkl%40pengutronix.de
