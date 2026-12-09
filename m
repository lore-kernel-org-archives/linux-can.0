Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805645;
	b=gsbw7jSong3FXVb+xEPZhXiuqBHQPLgdNJxxqXazspP/NcohgY8EEzBwU/FCbKze79AV
	 bXaORy3Q4lFFiyhg/R94KkyBmD0088IZdxc7bjQC8fu0l1oLGlBj+D7YGPT62JfTZrTgN
	 0cXoyYQY7UpTEtODne9YHpPpQwTxwZ/JL0AjgDUp60BwsZH3yLN4/sla38MNjhEJp5y82
	 glCQWfl7q/KLFjvN9EOOkOroivk/S5OpHWJQA19wg6T0m3g7xHKnP5VFBekFX08AqQYgN
	 jM8LceY96Jp6kYTn7UK4kaSuDRUOtIf9dJ3JBPqtQuE4CNANHZa6ti9O/c3D1qs10xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805645;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fLl/mfkalx9c6GQPVuwWBHu421q5ccST52/PlPeJZsM=;
	b=CmJMA4RrfpyrSV3otk6o56AlJVS+b7VDpNWDTzXQSjvcYL46JD78n22pk1c3WR/WVwTm
	 LmWb7OjTl1OEXMIhKHzYy1hKCcf4fOKKAq8+VsnAHAHtJC4SSs9UtjzFP/f4O4rg8PIyx
	 dzcbitxYS4Ev0tspQF1cfwXLDo1uRloAgym/oKGWf6yiDjajyeMdpWRmMbeIr2U/ErGMa
	 tqISwisE0Km9mNHYhmbbW4L59wndcPkJ6JoSEiFL3A0OySZ6+B+Iy9iD0SP/Fp1tMKRZg
	 +LfJ51w7ebChvr0cFdOgP7yQ2EzsBt3Vgah/SRgU48qHY88LO7OksN3mviYf35XpgUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWKe47BL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DD2606A686;
	Wed,  9 Dec 2026 08:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWKe47BL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21D811F0092B;
	Wed,  9 Dec 2026 08:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805644;
	bh=fLl/mfkalx9c6GQPVuwWBHu421q5ccST52/PlPeJZsM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aWKe47BLxOqJeg/k+GppIUC/oRZNitoeuNuuNMOIBeVcnq3d4/yxa6Jk3/HPNyUjQ
	 sym9miepwf2smuVRqcidx9ta5rpzSX3YHBy++7IUaFAeuIBMAJEb5ZGrOtyEoU01K0
	 INzmIcHCIdfsjwQzJrGzOPczq9SSJ3dr9HPuAv8kJQfudGlZIQmiRHJdGlcc0gfWfY
	 SMwcVhLwC1MGvvxvewye2b5uscWOyvwIHdga1gdVY7SoPn9rJx6UCHYR5USBGRzNSx
	 GHNM1eiKPqlCuWWYqGOkt1zn+oBDydzQAutVx3idqvdxSieBMFN6IEJGnTqKA1pdNK
	 t+34K9AdUURew==
Subject: Re: [PATCH net-next 9/9] selftests: can: check SO_J1939_PROMISC
 receive effect
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, kernel@pengutronix.de,
 linux-kselftest@vger.kernel.orgd, fmaurer@redhat.com, o.rempel@pengutronix.de
Date: Wed, 09 Dec 2026 08:40:43 +0000
Message-ID: <179680564367.3144.18181365781170553902@kernel.org>
In-Reply-To: <20261207190025.3268261-10-mkl@pengutronix.de>
References: <20261207190025.3268261-10-mkl@pengutronix.de>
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

- [Low] selftests: can: j1939_if_index() returns 0 instead of -1 on
  lookup failure

--

> diff --git a/tools/testing/selftests/net/can/test_j1939_opts.c b/tools/testing/selftests/net/can/test_j1939_opts.c
> --- a/tools/testing/selftests/net/can/test_j1939_opts.c
> +++ b/tools/testing/selftests/net/can/test_j1939_opts.c
> @@ -167,6 +172,135 @@ TEST_F(j1939_opts, filter_pgn)
>  		TH_LOG("rx got another frame or an error after PGN_A");
>  }
>  
> +/*
> + * rx binds to (PROMISC_BOUND_DA, PROMISC_BOUND_PGN). Without SO_J1939_PROMISC
> + * it must not get the probes below. Each probe differs from the binding only
> + * in the address or only in the PGN, so each filter is tested on its own.
> + */
> +#define PROMISC_BOUND_DA	SA_RX
> +#define PROMISC_BOUND_PGN	PGN_A
> +#define PROMISC_OTHER_DA	SA_OTHER
> +#define PROMISC_OTHER_PGN	PGN_B
> +static_assert((PROMISC_OTHER_DA != PROMISC_BOUND_DA) &&
> +	      (PROMISC_OTHER_PGN != PROMISC_BOUND_PGN),
> +	      "each probe must differ from the binding");
> +static_assert(J1939_IS_PDU1(PROMISC_BOUND_PGN) &&
> +	      PROMISC_BOUND_DA <= J1939_MAX_UNICAST_ADDR,
> +	      "the binding must be a unicast address and a PDU1 PGN");
> +static_assert(J1939_IS_PDU1(PROMISC_OTHER_PGN) &&
> +	      PROMISC_OTHER_DA <= J1939_MAX_UNICAST_ADDR,
> +	      "the probes must use a unicast address and a PDU1 PGN");
> +
> +enum { PROBE_OTHER_PGN, PROBE_OTHER_DA, PROBE_NUM };
> +
> +static const struct {
> +	uint8_t da;
> +	pgn_t pgn;
> +} promisc_probes[] = {
> +	[PROBE_OTHER_PGN] = { PROMISC_BOUND_DA, PROMISC_OTHER_PGN },
> +	[PROBE_OTHER_DA] = { PROMISC_OTHER_DA, PROMISC_BOUND_PGN },
> +};
> +
> +static_assert(ARRAY_SIZE(promisc_probes) == PROBE_NUM,
> +	      "promisc_probes needs one row per probe");
> +
> +/*
> + * Send every probe from tx and check that rx gets none of them. Keep
> + * sending after a probe arrives, so each filter is checked on its own.
> + * Return false if rx gets a probe or reports an error. Also return false
> + * at once if a probe cannot be sent.
> + */
> +static bool no_probe_received_ok(FIXTURE_DATA(j1939_opts) *self,
> +				 const uint8_t *buf, size_t len)
> +{
> +	bool ok = true;
> +	size_t i;
> +
> +	for (i = 0; i < ARRAY_SIZE(promisc_probes); i++) {
> +		if (!j1939_sendto_ok(self->tx, buf, len, self->ifindex,
> +				     J1939_NO_NAME, promisc_probes[i].da,
> +				     promisc_probes[i].pgn)) {
> +			fprintf(stderr, "# sendto probe %zu failed: %d\n", i,
> +				errno);
> +			return false;
> +		}
> +		if (!recv_none_ok(self->rx)) {
> +			fprintf(stderr, "# rx got probe %zu or an error\n", i);
> +			ok = false;
> +		}
> +	}
> +	return ok;
> +}
> +
> +/* SO_J1939_PROMISC delivers frames that do not match the bound (addr, pgn). */
> +TEST_F(j1939_opts, promisc_receive)
> +{
> +	const pgn_t bound_pgn = PROMISC_BOUND_PGN;
> +	struct sockaddr_can match_src = {};
> +	uint8_t match_buf[CAN_MAX_DLEN];
> +	uint8_t tx_buf[CAN_MAX_DLEN];
> +	size_t i;
> +
> +	fill_pattern(tx_buf, sizeof(tx_buf));
> +	memcpy(match_buf, tx_buf, sizeof(match_buf));
> +	match_buf[0] ^= UINT8_MAX;
> +
> +	self->rx = j1939_open(self->ifindex, PROMISC_BOUND_DA,
> +			      PROMISC_BOUND_PGN);
> +	ASSERT_GE(self->rx, 0);
> +	self->tx = j1939_open(self->ifindex, SA_TX, J1939_NO_PGN);
> +	ASSERT_GE(self->tx, 0);
> +
> +	EXPECT_TRUE(no_probe_received_ok(self, tx_buf, sizeof(tx_buf)))
> +		TH_LOG("probe check without promisc failed");
> +
> +	ASSERT_TRUE(j1939_set_flag_ok(self->rx, SO_J1939_PROMISC, 1))
> +		TH_LOG("setting SO_J1939_PROMISC failed: %d", errno);
> +
> +	for (i = 0; i < ARRAY_SIZE(promisc_probes); i++) {
> +		struct sockaddr_can src = {};
> +		bool got;
> +
> +		ASSERT_TRUE(j1939_sendto_ok(self->tx, tx_buf, sizeof(tx_buf),
> +					    self->ifindex, J1939_NO_NAME,
> +					    promisc_probes[i].da,
> +					    promisc_probes[i].pgn))
> +			TH_LOG("sendto probe %zu failed: %d", i, errno);
> +		got = recvfrom_verify_ok(self->rx, tx_buf, sizeof(tx_buf),
> +					 J1939_RECV_TIMEOUT_MS, &src);
> +		EXPECT_TRUE(got)
> +			TH_LOG("probe %zu not received despite promisc", i);
> +		if (!got)
> +			continue;
> +
> +		/* the probes carry the same payload, so check which one came */
> +		EXPECT_EQ(src.can_addr.j1939.pgn, promisc_probes[i].pgn)
> +			TH_LOG("probe %zu came with PGN 0x%05x", i,
> +			       src.can_addr.j1939.pgn);
> +	}
> +
> +	/* with promisc cleared, the bound (addr, pgn) filters again */
> +	ASSERT_TRUE(j1939_set_flag_ok(self->rx, SO_J1939_PROMISC, 0))
> +		TH_LOG("clearing SO_J1939_PROMISC failed: %d", errno);
> +	EXPECT_TRUE(no_probe_received_ok(self, tx_buf, sizeof(tx_buf)))
> +		TH_LOG("probe check after clearing promisc failed");
> +
> +	/*
> +	 * Send a frame for the bound address and PGN. It must still
> +	 * arrive. A socket that receives nothing would pass the probe
> +	 * check after clearing, too. The frame has its own payload, so a
> +	 * late probe cannot be mistaken for it.
> +	 */
> +	ASSERT_TRUE(j1939_sendto_ok(self->tx, match_buf, sizeof(match_buf),
> +				    self->ifindex, J1939_NO_NAME,
> +				    PROMISC_BOUND_DA, PROMISC_BOUND_PGN))
> +		TH_LOG("sendto of the matching frame failed: %d", errno);
> +	ASSERT_TRUE(recvfrom_verify_ok(self->rx, match_buf, sizeof(match_buf),
> +				       J1939_RECV_TIMEOUT_MS, &match_src))
> +		TH_LOG("no matching frame after promisc was cleared");
> +	EXPECT_EQ(match_src.can_addr.j1939.pgn, bound_pgn);
> +}
> +
>  /* Without SO_J1939_SEND_PRIO the kernel's default priority is used. */
>  TEST_F(j1939_opts, send_prio_default)
>  {

[Severity: Low]
This isn't introduced by this patch, but the new promisc_receive test
depends on it. j1939_if_index() in j1939_helpers.c returns
if_nametoindex(CANIF) directly. if_nametoindex() returns 0 on failure,
not -1, even though j1939_helpers.h says helpers that return an
ifindex return -1 on failure. open_raw_rcvbuf() in the same file
already checks for 0 and returns -1.

J1939_SETUP_IFINDEX() then checks ASSERT_GE((self)->ifindex, 0), and
0 passes that check. So when CANIF is missing or misspelled, fixture
setup does not stop with the "failed to resolve ifindex" message.
This test then calls j1939_open() with ifindex 0 and fails later in
bind() with a much less obvious error.

Could j1939_if_index() map 0 to -1 the way open_raw_rcvbuf() does?
Changing the macro to ASSERT_GT would also work. Which do you prefer?
Normal runs through the wrapper script create the vcan interface
first, so this only shows up when the binary is run by hand.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207190025.3268261-1-mkl%40pengutronix.de
