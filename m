Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296276;
	b=ON/BPYfXsTgM3DN9dBzPYbyXBv9Bg2PkxWe0WGNFdpNt7bJwq7gem9iAPwr8odck/13M
	 U3iXOAavH+bYeZEUKHxIzonXpm+v+JlrFeGRnxkDdfxAwZFOKkg5iie1AgdquWDRxrd4p
	 ew5KESuHWx9fBiyCU/y00IqFh1zKhVwwNL8mvI/dtTIh9E1zfoHXHyvPNVr+5TSLgNc2V
	 EFrGuxKC/IPsLNjMooSn2IN0YT5XfQRqcYRrINChd6BORw9SyBD5LxcEAUB2pjIP7r9Ui
	 SUROsRuqd+J+MfDFWRUJ2oHWy87pQAg8N+RHGpa0aCdiMJu4600U753aPObAnrWx0Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vvZLTPVeJLQNDR6OWG+kaZNqt54xOWcWU5TTg/sh80k=;
	b=W4i42IB01tv3TccimwcY0f+BNK21CxC2DENBLEQT4DAtcP3wZLvkeDjxZ8qdPUTFJ3d5
	 8HwfM8dsGS3of9gQPWI7WJhVH75rY2TwnBVik96HdJ506tmADLi9hfyYF+GO7IdzLpqdV
	 kUspNxIg7WNePp/kwaqBEC8T/TinV5W3FPSDX3ttjxcB5JR0V3ILvGrarCTL0Cnq8Q3PV
	 PW2YXHXatVkb6QAhCq8exGUSIFWdaBmCAssoxJltd9MIIoxb3trEYORQmn3txa6P7TyuS
	 LS9DMRlD/nCkQBUHUDIvckO/2H4cVliEn0g64ueqcPeqMWBi8yLoDokgcV+ZN+mzLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acfOGHsp;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD9C606A322
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acfOGHsp
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so10226463c88.1
        for <linux-can@vger.kernel.org>; Thu, 03 Dec 2026 03:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296274; x=1796901074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vvZLTPVeJLQNDR6OWG+kaZNqt54xOWcWU5TTg/sh80k=;
        b=acfOGHsphozQK4OYtFMdiH5f/e7IfdmoC7HCjc5tMChdEdCH8pdqUbkMWbBbjXYNy0
         srfPMaIl7QUpCQwrbT4MdCd4cwTW8rhi9qTA43XwYQWhgkZpueM/7p3gbnBnaaJ0B4QL
         Ab3hbbnbk9uKCUkkQSu+CungcCV+YT3Ickgjt4O4/hC1mmcmkLM+xPuuhCznia6msemV
         G7Ze4/vhFYTX0ClElh6Ur6Y+wee7BOIxe3PFhnfmrRmzADrEs0BgdAWzormVwyZWHa5u
         DYH5ocuk+c5HKkM/yXK5WoxlgFbC0UD5k1MaWsVQdL58T3CoYEqoMsoViwd/1oQfwVbX
         qZ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296274; x=1796901074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vvZLTPVeJLQNDR6OWG+kaZNqt54xOWcWU5TTg/sh80k=;
        b=YY5dn4K3FdyxzvrQksRPvmio78DdZcgORv9N+Ho4hTaRYzU20eVNDwL0PGe7uJ44V2
         v6NzU+4V6fH8gPrT62Xk1N8BbfHTOUOVtEdrR8wdHx/BC0ZmRMXFcaL0lTbGgNc4XU7m
         2iffUSepNOHx+tkgWxW2mE/kmv4Je3pISbOLy0KqxAXGiQsnaRmfb43pZHPMg8BtFi6s
         +6kZ2j4hMMus/pd3eb1Rp4loLT+s1ikK1w+vZqU4WPcO41z/Qf0Ed/S/jUqb9SADUeZY
         pBsacA3DJD69Yk3cklkeYdk41OCwJcNA18xbugekZXU1Ak4BE9186FpqIGioRoSNBRx9
         Nkwg==
X-Gm-Message-State: APuU4Z88hSJPMXUOf/RlCT8yTgaF5yKY1OoLJ6xFSKxkWTcD9ZtX07ZB
	l14uGu0kqEUPTjH8F2u4Mn3xpQm66UJJ14nSqc3GewZXRt0DWs8pd82OTM93rRiI
X-Gm-Gg: AZFdTZeLVpuVxmyMnZBV3V5h8+711O2dVw4rifl4F+W8nQwyqJNIAJhwP+kyHr6YQvE
	5OscSOA+F2qvaESWhPPe1If9JGpFfTCdzMZC4k4rJcL9yFrPCxMkoioE94boglSNPjLrkO3cxk6
	mkonADQ3KayG7e/RxgIidhnCl+kerlQCus6YDHbUr+Fg+FncPLzYYstMjAxz55MG1nXgXTHbe85
	T7wNZhIG16oxMcaEQX73ZrguUxFoncnJSQhqNQMRumkLSha6OO7EmGpGByH47k+nbjKqPJVs2my
	dSymYmZNiIIqaDIlG+aeOZiy2DHHdBHlXG/p5eHkBXyXHESXP5ts6+a4volmcNBXFBLBGAs1mve
	Zy8Yqo4AMrfNoUQzPPpHe4279nuEAI0iedxBuRrXCdqJjXXhGtIeEgIwT2z6gA7E1b7U/Py6wMH
	38+QI51Q+eYK3407WzVmDGiUlk58COTCTysaENCUd3Vfonbi++1jGoTva0517HSAp0nsJ+fZRkt
	CJM3k2A6+t8lt9hvHOOup8CsAVSEM/cobpFZNS867GZw4TnlPC3SEa0DbbO7avdoyVN6q1Q48UM
	I8oCuC7SNpPmXLU4mtv1eiYiptMz6eCNrLmoWqRVRFkKuQ==
X-Received: by 2002:a05:7022:7f01:b0:1b2:490b:6fdd with SMTP id a92af1059eb24-1b5568aeb2bmr36228980c88.24.1796296274322;
        Thu, 03 Dec 2026 03:11:14 -0800 (PST)
Received: from ramesh.. ([124.123.89.203])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm165535754c88.9.2026.12.03.03.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:11:13 -0800 (PST)
From: T S Rameshkumar <rameshsv06@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org,
	T S Rameshkumar <rameshkumar.t@phytecembedded.in>
Subject: [PATCH 2/2] selftests: net: can: add vcan concurrent tx/stats test
Date: Thu,  3 Dec 2026 16:41:03 +0530
Message-Id: <20261203111103.379929-2-rameshsv06@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203111103.379929-1-rameshsv06@gmail.com>
References: <20261203111103.379929-1-rameshsv06@gmail.com>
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

From: T S Rameshkumar <rameshkumar.t@phytecembedded.in>

Add a kselftest (test_vcan_stats) that spawns concurrent PF_CAN
transmitters on vcan0 while reading /proc/net/dev in parallel and
verifies exact rx/tx packet and byte counter deltas.

Signed-off-by: T S Rameshkumar <rameshkumar.t@phytecembedded.in>
---
 tools/testing/selftests/net/can/.gitignore    |   1 +
 tools/testing/selftests/net/can/Makefile      |   5 +-
 .../selftests/net/can/test_vcan_stats.c       | 181 ++++++++++++++++++
 .../selftests/net/can/test_vcan_stats.sh      |  37 ++++
 4 files changed, 222 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/net/can/test_vcan_stats.c
 create mode 100755 tools/testing/selftests/net/can/test_vcan_stats.sh

diff --git a/tools/testing/selftests/net/can/.gitignore b/tools/testing/selftests/net/can/.gitignore
index 764a53fc8..3dee21f85 100644
--- a/tools/testing/selftests/net/can/.gitignore
+++ b/tools/testing/selftests/net/can/.gitignore
@@ -1,2 +1,3 @@
 # SPDX-License-Identifier: GPL-2.0-only
 test_raw_filter
+test_vcan_stats
diff --git a/tools/testing/selftests/net/can/Makefile b/tools/testing/selftests/net/can/Makefile
index 5b82e60a0..c2e4903b9 100644
--- a/tools/testing/selftests/net/can/Makefile
+++ b/tools/testing/selftests/net/can/Makefile
@@ -3,9 +3,10 @@
 top_srcdir = ../../../../..
 
 CFLAGS += -Wall -Wl,--no-as-needed -O2 -g -I$(top_srcdir)/usr/include $(KHDR_INCLUDES)
+LDLIBS += -lpthread
 
-TEST_PROGS := test_raw_filter.sh
+TEST_PROGS := test_raw_filter.sh test_vcan_stats.sh
 
-TEST_GEN_FILES := test_raw_filter
+TEST_GEN_FILES := test_raw_filter test_vcan_stats
 
 include ../../lib.mk
diff --git a/tools/testing/selftests/net/can/test_vcan_stats.c b/tools/testing/selftests/net/can/test_vcan_stats.c
new file mode 100644
index 000000000..1a4f715ad
--- /dev/null
+++ b/tools/testing/selftests/net/can/test_vcan_stats.c
@@ -0,0 +1,181 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <errno.h>
+#include <linux/can.h>
+#include <linux/can/raw.h>
+#include <net/if.h>
+#include <pthread.h>
+#include <stdatomic.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/socket.h>
+#include <unistd.h>
+
+#include "kselftest_harness.h"
+
+#define NUM_THREADS 4
+#define FRAMES_PER_THREAD 1000
+#define CAN_FRAME_DLC 8
+
+static char canif[IFNAMSIZ];
+static atomic_int stop_reader;
+
+struct net_dev_stats {
+	unsigned long long rx_bytes;
+	unsigned long long rx_packets;
+	unsigned long long tx_bytes;
+	unsigned long long tx_packets;
+};
+
+static int read_if_stats(const char *ifname, struct net_dev_stats *st)
+{
+	char line[512];
+	FILE *f;
+	int found = 0;
+
+	f = fopen("/proc/net/dev", "r");
+	if (!f)
+		return -errno;
+
+	while (fgets(line, sizeof(line), f)) {
+		char *colon = strchr(line, ':');
+		char *name;
+
+		if (!colon)
+			continue;
+		*colon = '\0';
+		name = line;
+		while (*name == ' ' || *name == '\t')
+			name++;
+		if (strcmp(name, ifname) != 0)
+			continue;
+
+		unsigned long long dummy;
+
+		if (sscanf(colon + 1,
+			   "%llu %llu %llu %llu %llu %llu %llu %llu %llu %llu",
+			   &st->rx_bytes, &st->rx_packets,
+			   &dummy, &dummy, &dummy, &dummy, &dummy, &dummy,
+			   &st->tx_bytes, &st->tx_packets) == 10)
+			found = 1;
+		break;
+	}
+
+	fclose(f);
+	return found ? 0 : -ENOENT;
+}
+
+static void *tx_worker(void *arg)
+{
+	int id = (int)(long)arg;
+	struct sockaddr_can addr = {};
+	struct can_frame frame = {};
+	struct ifreq ifr = {};
+	int s;
+
+	s = socket(PF_CAN, SOCK_RAW, CAN_RAW);
+	if (s < 0)
+		return (void *)(long)-errno;
+
+	snprintf(ifr.ifr_name, sizeof(ifr.ifr_name), "%s", canif);
+	if (ioctl(s, SIOCGIFINDEX, &ifr) < 0) {
+		int err = -errno;
+
+		close(s);
+		return (void *)(long)err;
+	}
+
+	addr.can_family = AF_CAN;
+	addr.can_ifindex = ifr.ifr_ifindex;
+	if (bind(s, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
+		int err = -errno;
+
+		close(s);
+		return (void *)(long)err;
+	}
+
+	frame.can_id = 0x100 + id;
+	frame.can_dlc = CAN_FRAME_DLC;
+	memset(frame.data, 0xAA, CAN_FRAME_DLC);
+
+	for (int i = 0; i < FRAMES_PER_THREAD; i++) {
+		ssize_t ret = write(s, &frame, sizeof(frame));
+
+		if (ret < 0) {
+			if (errno == ENOBUFS) {
+				usleep(100);
+				i--;
+				continue;
+			}
+			int err = -errno;
+
+			close(s);
+			return (void *)(long)err;
+		}
+	}
+
+	close(s);
+	return NULL;
+}
+
+static void *stats_reader(void *arg)
+{
+	struct net_dev_stats st;
+
+	while (!atomic_load(&stop_reader))
+		read_if_stats(canif, &st);
+
+	return NULL;
+}
+
+TEST(vcan_concurrent_tx_stats)
+{
+	struct net_dev_stats before, after;
+	pthread_t tx[NUM_THREADS], reader;
+	unsigned long long exp_pkts, exp_bytes;
+	int ret;
+
+	ret = read_if_stats(canif, &before);
+	ASSERT_EQ(ret, 0)
+		TH_LOG("failed to read initial stats for %s", canif);
+
+	atomic_store(&stop_reader, 0);
+	ret = pthread_create(&reader, NULL, stats_reader, NULL);
+	ASSERT_EQ(ret, 0);
+
+	for (long i = 0; i < NUM_THREADS; i++) {
+		ret = pthread_create(&tx[i], NULL, tx_worker, (void *)i);
+		ASSERT_EQ(ret, 0);
+	}
+
+	for (int i = 0; i < NUM_THREADS; i++) {
+		void *res = NULL;
+
+		pthread_join(tx[i], &res);
+		ASSERT_EQ((long)res, 0);
+	}
+
+	atomic_store(&stop_reader, 1);
+	pthread_join(reader, NULL);
+
+	ret = read_if_stats(canif, &after);
+	ASSERT_EQ(ret, 0);
+
+	exp_pkts = NUM_THREADS * FRAMES_PER_THREAD;
+	exp_bytes = exp_pkts * CAN_FRAME_DLC;
+
+	EXPECT_EQ(after.tx_packets - before.tx_packets, exp_pkts);
+	EXPECT_EQ(after.tx_bytes - before.tx_bytes, exp_bytes);
+	EXPECT_EQ(after.rx_packets - before.rx_packets, exp_pkts);
+	EXPECT_EQ(after.rx_bytes - before.rx_bytes, exp_bytes);
+}
+
+int main(int argc, char **argv)
+{
+	char *env_canif = getenv("CANIF");
+
+	snprintf(canif, sizeof(canif), "%s", env_canif ? env_canif : "vcan0");
+	return test_harness_run(argc, argv);
+}
diff --git a/tools/testing/selftests/net/can/test_vcan_stats.sh b/tools/testing/selftests/net/can/test_vcan_stats.sh
new file mode 100755
index 000000000..1153699cb
--- /dev/null
+++ b/tools/testing/selftests/net/can/test_vcan_stats.sh
@@ -0,0 +1,37 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+ALL_TESTS="
+	test_vcan_stats
+"
+
+net_dir=$(dirname $0)/..
+source $net_dir/lib.sh
+
+export CANIF=${CANIF:-"vcan0"}
+
+setup()
+{
+	ip link add name $CANIF type vcan || exit $ksft_skip
+	ip link set dev $CANIF up
+}
+
+cleanup()
+{
+	ip link set dev $CANIF down
+	ip link delete $CANIF
+}
+
+test_vcan_stats()
+{
+	./test_vcan_stats
+	check_err $?
+	log_test "test_vcan_stats"
+}
+
+trap cleanup EXIT
+setup
+
+tests_run
+
+exit $EXIT_STATUS
-- 
2.34.1

