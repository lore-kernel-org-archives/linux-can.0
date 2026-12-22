Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972898;
	b=3G+8L94Mhg+P0kirjgFghq4pmezAxhTq4wI1vtFSRS5XddOMwuAuiLV0wpk0SHtSCB1w
	 3Hpxp2JgZXsCQnJYnUJxAe+4LjGgp4TrjkfRXQ53kV5URQ9ItFn2Xe3EA0KazdnwTEYSk
	 AC8eRsttpEUpqvmrx6t9PuxaKBgmdgXM6ZQNk9vQkcfFVsfb7IXS6ZBKRt46AOGHGxzI/
	 iOa3VUAaFJLRL3aTrVhBFzNqGZ2GIL5FshoJhUZIfCDogMbrHheJI5FyPc6ZvuHxIZZdy
	 l7N/b/0VBHyZNGkmqciPRSAaDZVUYl8ZiBvZfqkNkSqO404pmBu5Gs/VGg06u9ba+ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=aPKM/sZjUosmnlLbmqcotLBIvjvZ4Rz5NJG1B+4N2RA=;
	b=4CV+iHw7lURHLzOlYfmRWeNQqwPK2abXIGlbN4nUdLNjMC/C/OQdDUZ0QGk+TmA3erLf
	 /gQkBoFdGBWt2XOW5zUf0PGBfVWS13ZfrqTqEcC9NohHbNzBaTHURB/3aoE5/hj5wwXzS
	 KC9bjDK6vTLs5n93IfM4hniXJDQA/IiEFvKBK6hd705Xsr54dntTLztPITeyosud1OJri
	 l9gHeV0mSQXWpkJayg8nVu6K9h4iHEAYT4ZjL7Xsrd2kPTuh5Yl/jnJ+SQZ+hkfI/HMKK
	 Q9l+FifQY6GDM9ysfnuGisvdnRnfNnNRkoPYyKTzGRTrmBkHH8VuMHH6FQMNR39R25Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IdZqvKdS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE527606A336;
	Tue, 22 Dec 2026 20:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE527606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IdZqvKdS
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1EBB5205CBE;
	Tue, 22 Dec 2026 21:54:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aPKM/sZjUosmnlLbmqcotLBIvjvZ4Rz5NJG1B+4N2RA=;
	b=IdZqvKdSrA8tiU+FS1sTcW5BBVtqfkZBSv/LXU1Wyo+IIkwqfV2SWoLKp4moOSHugjmRag
	bTPUhVeMHUIvTBcoTCZ4WRvXeUB/nFUY9j6zrOXZnvkRz4APg8PhEzSEWTi5CQHpaDyz+P
	1wrCiQylaZrJEuId81WM9xMH2EYzviMtoC+Upppvw16lLJKNzW5wN9hBmdmMDcAg5S6euZ
	mOWUZkj8/51rY0FVCdP8eGA70oorVMkaEFNgxzR4C06X9sRHuCNBAxfOLaLPl0VKDkyqEJ
	TQxI93KvyI8Fl+9CV5WMUM1wHq97h2PHOzwX9ldy/DoEyahN6Dv01z+Z/jo6nw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972891; a=rsa-sha256;
	cv=none;
	b=Hf40nlf3IK2/UufyeJbnvml8sk7GvQ12ezN5da2sOpVhiXnUu2+4fFieP2cXtWB2ZprFka
	DkAAmtKXPzx2RKdFE10ZVx3VvVPrqU3+lqNbi4AF7hhFrr7BqTBxfwnnmEsldFve1CSjIS
	A0keMHKps+BDs/OI4D+sXwN72/96V9Z3ZyxNVIhcmeRLT4yt0SVGynnrbBBt0e2x93hHom
	7uWdVCpRKm53QpsDeljU+KsDzdWhdfNioVtRenW5ANdnwnjmyng8Tltvpmj5eC1+FF641I
	TdfS/dkM6a7BFH8SYyD1HnlIlAcchetHT0uIoijO8talv+tMjPGDG8zqTNwb/Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aPKM/sZjUosmnlLbmqcotLBIvjvZ4Rz5NJG1B+4N2RA=;
	b=FqHUOZQCi8mjbS7ZduGVs7w792XKmWeVuqtPDHteQ2drcUOxDSmG6IDA4z1zhR3GVbuxay
	bYDI5K/owIKAmfuYaoMzIoypZ9dJ7/chSqP77aqk/bBkU6fA6JrNdsFgYaRhO6JLwIaIEs
	tJ+fa/n36faXWEChi+qWQ9xBQvbzGIxCwpLyOnJN9DwT52MZfUZgsCyOuMikMrCFQyl5ym
	Nsd/vBOnaD55CRzfLYQyyVQHeuwA4I4ItYPQ8mwEYjzVkMbvMj+NIxYa20Qxb8RKkgHy1s
	iPveJ4Fdo381oN1OlIqZFYvjBw71Y/9TFa+mFTOei4n1aMd0/2JI9K/2JwMELg==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id BDFBA3824A8; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:54 +0100
Subject: [PATCH can-next v2 11/14] selftests: can: test bad and late frames
 in J1939 receive sessions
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
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-11-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Add cases in which the CAN_RAW peer sends a frame that the kernel must
reject or ignore in a J1939 receive session. Accepting such a frame can
deliver a message that no node sent, or keep an aborted session that
blocks the next RTS on the connection.

etp_rx_dpo_offset_too_big sends an ETP.CM_DPO with an offset past the
last packet of the message. The kernel must abort the session with
reason 12, "Bad EDPO offset".

etp_rx_eoma_without_data sends an EOMA and no data packet. The socket
must receive nothing.

tp_rx_bad_dt_after_abort and etp_rx_bad_dpo_after_abort send a bad
frame, which makes the kernel abort the session, and then a second bad
frame, which the kernel must ignore. After the kernel has dropped the
aborted session, a new RTS must get a CTS.

tp_rx_data_after_abort makes the kernel abort the session with a bad
DT, then sends the whole message. The kernel must not answer, and the
socket must receive nothing.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- New in v2.
---
 tools/testing/selftests/net/can/test_j1939_multi.c | 220 ++++++++++++++++++++-
 1 file changed, 216 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/testing/selftests/net/can/test_j1939_multi.c
index ad1085472cbbd6a13d5beb174076c6067ae11999..979d66a7725961245ab1809659491ac22368a661 100644
--- a/tools/testing/selftests/net/can/test_j1939_multi.c
+++ b/tools/testing/selftests/net/can/test_j1939_multi.c
@@ -107,6 +107,8 @@ static_assert(TP_SIZE > UINT8_MAX,
 	      "TP_SIZE must use the high byte of the TP.CM size field");
 static_assert(TP_SIZE % J1939_DT_DATA_LEN != 0,
 	      "the last TP DT frame must be partial, so its fill is checked");
+static_assert(J1939_NUM_PKTS(TP_SIZE) < J1939_DT_SEQ_MAX,
+	      "a DT past the last packet needs a free sequence number");
 
 #define ETP_SIZE		6000U
 static_assert(ETP_SIZE > J1939_TP_MAX_SIZE, "ETP_SIZE must need ETP");
@@ -137,6 +139,8 @@ static_assert(J1939_NUM_PKTS(TP_SIZE) % TP_CTS_LIMIT != 0,
  */
 #define ABORT_REASON_BUSY	1
 #define ABORT_REASON_TIMEOUT	3
+/* ETP only, ISO 11783-3:2014 Table 9 */
+#define ABORT_REASON_BAD_EDPO_OFFSET	12
 
 /*
  * TP responder T2: wait for the next DT after CTS (SAE J1939-21:2001
@@ -167,6 +171,13 @@ static_assert(J1939_NUM_PKTS(TP_SIZE) % TP_CTS_LIMIT != 0,
 #define TP_STRICT_MIN_MS(t)	((t) - TP_STRICT_EARLY_MS)
 #define TP_STRICT_MAX_MS(t)	((t) + TP_STRICT_LATE_MS)
 
+/*
+ * How long the kernel keeps an aborted session before it frees it
+ * (J1939_XTP_ABORT_TIMEOUT_MS in net/can/j1939/j1939-priv.h). A kernel
+ * value, not a spec value.
+ */
+#define KERNEL_ABORT_HOLD_MS	500
+
 /* for any timer: the relaxed bounds must contain the strict bounds */
 static_assert(TP_RELAXED_EARLY_MS >= TP_STRICT_EARLY_MS,
 	      "the relaxed minimum must not be above the strict one");
@@ -496,6 +507,16 @@ static bool tp_rx_open_and_send_rts_ok(int *j1939, int raw, int ifindex,
 			      J1939_NUM_PKTS(TP_SIZE), cts_limit);
 }
 
+/* Send the RTS for an ETP_SIZE message from the peer to the kernel. */
+static bool etp_rx_send_rts_ok(int raw)
+{
+	uint8_t dat[CAN_MAX_DLEN];
+
+	cm_dat_init(dat, ETP_CMD_RTS);
+	put_le32(&dat[ETP_RTS_SIZE_OFF], ETP_SIZE);
+	return peer_send_cm_ok(raw, ETP_CM, dat);
+}
+
 /*
  * TP-RX round-trip: open the j1939 socket, drive a full TP receive from the
  * raw peer advertising cts_limit packets per CTS, and verify the reassembled
@@ -863,14 +884,14 @@ TEST_F(j1939_multi, etp_tx_to_raw)
 		TH_LOG("no TX-completion ACK after the EOMA");
 }
 
-/* Send a TP.CM_Abort control frame from the peer to the kernel. */
-static bool send_abort_ok(int raw, uint8_t reason)
+/* Send a connection abort from the peer to the kernel. */
+static bool send_abort_ok(int raw, pgn_t cm_pgn, uint8_t reason)
 {
 	uint8_t dat[CAN_MAX_DLEN];
 
 	cm_dat_init(dat, TP_CMD_ABORT);
 	dat[TP_ABORT_REASON_OFF] = reason;
-	return peer_send_cm_ok(raw, TP_CM, dat);
+	return peer_send_cm_ok(raw, cm_pgn, dat);
 }
 
 /*
@@ -944,7 +965,7 @@ TEST_F(j1939_multi, tp_rx_abort_from_raw)
 					   self->ifindex, &frame))
 		TH_LOG("failed to open and start the TP rx session");
 
-	ASSERT_TRUE(send_abort_ok(self->raw, ABORT_REASON_BUSY));
+	ASSERT_TRUE(send_abort_ok(self->raw, TP_CM, ABORT_REASON_BUSY));
 
 	/*
 	 * Send all DT frames anyway. A kernel that ignored the abort would
@@ -958,6 +979,197 @@ TEST_F(j1939_multi, tp_rx_abort_from_raw)
 		TH_LOG("socket delivered data despite the abort");
 }
 
+/*
+ * Open an ETP RX j1939 socket, send the RTS for an ETP_SIZE message and
+ * receive the first ETP.CTS.
+ */
+static bool etp_rx_start_session_ok(int *j1939, int raw, int ifindex,
+				    struct can_frame *cts)
+{
+	*j1939 = j1939_open(ifindex, SA_LOCAL, PGN_DATA);
+	if (*j1939 < 0)
+		return false;
+
+	if (!etp_rx_send_rts_ok(raw))
+		return false;
+
+	return recv_kernel_cm_ok(raw, ETP_CM, ETP_CMD_CTS, cts,
+				 J1939_RECV_TIMEOUT_MS);
+}
+
+/* send an ETP.CM_DPO for one packet, with the offset past the last packet */
+static bool send_dpo_past_end_ok(int raw)
+{
+	uint8_t dat[CAN_MAX_DLEN];
+
+	cm_dat_init(dat, ETP_CMD_DPO);
+	dat[ETP_DPO_PKTS_OFF] = 1;
+	put_le24(&dat[ETP_DPO_BASE_OFF], J1939_NUM_PKTS(ETP_SIZE));
+	return peer_send_cm_ok(raw, ETP_CM, dat);
+}
+
+/*
+ * ETP RX, malformed DPO: the offset names a packet past the end of the
+ * message. The kernel must abort the session with reason 12.
+ */
+TEST_F(j1939_multi, etp_rx_dpo_offset_too_big)
+{
+	struct can_frame frame;
+	bool got_abort;
+
+	ASSERT_TRUE(etp_rx_start_session_ok(&self->j1939, self->raw,
+					    self->ifindex, &frame))
+		TH_LOG("no ETP CTS from the kernel after the RTS");
+
+	ASSERT_TRUE(send_dpo_past_end_ok(self->raw));
+
+	/* the kernel must reject the offset and abort the session */
+	got_abort = recv_kernel_cm_ok(self->raw, ETP_CM, TP_CMD_ABORT, &frame,
+				      J1939_RECV_TIMEOUT_MS);
+	EXPECT_TRUE(got_abort)
+		TH_LOG("no ETP abort from the kernel after the bad DPO");
+	if (got_abort)
+		EXPECT_EQ(frame.data[TP_ABORT_REASON_OFF],
+			  ABORT_REASON_BAD_EDPO_OFFSET);
+}
+
+/*
+ * ETP RX, an EOMA before any data: no DT frame has arrived, so the kernel
+ * has nothing to deliver. The EOMA carries SA_LOCAL as its source, so the
+ * kernel takes it for the loopback copy of its own EOMA.
+ */
+TEST_F(j1939_multi, etp_rx_eoma_without_data)
+{
+	uint8_t dat[CAN_MAX_DLEN];
+	struct can_frame frame;
+
+	ASSERT_TRUE(etp_rx_start_session_ok(&self->j1939, self->raw,
+					    self->ifindex, &frame));
+
+	cm_dat_init(dat, ETP_CMD_EOMA);
+	put_le32(&dat[ETP_EOMA_SIZE_OFF], ETP_SIZE);
+	ASSERT_TRUE(send_cm_frame_ok(self->raw, PRIO, ETP_CM, SA_PEER,
+				     SA_LOCAL, dat, PGN_DATA));
+
+	EXPECT_TRUE(recv_none_ok(self->j1939))
+		TH_LOG("socket got a message although no data arrived");
+
+	/*
+	 * End the open session, so that its timeout abort does not reach the
+	 * next test.
+	 */
+	ASSERT_TRUE(send_abort_ok(self->raw, ETP_CM, ABORT_REASON_BUSY));
+}
+
+/*
+ * TP RX, a bad DT while the kernel holds an aborted session: the kernel must
+ * free that session when its abort timer expires. Then a new RTS on the same
+ * connection gets a CTS.
+ */
+TEST_F(j1939_multi, tp_rx_bad_dt_after_abort)
+{
+	uint8_t dat[CAN_MAX_DLEN] = { 0 };
+	struct can_frame frame;
+
+	ASSERT_TRUE(tp_rx_start_session_ok(&self->j1939, self->raw,
+					   self->ifindex, &frame));
+
+	/* a DT whose sequence number is past the last packet */
+	dat[J1939_DT_SEQ_OFF] = J1939_NUM_PKTS(TP_SIZE) + 1;
+	ASSERT_TRUE(send_raw8_ok(self->raw, PRIO, TP_DT, SA_LOCAL, SA_PEER,
+				 dat));
+	ASSERT_TRUE(recv_kernel_cm_ok(self->raw, TP_CM, TP_CMD_ABORT, &frame,
+				      J1939_RECV_TIMEOUT_MS))
+		TH_LOG("no abort from the kernel after the bad DT");
+
+	/* the same DT again, while the kernel holds the aborted session */
+	ASSERT_TRUE(send_raw8_ok(self->raw, PRIO, TP_DT, SA_LOCAL, SA_PEER,
+				 dat));
+
+	poll(NULL, 0, TP_RELAXED_MAX_MS(KERNEL_ABORT_HOLD_MS));
+
+	ASSERT_TRUE(send_tp_rts_ok(self->raw, PRIO, PGN_DATA, SA_LOCAL, SA_PEER,
+				   TP_SIZE, J1939_NUM_PKTS(TP_SIZE),
+				   TP_CTS_ALL));
+	EXPECT_TRUE(recv_kernel_cm_ok(self->raw, TP_CM, TP_CMD_CTS, &frame,
+				      J1939_RECV_TIMEOUT_MS))
+		TH_LOG("no CTS: the aborted session was not freed");
+
+	/*
+	 * End the open session, so that its timeout abort does not reach the
+	 * next test.
+	 */
+	ASSERT_TRUE(send_abort_ok(self->raw, TP_CM, ABORT_REASON_BUSY));
+}
+
+/*
+ * ETP RX, a second bad DPO while the kernel holds the aborted session. As in
+ * tp_rx_bad_dt_after_abort, a new RTS must get a CTS.
+ */
+TEST_F(j1939_multi, etp_rx_bad_dpo_after_abort)
+{
+	struct can_frame frame;
+
+	ASSERT_TRUE(etp_rx_start_session_ok(&self->j1939, self->raw,
+					    self->ifindex, &frame));
+
+	ASSERT_TRUE(send_dpo_past_end_ok(self->raw));
+	ASSERT_TRUE(recv_kernel_cm_ok(self->raw, ETP_CM, TP_CMD_ABORT, &frame,
+				      J1939_RECV_TIMEOUT_MS))
+		TH_LOG("no ETP abort from the kernel after the bad DPO");
+
+	ASSERT_TRUE(send_dpo_past_end_ok(self->raw));
+
+	poll(NULL, 0, TP_RELAXED_MAX_MS(KERNEL_ABORT_HOLD_MS));
+
+	ASSERT_TRUE(etp_rx_send_rts_ok(self->raw));
+	EXPECT_TRUE(recv_kernel_cm_ok(self->raw, ETP_CM, ETP_CMD_CTS, &frame,
+				      J1939_RECV_TIMEOUT_MS))
+		TH_LOG("no ETP CTS: the aborted session was not freed");
+
+	/*
+	 * End the open session, so that its timeout abort does not reach the
+	 * next test.
+	 */
+	ASSERT_TRUE(send_abort_ok(self->raw, ETP_CM, ABORT_REASON_BUSY));
+}
+
+/*
+ * TP RX, the whole message after the kernel aborted the session: the
+ * kernel must send no TP.CM frame and deliver no message.
+ */
+TEST_F(j1939_multi, tp_rx_data_after_abort)
+{
+	unsigned int num_pkts = J1939_NUM_PKTS(TP_SIZE);
+	uint8_t dat[CAN_MAX_DLEN] = { 0 };
+	uint8_t payload[TP_SIZE];
+	struct can_frame frame;
+
+	fill_pattern(payload, sizeof(payload));
+	ASSERT_TRUE(tp_rx_start_session_ok(&self->j1939, self->raw,
+					   self->ifindex, &frame));
+
+	/* a DT whose sequence number is past the last packet */
+	dat[J1939_DT_SEQ_OFF] = num_pkts + 1;
+	ASSERT_TRUE(send_raw8_ok(self->raw, PRIO, TP_DT, SA_LOCAL, SA_PEER,
+				 dat));
+	ASSERT_TRUE(recv_kernel_cm_ok(self->raw, TP_CM, TP_CMD_ABORT, &frame,
+				      J1939_RECV_TIMEOUT_MS))
+		TH_LOG("no abort from the kernel after the bad DT");
+
+	/* every packet of the message, while the kernel holds the session */
+	ASSERT_TRUE(send_tp_dt_burst_ok(self->raw, SA_LOCAL, SA_PEER,
+					TP_FIRST_PKT, num_pkts, payload,
+					sizeof(payload)));
+
+	EXPECT_FALSE(recv_for_peer_ok(self->raw, J1939_PF(TP_CM), SA_PEER,
+				      SA_LOCAL, &frame,
+				      J1939_NEG_RECV_TIMEOUT_MS))
+		TH_LOG("the kernel sent a frame for the aborted session");
+	EXPECT_TRUE(recv_none_ok(self->j1939))
+		TH_LOG("the socket got the aborted message");
+}
+
 int main(int argc, char **argv)
 {
 	return j1939_test_main(argc, argv, J1939_NEEDS_RAW);

-- 
2.47.3

