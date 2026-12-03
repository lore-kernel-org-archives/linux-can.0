Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299571;
	b=bKYWjxL9hdLUQ2BDOpuxZe7JsWEYX3m4q7yp4yo0kDYpC4di30tu8+FuH6nY7Poy3KRO
	 PgxZWBCv+rhpHMw44rxQ0vommQNXXmNl+VJVYIbyrtZDAQtr+GSv8XbA+5VHPHen2iiUc
	 6MWbc7pilaWpQh8fluOOB4qxJ28aR4ngVK3g4oAEjXCOmCALGGiDyJuVjljq5Nn/j/yNZ
	 /iyPtOohO+7CLCd/h9Pi054/bb13kL6nrhCpKwIjIouJBwxE5tpU3fB58imACon+rKLnE
	 2I2isAXGmHM/uWkd3duLIFrJhGLVwCF7dlopqZNVynGEIulOWD23vlblUGHfDSGO0ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QLHXC47ORYv+GYy0KAGeFVbP1sx6mXkqC9QoYITHj4M=;
	b=P29lv2l4NF/PbtKSC0qStaet3xO0fItH+prRNWjraG9mKiNt24JbuMpgADOAxbUmvexn
	 AlIRERZTUn4NtfqwGhzRqwV4mi35dLxjyq7gsi+a4vBbwmmGCy2RQlVFPjvF4W8TKOXhM
	 8d+JrzckCOFjGSvPpONO/GFCuBAuUVn37FKNO/eW56ojrBxwimyHsQ7Gdp+JRZeD/qSws
	 r/zZWafZfDm9TXm/RsMC4+JmOY0ijSxjMD4Ro6WTXssspxdbv3gUHb7tC9Tv1b2ElULxF
	 VV2WZMDzdQB42By4Ob4ILnyf79/MV5JsV0tGcEssTD0mfuYgqDCgN9qHlumwvrpJu2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Krbyobfk;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9299F606A688
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 12:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9299F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Krbyobfk
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso19830592eec.1
        for <linux-can@vger.kernel.org>; Thu, 03 Dec 2026 04:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299570; x=1796904370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLHXC47ORYv+GYy0KAGeFVbP1sx6mXkqC9QoYITHj4M=;
        b=KrbyobfkVLxby3blOVNsmA9aVE1pmQEl9xHH5m163cp8z1iqexelVtVSobXyoL+V06
         mgBnmDWSRqk7PqOOkf60sq21gCt+Jf+AKkUQp/JMXutY2TvYPiksCbngMH9x/lweuflR
         /RjSygYb3WIfXvkBfdrn/hmLNgyMGHU2I+oatOc0PdhSnuar8/Qeg3BYQ3suug5H27F2
         RqSIovVIREV2la+FFfDd1A9l7OCEIwdrPPqV7VzLXarzp1YVoC0n2cYjcvhOtpzmc5OX
         +4y9sugTvuJQ6HgIbv+mw6wt1gXcJUZHcrO6Wg0UXMOvDJ75IDmM6xlcQ0c12nA+9VGT
         oACA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299570; x=1796904370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLHXC47ORYv+GYy0KAGeFVbP1sx6mXkqC9QoYITHj4M=;
        b=uN7hY/4Cs6M6Gw86ae+jSemcPGc93NAoOcMGB0MCY2MvQJTCglvdcGHj4WehtY/oll
         7AnWYA/O4tUOrxyzK/qbUvzT0XV9s++ZsEIunPGvRvQJ8gQhFrbz0Cv6EmU1hqg5l+w6
         Z86C5gGGSjnJpAdPYVeWRf0UD8rjHDe9XqSqQltPxY/SsAdUwb809kbagOHgjuu/szPK
         9FIq61kRowM3kpLd0KAKKaggK3Kadi34oYGNWrm8EMHwjfLAf/rlwbp5C18glrJvid7n
         IphnPRSKDrNmYH97hvAOv7YkoY7WwsWfDU5eS/ALG2fBBiOmTaods4jXAuSpQRb5+llb
         5LJQ==
X-Gm-Message-State: APuU4Z/fAZUUrU3BfhlHG7NAjCJuiwJgVfwHDzLYyHj2UfsbYX2Ld+nE
	xY2XSCK1ksP6w5Dg9/MSyS9XPdH/NSWoTZrK8fIEJRLau3uymNLmJlINaqTcFlfk
X-Gm-Gg: AZFdTZfWy4nbRwmqyF4R5+Zl+Fv9jpAsFz4c9kpG339qmP2qC59Xio+DMjnyG2vjmXu
	4XC/raQR6FMf8bilnnoreBCZ1SwYmsYbXJjLy7ooWZVzh90NnGFi9UkB0nNQ7G5vAWn6MvwV0zZ
	BRXySOZ7W5ZJ81PBV2rWFduBfz1XWwHjyPuzVW1s69eO/aWjISYxcw52vzoMe0ZX/sdsDNCj7o4
	7hmVUfLxXV60BQvdI1tNpaOKngK0YnGv1V20574UGJ943AMEfcjBDdiiJIOPwo03/YDqBRz21JY
	05NoN4xf//g2ySm+HvDs97rpa12ifuFcSeWutE4AbaHaoiav2m592pw4yNz7kC3fHB/9ko6DQ2t
	eq2WzunNcRByS1W91LUjGytWjT3tWO0jqtMV5uXEksQlYEzt34BU7+5xHDwD04rrOhbtJD3Nj0B
	YYajpzGKSFIiQaM77YYI3IVZla43cjB/52EOAQzq6pK/3aH0Ym7pDWeXm9HfmSccGOGCN8zaHTF
	gRZ07t0jjtvTiOPXQ1/PTXJbbxhZixaYHWYrnqPI6t140Vbcsy08frkLqbF36gi8+y0XhKQOs6v
	yLiY3mPOPodbvMO4KQjOi5yO
X-Received: by 2002:a05:7300:d083:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-3857093f06cmr40610818eec.38.1796299569576;
        Thu, 03 Dec 2026 04:06:09 -0800 (PST)
Received: from ramesh.. ([124.123.89.203])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm121366187eec.16.2026.12.03.04.06.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:06:09 -0800 (PST)
From: T S Rameshkumar <rameshsv06@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org,
	T S Rameshkumar <rameshkumar.t@phytecembedded.in>
Subject: [PATCH v2 2/2] selftests: net: can: add vcan concurrent tx/stats test
Date: Thu,  3 Dec 2026 17:35:59 +0530
Message-Id: <20261203120559.421646-2-rameshsv06@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203120559.421646-1-rameshsv06@gmail.com>
References: <20261203111103.379929-1-rameshsv06@gmail.com>
 <20261203120559.421646-1-rameshsv06@gmail.com>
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

Add a kselftest (test_vcan_stats) that runs in an isolated network
namespace, spawns concurrent PF_CAN transmitters on vcan0 while reading
/proc/net/dev in parallel behind a startup barrier, checks that
concurrent reads succeed monotonically, and verifies exact rx/tx packet
and byte counter deltas. Skip cleanly if CAN_RAW or vcan is
unavailable.

Signed-off-by: T S Rameshkumar <rameshkumar.t@phytecembedded.in>
---
 tools/testing/selftests/net/can/.gitignore    |   1 +
 tools/testing/selftests/net/can/Makefile      |   5 +-
 .../selftests/net/can/test_vcan_stats.c       | 231 ++++++++++++++++++
 .../selftests/net/can/test_vcan_stats.sh      |  50 ++++
 4 files changed, 285 insertions(+), 2 deletions(-)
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
index 000000000..aca72cc09
--- /dev/null
+++ b/tools/testing/selftests/net/can/test_vcan_stats.c
@@ -0,0 +1,231 @@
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
+static pthread_barrier_t start_barrier;
+static atomic_int stop_reader;
+static atomic_int reader_err;
+static atomic_ulong reader_reads;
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
+	if (s < 0) {
+		int err = -errno;
+
+		pthread_barrier_wait(&start_barrier);
+		return (void *)(long)err;
+	}
+
+	snprintf(ifr.ifr_name, sizeof(ifr.ifr_name), "%s", canif);
+	if (ioctl(s, SIOCGIFINDEX, &ifr) < 0) {
+		int err = -errno;
+
+		close(s);
+		pthread_barrier_wait(&start_barrier);
+		return (void *)(long)err;
+	}
+
+	addr.can_family = AF_CAN;
+	addr.can_ifindex = ifr.ifr_ifindex;
+	if (bind(s, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
+		int err = -errno;
+
+		close(s);
+		pthread_barrier_wait(&start_barrier);
+		return (void *)(long)err;
+	}
+
+	frame.can_id = 0x100 + id;
+	frame.can_dlc = CAN_FRAME_DLC;
+	memset(frame.data, 0xAA, CAN_FRAME_DLC);
+
+	pthread_barrier_wait(&start_barrier);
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
+	struct net_dev_stats prev = {}, st;
+	unsigned long reads = 0;
+
+	pthread_barrier_wait(&start_barrier);
+
+	while (!atomic_load(&stop_reader)) {
+		int ret = read_if_stats(canif, &st);
+
+		if (ret) {
+			atomic_store(&reader_err, ret);
+			break;
+		}
+		if (reads > 0 &&
+		    (st.rx_packets < prev.rx_packets ||
+		     st.rx_bytes < prev.rx_bytes ||
+		     st.tx_packets < prev.tx_packets ||
+		     st.tx_bytes < prev.tx_bytes)) {
+			atomic_store(&reader_err, -ERANGE);
+			break;
+		}
+		prev = st;
+		reads++;
+		atomic_fetch_add(&reader_reads, 1);
+	}
+
+	return NULL;
+}
+
+TEST(vcan_concurrent_tx_stats)
+{
+	struct net_dev_stats before, after;
+	pthread_t tx[NUM_THREADS], reader;
+	unsigned long long exp_pkts, exp_bytes;
+	int probe_sock, ret;
+
+	probe_sock = socket(PF_CAN, SOCK_RAW, CAN_RAW);
+	if (probe_sock < 0) {
+		if (errno == EPROTONOSUPPORT || errno == EAFNOSUPPORT)
+			SKIP(return, "CAN_RAW protocol not supported");
+		ASSERT_GE(probe_sock, 0)
+			TH_LOG("failed to create CAN_RAW socket: %d", errno);
+	}
+	close(probe_sock);
+
+	ret = read_if_stats(canif, &before);
+	ASSERT_EQ(ret, 0)
+		TH_LOG("failed to read initial stats for %s", canif);
+
+	ret = pthread_barrier_init(&start_barrier, NULL, NUM_THREADS + 1);
+	ASSERT_EQ(ret, 0);
+
+	atomic_store(&stop_reader, 0);
+	atomic_store(&reader_err, 0);
+	atomic_store(&reader_reads, 0);
+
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
+	pthread_barrier_destroy(&start_barrier);
+
+	ASSERT_EQ(atomic_load(&reader_err), 0);
+	EXPECT_GT(atomic_load(&reader_reads), 0UL);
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
index 000000000..2d182dd47
--- /dev/null
+++ b/tools/testing/selftests/net/can/test_vcan_stats.sh
@@ -0,0 +1,50 @@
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
+	setup_ns ns || exit $ksft_skip
+	if ! ip -n "$ns" link add name "$CANIF" type vcan; then
+		echo "SKIP: vcan device creation not supported" >&2
+		exit $ksft_skip
+	fi
+	if ! ip -n "$ns" link set dev "$CANIF" up; then
+		echo "FAIL: failed to bring up $CANIF" >&2
+		exit $ksft_fail
+	fi
+}
+
+cleanup()
+{
+	cleanup_all_ns
+}
+
+test_vcan_stats()
+{
+	local rc
+
+	ip netns exec "$ns" ./test_vcan_stats
+	rc=$?
+	if ((rc == ksft_skip)); then
+		log_test_skip "test_vcan_stats"
+	else
+		RET=$rc
+		log_test "test_vcan_stats"
+	fi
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

