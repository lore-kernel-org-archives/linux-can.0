Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670056;
	b=BBo85E7k0WF3bgcXXDR73GfNrUNkv43zX84VbytqbQtlaz3oxLxMnxC5ZzHGpG50fvoC
	 1kHAZeNvqepiO3SvRu7qth1A26KgRu1TR0A/zGOIVpDO7qpPNLwTXlDliYWjvURjfSq7j
	 9DKm+RPb4yyXulpxV4kumeGiTxF3js8tBN6K9+lBdHusNxHlRrB+dAInERwcPK5WHjQFK
	 VRVUc/Q4VM5j5q+/abt2YnTDcZ9OgoNVfpQyEu6KE4OT0FJP07JWEiJXNtKVxTl862Rlg
	 1qqjzRGrAtDEdD+A1s8svHwAGchTwuDZHepfZdR1reVkou5D/Mp2Oljj8ldy7CqKpmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670056;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lBfOqCWLcROJO5EATN2q+7T1SWnXQ5QLHx+aHT09K4g=;
	b=HsjdWMJ2n/02wcOfRDiebrwJfFyYyAzmZs0XwPlHIfkm3sbG4jNzARxRr7B023GNJuAM
	 H88H3e5/2Q8x3gLviWOh/zgXzKHUgQxupG22D8r4zSJ0BvDN3mrbEaHyW13CVE3EhQKmF
	 twrmVNYeRiaYn1hcYFjl0e9AT19Ca6wExd8qzfz7VpSzJB3YBX+dJGXZ1CELJBsbw2e/6
	 KAL6FIefNWVjyKZvi8OInTPSOnC7MSs7ARrH+ov9qjqZFiamAr5q2XY3qy4K62n6n2Qrt
	 0U4JmmzkOK8ojc8QyXOl262E1e/ofaDDrnKzCWsZgy0OgQ0QVzAHCf3nBeMaWmydcbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="P/IgRvRx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7894606A334;
	Mon,  7 Dec 2026 19:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7894606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=P/IgRvRx
Received: from pengutronix.de (p20030102af17cb00e451786be06892e0.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:e451:786b:e068:92e0])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CFF08205BD6;
	Mon, 07 Dec 2026 20:00:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796670050;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lBfOqCWLcROJO5EATN2q+7T1SWnXQ5QLHx+aHT09K4g=;
	b=P/IgRvRx+vXskzMTke3OIOAcKtVCvcgseT+5guxIaS6PCJrm9c8Sea2tybxtpVEGxGoNys
	ZBXqTQ2wzD+o+g0GVQ4bcH+DIbg7/e+Xd7pPVipSX/QS6GVMD8LKmJlrnhD23RL+fqjc+s
	SsfeKf/pyHDum6OTnG0PPiza13PAavOOm86vfvhmqBEjT6dIfrCMJ0JJcsfOjnq+QOwGwc
	mrfSKPADXDcMhiMoZuN/10PU92MoDMTDRjF8+CUl5zNd3hYf2IM+YHTbh9XU1aBlk0dBQP
	+pBrpSa8SLEQyTYYN/QmHTzHxuM/Jaoggz9stAjy0wEFNgoMzWlBR2ZpNxcUEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796670050;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lBfOqCWLcROJO5EATN2q+7T1SWnXQ5QLHx+aHT09K4g=;
	b=MlND2LzXMRxSVs7FZa9gFo1mWH/cj9nSlmiZEQy+Xyp/TtC2GBORhsIH44dAAgny5ixW5T
	qLk9F37yiqq3i9QUJGyGxpPmnlsmdBpSibJiALCpdgpF5YmM/y3MPW0R9KiV8Jz7G9yEQc
	O2nuH44DZvsf8By3K0iYjQffPBfgkDgdp5TiU0hMat0ZwIMVYyFxT+lRd/Z6bSxBXoOa86
	RyJLaH9RK0AMtsluaHayTamIZgOzD3E0suVXnlWmSzggPb4PSBsCy4HsrztReMh/zo5gfU
	HCNwCmCtqFSio5tFfaiDgRCJeuPxfH2GrL7YX63cNbT90hCqtXbjP+F3m8H5Aw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796670050; a=rsa-sha256;
	cv=none;
	b=EXuu9ZLRcmLLrsKuGQfbcIt9XF0SRx74KTwKQ5F2zKaSsQgk9a+8IruhoiDuUrtVVLlgTO
	5TqbLa9Sx1fmlaustCv2lYikUIEpt6T+NRX/SKnI1oWb6VwKIqQ4u3qn9hba6h3FOZ/yGM
	ywckr0WRU60VMTKSCWVfTVC+sXUSoN2NzMiDUWdSRF2Kw2t5vpnuB73YS/sDufgbB8MRdV
	+eYrXa4rzcfujCvJvANzQ/w/JpcfoV/luS5SR35t7hc/FryoPxudOM6sPby0rS+CxTVo5D
	LQy8wrluDCfOk053iE8lsvAiUPcBEFl2auopwrkqnZem56NDh7NbPXdlkTScJQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	kernel@pengutronix.de,
	linux-kselftest@vger.kernel.orgd,
	fmaurer@redhat.com,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 5/9] selftests: can: add J1939 addressing and concurrency tests
Date: Mon,  7 Dec 2026 19:58:49 +0100
Message-ID: <20261207190025.3268261-6-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207190025.3268261-1-mkl@pengutronix.de>
References: <20261207190025.3268261-1-mkl@pengutronix.de>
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

Add a selftest for J1939 NAME binding and source addresses: a socket
bound to a NAME reads it back with getsockname(), and a socket bound to
a source address sends frames with that address in the CAN id. A stress
test runs several TP sessions at the same time, each with its own
payload.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Link: https://patch.msgid.link/20261130-j1939-selftests-v7-5-2491693ccb8d@pengutronix.de
[mkl: switch to static_assert()]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 tools/testing/selftests/net/can/.gitignore    |   1 +
 tools/testing/selftests/net/can/Makefile      |   1 +
 .../selftests/net/can/test_j1939_addr.c       | 233 ++++++++++++++++++
 .../selftests/net/can/test_j1939_addr.sh      |   4 +
 4 files changed, 239 insertions(+)
 create mode 100644 tools/testing/selftests/net/can/test_j1939_addr.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_addr.sh

diff --git a/tools/testing/selftests/net/can/.gitignore b/tools/testing/selftests/net/can/.gitignore
index 75c078a2492e..1a6e89cdceb4 100644
--- a/tools/testing/selftests/net/can/.gitignore
+++ b/tools/testing/selftests/net/can/.gitignore
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 j1939_gw
+test_j1939_addr
 test_j1939_base
 test_j1939_opts
 test_raw_filter
diff --git a/tools/testing/selftests/net/can/Makefile b/tools/testing/selftests/net/can/Makefile
index 964830ccfb13..604394a69818 100644
--- a/tools/testing/selftests/net/can/Makefile
+++ b/tools/testing/selftests/net/can/Makefile
@@ -7,6 +7,7 @@ CFLAGS += -Wall -Wl,--no-as-needed -O2 -g -I$(top_srcdir)/tools/include $(KHDR_I
 LOCAL_HDRS := j1939_helpers.h j1939_tests.h ../../clock-helpers.h
 
 TEST_PROGS := \
+	test_j1939_addr.sh \
 	test_j1939_base.sh \
 	test_j1939_opts.sh \
 	test_raw_filter.sh \
diff --git a/tools/testing/selftests/net/can/test_j1939_addr.c b/tools/testing/selftests/net/can/test_j1939_addr.c
new file mode 100644
index 000000000000..b73e4b59fbe5
--- /dev/null
+++ b/tools/testing/selftests/net/can/test_j1939_addr.c
@@ -0,0 +1,233 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause)
+/*
+ * J1939 addressing and concurrency selftests.
+ *
+ * Cover binding a NAME and reading it back, and the bound source address in
+ * the CAN id. Also run many concurrent transport sessions.
+ *
+ * Run by test_j1939_addr.sh, see j1939_tests.h.
+ */
+#include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <unistd.h>
+#include <sys/wait.h>
+
+#include "j1939_tests.h"
+
+/* fixed unicast addresses, arbitrary */
+#define SA_TX			0x80
+#define SA_RX			0x90
+
+/* stress session i sends from SA_STRESS_TX + i to SA_STRESS_RX + i */
+#define SA_STRESS_TX		0x40
+#define SA_STRESS_RX		0x20
+
+/* NAME, arbitrary */
+#define NAME_TX			0x00000000c0ffee01ULL
+
+/* PGN, arbitrary */
+#define PGN_TEST		0x0ab00
+static_assert(J1939_IS_PDU1(PGN_TEST), "PGN_TEST must be PDU1");
+
+/* stress run, arbitrary tuning */
+#define STRESS_N		8
+#define STRESS_SIZE		128	/* a TP size */
+static_assert(STRESS_SIZE > J1939_SF_MAX_SIZE, "STRESS_SIZE must need TP");
+static_assert(STRESS_SIZE <= J1939_TP_MAX_SIZE, "STRESS_SIZE must fit TP");
+/* the stress addresses lie below the fixed ones, which differ */
+static_assert(SA_STRESS_RX + STRESS_N <= SA_STRESS_TX &&
+	      SA_STRESS_TX + STRESS_N <= SA_TX &&
+	      SA_STRESS_TX + STRESS_N <= SA_RX && SA_TX != SA_RX,
+	      "test addresses overlap");
+static_assert((SA_TX <= J1939_MAX_UNICAST_ADDR) &&
+	      (SA_RX <= J1939_MAX_UNICAST_ADDR),
+	      "the fixed addresses must be unicast");
+
+/* ends of a pipe(2) fd pair */
+enum { PIPE_RD, PIPE_WR, PIPE_NUM };
+
+static int j1939_open_name(int ifindex, name_t name, uint8_t sa, pgn_t pgn)
+{
+	return j1939_open_flags(ifindex, name, sa, pgn, J1939_OPEN_NONE);
+}
+
+/*
+ * One TP transfer from sa_tx to sa_rx. The payload depends on sa_tx, so a
+ * receiver that gets the data of another session fails. After the setup, write
+ * one byte to ready, close it and wait until the parent closes go, so that all
+ * sessions start together.
+ * Returns the exit status of the child process.
+ */
+static int stress_child(int ifindex, uint8_t sa_tx, uint8_t sa_rx, int ready,
+			int go)
+{
+	uint8_t tx_buf[STRESS_SIZE];
+	struct sockaddr_can src;
+	int rc = EXIT_FAILURE;
+	bool setup, signalled;
+	char c = 0;	/* the sync byte, any value */
+	int tx, rx;
+	size_t i;
+
+	fill_pattern(tx_buf, sizeof(tx_buf));
+	for (i = 0; i < sizeof(tx_buf); i++)
+		tx_buf[i] ^= sa_tx;
+
+	rx = j1939_open(ifindex, sa_rx, PGN_TEST);
+	tx = j1939_open(ifindex, sa_tx, J1939_NO_PGN);
+	setup = rx >= 0 && tx >= 0;
+	if (setup)
+		setup = j1939_connect_ok(tx, ifindex, sa_rx, PGN_TEST);
+
+	/*
+	 * Signal even after a setup error, and close ready at once: then the
+	 * parent gets EOF, not a hang, if a child dies before its write.
+	 */
+	signalled = write_all_ok(ready, &c, sizeof(c));
+	close(ready);
+
+	if (!signalled)
+		goto out;
+	/* read() returns 0 at EOF, when the parent closes go */
+	if (read(go, &c, sizeof(c)) != 0)
+		goto out;
+	if (!setup)
+		goto out;
+
+	if (!send_all_ok(tx, tx_buf, sizeof(tx_buf)))
+		goto out;
+
+	if (recvfrom_verify_ok(rx, tx_buf, sizeof(tx_buf),
+			       J1939_RECV_TIMEOUT_MS, &src) &&
+	    src.can_addr.j1939.addr == sa_tx)
+		rc = EXIT_SUCCESS;
+out:
+	if (rx >= 0)
+		close(rx);
+	if (tx >= 0)
+		close(tx);
+	return rc;
+}
+
+FIXTURE(j1939_addr)
+{
+	int ifindex;
+	int tx;
+	int raw;
+};
+
+FIXTURE_SETUP(j1939_addr)
+{
+	self->tx = -1;
+	self->raw = -1;
+
+	J1939_SETUP_IFINDEX(self);
+}
+
+FIXTURE_TEARDOWN(j1939_addr)
+{
+	if (self->tx >= 0)
+		close(self->tx);
+	if (self->raw >= 0)
+		close(self->raw);
+}
+
+/* Bind with a NAME and read it back with getsockname(2). */
+TEST_F(j1939_addr, name_bind_getsockname)
+{
+	struct sockaddr_can addr = {};
+	socklen_t len = sizeof(addr);
+
+	self->tx = j1939_open_name(self->ifindex, NAME_TX, SA_TX, J1939_NO_PGN);
+	ASSERT_GE(self->tx, 0)
+		TH_LOG("bind with NAME failed: %d", errno);
+
+	ASSERT_EQ(getsockname(self->tx, (struct sockaddr *)&addr, &len), 0);
+	EXPECT_EQ(addr.can_addr.j1939.name, NAME_TX);
+	EXPECT_EQ(addr.can_addr.j1939.addr, SA_TX);
+}
+
+/* The bound source address is used as source address on the wire. */
+TEST_F(j1939_addr, source_sa_on_wire)
+{
+	uint8_t buf[CAN_MAX_DLEN] = {};
+	struct can_frame frame;
+
+	self->raw = open_raw();
+	ASSERT_GE(self->raw, 0);
+
+	/* static source address: no address claim needed to transmit */
+	self->tx = j1939_open(self->ifindex, SA_TX, J1939_NO_PGN);
+	ASSERT_GE(self->tx, 0);
+	ASSERT_TRUE(j1939_connect_ok(self->tx, self->ifindex, SA_RX, PGN_TEST));
+
+	ASSERT_TRUE(send_all_ok(self->tx, buf, sizeof(buf)));
+
+	ASSERT_TRUE(recv_frame_ok(self->raw, &frame, J1939_RECV_TIMEOUT_MS));
+	ASSERT_TRUE(j1939_is_data_frame(frame.can_id))
+		TH_LOG("CAN id 0x%08x is not a 29-bit data frame",
+		       frame.can_id);
+	EXPECT_EQ(j1939_id_sa(frame.can_id), SA_TX)
+		TH_LOG("source address on wire is 0x%02x, expected 0x%02x",
+		       j1939_id_sa(frame.can_id), SA_TX);
+}
+
+/* Many concurrent transport-protocol sessions run without corruption. */
+TEST_F(j1939_addr, stress_concurrent_sessions)
+{
+	pid_t pids[STRESS_N];
+	int ready[PIPE_NUM];
+	int go[PIPE_NUM];
+	int failed = 0;
+	int i, n;
+	char c;
+
+	ASSERT_EQ(pipe(ready), 0);
+	ASSERT_EQ(pipe(go), 0);
+
+	for (n = 0; n < STRESS_N; n++) {
+		pids[n] = fork();
+		if (pids[n] < 0)
+			break;
+		if (pids[n] == 0) {
+			close(ready[PIPE_RD]);
+			close(go[PIPE_WR]);
+			_exit(stress_child(self->ifindex, SA_STRESS_TX + n,
+					   SA_STRESS_RX + n, ready[PIPE_WR],
+					   go[PIPE_RD]));
+		}
+	}
+
+	close(ready[PIPE_WR]);
+	close(go[PIPE_RD]);
+
+	/* wait until all children are set up, then start them */
+	for (i = 0; i < n; i++) {
+		if (!read_all_ok(ready[PIPE_RD], &c, sizeof(c)))
+			break;
+	}
+	close(ready[PIPE_RD]);
+	close(go[PIPE_WR]);
+
+	for (i = 0; i < n; i++) {
+		int status;
+
+		if (waitpid(pids[i], &status, 0) < 0) {
+			failed++;
+			continue;
+		}
+		if (!WIFEXITED(status) || WEXITSTATUS(status) != EXIT_SUCCESS)
+			failed++;
+	}
+
+	ASSERT_EQ(n, STRESS_N)
+		TH_LOG("fork failed after %d of %d children", n, STRESS_N);
+	EXPECT_EQ(failed, 0)
+		TH_LOG("%d of %d concurrent sessions failed", failed, STRESS_N);
+}
+
+int main(int argc, char **argv)
+{
+	return j1939_test_main(argc, argv, J1939_NEEDS_RAW);
+}
diff --git a/tools/testing/selftests/net/can/test_j1939_addr.sh b/tools/testing/selftests/net/can/test_j1939_addr.sh
new file mode 100755
index 000000000000..61f65365ec56
--- /dev/null
+++ b/tools/testing/selftests/net/can/test_j1939_addr.sh
@@ -0,0 +1,4 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+source "$(dirname "$0")/j1939_lib.sh"
-- 
2.53.0

