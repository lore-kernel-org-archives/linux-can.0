Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972899;
	b=h8DDKaV7UYBAK2vumo5nxeaI1ANMsT7WOcFM22JCvM/2H4JlTONCfMwmZLeizcxECE2Z
	 DMfUJBsL9yTeKEs3qri9KZQeDHIGih15Yi8rHlxhQDYLuePNDkXgNOCFF0zbX8giLfecY
	 LAthWj6KhMcByWIhxk2n+4jFat6ylHgRUbK90ha25Di03oXRqm/XJhVXfCRjd+m03xxVU
	 oJsMTi9O6kslnlWnW60BhbtDinAGMfMxNXYmI+NCCc35pS2uSByrPRz0EQAU9gzRIAgkz
	 SmvT0trDRjFw3BrxqpYSD+FbkVulmxnmCIwCgDzxBciApuFiTdZSThsyDN73pMgW5GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=+IAWzfqyitN9dlmsb8P84Z/nxkomQpiCErjS+YJWrDE=;
	b=lYJkOOs7xnef29WYJ/1OP6Qfttu+9vMLbz5EUteQe5UmoZZ7BRHGEv0GjiQt/lN9EcPF
	 tXpCuQtde4e8IyFOHPpUhvaBvKWhP6yCr13/r8By3/+RDrva8HMlxKKQPObbO9o2xhmXm
	 XfjE9db+lx3DrADB/GjmE86qabNetR44XCjWJCyzBH8dkA7iZrgMCj1G8uauP0w1lMowj
	 rUhxpA+sCZIt43Gz1h2QOrk6mVZ/RtwFKouHQCw8gv7sFLWIcUjpZXRS4/FUKFNMPTCwJ
	 JgJ7TP0xk/a53has1Dxk3/oXfEOFGoT76DAgm4rA26C9KxorfMImE9mPpWbufJTacDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=b8VUssdI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AD1606A33E;
	Tue, 22 Dec 2026 20:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AD1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=b8VUssdI
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2045B205CFC;
	Tue, 22 Dec 2026 21:54:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+IAWzfqyitN9dlmsb8P84Z/nxkomQpiCErjS+YJWrDE=;
	b=b8VUssdIyU+jIiR1DclDaVJeqzzk1VXlsPl9i0SnIwrZsaEqRY+6aP2KcGHhdpoc/ZsKg+
	1FCGDCs1ITDKwIIAlm51Cc4hjv9PenQBWbqBpRgkHvgpCxppwgTQ4Adp0UtpPgsbagdNfB
	dwxETV6yMtjebnodLeLIO+/04a+ORi0YuJ8rT1Zo9F1kgFksLP3bTdOgLtNjzvsfMUhoy0
	otflU+NF3y3Vc06dz5vLg4jBV5HUqFOsiBjinPuj18sCzVTND1fokY0bnQbCHi5ESp7ahW
	Pt+iLu2dg+z4ZgOsXcsp6tBBJmT3PvGc32EqieC5mXkoYma3JQoEhxG9CbNMzA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972891; a=rsa-sha256;
	cv=none;
	b=VselwII/O+4SDWSBx41ZFEeFiDjzFtRUtCf52fF3GwUAheZs3OiNNjqACrP2n/A36YfoTt
	x9HKwwoSt9BVO/4NS+gbdnkJmcZG6gTFHSEiKvJJjc9YPVj7x0zoouRXUjmNxB+YLZFXPS
	f2CLYaEK8GZur4ozihd+89Lh2EqveknLMjWWee4SgFmTr7QyXtrx66N7M6+tRKIl1QPCwy
	pZgzgusU8D2YiFvVHdWEOmLqpFtGGVPVCP4QlWTAQU1L3x7EdvM0RLQ6LIe5ZoOv6Py/tx
	As5+fudZLhewgLgZn6AivXdGyYBBOMO5uUkX2dT9KZgnlOorQmuJrEHfiMBrOw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+IAWzfqyitN9dlmsb8P84Z/nxkomQpiCErjS+YJWrDE=;
	b=DdZpsyAniGRF9h+35pjdT2FSKJO6FIeTQxZabkVd4pyCvrKQiOoVjSw/ltV58PJK+fUxan
	CnY1Wsr7X/fQmmqxaZXO3qHCQ15kevzzu1TEihO9w9b+sWPQekqCjx3uX5GDHfPIgLWSKD
	gyYMq0dlIw3eab9t4ccN9OoCmJmHCMSDARpHlMnTjwHIvh01cgRWz4/sXYWs+gRjuEzne2
	HeLHdFVvevBWG6lToKKLAUBNiD3b2HLmzRGEtz1YpBkqQH1cxeyk0OGePcOAZLdtkLa2ef
	XoBexEnNIerIQbUS7W+OHc7YSrZaxt1T62lIwQsDGF0E/h0I/WkmkmJRIq5f+Q==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id BF998382A98; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:55 +0100
Subject: [PATCH can-next v2 12/14] selftests: can: test short DPO blocks in
 J1939 ETP receive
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
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-12-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Add etp_rx_short_dpo_blocks: the CAN_RAW peer answers an ETP.CTS for
255 packets with a DPO for 16, which ISO 11783-3:2014 section 5.11.4.1
NOTE 4 allows. The kernel must send the next ETP.CTS after those
packets, and the J1939 socket must get the whole message.

etp_rx_from_raw and the new case share one round trip, which takes the
largest DPO block as an argument.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- New in v2.
---
 tools/testing/selftests/net/can/test_j1939_multi.c | 77 ++++++++++++++++------
 1 file changed, 58 insertions(+), 19 deletions(-)

diff --git a/tools/testing/selftests/net/can/test_j1939_multi.c b/tools/testing/selftests/net/can/test_j1939_multi.c
index 979d66a7725961245ab1809659491ac22368a661..0e4e1bf766dda93a76eee768b4a695f38db188b6 100644
--- a/tools/testing/selftests/net/can/test_j1939_multi.c
+++ b/tools/testing/selftests/net/can/test_j1939_multi.c
@@ -91,6 +91,10 @@ static_assert(!J1939_IS_PDU1(PGN_DATA) && PGN_DATA <= J1939_PGN_MAX,
  * kernel's ETP block (pkt.block, applied in j1939_session_tx_cts()).
  */
 #define ETP_CTS_MAX_PKTS	UINT8_MAX
+/* a DPO block shorter than the ETP_CTS_MAX_PKTS block the kernel asks for */
+#define ETP_DPO_SHORT_PKTS	16U
+static_assert(ETP_DPO_SHORT_PKTS < ETP_CTS_MAX_PKTS,
+	      "a short DPO block must be shorter than the ETP.CTS block");
 /* TP and ETP packet numbers start at 1 */
 #define TP_FIRST_PKT		1
 /* TP counts DT sequence numbers from the start of the message */
@@ -367,9 +371,11 @@ static bool tp_serve_cts_ok(int raw, const uint8_t *payload, size_t size,
 /*
  * Answer each ETP.CTS from the kernel with a DPO and the block's DT frames,
  * until all size bytes of payload are delivered. Each ETP.CTS must ask
- * for a full block of ETP_CTS_MAX_PKTS packets, or for the rest.
+ * for a full block of ETP_CTS_MAX_PKTS packets, or for the rest. Each DPO
+ * block holds at most dpo_pkts_max of the packets the ETP.CTS asked for.
  */
-static bool etp_rx_serve_cts_ok(int raw, const uint8_t *payload, size_t size)
+static bool etp_rx_serve_cts_ok(int raw, const uint8_t *payload, size_t size,
+				unsigned int dpo_pkts_max)
 {
 	uint8_t dat[CAN_MAX_DLEN];
 	struct can_frame frame;
@@ -393,6 +399,9 @@ static bool etp_rx_serve_cts_ok(int raw, const uint8_t *payload, size_t size)
 				   ETP_CTS_MAX_PKTS))
 			return false;
 
+		if (cts_pkts > dpo_pkts_max)
+			cts_pkts = dpo_pkts_max;
+
 		cm_dat_init(dat, ETP_CMD_DPO);
 		dat[ETP_DPO_PKTS_OFF] = cts_pkts;
 		put_le24(&dat[ETP_DPO_BASE_OFF], next - 1);
@@ -763,35 +772,65 @@ TEST_F(j1939_multi, tp_tx_rts_cts_timeout)
 }
 
 /*
- * ETP RX: the CAN_RAW peer transmits an ETP message to the J1939 socket.
- * The kernel requests blocks with ETP.CTS; raw answers each with a DPO and
- * the block's DT frames. The payload spans several ETP.CTS blocks.
+ * ETP RX round trip against the raw peer: raw sends an ETP RTS and answers
+ * each ETP.CTS with a DPO and at most dpo_pkts_max DT frames, then the J1939
+ * socket must get the exact message. Returns the kernel's EOMA via
+ * *eoma_out.
  */
-TEST_F(j1939_multi, etp_rx_from_raw)
+static bool etp_rx_roundtrip_ok(FIXTURE_DATA(j1939_multi) *self,
+				unsigned int dpo_pkts_max,
+				struct can_frame *eoma_out)
 {
 	static uint8_t payload[ETP_SIZE];
-	uint8_t dat[CAN_MAX_DLEN];
-	struct can_frame frame;
 
 	fill_pattern(payload, sizeof(payload));
 
 	self->j1939 = j1939_open(self->ifindex, SA_LOCAL, PGN_DATA);
-	ASSERT_GE(self->j1939, 0);
+	if (self->j1939 < 0)
+		return false;
 
-	cm_dat_init(dat, ETP_CMD_RTS);
-	put_le32(&dat[ETP_RTS_SIZE_OFF], ETP_SIZE);
-	ASSERT_TRUE(peer_send_cm_ok(self->raw, ETP_CM, dat));
+	if (!etp_rx_send_rts_ok(self->raw))
+		return false;
 
-	ASSERT_TRUE(etp_rx_serve_cts_ok(self->raw, payload, sizeof(payload)));
+	if (!etp_rx_serve_cts_ok(self->raw, payload, sizeof(payload),
+				 dpo_pkts_max))
+		return false;
 
-	ASSERT_TRUE(recv_kernel_cm_ok(self->raw, ETP_CM, ETP_CMD_EOMA, &frame,
-				      J1939_RECV_TIMEOUT_MS))
-		TH_LOG("no well-formed ETP EOMA from kernel after last DT");
+	if (!recv_kernel_cm_ok(self->raw, ETP_CM, ETP_CMD_EOMA, eoma_out,
+			       J1939_RECV_TIMEOUT_MS))
+		return false;
+
+	return recv_verify_ok(self->j1939, payload, sizeof(payload),
+			      J1939_RECV_TIMEOUT_MS);
+}
+
+/*
+ * ETP RX: the CAN_RAW peer transmits an ETP message to the J1939 socket.
+ * The kernel requests blocks with ETP.CTS; raw answers each with a DPO and
+ * the block's DT frames. The payload spans several ETP.CTS blocks.
+ */
+TEST_F(j1939_multi, etp_rx_from_raw)
+{
+	struct can_frame frame;
+
+	ASSERT_TRUE(etp_rx_roundtrip_ok(self, ETP_CTS_MAX_PKTS, &frame))
+		TH_LOG("ETP RX round-trip against the raw peer failed");
 	EXPECT_EQ(get_le32(&frame.data[ETP_EOMA_SIZE_OFF]), ETP_SIZE);
+}
 
-	EXPECT_TRUE(recv_verify_ok(self->j1939, payload, sizeof(payload),
-				   J1939_RECV_TIMEOUT_MS))
-		TH_LOG("J1939 socket did not get the exact ETP message");
+/*
+ * ETP RX, short DPO blocks: raw answers an ETP.CTS for ETP_CTS_MAX_PKTS
+ * packets with a DPO for ETP_DPO_SHORT_PKTS, which ISO 11783-3:2014 section
+ * 5.11.4.1 NOTE 4 allows. The kernel must send the next ETP.CTS after the
+ * announced packets.
+ */
+TEST_F(j1939_multi, etp_rx_short_dpo_blocks)
+{
+	struct can_frame frame;
+
+	ASSERT_TRUE(etp_rx_roundtrip_ok(self, ETP_DPO_SHORT_PKTS, &frame))
+		TH_LOG("ETP RX round-trip with short DPO blocks failed");
+	EXPECT_EQ(get_le32(&frame.data[ETP_EOMA_SIZE_OFF]), ETP_SIZE);
 }
 
 /*

-- 
2.47.3

