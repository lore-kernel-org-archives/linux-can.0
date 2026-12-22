Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972900;
	b=RtsDoAdAz1zD35pUgePSZIx8BNC7WY44M1FdJ1raw3ABrs+3hXBVg/PqqBVagPD97Ji/
	 dwCnTMihbvfr018ioXAZavycOEy9tNMNIi9351eJHMakPCalg8nPYyJviXT2Yiqg7l91L
	 Mqihbbc7ccQR63jrIOpGOK3LLO5MD/Ivhxdd+Vn9WtSA2K5ELn2GqNVi6oQzPKMk/JBqq
	 xT9UVfmPONaAMKJu5+mtRAGQd8hf4jlOYTZH/JusQcCEZDNhllfe/wtWwWkpTPGzRln4O
	 AVhmt3tWWQpAvG3l7I4rnVdEb/uA+NWlsB0gVDH+nq7Qfqst0pgF2jUSp1a30mGSwjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=VYP4sDjE+PT0Ozqcv4MZo5U6+/jIsRhBv/5wrZx3bcU=;
	b=EUM9vv69evGo/VQvxv0GxZ12VORFTmddRpboFDjEc9Skl8RndZodFky7SdPEfq/Ik4Wv
	 fTlOPfWkjjA6pwLcThJaeX748gNa9rtoESyv6fbmBI0RkMYFOUlicxRINQI2Y7L7g7mM3
	 Y3+UfSZrZyNTu/AmN6MSVBzI7gc/k/o5BybdE92ABhfGiyolmMkyZjoed30tQ+JwOijPT
	 Uti5cfJrXbIRK4LaNqkPFTtUqpsEfQxB58JtQ6L/6AScW3MHDBZR64R4f/KaaVBsSU8fg
	 JYKyZej/yuoUnRPeXGg8rNmovffjMOqM1RT3X9YNXsf5t399hE18mY4id7K7df/fuMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DFxTmIvg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A9F606A336;
	Tue, 22 Dec 2026 20:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A9F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DFxTmIvg
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3158A205D20;
	Tue, 22 Dec 2026 21:54:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VYP4sDjE+PT0Ozqcv4MZo5U6+/jIsRhBv/5wrZx3bcU=;
	b=DFxTmIvgVnvAZ3dVYw9T2MiyrxzNwtIVo9FtFBG1HQmqhg+BijDE42XHV2vT6d28SuJI/q
	+PLMRor8I8+68VGc5//QgV5j0/mL9vS2Hvrhyx/XKvaAaun4j4N2qABZF5DgDihIPAJ6Ng
	U96+pyYuvFoZGYxt53+8Q4E1TbkDIiYTdHLDvBVz5znce9tgGt/C2Eqi5Uh40o1fQspSOA
	EdWxLaVmEu6VM0wada4kkyh5SkYOqMpFHOri2gc0iwtNdNFpzIodANcfAh9gJnC0fYaayZ
	/KtxdJGiIKpw5HEKcOrXlcnR/3u56J2WVZU1AEKfPt7ZxYTB74vXE134MefYTA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972891; a=rsa-sha256;
	cv=none;
	b=IcvvFw3uma6QiU8q7CPBQd7g7WPrSsjtyte550qED6sxm/ivyceJTW1OTrfkPVb/2vjQMb
	2MPfWFS3GDCHK8hNOjNZgUHjQ2h1/FwBI6NtsyniJ5mKpser8aFkkSytP4sEAEgziUWJWL
	lMtgnSfah+wAvtN2NRqf1K9QNfMo25HsEwi1w2mVdHgkg1SwP3UB8nn2bzP6aA5gxlE+T9
	ByA4CIjMTpbm8YcN+mqbLhwbGrNh2pwlFD3VLwpnzK1XWel0dcHUHKVCiffxZBq5a2JrGc
	TAb9hzC0A1j8T4H+ThXGsK40zZvv2JE9aeJXP5QqTA/Hn99FOLbgCuE2vKl83w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VYP4sDjE+PT0Ozqcv4MZo5U6+/jIsRhBv/5wrZx3bcU=;
	b=Mj5inWNPciYo71Ccho6vesf+Bw0W5RwYtmt+FzzkftxMaCy8WAGb5KBOpLNaAjdwrrdyzL
	3VWXtRmD+5qruKYEWqUMgzv7i8T9YXUonXBrbElotIAlwgxe7SVeCQ84hpQhNneMYndemS
	Me5N9gY7++BM6Eu5vwXIL4hLs86u0jgwsak9+Jb2UZwcEU3Q017vPM4Do1x6m6buwOzRXX
	7jlcbszksBec5mXcW6nHbR3AqoDNlKug+/56DMMtLgCfnbHiianAyfFtwDUoEAj4vPVERF
	3/W3KUhRkM8cvB7tOOccSAjpk6LPH0OP2j3u6l8YJFyRA3gmEQWxtxWfwPcFTQ==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id C12CA38379C; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:56 +0100
Subject: [PATCH can-next v2 13/14] selftests: can: test packet counts and
 DPO offsets in J1939 receive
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
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-13-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Add cases in which the CAN_RAW peer sends a TP.CM_RTS or ETP.CM_DPO that
the kernel must reject.

tp_rx_rts_short_total and tp_rx_rts_zero_total_eoma send an RTS whose
packet count does not fit its size, the second one followed by an EOMA
with a local source address. The socket must receive nothing.

etp_rx_foreign_dpo_after_abort sends a DPO for another PGN while the
kernel holds an aborted session with the peer. The kernel must abort
that PGN, as it does while the session is active.

etp_rx_dpo_offset_ahead and etp_rx_dpo_offset_behind send a DPO whose
offset is one packet too far, or points back into data already
received. The kernel must abort the session with reason 12.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- New in v2.
---
 tools/testing/selftests/net/can/test_j1939_multi.c | 171 +++++++++++++++++++++
 1 file changed, 171 insertions(+)

diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/testing/selftests/net/can/test_j1939_multi.c
index 0e4e1bf766dda93a76eee768b4a695f38db188b6..6b2a1532e822f97313762e14961b310251f2a66b 100644
--- a/tools/testing/selftests/net/can/test_j1939_multi.c
+++ b/tools/testing/selftests/net/can/test_j1939_multi.c
@@ -36,6 +36,10 @@ static_assert(PGN_DATA & J1939_PGN_DP, "PGN_DATA must have the DP bit set");
 static_assert(!J1939_IS_PDU1(PGN_DATA) && PGN_DATA <= J1939_PGN_MAX,
 	      "PGN_DATA must be a valid PDU2 PGN");
 
+/* a second PDU2 PGN, for a frame that belongs to no session */
+#define PGN_FOREIGN		(J1939_PGN_DP | 0x0fef0)
+static_assert(PGN_FOREIGN != PGN_DATA, "PGN_FOREIGN must differ from PGN_DATA");
+
 /*
  * Priority for the TP and ETP frames this test injects as the CAN_RAW
  * peer. SAE J1939-21:2001 lists 7 as the TP.CM/TP.DT default and
@@ -144,8 +148,14 @@ static_assert(J1939_NUM_PKTS(TP_SIZE) % TP_CTS_LIMIT != 0,
 #define ABORT_REASON_BUSY	1
 #define ABORT_REASON_TIMEOUT	3
 /* ETP only, ISO 11783-3:2014 Table 9 */
+#define ABORT_REASON_BAD_EDPO_PGN	10
 #define ABORT_REASON_BAD_EDPO_OFFSET	12
 
+/* the smallest total packet count a TP.CM_RTS may carry (ISO 11783-3:2014) */
+#define TP_RTS_MIN_PKTS		2
+static_assert(TP_RTS_MIN_PKTS < J1939_NUM_PKTS(TP_SIZE),
+	      "the short RTS count must be below the count for TP_SIZE");
+
 /*
  * TP responder T2: wait for the next DT after CTS (SAE J1939-21:2001
  * section 5.10.2.4 and Figure C1).
@@ -1209,6 +1219,167 @@ TEST_F(j1939_multi, tp_rx_data_after_abort)
 		TH_LOG("the socket got the aborted message");
 }
 
+/* Send an ETP.CM_DPO for pgn: pkts packets after the first base packets. */
+static bool send_etp_dpo_ok(int raw, pgn_t pgn, uint8_t pkts,
+			    unsigned int base)
+{
+	uint8_t dat[CAN_MAX_DLEN];
+
+	cm_dat_init(dat, ETP_CMD_DPO);
+	dat[ETP_DPO_PKTS_OFF] = pkts;
+	put_le24(&dat[ETP_DPO_BASE_OFF], base);
+	return send_cm_frame_ok(raw, PRIO, ETP_CM, SA_LOCAL, SA_PEER, dat, pgn);
+}
+
+/* Receive an ETP abort from the kernel and check its reason. */
+static bool recv_etp_abort_reason_ok(int raw, uint8_t reason)
+{
+	struct can_frame frame;
+
+	if (!recv_kernel_cm_ok(raw, ETP_CM, TP_CMD_ABORT, &frame,
+			       J1939_RECV_TIMEOUT_MS)) {
+		fprintf(stderr, "# no ETP abort from the kernel\n");
+		return false;
+	}
+	if (frame.data[TP_ABORT_REASON_OFF] != reason) {
+		fprintf(stderr, "# ETP abort reason %u, expected %u\n",
+			frame.data[TP_ABORT_REASON_OFF], reason);
+		return false;
+	}
+	return true;
+}
+
+/*
+ * TP RX, an RTS whose total packet count is too small for its size. The kernel
+ * must not deliver a message of the announced size built from fewer packets.
+ */
+TEST_F(j1939_multi, tp_rx_rts_short_total)
+{
+	uint8_t payload[TP_SIZE];
+	struct can_frame frame;
+
+	fill_pattern(payload, sizeof(payload));
+	self->j1939 = j1939_open(self->ifindex, SA_LOCAL, PGN_DATA);
+	ASSERT_GE(self->j1939, 0);
+
+	ASSERT_TRUE(send_tp_rts_ok(self->raw, PRIO, PGN_DATA, SA_LOCAL, SA_PEER,
+				   TP_SIZE, TP_RTS_MIN_PKTS, TP_CTS_ALL));
+	if (recv_kernel_cm_ok(self->raw, TP_CM, TP_CMD_CTS, &frame,
+			      J1939_RECV_TIMEOUT_MS))
+		ASSERT_TRUE(send_tp_dt_burst_ok(self->raw, SA_LOCAL, SA_PEER,
+						TP_FIRST_PKT,
+						frame.data[TP_CTS_PKTS_OFF],
+						payload, sizeof(payload)));
+
+	EXPECT_TRUE(recv_none_ok(self->j1939))
+		TH_LOG("socket got a %d byte message from %d packets",
+		       TP_SIZE, TP_RTS_MIN_PKTS);
+}
+
+/*
+ * TP RX, an RTS with a total packet count of zero, then an EOMA with SA_LOCAL
+ * as its source. The kernel must not deliver a message.
+ */
+TEST_F(j1939_multi, tp_rx_rts_zero_total_eoma)
+{
+	uint8_t dat[CAN_MAX_DLEN];
+
+	self->j1939 = j1939_open(self->ifindex, SA_LOCAL, PGN_DATA);
+	ASSERT_GE(self->j1939, 0);
+
+	ASSERT_TRUE(send_tp_rts_ok(self->raw, PRIO, PGN_DATA, SA_LOCAL, SA_PEER,
+				   TP_SIZE, 0, TP_CTS_ALL));
+
+	cm_dat_init(dat, TP_CMD_EOMA);
+	put_le16(&dat[TP_EOMA_SIZE_OFF], TP_SIZE);
+	dat[TP_EOMA_PKTS_OFF] = 0;
+	ASSERT_TRUE(send_cm_frame_ok(self->raw, PRIO, TP_CM, SA_PEER, SA_LOCAL,
+				     dat, PGN_DATA));
+
+	EXPECT_TRUE(recv_none_ok(self->j1939))
+		TH_LOG("socket got a message although no data arrived");
+}
+
+/*
+ * ETP RX, a DPO for another PGN while the kernel holds an aborted session with
+ * the peer. The kernel must answer it with an abort for that PGN, reason 10, as
+ * it does for an active session.
+ */
+TEST_F(j1939_multi, etp_rx_foreign_dpo_after_abort)
+{
+	struct can_frame frame;
+	bool got_abort;
+
+	ASSERT_TRUE(etp_rx_start_session_ok(&self->j1939, self->raw,
+					    self->ifindex, &frame));
+
+	ASSERT_TRUE(send_dpo_past_end_ok(self->raw));
+	ASSERT_TRUE(recv_kernel_cm_ok(self->raw, ETP_CM, TP_CMD_ABORT, &frame,
+				      J1939_RECV_TIMEOUT_MS))
+		TH_LOG("no ETP abort from the kernel after the bad DPO");
+
+	ASSERT_TRUE(send_etp_dpo_ok(self->raw, PGN_FOREIGN, 1, 0));
+
+	/* skip aborts for PGN_DATA, from this or an earlier session */
+	do {
+		got_abort = recv_cm_cmd_ok(self->raw, J1939_PF(ETP_CM), SA_PEER,
+					   SA_LOCAL, &frame,
+					   J1939_RECV_TIMEOUT_MS, TP_CMD_ABORT);
+	} while (got_abort &&
+		 get_le24(&frame.data[J1939_CM_PGN_OFF]) != PGN_FOREIGN);
+	ASSERT_TRUE(got_abort)
+		TH_LOG("no abort for the DPO with the other PGN");
+	EXPECT_EQ(frame.data[TP_ABORT_REASON_OFF], ABORT_REASON_BAD_EDPO_PGN);
+}
+
+/*
+ * ETP RX, a DPO whose offset is the next packet number of the CTS, not one
+ * less. The kernel must abort the session with reason 12.
+ */
+TEST_F(j1939_multi, etp_rx_dpo_offset_ahead)
+{
+	struct can_frame frame;
+	unsigned int next;
+
+	ASSERT_TRUE(etp_rx_start_session_ok(&self->j1939, self->raw,
+					    self->ifindex, &frame));
+	next = get_le24(&frame.data[ETP_CTS_NEXT_OFF]);
+
+	ASSERT_TRUE(send_etp_dpo_ok(self->raw, PGN_DATA,
+				    frame.data[ETP_CTS_PKTS_OFF], next));
+
+	EXPECT_TRUE(recv_etp_abort_reason_ok(self->raw,
+					     ABORT_REASON_BAD_EDPO_OFFSET));
+}
+
+/*
+ * ETP RX, after one short block a DPO whose offset points back into data
+ * already received. The kernel must abort the session with reason 12.
+ */
+TEST_F(j1939_multi, etp_rx_dpo_offset_behind)
+{
+	static uint8_t payload[ETP_SIZE];
+	struct can_frame frame;
+
+	fill_pattern(payload, sizeof(payload));
+	ASSERT_TRUE(etp_rx_start_session_ok(&self->j1939, self->raw,
+					    self->ifindex, &frame));
+
+	ASSERT_TRUE(send_etp_dpo_ok(self->raw, PGN_DATA, ETP_DPO_SHORT_PKTS,
+				    TP_BASE_PKT));
+	ASSERT_TRUE(send_dt_burst_ok(self->raw, PRIO, ETP_DT, SA_LOCAL,
+				     SA_PEER, TP_FIRST_PKT, ETP_DPO_SHORT_PKTS,
+				     payload, sizeof(payload), TP_FIRST_PKT));
+	ASSERT_TRUE(recv_kernel_cm_ok(self->raw, ETP_CM, ETP_CMD_CTS, &frame,
+				      J1939_RECV_TIMEOUT_MS))
+		TH_LOG("no second ETP CTS after the first short block");
+
+	ASSERT_TRUE(send_etp_dpo_ok(self->raw, PGN_DATA, 1, TP_BASE_PKT));
+
+	EXPECT_TRUE(recv_etp_abort_reason_ok(self->raw,
+					     ABORT_REASON_BAD_EDPO_OFFSET));
+}
+
 int main(int argc, char **argv)
 {
 	return j1939_test_main(argc, argv, J1939_NEEDS_RAW);

-- 
2.47.3

