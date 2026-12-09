Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805641;
	b=R7RRHd69gdMeniXgs+E0ume9avlL63ljwByJWFqJtM1BCNl4BKKKsKllH03VGoPEEiE4
	 +iMXAsNh36mLciSmjms86tfBDDqJ070xCWj6YlEb0Lz6HRyXkU1dormGjwt8L+vCVVoWW
	 Rh/ud0ZtanoHxr2gDv95l3a1f4ktycKMJAfm2VCj9kRbPuYMQWY63Gueq7GG62dDu4NME
	 Kr9onmHvWy9VJdTn2APj6GTkA84Q4kgIiqLbV8vJbgSQorxqTvdFAKIVodwL23velTtJr
	 xKUbSFF/+xZ872EFDOPmFvUywm3b0BVpfwAW50pV6WoBak0bYQjcyCnAaqHHY+BoouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805641;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=j43L4iMwmPVrZD5FRCcMXr76QGjc5yALbo0mPXnV1do=;
	b=TwP3kAzcCTb4yGb6KyKVZVvH26nZo5KvZFRIy5x/LHJWM+BOGnbY5uI8DxiSjyjVVqGK
	 giCDVHiGaEfin973GQyQjedGiWXNoiqiihMy9tRWft2AQqUhCeXfLa0ucjfWy+1lJMoFl
	 odAW3xPTEXKOQfGjIwyr/zX6Av+FnL+qYDIE1ATlfsLKsoejEazgVBytIsonoPHw3+9Yp
	 nZgjCeVWE5CHuy3xuCu8JOPRqDlPJIq+DFQLB1iw4LSK4DR9+VPaThPiZrXiSurgOxy+7
	 plHEINg7P6L1Xq0g6C/jbe7I2szQDrWE1p35oSy5S+2xu0egQArApyWumQfeRZwnfmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJ0i48Lb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5592E606A692;
	Wed,  9 Dec 2026 08:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJ0i48Lb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CA371F00A1D;
	Wed,  9 Dec 2026 08:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805641;
	bh=j43L4iMwmPVrZD5FRCcMXr76QGjc5yALbo0mPXnV1do=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FJ0i48LbDvhvlQQITXhMzBvxxNQ/ls91fep78khuWm67dWfSMQxlVgjG6iNEk8dZI
	 k4Aav1rKAVk3KH6LIEftPWjQXU65qiB7Ieau23onaDor3yOo1AfUl8s5PvXFBnDII5
	 B8kLbDetWPuqSa0qaLWBfR9rpKCkCzh5XIUrceO3G8984z/ooYBxOzzsLIIHGDlAYb
	 Km/Z5xnJ/+CPFm7iNMwStUC8y+CadGgUgWeXJDQspuWSBR9D0HTXlEV4Re4xDL3zlv
	 8LGVrI9OoXeB5DDa62MGz436bzMxk5/hgDE1lEBi5JzjQwk1fWXm4rz/p9PgCFg3pq
	 AUOwUCP4bfr3w==
Subject: Re: [PATCH net-next 6/9] selftests: can: add J1939 wire-format tests
 against CAN_RAW
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, kernel@pengutronix.de,
 linux-kselftest@vger.kernel.orgd, fmaurer@redhat.com, o.rempel@pengutronix.de
Date: Wed, 09 Dec 2026 08:40:39 +0000
Message-ID: <179680563990.3144.11280651700110898523@kernel.org>
In-Reply-To: <20261207190025.3268261-7-mkl@pengutronix.de>
References: <20261207190025.3268261-7-mkl@pengutronix.de>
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

- [Low] selftests/can: j1939_if_index() returns 0 on error, breaking
  setup check

--

> diff --git a/tools/testing/selftests/net/can/test_j1939_wire.c b/tools/testing/selftests/net/can/test_j1939_wire.c
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_j1939_wire.c
> @@ -0,0 +1,202 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause)
> +/*
> + * J1939 wire-format selftests: a J1939 socket against CAN_RAW.
> + *
> + * Run by test_j1939_wire.sh, see j1939_tests.h.
> + */
> +#include <errno.h>
> +
> +#include "j1939_tests.h"
> +
> +/* arbitrary addresses and PGNs, within the asserts below */
> +#define SA_LOCAL		0x90	/* the J1939 socket under test */
> +#define SA_PEER			0x20	/* the CAN_RAW peer */
> +/* a destination-specific and a broadcast PGN, both with DP set */
> +#define PGN_PDU1		(J1939_PGN_DP | 0x0ab00)
> +#define PGN_PDU2		(J1939_PGN_DP | 0x0feee)
> +static_assert(J1939_IS_PDU1(PGN_PDU1) && !J1939_IS_PDU1(PGN_PDU2),
> +	      "PGN_PDU1 must be PDU1 and PGN_PDU2 must be PDU2");
> +static_assert((PGN_PDU1 & J1939_PGN_DP) && (PGN_PDU2 & J1939_PGN_DP),
> +	      "both PGNs must have the DP bit set");
> +static_assert((PGN_PDU1 & UINT8_MAX) == 0,
> +	      "the kernel rejects a PDU1 PGN whose PS byte is not 0");
> +static_assert(PGN_PDU1 <= J1939_PGN_MAX && PGN_PDU2 <= J1939_PGN_MAX,
> +	      "PGN_PDU1 and PGN_PDU2 must be valid PGNs");
> +static_assert((SA_LOCAL != SA_PEER) &&
> +	      (SA_LOCAL <= J1939_MAX_UNICAST_ADDR) &&
> +	      (SA_PEER <= J1939_MAX_UNICAST_ADDR),
> +	      "SA_LOCAL and SA_PEER must be two different unicast addresses");
> +
> +#define PRIO			J1939_PRIO_DEFAULT
> +
> +FIXTURE(j1939_wire)
> +{
> +	int ifindex;
> +	int j1939;
> +	int raw;
> +};
> +
> +FIXTURE_SETUP(j1939_wire)
> +{
> +	self->j1939 = -1;
> +	self->raw = -1;
> +
> +	J1939_SETUP_IFINDEX(self);
> +
> +	J1939_SETUP_RAW(self, J1939_RAW_RCVBUF_DEFAULT);
> +}
> +
> +FIXTURE_TEARDOWN(j1939_wire)
> +{
> +	if (self->j1939 >= 0)
> +		close(self->j1939);
> +	if (self->raw >= 0)
> +		close(self->raw);
> +}
> +
> +/*
> + * Inject one CAN frame from the raw peer and check that the J1939 socket
> + * receives the same CAN_MAX_DLEN-byte payload, from SA_PEER and with PGN pgn.
> + * Opens the J1939 RX socket into self->j1939 (the fixture teardown closes it).
> + * open_flags are the J1939_OPEN_* flags of the socket. pgn is the PGN of the
> + * injected frame and the one the socket binds to; da is the frame's
> + * destination.
> + */
> +static bool rx_single_frame_ok(FIXTURE_DATA(j1939_wire) *self, int open_flags,
> +			       pgn_t pgn, uint8_t da,
> +			       const uint8_t payload[CAN_MAX_DLEN])
> +{
> +	struct sockaddr_can src = {};
> +
> +	self->j1939 = j1939_open_flags(self->ifindex, J1939_NO_NAME, SA_LOCAL,
> +				       pgn, open_flags);
> +	if (self->j1939 < 0) {
> +		fprintf(stderr, "# open failed: %d\n", errno);
> +		return false;
> +	}
> +
> +	if (!send_raw8_ok(self->raw, PRIO, pgn, da, SA_PEER, payload)) {
> +		fprintf(stderr, "# raw send failed: %d\n", errno);
> +		return false;
> +	}
> +
> +	if (!recvfrom_verify_ok(self->j1939, payload, CAN_MAX_DLEN,
> +				J1939_RECV_TIMEOUT_MS, &src)) {
> +		fprintf(stderr, "# payload missing or not the one sent\n");
> +		return false;
> +	}
> +
> +	if (src.can_addr.j1939.addr != SA_PEER ||
> +	    src.can_addr.j1939.pgn != pgn) {
> +		fprintf(stderr, "# SA/PGN 0x%02x/0x%05x, want 0x%02x/0x%05x\n",
> +			src.can_addr.j1939.addr, src.can_addr.j1939.pgn,
> +			SA_PEER, pgn);
> +		return false;
> +	}
> +	return true;
> +}
> +
> +/*
> + * Send one CAN_MAX_DLEN-byte payload from the J1939 socket to the raw peer and
> + * return the CAN frame seen on the wire via *frame, so each caller can assert
> + * the id fields it cares about. Opens the J1939 TX socket into self->j1939
> + * (the fixture teardown closes it) and connects it to (da, pgn);
> + * open_flags are its J1939_OPEN_* flags.
> + */
> +static bool tx_to_raw_send_recv_ok(FIXTURE_DATA(j1939_wire) *self,
> +				   int open_flags, pgn_t pgn, uint8_t da,
> +				   const uint8_t payload[CAN_MAX_DLEN],
> +				   struct can_frame *frame)
> +{
> +	self->j1939 = j1939_open_flags(self->ifindex, J1939_NO_NAME, SA_LOCAL,
> +				       J1939_NO_PGN, open_flags);
> +	if (self->j1939 < 0) {
> +		fprintf(stderr, "# open failed: %d\n", errno);
> +		return false;
> +	}
> +
> +	if (!j1939_connect_ok(self->j1939, self->ifindex, da, pgn)) {
> +		fprintf(stderr, "# connect failed: %d\n", errno);
> +		return false;
> +	}
> +
> +	if (!send_all_ok(self->j1939, payload, CAN_MAX_DLEN)) {
> +		fprintf(stderr, "# send failed: %d\n", errno);
> +		return false;
> +	}
> +
> +	if (!recv_frame_ok(self->raw, frame, J1939_RECV_TIMEOUT_MS)) {
> +		fprintf(stderr, "# no frame on the raw socket\n");
> +		return false;
> +	}
> +	return true;
> +}
> +
> +/* J1939 TX -> CAN_RAW: destination-specific (PDU1) single frame. */
> +TEST_F(j1939_wire, tx_pdu1_to_raw)
> +{
> +	uint8_t payload[CAN_MAX_DLEN];
> +	struct can_frame frame;
> +
> +	fill_pattern(payload, sizeof(payload));
> +	ASSERT_TRUE(tx_to_raw_send_recv_ok(self, J1939_OPEN_NONE, PGN_PDU1,
> +					   SA_PEER, payload, &frame));
> +	ASSERT_TRUE(j1939_is_data_frame(frame.can_id))
> +		TH_LOG("CAN id 0x%08x is not a 29-bit data frame",
> +		       frame.can_id);
> +
> +	EXPECT_EQ(j1939_id_prio(frame.can_id), PRIO);
> +	EXPECT_EQ(j1939_id_sa(frame.can_id), SA_LOCAL);
> +	EXPECT_EQ(j1939_id_ps(frame.can_id), SA_PEER);
> +	/* PGN, with the PS (the destination) masked off */
> +	EXPECT_EQ(j1939_id_pgn(frame.can_id) & J1939_PGN_PDU1_MAX, PGN_PDU1);
> +
> +	ASSERT_EQ(frame.can_dlc, sizeof(payload));
> +	EXPECT_EQ(memcmp(frame.data, payload, sizeof(payload)), 0);
> +}
> +
> +/* CAN_RAW -> J1939 RX: destination-specific (PDU1) single frame. */
> +TEST_F(j1939_wire, rx_pdu1_from_raw)
> +{
> +	uint8_t payload[CAN_MAX_DLEN];
> +
> +	fill_pattern(payload, sizeof(payload));
> +	ASSERT_TRUE(rx_single_frame_ok(self, J1939_OPEN_NONE, PGN_PDU1,
> +				       SA_LOCAL, payload));
> +}
> +
> +/* J1939 TX -> CAN_RAW: broadcast (PDU2) single frame. */
> +TEST_F(j1939_wire, tx_pdu2_to_raw)
> +{
> +	uint8_t payload[CAN_MAX_DLEN];
> +	struct can_frame frame;
> +
> +	fill_pattern(payload, sizeof(payload));
> +	ASSERT_TRUE(tx_to_raw_send_recv_ok(self, J1939_OPEN_BCAST, PGN_PDU2,
> +					   J1939_NO_ADDR, payload, &frame));
> +	ASSERT_TRUE(j1939_is_data_frame(frame.can_id))
> +		TH_LOG("CAN id 0x%08x is not a 29-bit data frame",
> +		       frame.can_id);
> +
> +	EXPECT_EQ(j1939_id_prio(frame.can_id), PRIO);
> +	EXPECT_EQ(j1939_id_sa(frame.can_id), SA_LOCAL);
> +	EXPECT_EQ(j1939_id_pgn(frame.can_id), PGN_PDU2);
> +
> +	ASSERT_EQ(frame.can_dlc, sizeof(payload));
> +	EXPECT_EQ(memcmp(frame.data, payload, sizeof(payload)), 0);
> +}
> +
> +/* CAN_RAW -> J1939 RX: broadcast (PDU2) single frame. */
> +TEST_F(j1939_wire, rx_pdu2_from_raw)
> +{
> +	uint8_t payload[CAN_MAX_DLEN];
> +
> +	fill_pattern(payload, sizeof(payload));
> +	ASSERT_TRUE(rx_single_frame_ok(self, J1939_OPEN_BCAST, PGN_PDU2,
> +				       J1939_NO_ADDR, payload));
> +}
> +
> +int main(int argc, char **argv)
> +{
> +	return j1939_test_main(argc, argv, J1939_NEEDS_RAW);
> +}

[Severity: Low]
This fixture relies on J1939_SETUP_IFINDEX() to stop early when CANIF
cannot be resolved, but I don't think the macro can catch that.

j1939_if_index() in j1939_helpers.c returns if_nametoindex(CANIF)
unchanged. if_nametoindex() returns 0 on failure and never a negative
value. J1939_SETUP_IFINDEX() then checks the result with
ASSERT_GE((self)->ifindex, 0). Since 0 >= 0, a missing, empty or
misspelled interface name passes the assert, and the TH_LOG diagnostic
is never printed.

For this test the fixture then opens the CAN_RAW socket in
J1939_SETUP_RAW() anyway. The failure only shows up later, when the
J1939 bind() with ifindex 0 fails with ENODEV, and the message is less
helpful.

The other J1939 tests share the same macro, and there it can be worse.
A test that expects bind() to fail for some other reason, such as
bind_wrong_family in test_j1939_opts, can pass with no usable interface
at all.

j1939_helpers.h documents -1 as the failure return for the ifindex
helpers, and open_raw_rcvbuf() already treats a 0 index as an error.
Would you rather have j1939_if_index() map 0 to -1, or change the
macro to ASSERT_GT()? Both come from an earlier patch in this series,
so the fix probably belongs there rather than here.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207190025.3268261-1-mkl%40pengutronix.de
