Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895139;
	b=NZ9fJHrMqkL13cjfZQaw+VU7MGYwy0SL6LjBBNY8mJpR0Blqlr2NkTipIM5FhfKxxowJ
	 P4AW/+NzR8v0fsvQp90IbfjXMFzNiUDSeyVv2Zs9WJnQkrJAjYdpYBS0jUJvI9a3qyS8D
	 px4E3BD/bfkdDgdq71CMRf7dE4zRTXsQl9v20bxE9xFa0nXi0gkp23uPmIzZYJTkG2kNi
	 sYfC0ffgHUYxoRrDdFzdo9aAkL16X5GlHm8TFWn2GTDwMO5mmSgEoNnCnY3mj9xqapaEo
	 ieWViZx3eEvyl0yhgzkC5f0CWO/xs2MaZ8IGbDzs8tqD2+v27XAEEN7WGtYYmB1dHiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895139;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Hs3QYKlHKFblazfHdEO/nv8a/2notdj9pcEYmCal+8=;
	b=4kxHnxcNCP8zWfswILzJjYlNHbDV2pfHKBKDoqNGyFonGO06169D1GSfSKmfbY4EZbYD
	 F0u7hI4Q31ow6CC/VvkzliDH4HfY1iqXGfh56y4hfmEzgcvc1pkVvn4g+EbN7VlIFcfaV
	 iXYQz3UgJt5a+ISb3zyWwVhx6p8YpTlEoOXY4IixfNI+DTdMhXkqaVeMYjhjpxEC3Yw9I
	 xk8iShl3zi1ZglaWBRNzr0MVPEIN+oPIudRdjxwtCyVCCsjXFl3pbkJO6m3agH25CPKDn
	 u8l4NNHYMFZKC6+2sdcTsvEG6v/AtpFSJHwTMYKpxwwX7KWVe7vJ0KD2eN3TWDNPi4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DuaQGOF+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A9B606A68B;
	Thu, 10 Dec 2026 09:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A9B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DuaQGOF+
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8EC56205C63;
	Thu, 10 Dec 2026 10:32:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895134;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2Hs3QYKlHKFblazfHdEO/nv8a/2notdj9pcEYmCal+8=;
	b=DuaQGOF+3bIGnS5vOC2kWr4gqDeYcov583y2KkmbiFvMUUSnxSpTWUWda9n9C7M0PuLhFg
	fJlPwkixheEIyFLLsMtXZThB9JrHPR0A1JNJ0It7uyvfZNpZPPqCobCB0YDnhqWoHuWSyv
	PvZ/ETFEZZ7C4tRS1srhhOFzwbuelKsrS/tSDHQbh5B6QMJ7SLFA6hOOJEPm3o430Uyenv
	85YAU/3CsI2q2HLwS8ujAg138Ex4lTOk3qYSRLh5P/2y+3ZnrOivUr5RKnmDqd67Bccqnb
	cJVTMSs9RCdHr/F/ChPdfn4NROUNQj+w+XPzMFs4GmcwkMGQsS54ShIEUBEX4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895134;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2Hs3QYKlHKFblazfHdEO/nv8a/2notdj9pcEYmCal+8=;
	b=OpG02dGIm3fmzLWnfHW1ryv6y9MLpMhc3BqGalsceAteGhTnW828fAFe7EghFA2y8K5Wst
	N5qfajNj/7iJyEGdceCIGTYIdHm5+Sd+B1FAf4ucaL9WCm2BNypkSShP7aHN7FHOTr/l7P
	e6tLKIlBPd68dWFNjkaGqsC1MpsKb2RgrZYGNxG+DOXUAAJ2i3XDmqBzwPTTllibN5JGI+
	uuO6dNyXBdg5G9f1/JirQ73JAhFKOoSNIlV78PtdA9ZyfNC5D2Xztui8vZFsSBZqes4qbq
	GmsgU75Qi3VfBb1NRT/MDCUPZSXKSxHZDNZGY0wJvaAyG1G4NdLOzXl4dwVPqg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895134; a=rsa-sha256;
	cv=none;
	b=Ewwh8xkA+X9peqCKI6jd8DaGug2F//X0KgiSrmjkoi21OG2NHEarmt5e16W6qONvBKQp2I
	qXqhRLMWUjfdxts6t2W1CScqtYTxhX19ODr/bqTzohnlpJmDRxp5Y8hJyrr6+gSuUMBk7P
	MNwlY+85dPIbPzUu7WPF2ycHo03PQnZMB+FqB28yvoqJdwC7eP/LYS5/fDCTcsg2Ri2Oc8
	XtjlMlDlOnXPZntdnFWUfhKwILM0Rh6Qt+cej+Fryvu4uJkprghGCBi/DT9y8jp4Yg/tqY
	/V40d8L1HmWg6sdbVRtoEkQdxf5+iDgoWLPDoV6ow935s0NItwrubxorPhclAg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 06/33] selftests: can: add J1939 wire-format tests against CAN_RAW
Date: Thu, 10 Dec 2026 10:27:38 +0100
Message-ID: <20261210093211.3771009-7-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210093211.3771009-1-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Oleksij Rempel <o.rempel@pengutronix.de>

Check J1939 single frames against a CAN_RAW socket in both directions,
for PDU1 and PDU2, both with the DP bit set: the CAN id and payload of a
J1939 send, and the payload, source address and PGN that the J1939
socket gets for an injected frame.

The base test sends between two J1939 sockets, so a CAN id encoding bug
and a matching decoding bug in the kernel cancel out there. CAN_RAW does
not use the J1939 code, so it checks each direction on its own.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Link: https://patch.msgid.link/20261130-j1939-selftests-v7-6-2491693ccb8d@pengutronix.de
[mkl: switch to static_assert()]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 tools/testing/selftests/net/can/.gitignore    |   1 +
 tools/testing/selftests/net/can/Makefile      |   1 +
 .../selftests/net/can/test_j1939_wire.c       | 202 ++++++++++++++++++
 .../selftests/net/can/test_j1939_wire.sh      |   4 +
 4 files changed, 208 insertions(+)
 create mode 100644 tools/testing/selftests/net/can/test_j1939_wire.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_wire.sh

diff --git a/tools/testing/selftests/net/can/.gitignore b/tools/testing/selftests/net/can/.gitignore
index 1a6e89cdceb4..6c6b18a9deda 100644
--- a/tools/testing/selftests/net/can/.gitignore
+++ b/tools/testing/selftests/net/can/.gitignore
@@ -3,4 +3,5 @@ j1939_gw
 test_j1939_addr
 test_j1939_base
 test_j1939_opts
+test_j1939_wire
 test_raw_filter
diff --git a/tools/testing/selftests/net/can/Makefile b/tools/testing/selftests/net/can/Makefile
index 604394a69818..3001b4777c04 100644
--- a/tools/testing/selftests/net/can/Makefile
+++ b/tools/testing/selftests/net/can/Makefile
@@ -10,6 +10,7 @@ TEST_PROGS := \
 	test_j1939_addr.sh \
 	test_j1939_base.sh \
 	test_j1939_opts.sh \
+	test_j1939_wire.sh \
 	test_raw_filter.sh \
 # end of TEST_PROGS
 
diff --git a/tools/testing/selftests/net/can/test_j1939_wire.c b/tools/testing/selftests/net/can/test_j1939_wire.c
new file mode 100644
index 000000000000..334975425ca8
--- /dev/null
+++ b/tools/testing/selftests/net/can/test_j1939_wire.c
@@ -0,0 +1,202 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause)
+/*
+ * J1939 wire-format selftests: a J1939 socket against CAN_RAW.
+ *
+ * Run by test_j1939_wire.sh, see j1939_tests.h.
+ */
+#include <errno.h>
+
+#include "j1939_tests.h"
+
+/* arbitrary addresses and PGNs, within the asserts below */
+#define SA_LOCAL		0x90	/* the J1939 socket under test */
+#define SA_PEER			0x20	/* the CAN_RAW peer */
+/* a destination-specific and a broadcast PGN, both with DP set */
+#define PGN_PDU1		(J1939_PGN_DP | 0x0ab00)
+#define PGN_PDU2		(J1939_PGN_DP | 0x0feee)
+static_assert(J1939_IS_PDU1(PGN_PDU1) && !J1939_IS_PDU1(PGN_PDU2),
+	      "PGN_PDU1 must be PDU1 and PGN_PDU2 must be PDU2");
+static_assert((PGN_PDU1 & J1939_PGN_DP) && (PGN_PDU2 & J1939_PGN_DP),
+	      "both PGNs must have the DP bit set");
+static_assert((PGN_PDU1 & UINT8_MAX) == 0,
+	      "the kernel rejects a PDU1 PGN whose PS byte is not 0");
+static_assert(PGN_PDU1 <= J1939_PGN_MAX && PGN_PDU2 <= J1939_PGN_MAX,
+	      "PGN_PDU1 and PGN_PDU2 must be valid PGNs");
+static_assert((SA_LOCAL != SA_PEER) &&
+	      (SA_LOCAL <= J1939_MAX_UNICAST_ADDR) &&
+	      (SA_PEER <= J1939_MAX_UNICAST_ADDR),
+	      "SA_LOCAL and SA_PEER must be two different unicast addresses");
+
+#define PRIO			J1939_PRIO_DEFAULT
+
+FIXTURE(j1939_wire)
+{
+	int ifindex;
+	int j1939;
+	int raw;
+};
+
+FIXTURE_SETUP(j1939_wire)
+{
+	self->j1939 = -1;
+	self->raw = -1;
+
+	J1939_SETUP_IFINDEX(self);
+
+	J1939_SETUP_RAW(self, J1939_RAW_RCVBUF_DEFAULT);
+}
+
+FIXTURE_TEARDOWN(j1939_wire)
+{
+	if (self->j1939 >= 0)
+		close(self->j1939);
+	if (self->raw >= 0)
+		close(self->raw);
+}
+
+/*
+ * Inject one CAN frame from the raw peer and check that the J1939 socket
+ * receives the same CAN_MAX_DLEN-byte payload, from SA_PEER and with PGN pgn.
+ * Opens the J1939 RX socket into self->j1939 (the fixture teardown closes it).
+ * open_flags are the J1939_OPEN_* flags of the socket. pgn is the PGN of the
+ * injected frame and the one the socket binds to; da is the frame's
+ * destination.
+ */
+static bool rx_single_frame_ok(FIXTURE_DATA(j1939_wire) *self, int open_flags,
+			       pgn_t pgn, uint8_t da,
+			       const uint8_t payload[CAN_MAX_DLEN])
+{
+	struct sockaddr_can src = {};
+
+	self->j1939 = j1939_open_flags(self->ifindex, J1939_NO_NAME, SA_LOCAL,
+				       pgn, open_flags);
+	if (self->j1939 < 0) {
+		fprintf(stderr, "# open failed: %d\n", errno);
+		return false;
+	}
+
+	if (!send_raw8_ok(self->raw, PRIO, pgn, da, SA_PEER, payload)) {
+		fprintf(stderr, "# raw send failed: %d\n", errno);
+		return false;
+	}
+
+	if (!recvfrom_verify_ok(self->j1939, payload, CAN_MAX_DLEN,
+				J1939_RECV_TIMEOUT_MS, &src)) {
+		fprintf(stderr, "# payload missing or not the one sent\n");
+		return false;
+	}
+
+	if (src.can_addr.j1939.addr != SA_PEER ||
+	    src.can_addr.j1939.pgn != pgn) {
+		fprintf(stderr, "# SA/PGN 0x%02x/0x%05x, want 0x%02x/0x%05x\n",
+			src.can_addr.j1939.addr, src.can_addr.j1939.pgn,
+			SA_PEER, pgn);
+		return false;
+	}
+	return true;
+}
+
+/*
+ * Send one CAN_MAX_DLEN-byte payload from the J1939 socket to the raw peer and
+ * return the CAN frame seen on the wire via *frame, so each caller can assert
+ * the id fields it cares about. Opens the J1939 TX socket into self->j1939
+ * (the fixture teardown closes it) and connects it to (da, pgn);
+ * open_flags are its J1939_OPEN_* flags.
+ */
+static bool tx_to_raw_send_recv_ok(FIXTURE_DATA(j1939_wire) *self,
+				   int open_flags, pgn_t pgn, uint8_t da,
+				   const uint8_t payload[CAN_MAX_DLEN],
+				   struct can_frame *frame)
+{
+	self->j1939 = j1939_open_flags(self->ifindex, J1939_NO_NAME, SA_LOCAL,
+				       J1939_NO_PGN, open_flags);
+	if (self->j1939 < 0) {
+		fprintf(stderr, "# open failed: %d\n", errno);
+		return false;
+	}
+
+	if (!j1939_connect_ok(self->j1939, self->ifindex, da, pgn)) {
+		fprintf(stderr, "# connect failed: %d\n", errno);
+		return false;
+	}
+
+	if (!send_all_ok(self->j1939, payload, CAN_MAX_DLEN)) {
+		fprintf(stderr, "# send failed: %d\n", errno);
+		return false;
+	}
+
+	if (!recv_frame_ok(self->raw, frame, J1939_RECV_TIMEOUT_MS)) {
+		fprintf(stderr, "# no frame on the raw socket\n");
+		return false;
+	}
+	return true;
+}
+
+/* J1939 TX -> CAN_RAW: destination-specific (PDU1) single frame. */
+TEST_F(j1939_wire, tx_pdu1_to_raw)
+{
+	uint8_t payload[CAN_MAX_DLEN];
+	struct can_frame frame;
+
+	fill_pattern(payload, sizeof(payload));
+	ASSERT_TRUE(tx_to_raw_send_recv_ok(self, J1939_OPEN_NONE, PGN_PDU1,
+					   SA_PEER, payload, &frame));
+	ASSERT_TRUE(j1939_is_data_frame(frame.can_id))
+		TH_LOG("CAN id 0x%08x is not a 29-bit data frame",
+		       frame.can_id);
+
+	EXPECT_EQ(j1939_id_prio(frame.can_id), PRIO);
+	EXPECT_EQ(j1939_id_sa(frame.can_id), SA_LOCAL);
+	EXPECT_EQ(j1939_id_ps(frame.can_id), SA_PEER);
+	/* PGN, with the PS (the destination) masked off */
+	EXPECT_EQ(j1939_id_pgn(frame.can_id) & J1939_PGN_PDU1_MAX, PGN_PDU1);
+
+	ASSERT_EQ(frame.can_dlc, sizeof(payload));
+	EXPECT_EQ(memcmp(frame.data, payload, sizeof(payload)), 0);
+}
+
+/* CAN_RAW -> J1939 RX: destination-specific (PDU1) single frame. */
+TEST_F(j1939_wire, rx_pdu1_from_raw)
+{
+	uint8_t payload[CAN_MAX_DLEN];
+
+	fill_pattern(payload, sizeof(payload));
+	ASSERT_TRUE(rx_single_frame_ok(self, J1939_OPEN_NONE, PGN_PDU1,
+				       SA_LOCAL, payload));
+}
+
+/* J1939 TX -> CAN_RAW: broadcast (PDU2) single frame. */
+TEST_F(j1939_wire, tx_pdu2_to_raw)
+{
+	uint8_t payload[CAN_MAX_DLEN];
+	struct can_frame frame;
+
+	fill_pattern(payload, sizeof(payload));
+	ASSERT_TRUE(tx_to_raw_send_recv_ok(self, J1939_OPEN_BCAST, PGN_PDU2,
+					   J1939_NO_ADDR, payload, &frame));
+	ASSERT_TRUE(j1939_is_data_frame(frame.can_id))
+		TH_LOG("CAN id 0x%08x is not a 29-bit data frame",
+		       frame.can_id);
+
+	EXPECT_EQ(j1939_id_prio(frame.can_id), PRIO);
+	EXPECT_EQ(j1939_id_sa(frame.can_id), SA_LOCAL);
+	EXPECT_EQ(j1939_id_pgn(frame.can_id), PGN_PDU2);
+
+	ASSERT_EQ(frame.can_dlc, sizeof(payload));
+	EXPECT_EQ(memcmp(frame.data, payload, sizeof(payload)), 0);
+}
+
+/* CAN_RAW -> J1939 RX: broadcast (PDU2) single frame. */
+TEST_F(j1939_wire, rx_pdu2_from_raw)
+{
+	uint8_t payload[CAN_MAX_DLEN];
+
+	fill_pattern(payload, sizeof(payload));
+	ASSERT_TRUE(rx_single_frame_ok(self, J1939_OPEN_BCAST, PGN_PDU2,
+				       J1939_NO_ADDR, payload));
+}
+
+int main(int argc, char **argv)
+{
+	return j1939_test_main(argc, argv, J1939_NEEDS_RAW);
+}
diff --git a/tools/testing/selftests/net/can/test_j1939_wire.sh b/tools/testing/selftests/net/can/test_j1939_wire.sh
new file mode 100755
index 000000000000..61f65365ec56
--- /dev/null
+++ b/tools/testing/selftests/net/can/test_j1939_wire.sh
@@ -0,0 +1,4 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+source "$(dirname "$0")/j1939_lib.sh"
-- 
2.53.0

