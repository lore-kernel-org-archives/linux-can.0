Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320960;
	b=pSio/xtH5zcwt9kZZJmKDDm9i6SA+ngJbiWzkSVyO9SR8RbIx6Rz2a/oX3wlTSA147Vl
	 CBMGriWPhavbgyZxV5QXNA3fI7NckrQ/V/A1vfvcG4IKaY/2I2jgFyLuQfNbv0JiOHLFN
	 97Z+f2cFID+Un7wEn7yC97J43C6/m6LaeWQ1/QrDK8cEgtuRoeLXhzTCwrYVcpLJCDanT
	 IijhGKvAD6ZHn6fC1aRl4ncqbtf+S+itB5BHRKoB1HoLM86plCw01dqzHXysIr1RvZvCx
	 kWy0KakkdIm/tApTASnChXedfDHog1ceAVV8OeFJyQEakpl7FU/o0d54NPTj9rB2yTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=9He8GGZEseSJu3EHHIBYTbaGgqmxrlfARRLhEm3rpRY=;
	b=0bwgIVYuQbxjdaR3+rDX54SgvAIUWigUf+XY3pPIT2O+etlFp80l8QVVgoNRSGpjUxFX
	 1HY09Ysb6Yp/QQh9OB5micYE5Ot7OMnTfTI2FAtSm90dq4lsiVybckv7fcaG++ZOaXaN6
	 ho2pjrfyCYNqturdPf5AECpARlU/xqfD0jN9GEGIokaBI0I6SragtErCXzDedfwoInvV+
	 OV0b0hR25T3UoKWkguYo1z6dNq0AwTMZ6ASZggHOyz4nQMAZr+DIpsbyzbqOW2+PvG6r7
	 udatATn4iE8VFlTNAs6Mo9Y02Jhrj+bbpo8KxbsGxdcDJHvMK0eLxcwMkmclC1gQuDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=tyvA95pN;
	arc=none smtp.remote-ip=46.232.182.219
Received: from out10.tophost.ch (out10.tophost.ch [46.232.182.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AA3606A31F;
	Sat, 26 Dec 2026 21:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2AA3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=tyvA95pN
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter2.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhZQR-00CsNX-PH; Sat, 26 Dec 2026 22:35:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=9He8GGZEseSJu3EHHIBYTbaGgqmxrlfARRLhEm3rpRY=; b=tyvA95pNKL6P
	THouDvdPGAHYTE0PrhvK8K2k1H0v1VCrUr4svodfhdEfTzunw4LEooDFdFLn/NZd/2wq/ljgsAzPa
	5kAKj/NsJOahBFQ82itvywCztsJC44IHF59+EQyjdj2aCB2PIca4DuPpJAPQTiV+eOZpzlRLcLDPu
	7REzVNUQ3mCopSHRrJv0zkQrxFulwz5fF+4FPytdTcS/RgighApZn+ie7T8T0dRmtHbI/ih5nwDmh
	zcYLzX2j8IT9ABH5oss/P6FSExLR3FigmIyYb7qshTvt7MxJ3IGq/BDNUvuYrKlgIWmhUpx9Zonsd
	P2sLoprZ1drK/uysVF9xkA==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:52012 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhZQT-00000009bVs-13Po;
	Sat, 26 Dec 2026 22:35:39 +0100
From: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>
Cc: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Luca Niederhauser <luca.niederhauser@joluna.ch>,
	linux-kernel@vger.kernel.org,
	linux-can@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH can v4 2/3] selftests: can: add a test for vxcan with can-gw
Date: Sat, 26 Dec 2026 22:35:25 +0100
Message-ID: <20261226213526.238269-3-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226213526.238269-1-benjamin.aregger@kognetwork.ch>
References: <20261226213526.238269-1-benjamin.aregger@kognetwork.ch>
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
X-Get-Message-Sender-Via: srv21.tophost.ch: authenticated_id: benjamin.aregger@kognetwork.ch
X-Authenticated-Sender: srv21.tophost.ch: benjamin.aregger@kognetwork.ch
X-Spampanel-Domain: smtpout.tophost.ch
X-Spampanel-Username: 193.33.128.221
Authentication-Results: tophost.ch; auth=pass smtp.auth=193.33.128.221@smtpout.tophost.ch
X-Spampanel-Outgoing-Class: ham
X-Spampanel-Outgoing-Evidence: SB/global_tokens (3.12947445735e-11)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuWLDG4frWYVVarOK072UIUFChjzQ3JIZVFF
 8HV60IETFiu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMUKmY5KtoEfN3D1GLCWUVsuBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKBgVwOH
 o1Q5P5UfOQIL6Ibpx+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/Qe+bc+r9MxWEuItVKVsOcgaWZebLForKfrUVUaaaBLpr/xSif3CfLfscPZHu3S83Prrgu04P
 VFZHtUBmGzDRzG4qUbap909k6dNRcnDwstDD277fVWfJx4jr/kBOV0D3vmHac32RMftuxlmX6fDa
 uFCc4sSlvPQ5LwtENdhrUPLnxrvPUkgNaZLoRcUUNTPJ2+43UPhLGxdAKd464DpGffl34gnRzxxb
 VS051MT1UQy/9HEbj+cOrUcvX+HSofXSb0GmX1T8DCt5ILGmJK5KIu/s+CDIxrylwfCYUsu6qQ+2
 hVebeELFtoafeYOCK1D/Xm8Yo5ypGxms8UaNVJ160hT4RrcEJ78Or/OpjI/0raYw09hGF65vJrEe
 72cYi7ay2V1zxrL+SzjLB3TMlTslTE9We6AoBNBClM4AvOMnhxzGQdeBNIkLb6r47afaw/CH+sjU
 Kbr6fz8W7NLjcOM6d81ut2Ge9V+ZtTMBKLU8EVJ7GoRPh8Cl+/2u45mzdYTZ23wuiSl6aMoQLe6C
 J3eN6jGqyCHwWoFdnJdRPVjv7gy3wL2Y4F0412ezGCyTUPan7qeDdWksmHdCv1yP7tNbiA5N+YFO
 C8nz2YH9n85VkTvlgTl6fJxyntEfhZCKje4Z7/UhFbNz0iUfdrj8VYz9LXcZGhY0b1gdoSDQVfgn
 2crTcTEzi/lPNfORI70eWd/yP3oZV8GsOS6rS7M7c9OI3+idX4Ts4xdG+C13IyWeZaLalTryGWFa
 dWqkMjPt7vk4Cy6fxH6au0QR8M8cA5riwaZGjPjviqXZRT6KeztoImUQ+U8m5ua99U1AahDFKT5N
 kmsHValO+kiLLsVqn5v+ac8QYRq2n2u/DR6gjQepQNhKydt4txuZ7HY7SSWldjeBvho9MLwpf/PK
 w2/V2xHH0iGFMs+AseKuV+w0d4Q+EwI9V2XAYrHnVRfHXkMYReNZHHASJNUmoOHSoqgqxfHmWXK6
 lvryG3CEd0C89ccipeHMaa9saLQwGrhY80MwKh4l7Coksm7UK1kHiNOgoWN7TL4aPTC8KX/zysNv
 1dsRx9IU1/N1BYyP6CTSvFuB/ivbGlK+QStG/T4eta6JZGr387EdN2bil7o2vvtQWkJjh/SIKhfp
 /x22T8C5srUFm0mpOZjtRv9x0vgNRwblAWzmMg==
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

Add test_vxcan_gw.sh. It sends CAN frames over a vxcan pair, lets can-gw
jobs route them and checks, with the ends of the pair in two network
namespaces and with both in one:

 - Frames are forwarded when the peer and the job's destination device
   have the same interface index in their namespaces, and when they have
   different ones.
 - No frame is routed back to its sender, across namespaces and within
   one.
 - A frame that has used all its hops is still routed in the namespace
   it enters.
 - A frame that jobs route in a circle over a pair in one namespace is
   stopped by the hop limit.

Without the previous patch the test fails: frames are dropped when the
indexes are equal, frames return to their sender across namespaces and
the circle is not stopped. The other cases pass without it as well.

The check for returned frames across namespaces needs can_gw with
max_hops >= 2. The default is 1 and the parameter can only be set at
load time. In a normal run the J1939 tests come first and load can_gw
with the default, so the check would always be skipped. The test
therefore loads the module again with two hops when it finds no job,
and puts it back afterwards.

can_gw and max_hops exist once in the system, so the test must not run
next to other tests that use can_gw. It is skipped when it is not in the
network namespace of init, as under "run_kselftest.sh -n", which starts
the tests of a directory at the same time, each in its own namespace.

The new settings file gives each test of the directory 180 seconds, as
this test can take longer than the default of 45 seconds on a kernel
with KASAN and lockdep.

The test was written with the AI coding assistant Claude Code
(models Claude Fable 5.2 and Claude Opus 5.6). The checks of the hop
limit and of the fresh hop counter follow a test script that Oliver
Hartkopp posted in the review.

Link: https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/
Signed-off-by: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>
---

Notes:
    v3 => v4:
     - Shorter description, as Oliver asked: what is tested, why can_gw is
       loaded again and why the test is skipped under "run_kselftest.sh -n".
       Which jobs the reload can remove is described in the script only.
       Shorter AI note. No change in the files.
    
    v2 => v3:
     - The test is skipped as a whole when it is not in the network
       namespace of init. That is the case under "run_kselftest.sh -n",
       where the tests of a directory run at the same time, each in its own
       namespace: can_gw and max_hops exist once in the system.
     - The reload of can_gw stays. Without it the check for returned frames
       never runs in a normal run, and other net selftests remove modules
       as well (fcnal-test.sh, tfo_passive.sh). The description now names
       what it can cost (sashiko-bot and netdev-bot).
     - The check for returned frames also looks at the job back to the
       pair, and a second job from the bus shows that the echo arrives
       (netdev-bot).
     - New check: a frame that is sent on one end of a pair in one namespace
       is not routed back to that end. It guards the can_iif that patch 1
       leaves alone there.
     - The helper uses a typed request and answer as j1939_gw.c does, checks
       the answer before it reads the error and tells a failed poll() from
       a timeout (both bots). The script checks the exit status of
       send-count-rx and does not take a failed "ip netns list" for "no
       jobs" (netdev-bot).
     - cleanup() ignores HUP, INT and TERM once it runs, as the timeout of
       the selftest runner sends SIGTERM more than once, and also removes a
       namespace that was still being set up (sashiko-bot). A run that is
       stopped this way can still leave namespaces or a changed can_gw
       behind: 2 of 30 runs did in my test (limits 0.5 to 12 s), 11 of 14
       with v2 (0.5 to 8 s).
     - A first load of can_gw that another process wins is no longer taken
       as the test's own. The default is put back with max_hops=1, and a
       warning says when can_gw could not be put back (netdev-bot on v2).
     - The header names the end of the pair that it means (netdev-bot).
     - New settings file with a time limit of 180 seconds for the
       directory. In a VM with 2 CPUs the test took about 6 seconds, and 35
       to 51 with KASAN and lockdep, where a call of ip takes about 0.3
       seconds.
    
    v1 => v2, the first six from the Sashiko review:
     - Skip when the kernel has no raw CAN sockets (CONFIG_CAN_RAW).
     - Receive the netlink messages into an aligned buffer.
     - Set the EXIT trap before the module is touched, and note that the
       module was removed before it is loaded again.
     - A setup that fails is logged as a skipped test and no longer ends
       the script, so an earlier failure is kept.
     - Read the list of namespaces line by line.
     - Check for jobs again before the module is removed in cleanup().
     - New checks: the hop limit with both ends in one namespace, as Oliver
       Hartkopp suggested, and the fresh hop counter in another namespace.
     - Wait for the link of a new pair before sending over it.
     - New subject, as one check now stays inside one namespace.
    
    v3: https://lore.kernel.org/linux-can/20261225212533.1586186-3-benjamin.aregger@kognetwork.ch/
    v2: https://lore.kernel.org/linux-can/20261224205231.1118914-3-benjamin.aregger@kognetwork.ch/
    v1: https://lore.kernel.org/linux-can/20261223182614.3041744-3-benjamin.aregger@kognetwork.ch/

 tools/testing/selftests/net/can/.gitignore    |   1 +
 tools/testing/selftests/net/can/Makefile      |   1 +
 tools/testing/selftests/net/can/config        |   2 +
 tools/testing/selftests/net/can/settings      |   1 +
 .../testing/selftests/net/can/test_vxcan_gw.c | 375 ++++++++++++++++
 .../selftests/net/can/test_vxcan_gw.sh        | 399 ++++++++++++++++++
 6 files changed, 779 insertions(+)
 create mode 100644 tools/testing/selftests/net/can/settings
 create mode 100644 tools/testing/selftests/net/can/test_vxcan_gw.c
 create mode 100755 tools/testing/selftests/net/can/test_vxcan_gw.sh

diff --git a/tools/testing/selftests/net/can/.gitignore b/tools/testing/selftests/net/can/.gitignore
index c6071caef..3c4d6b030 100644
--- a/tools/testing/selftests/net/can/.gitignore
+++ b/tools/testing/selftests/net/can/.gitignore
@@ -6,3 +6,4 @@ test_j1939_multi
 test_j1939_opts
 test_j1939_wire
 test_raw_filter
+test_vxcan_gw
diff --git a/tools/testing/selftests/net/can/Makefile b/tools/testing/selftests/net/can/Makefile
index 0e9124aa1..159f22f21 100644
--- a/tools/testing/selftests/net/can/Makefile
+++ b/tools/testing/selftests/net/can/Makefile
@@ -13,6 +13,7 @@ TEST_PROGS := \
 	test_j1939_opts.sh \
 	test_j1939_wire.sh \
 	test_raw_filter.sh \
+	test_vxcan_gw.sh \
 # end of TEST_PROGS
 
 TEST_FILES := j1939_lib.sh
diff --git a/tools/testing/selftests/net/can/config b/tools/testing/selftests/net/can/config
index e124727f6..660ddda14 100644
--- a/tools/testing/selftests/net/can/config
+++ b/tools/testing/selftests/net/can/config
@@ -4,3 +4,5 @@ CONFIG_CAN_GW=m
 CONFIG_CAN_J1939=m
 CONFIG_CAN_RAW=m
 CONFIG_CAN_VCAN=m
+CONFIG_CAN_VXCAN=m
+CONFIG_NET_NS=y
diff --git a/tools/testing/selftests/net/can/settings b/tools/testing/selftests/net/can/settings
new file mode 100644
index 000000000..a953c96aa
--- /dev/null
+++ b/tools/testing/selftests/net/can/settings
@@ -0,0 +1 @@
+timeout=180
diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.c b/tools/testing/selftests/net/can/test_vxcan_gw.c
new file mode 100644
index 000000000..96d67fa35
--- /dev/null
+++ b/tools/testing/selftests/net/can/test_vxcan_gw.c
@@ -0,0 +1,375 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Helper of test_vxcan_gw.sh: the CAN gateway's netlink interface and raw CAN
+ * sockets, so that the test needs nothing but ip(8).
+ *
+ *   test_vxcan_gw check-raw
+ *	exit with 0 when raw CAN sockets are available and with the skip
+ *	status of the selftests when the kernel has none
+ *   test_vxcan_gw add-job SRC DST [echo]
+ *	add a can-gw job that routes frames from SRC to DST
+ *   test_vxcan_gw handled SRC DST
+ *	print the number of frames that job has handled
+ *   test_vxcan_gw deleted SRC DST
+ *	print the number of frames that job has deleted at the hop limit
+ *   test_vxcan_gw no-jobs
+ *	exit with 0 when this namespace has no can-gw jobs
+ *   test_vxcan_gw send IF COUNT
+ *	send COUNT frames on IF
+ *   test_vxcan_gw send-count-rx IF COUNT TIMEOUT_MS
+ *	send COUNT frames on IF and print how many frames come in over IF
+ *	until it has been quiet for TIMEOUT_MS milliseconds
+ */
+
+#include <errno.h>
+#include <poll.h>
+#include <stddef.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#include <sys/socket.h>
+#include <sys/uio.h>
+#include <net/if.h>
+
+#include <linux/build_bug.h>
+#include <linux/can.h>
+#include <linux/can/gw.h>
+#include <linux/can/raw.h>
+#include <linux/netlink.h>
+#include <linux/rtnetlink.h>
+
+#include "kselftest.h"
+
+#define TEST_CAN_ID 0x123
+
+/* The request for a new job, laid out as in j1939_gw.c. */
+struct gw_job_request {
+	struct nlmsghdr nh;
+	struct rtcanmsg rtcan;
+	struct rtattr src_attr;
+	__u32 src_ifindex;
+	struct rtattr dst_attr;
+	__u32 dst_ifindex;
+};
+
+static_assert(offsetof(struct gw_job_request, src_attr) ==
+	      NLMSG_SPACE(sizeof(struct rtcanmsg)),
+	      "the attributes must follow the aligned rtcanmsg");
+static_assert(offsetof(struct gw_job_request, dst_attr) ==
+	      offsetof(struct gw_job_request, src_attr) +
+	      RTA_SPACE(sizeof(__u32)),
+	      "the attributes must be packed as netlink aligns them");
+
+struct gw_ack {
+	struct nlmsghdr nh;
+	struct nlmsgerr err;
+};
+
+struct gw_dump_request {
+	struct nlmsghdr nh;
+	struct rtcanmsg rtcan;
+};
+
+/* A receive buffer with the alignment of the netlink headers read from it. */
+union gw_dump_reply {
+	struct nlmsghdr nh;
+	char bytes[8192];
+};
+
+static unsigned int ifindex_of(const char *ifname)
+{
+	unsigned int ifindex = if_nametoindex(ifname);
+
+	if (!ifindex) {
+		fprintf(stderr, "%s: no such interface\n", ifname);
+		exit(1);
+	}
+
+	return ifindex;
+}
+
+static int check_raw(void)
+{
+	int sock = socket(PF_CAN, SOCK_RAW, CAN_RAW);
+
+	if (sock >= 0) {
+		close(sock);
+		return 0;
+	}
+	if (errno == EAFNOSUPPORT || errno == EPROTONOSUPPORT) {
+		printf("SKIP: no raw CAN sockets (CONFIG_CAN_RAW)\n");
+		return KSFT_SKIP;
+	}
+	perror("CAN socket");
+
+	return 1;
+}
+
+static int open_can_socket(const char *ifname)
+{
+	struct sockaddr_can addr = {
+		.can_family = AF_CAN,
+		.can_ifindex = ifindex_of(ifname),
+	};
+	int sock;
+
+	sock = socket(PF_CAN, SOCK_RAW, CAN_RAW);
+	if (sock < 0 ||
+	    bind(sock, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
+		perror("CAN socket");
+		exit(1);
+	}
+
+	return sock;
+}
+
+static int open_netlink_socket(void)
+{
+	int sock;
+
+	sock = socket(AF_NETLINK, SOCK_RAW, NETLINK_ROUTE);
+	if (sock < 0) {
+		perror("netlink socket");
+		exit(1);
+	}
+
+	return sock;
+}
+
+static void send_frames(int sock, int count)
+{
+	struct can_frame frame = {
+		.can_id = TEST_CAN_ID,
+		.len = 1,
+	};
+	int i;
+
+	for (i = 0; i < count; i++) {
+		frame.data[0] = i;
+		if (write(sock, &frame, sizeof(frame)) != sizeof(frame)) {
+			perror("write");
+			exit(1);
+		}
+	}
+}
+
+/*
+ * Count the frames that come in over the interface. A frame that another
+ * local socket sent on it is delivered as well and carries MSG_DONTROUTE.
+ */
+static int count_received(int sock, int timeout_ms)
+{
+	struct pollfd pfd = {
+		.fd = sock,
+		.events = POLLIN,
+	};
+	struct can_frame frame;
+	int received = 0;
+	int ready;
+
+	for (;;) {
+		struct iovec iov = {
+			.iov_base = &frame,
+			.iov_len = sizeof(frame),
+		};
+		struct msghdr msg = {
+			.msg_iov = &iov,
+			.msg_iovlen = 1,
+		};
+
+		ready = poll(&pfd, 1, timeout_ms);
+		if (ready < 0 && errno == EINTR)
+			continue;
+		if (ready < 0) {
+			perror("poll");
+			exit(1);
+		}
+		if (!ready)
+			break;
+
+		if (recvmsg(sock, &msg, 0) < 0) {
+			perror("recvmsg");
+			exit(1);
+		}
+		if (!(msg.msg_flags & MSG_DONTROUTE))
+			received++;
+	}
+
+	return received;
+}
+
+static void add_job(const char *src, const char *dst, int echo)
+{
+	struct gw_job_request req = {
+		.nh = {
+			.nlmsg_len = sizeof(req),
+			.nlmsg_type = RTM_NEWROUTE,
+			.nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK,
+		},
+		.rtcan = {
+			.can_family = AF_CAN,
+			.gwtype = CGW_TYPE_CAN_CAN,
+			.flags = echo ? CGW_FLAGS_CAN_ECHO : 0,
+		},
+		.src_attr = {
+			.rta_len = RTA_LENGTH(sizeof(req.src_ifindex)),
+			.rta_type = CGW_SRC_IF,
+		},
+		.src_ifindex = ifindex_of(src),
+		.dst_attr = {
+			.rta_len = RTA_LENGTH(sizeof(req.dst_ifindex)),
+			.rta_type = CGW_DST_IF,
+		},
+		.dst_ifindex = ifindex_of(dst),
+	};
+	int sock = open_netlink_socket();
+	struct gw_ack ack;
+	int len;
+
+	if (send(sock, &req, sizeof(req), 0) < 0) {
+		perror("netlink");
+		exit(1);
+	}
+	len = recv(sock, &ack, sizeof(ack), 0);
+	if (len < 0) {
+		perror("netlink");
+		exit(1);
+	}
+	if (len < (int)sizeof(ack) || ack.nh.nlmsg_type != NLMSG_ERROR) {
+		fprintf(stderr, "unexpected answer to the job from %s to %s\n",
+			src, dst);
+		exit(1);
+	}
+	if (ack.err.error) {
+		fprintf(stderr, "adding the job from %s to %s failed: %s\n",
+			src, dst, strerror(-ack.err.error));
+		exit(1);
+	}
+
+	close(sock);
+}
+
+/*
+ * Go through a dump of all jobs of this namespace. Return the number of jobs
+ * and put one counter of the job from src to dst into *value, which is left
+ * alone when there is no such job. The counter is CGW_HANDLED or CGW_DELETED.
+ */
+static int dump_jobs(__u32 src, __u32 dst, unsigned short counter, long *value)
+{
+	struct gw_dump_request req = {
+		.nh = {
+			.nlmsg_len = sizeof(req),
+			.nlmsg_type = RTM_GETROUTE,
+			.nlmsg_flags = NLM_F_REQUEST | NLM_F_DUMP,
+		},
+		.rtcan.can_family = AF_CAN,
+	};
+	int sock = open_netlink_socket();
+	union gw_dump_reply reply;
+	int jobs = 0;
+
+	if (send(sock, &req, sizeof(req), 0) < 0) {
+		perror("netlink");
+		exit(1);
+	}
+
+	for (;;) {
+		int len = recv(sock, &reply, sizeof(reply), 0);
+		struct nlmsghdr *nh = &reply.nh;
+
+		if (len <= 0) {
+			perror("netlink");
+			exit(1);
+		}
+
+		for (; NLMSG_OK(nh, len); nh = NLMSG_NEXT(nh, len)) {
+			__u32 job_src = 0, job_dst = 0, job_counter = 0;
+			struct rtcanmsg *rtcan = NLMSG_DATA(nh);
+			struct rtattr *rta;
+			int rta_len;
+
+			if (nh->nlmsg_type == NLMSG_DONE) {
+				close(sock);
+				return jobs;
+			}
+			if (nh->nlmsg_type != RTM_NEWROUTE) {
+				fprintf(stderr, "cannot dump the jobs\n");
+				exit(1);
+			}
+			/* without can-gw the dump holds the routes of others */
+			if (rtcan->can_family != AF_CAN)
+				continue;
+
+			rta = (struct rtattr *)((char *)NLMSG_DATA(nh) +
+				NLMSG_ALIGN(sizeof(struct rtcanmsg)));
+			rta_len = NLMSG_PAYLOAD(nh, sizeof(struct rtcanmsg));
+			for (; RTA_OK(rta, rta_len);
+			     rta = RTA_NEXT(rta, rta_len)) {
+				__u32 data;
+
+				if (RTA_PAYLOAD(rta) != sizeof(data))
+					continue;
+				memcpy(&data, RTA_DATA(rta), sizeof(data));
+				if (rta->rta_type == CGW_SRC_IF)
+					job_src = data;
+				else if (rta->rta_type == CGW_DST_IF)
+					job_dst = data;
+				else if (rta->rta_type == counter)
+					job_counter = data;
+			}
+
+			jobs++;
+			if (job_src == src && job_dst == dst)
+				*value = job_counter;
+		}
+	}
+}
+
+static void print_counter(const char *src, const char *dst,
+			  unsigned short counter)
+{
+	long value = -1;
+
+	dump_jobs(ifindex_of(src), ifindex_of(dst), counter, &value);
+	if (value < 0) {
+		fprintf(stderr, "no job from %s to %s\n", src, dst);
+		exit(1);
+	}
+	printf("%ld\n", value);
+}
+
+int main(int argc, char **argv)
+{
+	if (argc == 2 && !strcmp(argv[1], "check-raw")) {
+		return check_raw();
+	} else if ((argc == 4 || (argc == 5 && !strcmp(argv[4], "echo"))) &&
+		   !strcmp(argv[1], "add-job")) {
+		add_job(argv[2], argv[3], argc == 5);
+	} else if (argc == 4 && !strcmp(argv[1], "handled")) {
+		print_counter(argv[2], argv[3], CGW_HANDLED);
+	} else if (argc == 4 && !strcmp(argv[1], "deleted")) {
+		print_counter(argv[2], argv[3], CGW_DELETED);
+	} else if (argc == 2 && !strcmp(argv[1], "no-jobs")) {
+		long unused;
+
+		return dump_jobs(0, 0, CGW_HANDLED, &unused) ? 1 : 0;
+	} else if (argc == 4 && !strcmp(argv[1], "send")) {
+		send_frames(open_can_socket(argv[2]), atoi(argv[3]));
+	} else if (argc == 5 && !strcmp(argv[1], "send-count-rx")) {
+		int rx_sock = open_can_socket(argv[2]);
+
+		send_frames(open_can_socket(argv[2]), atoi(argv[3]));
+		printf("%d\n", count_received(rx_sock, atoi(argv[4])));
+	} else {
+		fprintf(stderr,
+			"usage: %s check-raw | add-job SRC DST [echo] |\n"
+			"       handled SRC DST | deleted SRC DST | no-jobs |\n"
+			"       send IF COUNT | send-count-rx IF COUNT TIMEOUT_MS\n",
+			argv[0]);
+		return 1;
+	}
+
+	return 0;
+}
diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.sh b/tools/testing/selftests/net/can/test_vxcan_gw.sh
new file mode 100755
index 000000000..f930b987e
--- /dev/null
+++ b/tools/testing/selftests/net/can/test_vxcan_gw.sh
@@ -0,0 +1,399 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# CAN frames that cross a vxcan pair and are routed by can-gw.
+#
+# A CAN frame carries the index of the interface it first appeared on and the
+# number of can-gw jobs that have routed it. can-gw does not route a frame to
+# the interface with that index and deletes a frame that has been routed
+# max_hops times. An interface index is only valid in its own network
+# namespace, and each namespace has its own jobs. When a frame enters another
+# namespace over a vxcan pair, the index has to become the one of the end it
+# arrives on and the hops have to start from zero. When both ends of the pair
+# are in one namespace, both have to stay as they are:
+#
+# - a frame must not be dropped because the index of the interface it was sent
+#   on happens to equal the index of the job's destination device
+# - a frame that is echoed on the destination must not be routed back to the
+#   vxcan pair it came from
+# - the hops a frame has used in one namespace must not count in the next one
+# - a frame that is sent on one end of a vxcan pair in one namespace must not
+#   be routed back to that end by a job from the other end
+# - a frame that jobs route in a circle over a vxcan pair in one namespace
+#   must be stopped by the hop limit
+
+# shellcheck disable=SC2034 # used by tests_run in lib.sh
+ALL_TESTS="
+	test_forward_same_index
+	test_forward_other_index
+	test_no_return_to_sender
+	test_fresh_hops_in_other_netns
+	test_no_return_in_one_netns
+	test_hop_limit_in_one_netns
+"
+
+test_dir=$(dirname "$0")
+# shellcheck source=../lib.sh
+source "$test_dir/../lib.sh"
+
+FRAMES=10
+WAIT_MS=2000
+QUIET_MS=1000
+MAX_HOPS=/sys/module/can_gw/parameters/max_hops
+
+gw()
+{
+	ip netns exec "$NS_GW" "$test_dir/test_vxcan_gw" "$@"
+}
+
+box()
+{
+	ip netns exec "$NS_BOX" "$test_dir/test_vxcan_gw" "$@"
+}
+
+# add_vcan NS NAME
+add_vcan()
+{
+	ip -n "$1" link add name "$2" type vcan &&
+		ip -n "$1" link set dev "$2" up
+}
+
+link_up()
+{
+	ip -n "$1" link show dev "$2" | grep -q "state UP"
+}
+
+# add_pair NS NAME PEER_NS PEER_NAME - the end that is set up first only
+# transmits once the link watch has seen the carrier, so wait for it.
+add_pair()
+{
+	ip -n "$1" link add name "$2" type vxcan peer name "$4" netns "$3" &&
+		ip -n "$1" link set dev "$2" up &&
+		ip -n "$3" link set dev "$4" up &&
+		{ busywait "$WAIT_MS" link_up "$1" "$2" ||
+			{ echo "$2 has no carrier"; false; }; }
+}
+
+# setup_topology FILLERS - a virtual bus and the gateway jobs in one namespace,
+# the peer of a vxcan pair in another. Both namespaces are new, so the bus and
+# the peer get the same index, unless FILLERS interfaces are created in the
+# peer's namespace first.
+setup_topology()
+{
+	local fillers=$1
+	local i
+
+	setup_ns NS_GW NS_BOX || return
+	add_vcan "$NS_GW" bus0 || return
+	for ((i = 0; i < fillers; i++)); do
+		ip -n "$NS_BOX" link add name "filler$i" type vcan || return
+	done
+	add_pair "$NS_GW" pair0 "$NS_BOX" can0
+}
+
+ifindex()
+{
+	ip -n "$1" -o link show dev "$2" | cut -d: -f1
+}
+
+# all_handled gw|box SRC DST - that job has handled every frame
+all_handled()
+{
+	[ "$("$1" handled "$2" "$3")" = "$FRAMES" ]
+}
+
+# Send from the peer and check that the job from the pair to the bus has
+# handled every frame.
+check_forwarding()
+{
+	gw add-job pair0 bus0
+	check_err $? "cannot add the gateway job"
+	box send can0 "$FRAMES"
+	check_err $? "cannot send"
+	busywait "$WAIT_MS" all_handled gw pair0 bus0
+	check_err $? "$(gw handled pair0 bus0) of $FRAMES frames forwarded"
+}
+
+test_forward_same_index()
+{
+	local name="forward, peer and destination with the same index"
+
+	RET=0
+
+	if ! setup_topology 0; then
+		log_test_skip "$name" "cannot create the interfaces"
+		return
+	fi
+	[ "$(ifindex "$NS_GW" bus0)" = "$(ifindex "$NS_BOX" can0)" ]
+	check_err $? "bus0 and the vxcan peer did not get the same index"
+	check_forwarding
+
+	log_test "$name"
+}
+
+test_forward_other_index()
+{
+	local name="forward, peer and destination with different indexes"
+
+	RET=0
+
+	if ! setup_topology 1; then
+		log_test_skip "$name" "cannot create the interfaces"
+		return
+	fi
+	[ "$(ifindex "$NS_GW" bus0)" != "$(ifindex "$NS_BOX" can0)" ]
+	check_err $? "bus0 and the vxcan peer got the same index"
+	check_forwarding
+
+	log_test "$name"
+}
+
+test_no_return_to_sender()
+{
+	local name="no return to the sender"
+	local returned
+	local peer
+
+	RET=0
+
+	if [ "$(cat "$MAX_HOPS")" -lt 2 ]; then
+		log_test_skip "$name" "can_gw max_hops < 2"
+		return
+	fi
+
+	# The peer's index has to differ from bus0 and bus1, or the frames are
+	# dropped on their way to these, and from pair0, or the index the
+	# frames carry is by chance the right one and they are not returned
+	# without the fix either.
+	if ! { setup_topology 3 && add_vcan "$NS_GW" bus1; }; then
+		log_test_skip "$name" "cannot create the interfaces"
+		return
+	fi
+	peer=$(ifindex "$NS_BOX" can0)
+	[ "$peer" != "$(ifindex "$NS_GW" bus0)" ] &&
+		[ "$peer" != "$(ifindex "$NS_GW" pair0)" ] &&
+		[ "$peer" != "$(ifindex "$NS_GW" bus1)" ]
+	check_err $? "the vxcan peer shares its index with bus0, pair0 or bus1"
+
+	# The echo makes bus0 hand the frame to the jobs from bus0. The one to
+	# bus1 shows that it does, the one to the pair must not route it.
+	gw add-job bus0 pair0 && gw add-job bus0 bus1 &&
+		gw add-job pair0 bus0 echo
+	check_err $? "cannot add the gateway jobs"
+
+	returned=$(box send-count-rx can0 "$FRAMES" "$QUIET_MS")
+	check_err $? "cannot send or count the frames"
+	all_handled gw pair0 bus0
+	check_err $? "$(gw handled pair0 bus0) of $FRAMES frames forwarded"
+	all_handled gw bus0 bus1
+	check_err $? "$(gw handled bus0 bus1) of $FRAMES frames echoed on bus0"
+	[ "$returned" = 0 ]
+	check_err $? "$returned of $FRAMES frames returned to their sender"
+	[ "$(gw handled bus0 pair0)" = 0 ]
+	check_err $? "$(gw handled bus0 pair0) of $FRAMES frames routed back"
+
+	log_test "$name"
+}
+
+# As many jobs in a row as a frame has hops, so that it enters the pair with
+# all of them used: the job in the other namespace only routes it when the
+# used hops do not count there.
+test_fresh_hops_in_other_netns()
+{
+	local name="fresh hop counter in another namespace"
+	local src=hop0
+	local hops
+	local i
+
+	RET=0
+	hops=$(cat "$MAX_HOPS")
+
+	if ! { setup_ns NS_GW NS_BOX && add_vcan "$NS_GW" hop0 &&
+	       add_pair "$NS_GW" pair0 "$NS_BOX" can0 &&
+	       add_vcan "$NS_BOX" bus1; }; then
+		log_test_skip "$name" "cannot create the interfaces"
+		return
+	fi
+
+	# The echo makes each bus hand the frame to the next job.
+	for ((i = 1; i < hops; i++)); do
+		add_vcan "$NS_GW" "hop$i" && gw add-job "$src" "hop$i" echo
+		check_err $? "cannot add the gateway job to hop$i"
+		src=hop$i
+	done
+	gw add-job "$src" pair0 && box add-job can0 bus1
+	check_err $? "cannot add the gateway jobs"
+
+	gw send hop0 "$FRAMES"
+	check_err $? "cannot send"
+	busywait "$WAIT_MS" all_handled box can0 bus1
+	check_err $? "$(box handled can0 bus1) of $FRAMES frames routed"
+
+	log_test "$name"
+}
+
+# A frame that a socket sends on one end of a pair keeps the index of that
+# end, so the job from the other end must not route it back. The job to the
+# bus shows that the frame arrives. It is added first: the job that is added
+# last sees a frame first, so its counter is final when the bus has all frames.
+test_no_return_in_one_netns()
+{
+	local name="no return to the sender in one namespace"
+
+	RET=0
+
+	if ! { setup_ns NS_GW && add_vcan "$NS_GW" bus0 &&
+	       add_pair "$NS_GW" enda "$NS_GW" endb; }; then
+		log_test_skip "$name" "cannot create the interfaces"
+		return
+	fi
+
+	gw add-job endb bus0 && gw add-job endb enda
+	check_err $? "cannot add the gateway jobs"
+	gw send enda "$FRAMES"
+	check_err $? "cannot send"
+	busywait "$WAIT_MS" all_handled gw endb bus0
+
+	# A frame that is routed back could circulate.
+	ip -n "$NS_GW" link set dev enda down
+	ip -n "$NS_GW" link set dev endb down
+
+	[ "$(gw handled endb enda)" = 0 ]
+	check_err $? "$(gw handled endb enda) frames routed back to the sender"
+	all_handled gw endb bus0
+	check_err $? "$(gw handled endb bus0) of $FRAMES frames routed to bus0"
+
+	log_test "$name"
+}
+
+# The frame has been deleted at the hop limit, or has passed it.
+hop_limit_decided()
+{
+	[ "$(gw deleted endb enda)" -ge 1 ] ||
+		[ "$(gw handled endb enda)" -ge "$(cat "$MAX_HOPS")" ]
+}
+
+# One job routes a frame from a bus to one end of a pair, a second one from
+# the other end back to the first end. Every round uses a hop, so the second
+# job handles the frame max_hops - 1 times and then deletes it.
+test_hop_limit_in_one_netns()
+{
+	local name="hop limit over a pair in one namespace"
+	local handled
+	local hops
+
+	RET=0
+	hops=$(cat "$MAX_HOPS")
+
+	if ! { setup_ns NS_GW && add_vcan "$NS_GW" bus0 &&
+	       add_pair "$NS_GW" enda "$NS_GW" endb; }; then
+		log_test_skip "$name" "cannot create the interfaces"
+		return
+	fi
+
+	gw add-job bus0 enda && gw add-job endb enda
+	check_err $? "cannot add the gateway jobs"
+	gw send bus0 1
+	check_err $? "cannot send"
+	busywait "$WAIT_MS" hop_limit_decided
+
+	# Without the fix the frame circulates until the pair goes down.
+	ip -n "$NS_GW" link set dev enda down
+	ip -n "$NS_GW" link set dev endb down
+
+	handled=$(gw handled endb enda)
+	[ "$handled" = "$((hops - 1))" ]
+	check_err $? "frame routed $handled times, expected $((hops - 1))"
+	[ "$(gw deleted endb enda)" = 1 ]
+	check_err $? "frame not deleted at the hop limit"
+
+	log_test "$name"
+}
+
+# Removing can-gw removes the jobs of every namespace. From here only the
+# current namespace and the named ones can be looked at.
+no_jobs_anywhere()
+{
+	local list
+	local ns
+
+	"$test_dir/test_vxcan_gw" no-jobs || return 1
+	list=$(ip netns list) || return 1
+	while IFS= read -r ns; do
+		[ -n "$ns" ] || continue
+		ns=${ns% (id: *)}
+		ip netns exec "$ns" "$test_dir/test_vxcan_gw" no-jobs \
+			</dev/null || return 1
+	done <<< "$list"
+}
+
+# Leave can-gw as it was found. A job holds no reference to the module: jobs
+# that another process adds between the check and the removal are lost.
+cleanup()
+{
+	# The timeout of the selftest runner sends SIGTERM more than once: a
+	# second one must not end the cleanup.
+	trap '' HUP INT TERM
+
+	# These two are all that is left: setup_ns removes the namespaces of
+	# the test before. It only notes a namespace once it is set up
+	# completely, so they are named here.
+	cleanup_ns "$NS_GW" "$NS_BOX"
+	case "$GW_MODULE" in
+	loaded)
+		no_jobs_anywhere && modprobe -q -r can-gw
+		[ ! -d /sys/module/can_gw ] ||
+			echo "WARNING: can_gw stays loaded, a job is in use"
+		;;
+	reloaded)
+		if [ ! -d /sys/module/can_gw ] ||
+		   { no_jobs_anywhere && modprobe -q -r can-gw; }; then
+			modprobe -q can-gw max_hops=1
+		fi
+		[ "$(cat "$MAX_HOPS" 2>/dev/null)" = 1 ] ||
+			echo "WARNING: can_gw is not back at max_hops=1"
+		;;
+	esac
+}
+
+# can-gw and its max_hops parameter are global: do not run in parallel with
+# other tests, as 'run_kselftest.sh -n' does with each test in its own netns.
+# The name of that netns can already be gone, so compare the netns itself.
+if ! [ /proc/self/ns/net -ef /proc/1/ns/net ]; then
+	echo "SKIP: needs root and the netns of init (not run_kselftest.sh -n)"
+	exit "$ksft_skip"
+fi
+
+"$test_dir/test_vxcan_gw" check-raw || exit
+
+# rtnetlink does not load can-gw on demand, and max_hops can only be set when
+# the module is loaded. test_no_return_to_sender needs two hops: load the
+# module with them, or load it again when another test left it with the
+# default of one hop and no job is in use.
+GW_MODULE=kept
+NS_GW=
+NS_BOX=
+trap cleanup EXIT
+
+if [ ! -d /sys/module/can_gw ]; then
+	GW_MODULE=loaded
+	modprobe -q can-gw max_hops=2 2>/dev/null
+	# not this test's module when the load failed or another process was
+	# faster and loaded it with the default
+	[ "$(cat "$MAX_HOPS" 2>/dev/null)" = 2 ] || GW_MODULE=kept
+elif [ "$(cat "$MAX_HOPS")" -lt 2 ] && no_jobs_anywhere; then
+	GW_MODULE=reloaded
+	if modprobe -q -r can-gw 2>/dev/null; then
+		modprobe -q can-gw max_hops=2 2>/dev/null
+	else
+		GW_MODULE=kept
+	fi
+fi
+if [ ! -r "$MAX_HOPS" ]; then
+	echo "SKIP: no CAN gateway (CONFIG_CAN_GW)"
+	exit "$ksft_skip"
+fi
+
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.53.0

