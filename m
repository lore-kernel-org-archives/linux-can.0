Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972899;
	b=4fi1cXT06j5ojAKPl3dckO+HSkkjlNDBXin9icLhEfzE6eo9y3Mr/xTYbSMBps+hKA+t
	 rk+qZDGSuq8j5SvRUfsnKCmQn4HcyiGlKgYBPc5abdZi4RLV4IDdlBF4I+1FIFLLRK5lA
	 Y/VJMLRucWquwy/tWndfsIoukqGsKiwY9p4mrZtE75XfCMAJKeEU4GU9U2xC3sLH1/6Xu
	 7U3nGRQOe3WTo3N/fgc4CgtQfNXrFDREHC72lg9Wuv6A9OBCkoCaJ2rdiHtSc/QuXPBj3
	 OfKXka7E5stnRy3NP9wMp322LcR2SO4Co8bk//ydInt5QxYNG0gJaaDFRx5bnIITbRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=gaoikRD7Y3rcj7J2apG93TVIAvBMClzgCw4rBpAs0xc=;
	b=HNOwI0P+QRxGBO4uWBcJRq20/Kt2ABlukRaVa2STCJ+GE9s+5sCqy+kscy1HGQpg+vP1
	 /VkFyLs86D9sx9v1NN61kyKXIWFHYe+c3KAwzHdHX1wiGogdok1jgzMbWJ9hyYn/OA/ww
	 oBBZw4C+kbMy9v/Wa8W4EGLwbvHBbTvxengjWVJbvFh2ZbIHFlFVtoHpnzf+BYfwVuA/G
	 sHL5QKLxZjYqlwmDMiMTkiMC01YXSDJkhd4lrCV7HykEmQb23DuDh++z5J6oCWonY4/Oe
	 hr+dEYKiTnjaccp84dWeNk7WJrPLtkHhNSZAKlUk5SE8rvIv2lFGhs+wT+7LfhWhffg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=H6N+3yZh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20ABA606A33C;
	Tue, 22 Dec 2026 20:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20ABA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=H6N+3yZh
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2A5F0205D1F;
	Tue, 22 Dec 2026 21:54:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gaoikRD7Y3rcj7J2apG93TVIAvBMClzgCw4rBpAs0xc=;
	b=H6N+3yZhC0YgIAl7oGvoF64u0o6Oy67VkxS9EqH9NsEujWioQxKycK5+PvZGFRYysrF3a9
	Wao0b3NWmkitxJH2CUmCQIjAVeD6fGS/VMAElCBUmZdAk5+fTeTmOpU8dzf94khtjfu9et
	0xFcwtk/YoVC64H7STvDSXgX+hZBnQnmJlEbYv0LZEYcnjazHAN7LqUlGfpkCaRC68cJBw
	I9CP5HE5DvTGEp3Mq3LE78hJdpDSbhCvTrWTtoKMIir7LqQBcnKQdUNHYcjinzPYzDDy3n
	nsfkdfwPvJ5zPtePV7CzGrlNjaHzmJkEyrFiI+igRP48kxrJl7vNslWmZSYshQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972891; a=rsa-sha256;
	cv=none;
	b=CkEYUnNcnWbfpZsCZRfyHbdeLhMrAzONNrABS3XYYFqtI+JU7UiUxoliqTed3Uhm5qyX/p
	6FYMaleUNCCsUvwUxNILHbpVO+LzwxdJJeopRhN/JBZoLDhoxjArhEL/pH98FESxangZjk
	+aLCWMeDgtMvbzYFoJo2Q5+6DWEzzN0g9+2zgBddyh4qm4vPfNROeDdzVHwY6LjYDykCgt
	QjsaHHVwL7XtP/ORpvRJkRlbmNIWCJINzokRIS+q3QCDp7lj2aXdEoZLOPo01qMalXe5GD
	DmNoadsueRUUuNnLUWlmv35KUqs0Gx4xKQGFv8/6+CZ0KvS07yVne4WwRsF6jQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gaoikRD7Y3rcj7J2apG93TVIAvBMClzgCw4rBpAs0xc=;
	b=SfIlMqoQ3vHtFFeIbc9BYliwTxqoorQukgWKm4vVksKoTUDJzVhtggbYV5eKUuUYdjirCe
	WSqwrvUSmMbNiQk46CJaxxW7pa1GcWIS3b/wbQJ1ixvu38jVtif5TKwWy8Lz2OTgu8Rc1V
	HumCe/6cdhNJWX9iU9AmkYuY7e6UOEPnfYZe48s7VR2aGwHbFQ0oCxYCIndWDED1zgpRAJ
	lZLUaD+wNNfioYHlF0RPgQMuldZG9f3KJsrTsOAz9Iukrwr0kLfdgmURDj45QAJpjfEJ0/
	cmwH82l0gvSkcad4hCkmbP4NFnuNDhN48nI6/7WAWelEosEbWVEGPzGLPhp2cA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id C2C643837B4; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:57 +0100
Subject: [PATCH can-next v2 14/14] selftests: can: test the J1939 transmit
 session queue
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-14-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Add tests for a message sent while a transmit session is open. The
CAN_RAW peer holds back its CTS or its EOMA, so the session of the first
socket stays open while the test checks what the kernel does with the
next message.

tp_tx_queue_one_socket sends two messages on one socket. The kernel must
start the second session only after the first one is complete.

tp_tx_two_sockets_parallel sends from a second socket with another
source address. Its session must start while the first one waits.

tp_tx_same_addresses_busy sends from a second socket with the same
addresses. The send must fail with EBUSY.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- New in v2.
---
 tools/testing/selftests/net/can/test_j1939_multi.c | 205 +++++++++++++++++++++
 1 file changed, 205 insertions(+)

diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/testing/selftests/net/can/test_j1939_multi.c
index 6b2a1532e822f97313762e14961b310251f2a66b..c54bece1a2d355cbf4342f86de7f5def2c67566d 100644
--- a/tools/testing/selftests/net/can/test_j1939_multi.c
+++ b/tools/testing/selftests/net/can/test_j1939_multi.c
@@ -23,10 +23,14 @@
 /* arbitrary addresses */
 #define SA_LOCAL		0x90	/* the J1939 socket under test */
 #define SA_PEER			0x20	/* the CAN_RAW transport peer */
+#define SA_LOCAL2		0x91	/* another local source address */
 static_assert((SA_LOCAL != SA_PEER) &&
 	      (SA_LOCAL <= J1939_MAX_UNICAST_ADDR) &&
 	      (SA_PEER <= J1939_MAX_UNICAST_ADDR),
 	      "SA_LOCAL and SA_PEER must be two different unicast addresses");
+static_assert((SA_LOCAL2 != SA_LOCAL) && (SA_LOCAL2 != SA_PEER) &&
+	      (SA_LOCAL2 <= J1939_MAX_UNICAST_ADDR),
+	      "SA_LOCAL2 must be a third unicast address");
 /*
  * transported message PGN, an arbitrary PDU2 PGN with the DP bit set so a
  * PGN cut to 16 bits fails the check
@@ -1380,6 +1384,207 @@ TEST_F(j1939_multi, etp_rx_dpo_offset_behind)
 					     ABORT_REASON_BAD_EDPO_OFFSET));
 }
 
+/*
+ * Ask the TP transmit session from SA_LOCAL for all packets in one CTS and
+ * check the DT frames against payload.
+ */
+static bool tp_tx_serve_data_ok(int raw, const uint8_t *payload)
+{
+	unsigned int num_pkts = J1939_NUM_PKTS(TP_SIZE);
+	uint8_t dat[CAN_MAX_DLEN];
+	uint8_t rx_buf[TP_SIZE];
+
+	memset(rx_buf, 0, sizeof(rx_buf));
+
+	cm_dat_init(dat, TP_CMD_CTS);
+	dat[TP_CTS_PKTS_OFF] = num_pkts;
+	dat[TP_CTS_NEXT_OFF] = TP_FIRST_PKT;
+	if (!peer_send_cm_ok(raw, TP_CM, dat))
+		return false;
+
+	if (!recv_dt_block_ok(raw, TP_DT, rx_buf, sizeof(rx_buf), TP_BASE_PKT,
+			      num_pkts))
+		return false;
+
+	return memcmp(rx_buf, payload, sizeof(rx_buf)) == 0;
+}
+
+/* Complete the TP transmit session from SA_LOCAL with EOMA. */
+static bool tp_tx_send_eoma_ok(int raw)
+{
+	uint8_t dat[CAN_MAX_DLEN];
+
+	cm_dat_init(dat, TP_CMD_EOMA);
+	put_le16(&dat[TP_EOMA_SIZE_OFF], TP_SIZE);
+	dat[TP_EOMA_PKTS_OFF] = J1939_NUM_PKTS(TP_SIZE);
+	return peer_send_cm_ok(raw, TP_CM, dat);
+}
+
+/*
+ * Serve a TP transmit session from SA_LOCAL whose RTS the peer has received:
+ * ask for all packets in one CTS, check the DT frames against payload and
+ * complete the session with EOMA.
+ */
+static bool tp_tx_serve_ok(int raw, const uint8_t *payload)
+{
+	return tp_tx_serve_data_ok(raw, payload) && tp_tx_send_eoma_ok(raw);
+}
+
+/*
+ * Open a J1939 socket bound to sa with no PGN and connect it to the peer.
+ * Return the socket, or -1.
+ */
+static int tx_open_connected(int ifindex, uint8_t sa)
+{
+	int s = j1939_open(ifindex, sa, J1939_NO_PGN);
+
+	if (s >= 0 && !j1939_connect_ok(s, ifindex, SA_PEER, PGN_DATA)) {
+		close(s);
+		return -1;
+	}
+	return s;
+}
+
+/*
+ * Wait up to timeout_ms for the TP.CM_RTS of a transmit session from sa to
+ * the peer, and skip other TP control frames on the way. An earlier test
+ * can leave a receive session behind, and its abort comes later.
+ */
+static bool recv_tx_rts_ok(int raw, uint8_t sa, struct can_frame *frame,
+			   int timeout_ms)
+{
+	struct timespec t0, now;
+	long left;
+
+	clock_gettime(CLOCK_MONOTONIC, &t0);
+	for (;;) {
+		clock_gettime(CLOCK_MONOTONIC, &now);
+		left = timeout_ms - timespec_diff_ms(&t0, &now);
+		if (left <= 0)
+			return false;
+		if (!recv_for_peer_ok(raw, J1939_PF(TP_CM), SA_PEER, sa, frame,
+				      left))
+			return false;
+		if (frame->data[J1939_CM_CMD_OFF] == TP_CMD_RTS)
+			return true;
+	}
+}
+
+/*
+ * Open the fixture's J1939 socket on SA_LOCAL, send a TP message of
+ * payload and wait for its RTS.
+ */
+static bool tp_tx_start_ok(FIXTURE_DATA(j1939_multi) *self,
+			   const uint8_t *payload)
+{
+	struct can_frame frame;
+
+	self->j1939 = tx_open_connected(self->ifindex, SA_LOCAL);
+	if (self->j1939 < 0)
+		return false;
+
+	if (!send_all_ok(self->j1939, payload, TP_SIZE))
+		return false;
+
+	return recv_tx_rts_ok(self->raw, SA_LOCAL, &frame,
+			      J1939_RECV_TIMEOUT_MS);
+}
+
+/*
+ * TP TX, two messages on one socket: the second one waits in the queue of
+ * the socket. The kernel must not send its RTS while the first session
+ * waits for its CTS or its EOMA, and must start it when the first session
+ * is complete.
+ */
+TEST_F(j1939_multi, tp_tx_queue_one_socket)
+{
+	uint8_t first[TP_SIZE], second[TP_SIZE];
+	struct can_frame frame;
+	size_t i;
+
+	fill_pattern(first, sizeof(first));
+	for (i = 0; i < sizeof(second); i++)
+		second[i] = ~first[i];
+
+	ASSERT_TRUE(tp_tx_start_ok(self, first));
+	ASSERT_TRUE(send_all_ok(self->j1939, second, sizeof(second)));
+
+	EXPECT_FALSE(recv_tx_rts_ok(self->raw, SA_LOCAL, &frame,
+				    J1939_NEG_RECV_TIMEOUT_MS))
+		TH_LOG("RTS for the second message while the first session waits for its CTS");
+
+	ASSERT_TRUE(tp_tx_serve_data_ok(self->raw, first))
+		TH_LOG("the first message did not go out");
+	EXPECT_FALSE(recv_tx_rts_ok(self->raw, SA_LOCAL, &frame,
+				    J1939_NEG_RECV_TIMEOUT_MS))
+		TH_LOG("RTS for the second message before the EOMA of the first");
+	ASSERT_TRUE(tp_tx_send_eoma_ok(self->raw));
+	ASSERT_TRUE(recv_tx_rts_ok(self->raw, SA_LOCAL, &frame,
+				   J1939_RECV_TIMEOUT_MS))
+		TH_LOG("no RTS for the second message");
+	EXPECT_TRUE(tp_tx_serve_ok(self->raw, second))
+		TH_LOG("the second message did not go out");
+}
+
+/*
+ * TP TX, two sockets with different source addresses: while the session of
+ * the first socket waits for its CTS, the second socket must start its own
+ * session. The first session must then still complete.
+ */
+TEST_F(j1939_multi, tp_tx_two_sockets_parallel)
+{
+	uint8_t payload[TP_SIZE];
+	struct can_frame frame;
+	int other;
+
+	fill_pattern(payload, sizeof(payload));
+	ASSERT_TRUE(tp_tx_start_ok(self, payload));
+	ASSERT_TRUE(errqueue_enable_ack_ok(self->j1939));
+
+	other = tx_open_connected(self->ifindex, SA_LOCAL2);
+	ASSERT_GE(other, 0);
+	ASSERT_TRUE(send_all_ok(other, payload, sizeof(payload)))
+		TH_LOG("send on the second socket failed");
+	EXPECT_TRUE(recv_tx_rts_ok(self->raw, SA_LOCAL2, &frame,
+				   J1939_RECV_TIMEOUT_MS))
+		TH_LOG("no RTS from the second socket while the first session runs");
+
+	EXPECT_TRUE(tp_tx_serve_ok(self->raw, payload))
+		TH_LOG("the first message did not go out");
+	EXPECT_TRUE(errqueue_read_ack_ok(self->j1939))
+		TH_LOG("no TX-completion ACK after the EOMA");
+	close(other);
+}
+
+/*
+ * TP TX, two sockets with the same addresses: while the session of the
+ * first socket runs, a send on the second socket must fail with EBUSY. The
+ * first session must then still complete.
+ */
+TEST_F(j1939_multi, tp_tx_same_addresses_busy)
+{
+	uint8_t payload[TP_SIZE];
+	ssize_t ret;
+	int other;
+
+	fill_pattern(payload, sizeof(payload));
+	ASSERT_TRUE(tp_tx_start_ok(self, payload));
+	ASSERT_TRUE(errqueue_enable_ack_ok(self->j1939));
+
+	other = tx_open_connected(self->ifindex, SA_LOCAL);
+	ASSERT_GE(other, 0);
+	ret = send(other, payload, sizeof(payload), 0);
+	EXPECT_EQ(ret, -1);
+	if (ret == -1)
+		EXPECT_EQ(errno, EBUSY);
+
+	EXPECT_TRUE(tp_tx_serve_ok(self->raw, payload))
+		TH_LOG("the first message did not go out");
+	EXPECT_TRUE(errqueue_read_ack_ok(self->j1939))
+		TH_LOG("no TX-completion ACK after the EOMA");
+	close(other);
+}
+
 int main(int argc, char **argv)
 {
 	return j1939_test_main(argc, argv, J1939_NEEDS_RAW);

-- 
2.47.3

