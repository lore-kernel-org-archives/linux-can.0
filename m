Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762030;
	b=Po9WXVgBEZfheMAxysIbkEPKJxMdQlLjesXsnbZmFl6B2f2BcZE7/LFk9yiQngSlb4q8
	 ktZcrMUaJVwRLUx4U98I668FTeL6tUBOwMr3ZYg54+XvsRc8HvXzMdHWBNXwTC7YU8Lh1
	 52ANZCVfmoUcgJ01yCxWiEdaegVLsLxBB4z8ILubgdf/T6GAHSfNLy21d1WPJktukN7MR
	 6kLpd74+n4Y3wO3/ZD6/5FvsYMtE1n4Dl0mkFdW6sSMQHu+ggXyhuh4LEm5PLvDuhWsrv
	 IHHjSEP/7EitaJVm6cYoR63h4hy9vvdLauUr5mM3yXTNXYNtEjmZhKGDE07NokFt/tQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762030;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bmMfa6cUgGpSucNIbDjRK7Aedap6yQ7j/lUCzwP+Wqg=;
	b=wgZKKRsOOBLWtI3kFRNJlm9iUsToE6Ia5EbNifSksEuMzB/1Xjquyw9Cx/S5gaSGTLHO
	 udpGByk4HqBqhhb2GNOPV9sQTvxuc6JswlKsui5GaznEY7HLAI91Hu75buqvxd3JuPh0s
	 4f4HhCNGJKLd+aUeNLioOQ9Z6UO9/WWTLtzrTYM9zCK8hV8hCQPAoknFEC5w2Hb7SPfH5
	 Dk91jvbr+at/bfGTYtesu0AUNyggc5CQsFjnwHc8+vLOgsaV1Nao47hkSroryyoWS/JDM
	 wMpEahuP44wfTUepkREMYO24sZeKa0AVhVcPQjDsUMKqkLRERU5XVWAOtGyRfEn7iNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ULlSLmkO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B5E606A31D;
	Tue,  8 Dec 2026 20:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ULlSLmkO
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1E2CA200207;
	Tue, 08 Dec 2026 21:33:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762024;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bmMfa6cUgGpSucNIbDjRK7Aedap6yQ7j/lUCzwP+Wqg=;
	b=ULlSLmkO1MY9UaxnFmoAatBZcEljC0pO78r09gK/6VPr5eSGpyLkjzLepvZNroQDVX+St/
	BxS2IZV0ygBD7HMc8a+MsS3wLkSRUv4HsNLkv1Vl4U04Na3rl9dy3YYeybfDo4S2N2dQiC
	bPM6ewoLLHnmnG8jVy5zgN8Zm26a/Xf2XaPeIUMYbjjaYIfv2hDTSEJz4jJG5K9Q+ncBUM
	KZy2zASfyNpzsz8XPPqnT1soAtTVuSksz8c6AEW58qtyE5VUcEuq1dQCJRnI65Hszm3pN7
	La11kNpxejcLCc7v47ez1sBh/xoltKIdsr+kQtPFDUqXISsBXzdCOSfjv0dmiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762024;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bmMfa6cUgGpSucNIbDjRK7Aedap6yQ7j/lUCzwP+Wqg=;
	b=bObfIInI7gN1hKgl0sGOSPxuQkGx0H9VM64shBrx+8+Koa0RFg5BGDikTti9oJ8mAQeLEh
	epUvmTd8F4+Mz+iLoL/Szu9q3gugACYJw0ZVC+JwO5rNOeVtx/PoE9IwcePVYfbN40y+rY
	JuR1qs9kcN7sZNQqy1K7n2Yjz2GNU9DF/qSpaS7lYijE8aM3ul7V5QYrgit1et1p+1MrBy
	3U+Zc2RsznfYG1GnQqSKS0ZsfBab2U0TX6HU6rNLnlbz0Zj67I8sEfx8yAgzYQJAUCgld+
	hy/xuL0z0f/lcsKvMOf08+zb7iFvuYXaayRkD4cw3hUhAt0EnpbAmMspE70MzQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762024; a=rsa-sha256;
	cv=none;
	b=To4fTvkD3OSZrCrw5jZ2McHEcRC+Z0QLRUxXEYZCxSXDzU2AKPaIzBGuUZUgcWIzPhjk3f
	T1s7a2S5qMNUZeXT7l6lvNBnbOfc34YH8/oOlbVcsC9/bWT7oGODiqjgTd2iHFA1L7lMU/
	w66bfCftLbTKAp+jjJuVI4iOjOECMQoW5brdmOQLdY3BBdegMums4xPQxCHMZxIyQ/0mLa
	iWBoi/kRg2Bkr4bDedOwIAvIqRYia31HVoQYdAcFvVdTVyHfqwavDsm9hYvUoAWtmyS4Am
	1LREUKE3RCquuhW36eq6ROrXUxslJvNraIsTOZHfKNFfw2v0L9ghNKtIIf1I7Q==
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
Subject: [PATCH net-next 09/33] selftests: can: check SO_J1939_PROMISC receive effect
Date: Tue,  8 Dec 2026 21:30:16 +0100
Message-ID: <20261208203310.3507667-10-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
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

Add a test that SO_J1939_PROMISC changes what the RX path delivers. The
existing coverage only round-trips the flag through set/getsockopt, so a
kernel that stores the flag but never acts on it still passes.

The test uses one probe per filter. One probe goes to a different
address from the bound one. The other has a different PGN. The test
sends the probes three times: before the flag is set, while the flag is
set, and after the flag is cleared. The probes must arrive only while
the flag is set. After the flag is cleared, the test also sends a frame
for the bound address and PGN. That frame must arrive.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Link: https://patch.msgid.link/20261130-j1939-selftests-v7-9-2491693ccb8d@pengutronix.de
[mkl: switch to static_assert()]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 .../selftests/net/can/test_j1939_opts.c       | 138 +++++++++++++++++-
 1 file changed, 136 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/can/test_j1939_opts.c b/tools/testing/selftests/net/can/test_j1939_opts.c
index bba057db9746..4493304f34c5 100644
--- a/tools/testing/selftests/net/can/test_j1939_opts.c
+++ b/tools/testing/selftests/net/can/test_j1939_opts.c
@@ -6,8 +6,9 @@
  * and addressing: the SO_J1939_FILTER PGN whitelist, the SO_J1939_SEND_PRIO
  * send priority seen in the CAN id (via a CAN_RAW peer, including the kernel's
  * default), unconnected sendto(2), a wrong-family bind rejection,
- * SO_J1939_ERRQUEUE TX-completion notifications, and set/getsockopt
- * round-trips of SO_J1939_SEND_PRIO, SO_J1939_PROMISC and SO_J1939_ERRQUEUE.
+ * SO_J1939_ERRQUEUE TX-completion notifications, the SO_J1939_PROMISC receive
+ * effect, and set/getsockopt round-trips of SO_J1939_SEND_PRIO,
+ * SO_J1939_PROMISC and SO_J1939_ERRQUEUE.
  *
  * Run by test_j1939_opts.sh, see j1939_tests.h.
  */
@@ -18,6 +19,10 @@
 /* arbitrary addresses */
 #define SA_TX			0x80
 #define SA_RX			0x90
+#define SA_OTHER		0x50	/* neither SA_TX nor SA_RX */
+static_assert(SA_OTHER != SA_TX && SA_OTHER != SA_RX &&
+	      SA_OTHER <= J1939_MAX_UNICAST_ADDR,
+	      "SA_OTHER must be a third unicast address");
 static_assert(SA_TX != SA_RX && SA_TX <= J1939_MAX_UNICAST_ADDR &&
 	      SA_RX <= J1939_MAX_UNICAST_ADDR,
 	      "SA_TX and SA_RX must be two different unicast addresses");
@@ -167,6 +172,135 @@ TEST_F(j1939_opts, filter_pgn)
 		TH_LOG("rx got another frame or an error after PGN_A");
 }
 
+/*
+ * rx binds to (PROMISC_BOUND_DA, PROMISC_BOUND_PGN). Without SO_J1939_PROMISC
+ * it must not get the probes below. Each probe differs from the binding only
+ * in the address or only in the PGN, so each filter is tested on its own.
+ */
+#define PROMISC_BOUND_DA	SA_RX
+#define PROMISC_BOUND_PGN	PGN_A
+#define PROMISC_OTHER_DA	SA_OTHER
+#define PROMISC_OTHER_PGN	PGN_B
+static_assert((PROMISC_OTHER_DA != PROMISC_BOUND_DA) &&
+	      (PROMISC_OTHER_PGN != PROMISC_BOUND_PGN),
+	      "each probe must differ from the binding");
+static_assert(J1939_IS_PDU1(PROMISC_BOUND_PGN) &&
+	      PROMISC_BOUND_DA <= J1939_MAX_UNICAST_ADDR,
+	      "the binding must be a unicast address and a PDU1 PGN");
+static_assert(J1939_IS_PDU1(PROMISC_OTHER_PGN) &&
+	      PROMISC_OTHER_DA <= J1939_MAX_UNICAST_ADDR,
+	      "the probes must use a unicast address and a PDU1 PGN");
+
+enum { PROBE_OTHER_PGN, PROBE_OTHER_DA, PROBE_NUM };
+
+static const struct {
+	uint8_t da;
+	pgn_t pgn;
+} promisc_probes[] = {
+	[PROBE_OTHER_PGN] = { PROMISC_BOUND_DA, PROMISC_OTHER_PGN },
+	[PROBE_OTHER_DA] = { PROMISC_OTHER_DA, PROMISC_BOUND_PGN },
+};
+
+static_assert(ARRAY_SIZE(promisc_probes) == PROBE_NUM,
+	      "promisc_probes needs one row per probe");
+
+/*
+ * Send every probe from tx and check that rx gets none of them. Keep
+ * sending after a probe arrives, so each filter is checked on its own.
+ * Return false if rx gets a probe or reports an error. Also return false
+ * at once if a probe cannot be sent.
+ */
+static bool no_probe_received_ok(FIXTURE_DATA(j1939_opts) *self,
+				 const uint8_t *buf, size_t len)
+{
+	bool ok = true;
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(promisc_probes); i++) {
+		if (!j1939_sendto_ok(self->tx, buf, len, self->ifindex,
+				     J1939_NO_NAME, promisc_probes[i].da,
+				     promisc_probes[i].pgn)) {
+			fprintf(stderr, "# sendto probe %zu failed: %d\n", i,
+				errno);
+			return false;
+		}
+		if (!recv_none_ok(self->rx)) {
+			fprintf(stderr, "# rx got probe %zu or an error\n", i);
+			ok = false;
+		}
+	}
+	return ok;
+}
+
+/* SO_J1939_PROMISC delivers frames that do not match the bound (addr, pgn). */
+TEST_F(j1939_opts, promisc_receive)
+{
+	const pgn_t bound_pgn = PROMISC_BOUND_PGN;
+	struct sockaddr_can match_src = {};
+	uint8_t match_buf[CAN_MAX_DLEN];
+	uint8_t tx_buf[CAN_MAX_DLEN];
+	size_t i;
+
+	fill_pattern(tx_buf, sizeof(tx_buf));
+	memcpy(match_buf, tx_buf, sizeof(match_buf));
+	match_buf[0] ^= UINT8_MAX;
+
+	self->rx = j1939_open(self->ifindex, PROMISC_BOUND_DA,
+			      PROMISC_BOUND_PGN);
+	ASSERT_GE(self->rx, 0);
+	self->tx = j1939_open(self->ifindex, SA_TX, J1939_NO_PGN);
+	ASSERT_GE(self->tx, 0);
+
+	EXPECT_TRUE(no_probe_received_ok(self, tx_buf, sizeof(tx_buf)))
+		TH_LOG("probe check without promisc failed");
+
+	ASSERT_TRUE(j1939_set_flag_ok(self->rx, SO_J1939_PROMISC, 1))
+		TH_LOG("setting SO_J1939_PROMISC failed: %d", errno);
+
+	for (i = 0; i < ARRAY_SIZE(promisc_probes); i++) {
+		struct sockaddr_can src = {};
+		bool got;
+
+		ASSERT_TRUE(j1939_sendto_ok(self->tx, tx_buf, sizeof(tx_buf),
+					    self->ifindex, J1939_NO_NAME,
+					    promisc_probes[i].da,
+					    promisc_probes[i].pgn))
+			TH_LOG("sendto probe %zu failed: %d", i, errno);
+		got = recvfrom_verify_ok(self->rx, tx_buf, sizeof(tx_buf),
+					 J1939_RECV_TIMEOUT_MS, &src);
+		EXPECT_TRUE(got)
+			TH_LOG("probe %zu not received despite promisc", i);
+		if (!got)
+			continue;
+
+		/* the probes carry the same payload, so check which one came */
+		EXPECT_EQ(src.can_addr.j1939.pgn, promisc_probes[i].pgn)
+			TH_LOG("probe %zu came with PGN 0x%05x", i,
+			       src.can_addr.j1939.pgn);
+	}
+
+	/* with promisc cleared, the bound (addr, pgn) filters again */
+	ASSERT_TRUE(j1939_set_flag_ok(self->rx, SO_J1939_PROMISC, 0))
+		TH_LOG("clearing SO_J1939_PROMISC failed: %d", errno);
+	EXPECT_TRUE(no_probe_received_ok(self, tx_buf, sizeof(tx_buf)))
+		TH_LOG("probe check after clearing promisc failed");
+
+	/*
+	 * Send a frame for the bound address and PGN. It must still
+	 * arrive. A socket that receives nothing would pass the probe
+	 * check after clearing, too. The frame has its own payload, so a
+	 * late probe cannot be mistaken for it.
+	 */
+	ASSERT_TRUE(j1939_sendto_ok(self->tx, match_buf, sizeof(match_buf),
+				    self->ifindex, J1939_NO_NAME,
+				    PROMISC_BOUND_DA, PROMISC_BOUND_PGN))
+		TH_LOG("sendto of the matching frame failed: %d", errno);
+	ASSERT_TRUE(recvfrom_verify_ok(self->rx, match_buf, sizeof(match_buf),
+				       J1939_RECV_TIMEOUT_MS, &match_src))
+		TH_LOG("no matching frame after promisc was cleared");
+	EXPECT_EQ(match_src.can_addr.j1939.pgn, bound_pgn);
+}
+
 /* Without SO_J1939_SEND_PRIO the kernel's default priority is used. */
 TEST_F(j1939_opts, send_prio_default)
 {
-- 
2.53.0

