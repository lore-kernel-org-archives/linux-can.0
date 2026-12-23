Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050407;
	b=uH9rkA68AU3VGJ0oqp4R164YLS/cyR10BzGN5zvwmSWlo4TELKQKFyAzKb46VPXgKVLg
	 mGFQ/rJ8DnmLf245o69WixTcXjjooquD16mJ5U3y1pWHmEiyqPG74jshsm+Cor9srWw3C
	 SRdFCMQrGi17f6YqAkuoc5oQegU01Gg9Mnb95ZQrc37GACF3B3NVfz6vJvHNc5pCA2EgX
	 S9UsbO8hHrdDKSsXosfu80Ez48EDrHOFkJfjitg9q7zAmQlMk4b7JiPgyityerHYD+KO7
	 OR/nLEsr1KtIX+sC3Biqmfc0o/0FKAHpxUQz8TPLMg+4ZR2yx4RgEjMwijjigpUwifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050407;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=QLefJpxj7LVePfKsxx/O2JgeV+Y2mFhb18dbrQMOkuo=;
	b=eIj5Os+ZOmWo/YTxzyFRsx00gBIG+YTpLJqg3yNgTwPsRvOZZuS6GuV7EEujwA51zvNB
	 +5w5DbK4EA2nzzBJVcu5TXDGnx8Sk30dSrhXNVMvXYMohxKhmCauXzyDCYTsDd+t3b5Ic
	 UHz+6Cskz2vzKFxXww7YGv39krf6oBU1s9aNRv6csfd0Gt+dlqOZoOtn1D3IJcz/PjnxF
	 /r/2ga5bjnqVkJrxlqdN3PGXtkWWD4Hz3GhaDWWkKi0gYwel1ZmAih4caS9/1AVBaW2Ef
	 8yhPTbI9JZQOEvuyTlt1Sg/4nFx70AKNlvdwxy2d2aayWc2oKz41YFxGNLATvQdxNkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=EUF+vSoa;
	arc=none smtp.remote-ip=46.232.182.213
Received: from out4.tophost.ch (out4.tophost.ch [46.232.182.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4FF606A336;
	Wed, 23 Dec 2026 18:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4FF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=EUF+vSoa
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter3.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgR2q-008b0M-LA; Wed, 23 Dec 2026 19:26:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=QLefJpxj7LVePfKsxx/O2JgeV+Y2mFhb18dbrQMOkuo=; b=EUF+vSoa69s9
	SfZ9Q6B0fVhUHEVKBAiFg0tVRhThaAIJET/eYkzg/WUIqrRy9CLwUuiyXm4FesqozPi70ZjCo9gJF
	7hgEknlhYP2rPsCwTqYHv1gbvDmncwmvkYoVPfDz3TDlq0wldsR5LvIYqmsGwGTy9GLuAvcCWuAp2
	NxqCCu0PQQJZrrbHNXax+e2qAtagM+KKAYb6Doz0d2FXYviJozt3tx1H9W8Rd5HrrVTJhadz2Vtyw
	2gyCqn+qPGvqR2cur3FKY2o0hDENF8ui7TXA4Z2KFWEC1I8+HksI+ivGXvniSHPwtfzoTU/90ZYIf
	7pwMY2Gg4le7J6rtZl0rHQ==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:37602 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgR2q-00000004aaQ-1i9W;
	Wed, 23 Dec 2026 19:26:36 +0100
From: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>
Cc: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
	Shuah Khan <shuah@kernel.org>,
	Luca Niederhauser <luca.niederhauser@joluna.ch>,
	linux-kernel@vger.kernel.org,
	linux-can@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH can 2/2] selftests: can: add a test for vxcan with can-gw across namespaces
Date: Wed, 23 Dec 2026 19:26:14 +0100
Message-ID: <20261223182614.3041744-3-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch>
References: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch>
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
X-Spampanel-Outgoing-Evidence: SB/global_tokens (3.52092361933e-08)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuU1PTeurSSXC31Zgj84Sgg4ChjzQ3JIZVFF
 8HV60IETFiu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMV6WRxyltoCgPrFwmbYIvEIBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKC0dSPA
 WF5lX33NAMOfDhW5x+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/Qe+bc+r9MxWEuItVKVsOcgaWZebLForKfrUVUaaaBLpr/xSif3CfLfscPZHu3S83Prrgu04P
 VFZHtUBmGzDRzG4qUbap909k6dNRcnDwstDD277fVWfJx4jr/kBOV0D3vmHac32RMftuxlmX6fDa
 uFCc4sSlvPQ5LwtENdhrUPJEpXWvVR/rXZRYqyWt/10IZmTcERkvAJIjPDLKud1Qwdldc8ay/ks4
 ywd0zJU7JUw3em611Wkx+Ed7DR5A3FV/xkHXgTSJC2+q+O2n2sPwh7KdhyhusC7O3XHcETWbARDN
 brdhnvVfmbUzASi1PBFScTMHLCIw3lQN9T/h4bFafu7zgItqaztHDCaQ+AD2M0Dyl0wUHvsdx7zj
 6I12oGCg/JFYhOIQCKafwklsVQRM1dObDJaQUApfrbfRIzgsIx4ukgNzmNld4E3qY1eXXb53PUls
 l495uInJUXu+VbEixfDmFXUguYY94jIgHLgmH2EQOJ++KnKyzbSfl29jHFoCcxw3qqhc+N6cuEg4
 XWh5Fouvz7MecFFQG88TXP9BV9YySL/B/ytt5o/VOy5gkjEVMfYXHI4SNhQBjwHe9AZagWYY/jwB
 km3WsW+Zs2vuk6Gdb7LQsZtgTqJfO+1pjB5cKWtv/175SjGJy/NWnSacofdjzQ6YC7Heg3Xf7O1T
 Od6+b/34zi/rLwKLhmeI0s3016+LnFDfVItZsMm4yHAlkichUs4lSv4GZ101rHfrfwEw2awYthBp
 T9M/JFuSrhN0MzjrEHSA2dmr6tzwahc1clmKR50ldoFGj7IL1KT2PfHrjuU3A3io6xJmD59iFVkb
 8GCrbKs8Evw10IuR0nUKx+D4O55rC0XAolTzFR7zdH1erWeWlcPDF48GM7Po3b3Bj12MU2t9soSz
 8F/gasLeyI9J2Azn8zIr25//VG9xHaH+sEh+cxriK1Ym2oOMWX+mHXws/jErHZ4RykRSnXY+Yg==
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

Add test_vxcan_gw.sh. It puts a virtual CAN bus and the gateway jobs into
one network namespace and the peer of a vxcan pair into another, sends
frames from the peer and checks two things:

 - The frames are forwarded to the bus when the peer and the job's
   destination device have the same interface index in their namespaces,
   and when they have different ones.

 - With jobs in both directions and echo on the job towards the bus, no
   frame comes back to its sender.

Without the previous patch the first check fails with "0 of 10 frames
forwarded" and the second with "10 of 10 frames returned to their
sender".

The helper test_vxcan_gw adds the gateway jobs, reads their counters over
netlink and sends and receives the frames on raw CAN sockets. The existing
j1939_gw is not enough here: it always adds a pair of jobs, both with
echo, and does not read the counters, which are what shows the drop.

The second check needs can_gw with max_hops >= 2. The default is 1, and
the parameter can only be set when the module is loaded. In a normal run
the J1939 tests come first and load can_gw with the default, so the check
would always be skipped. The test therefore loads the module again with
two hops when it finds no job in the current and the named network
namespaces, and leaves the module as it found it: not loaded, or loaded
with the default. Jobs in a namespace without a name are not seen. When
the module cannot be loaded again, the check is skipped.

The test was written with the AI coding assistant Claude Code
(models Claude Fable 5.2 and Claude Opus 5.6).

Signed-off-by: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>
---
 tools/testing/selftests/net/can/.gitignore    |   1 +
 tools/testing/selftests/net/can/Makefile      |   1 +
 tools/testing/selftests/net/can/config        |   2 +
 .../testing/selftests/net/can/test_vxcan_gw.c | 284 ++++++++++++++++++
 .../selftests/net/can/test_vxcan_gw.sh        | 202 +++++++++++++
 5 files changed, 490 insertions(+)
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
diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.c b/tools/testing/selftests/net/can/test_vxcan_gw.c
new file mode 100644
index 000000000..34094c493
--- /dev/null
+++ b/tools/testing/selftests/net/can/test_vxcan_gw.c
@@ -0,0 +1,284 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Helper of test_vxcan_gw.sh: the CAN gateway's netlink interface and raw CAN
+ * sockets, so that the test needs nothing but ip(8).
+ *
+ *   test_vxcan_gw add-job SRC DST [echo]
+ *	add a can-gw job that routes frames from SRC to DST
+ *   test_vxcan_gw handled SRC DST
+ *	print the number of frames that job has handled
+ *   test_vxcan_gw no-jobs
+ *	exit with 0 when this namespace has no can-gw jobs
+ *   test_vxcan_gw send IF COUNT
+ *	send COUNT frames on IF
+ *   test_vxcan_gw send-count-rx IF COUNT TIMEOUT_MS
+ *	send COUNT frames on IF and print how many frames come in over IF
+ *	until it has been quiet for TIMEOUT_MS milliseconds
+ */
+
+#include <poll.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#include <sys/socket.h>
+#include <sys/uio.h>
+#include <net/if.h>
+
+#include <linux/can.h>
+#include <linux/can/gw.h>
+#include <linux/can/raw.h>
+#include <linux/netlink.h>
+#include <linux/rtnetlink.h>
+
+#define TEST_CAN_ID 0x123
+
+struct gw_request {
+	struct nlmsghdr nh;
+	struct rtcanmsg rtcan;
+	char attributes[64];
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
+static int open_can_socket(const char *ifname)
+{
+	struct sockaddr_can addr = {
+		.can_family = AF_CAN,
+		.can_ifindex = ifindex_of(ifname),
+	};
+	int sock;
+
+	sock = socket(PF_CAN, SOCK_RAW, CAN_RAW);
+	if (sock < 0 || bind(sock, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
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
+
+	while (poll(&pfd, 1, timeout_ms) > 0) {
+		struct iovec iov = {
+			.iov_base = &frame,
+			.iov_len = sizeof(frame),
+		};
+		struct msghdr msg = {
+			.msg_iov = &iov,
+			.msg_iovlen = 1,
+		};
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
+static void add_attribute(struct nlmsghdr *nh, unsigned short type, __u32 value)
+{
+	struct rtattr *rta;
+
+	rta = (struct rtattr *)((char *)nh + NLMSG_ALIGN(nh->nlmsg_len));
+	rta->rta_type = type;
+	rta->rta_len = RTA_LENGTH(sizeof(value));
+	memcpy(RTA_DATA(rta), &value, sizeof(value));
+	nh->nlmsg_len = NLMSG_ALIGN(nh->nlmsg_len) + RTA_ALIGN(rta->rta_len);
+}
+
+static void add_job(const char *src, const char *dst, int echo)
+{
+	struct gw_request req = {
+		.nh.nlmsg_len = NLMSG_LENGTH(sizeof(struct rtcanmsg)),
+		.nh.nlmsg_type = RTM_NEWROUTE,
+		.nh.nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK,
+		.rtcan.can_family = AF_CAN,
+		.rtcan.gwtype = CGW_TYPE_CAN_CAN,
+		.rtcan.flags = echo ? CGW_FLAGS_CAN_ECHO : 0,
+	};
+	char reply[NLMSG_SPACE(sizeof(struct nlmsgerr)) + sizeof(req)];
+	struct nlmsghdr *nh = (struct nlmsghdr *)reply;
+	struct nlmsgerr *err = NLMSG_DATA(nh);
+	int sock = open_netlink_socket();
+
+	add_attribute(&req.nh, CGW_SRC_IF, ifindex_of(src));
+	add_attribute(&req.nh, CGW_DST_IF, ifindex_of(dst));
+
+	if (send(sock, &req, req.nh.nlmsg_len, 0) < 0 ||
+	    recv(sock, reply, sizeof(reply), 0) < 0) {
+		perror("netlink");
+		exit(1);
+	}
+	if (nh->nlmsg_type != NLMSG_ERROR || err->error) {
+		fprintf(stderr, "adding the job from %s to %s failed: %s\n",
+			src, dst, strerror(-err->error));
+		exit(1);
+	}
+
+	close(sock);
+}
+
+/*
+ * Go through a dump of all jobs of this namespace. Return the number of jobs
+ * and put the handled counter of the one from src to dst into *handled, which
+ * is left alone when there is no such job.
+ */
+static int dump_jobs(__u32 src, __u32 dst, long *handled)
+{
+	struct gw_request req = {
+		.nh.nlmsg_len = NLMSG_LENGTH(sizeof(struct rtcanmsg)),
+		.nh.nlmsg_type = RTM_GETROUTE,
+		.nh.nlmsg_flags = NLM_F_REQUEST | NLM_F_DUMP,
+		.rtcan.can_family = AF_CAN,
+	};
+	int sock = open_netlink_socket();
+	char reply[8192];
+	int jobs = 0;
+
+	if (send(sock, &req, req.nh.nlmsg_len, 0) < 0) {
+		perror("netlink");
+		exit(1);
+	}
+
+	for (;;) {
+		struct nlmsghdr *nh = (struct nlmsghdr *)reply;
+		int len = recv(sock, reply, sizeof(reply), 0);
+
+		if (len <= 0) {
+			perror("netlink");
+			exit(1);
+		}
+
+		for (; NLMSG_OK(nh, len); nh = NLMSG_NEXT(nh, len)) {
+			__u32 job_src = 0, job_dst = 0, job_handled = 0;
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
+
+			rta = (struct rtattr *)((char *)NLMSG_DATA(nh) +
+				NLMSG_ALIGN(sizeof(struct rtcanmsg)));
+			rta_len = NLMSG_PAYLOAD(nh, sizeof(struct rtcanmsg));
+			for (; RTA_OK(rta, rta_len); rta = RTA_NEXT(rta, rta_len)) {
+				__u32 value;
+
+				if (RTA_PAYLOAD(rta) != sizeof(value))
+					continue;
+				memcpy(&value, RTA_DATA(rta), sizeof(value));
+				if (rta->rta_type == CGW_SRC_IF)
+					job_src = value;
+				else if (rta->rta_type == CGW_DST_IF)
+					job_dst = value;
+				else if (rta->rta_type == CGW_HANDLED)
+					job_handled = value;
+			}
+
+			jobs++;
+			if (job_src == src && job_dst == dst)
+				*handled = job_handled;
+		}
+	}
+}
+
+static void print_handled(const char *src, const char *dst)
+{
+	long handled = -1;
+
+	dump_jobs(ifindex_of(src), ifindex_of(dst), &handled);
+	if (handled < 0) {
+		fprintf(stderr, "no job from %s to %s\n", src, dst);
+		exit(1);
+	}
+	printf("%ld\n", handled);
+}
+
+int main(int argc, char **argv)
+{
+	if (argc >= 4 && !strcmp(argv[1], "add-job")) {
+		add_job(argv[2], argv[3], argc > 4 && !strcmp(argv[4], "echo"));
+	} else if (argc == 4 && !strcmp(argv[1], "handled")) {
+		print_handled(argv[2], argv[3]);
+	} else if (argc == 2 && !strcmp(argv[1], "no-jobs")) {
+		long unused;
+
+		return dump_jobs(0, 0, &unused) ? 1 : 0;
+	} else if (argc == 4 && !strcmp(argv[1], "send")) {
+		send_frames(open_can_socket(argv[2]), atoi(argv[3]));
+	} else if (argc == 5 && !strcmp(argv[1], "send-count-rx")) {
+		int rx_sock = open_can_socket(argv[2]);
+
+		send_frames(open_can_socket(argv[2]), atoi(argv[3]));
+		printf("%d\n", count_received(rx_sock, atoi(argv[4])));
+	} else {
+		fprintf(stderr, "usage: see the comment at the top of %s.c\n",
+			argv[0]);
+		return 1;
+	}
+
+	return 0;
+}
diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.sh b/tools/testing/selftests/net/can/test_vxcan_gw.sh
new file mode 100755
index 000000000..ab5cbd2cb
--- /dev/null
+++ b/tools/testing/selftests/net/can/test_vxcan_gw.sh
@@ -0,0 +1,202 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# CAN frames that cross network namespaces over a vxcan pair and are routed by
+# can-gw in the peer's namespace.
+#
+# A CAN frame carries the index of the interface it first appeared on, and
+# can-gw does not route a frame to the interface with that index. After a vxcan
+# pair that index has to be the one of the peer in the namespace the frame
+# entered, not the one of the sending interface in the namespace it left:
+#
+# - a frame must not be dropped because the index of the interface it was sent
+#   on happens to equal the index of the job's destination device
+# - a frame that is echoed on the destination must not be routed back to the
+#   vxcan pair it came from
+
+# shellcheck disable=SC2034 # used by tests_run in lib.sh
+ALL_TESTS="
+	test_forward_same_index
+	test_forward_other_index
+	test_no_return_to_sender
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
+# setup_topology FILLERS - a virtual bus and the gateway jobs in one namespace,
+# the peer of a vxcan pair in another. Both namespaces are new, so the bus and
+# the peer get the same index, unless FILLERS interfaces are created in the
+# peer's namespace first.
+setup_topology()
+{
+	local fillers=$1
+	local i
+
+	setup_ns NS_GW NS_BOX || exit "$ksft_skip"
+
+	if ! ip -n "$NS_GW" link add name bus0 type vcan; then
+		echo "SKIP: cannot create a vcan interface"
+		exit "$ksft_skip"
+	fi
+	for ((i = 0; i < fillers; i++)); do
+		ip -n "$NS_BOX" link add name "filler$i" type vcan
+	done
+	if ! ip -n "$NS_GW" link add name pair0 type vxcan \
+	     peer name can0 netns "$NS_BOX"; then
+		echo "SKIP: cannot create a vxcan pair"
+		exit "$ksft_skip"
+	fi
+
+	ip -n "$NS_GW" link set dev bus0 up
+	ip -n "$NS_GW" link set dev pair0 up
+	ip -n "$NS_BOX" link set dev can0 up
+}
+
+ifindex()
+{
+	ip -n "$1" -o link show dev "$2" | cut -d: -f1
+}
+
+all_forwarded()
+{
+	[ "$(gw handled pair0 bus0)" = "$FRAMES" ]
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
+	busywait "$WAIT_MS" all_forwarded
+	check_err $? "$(gw handled pair0 bus0) of $FRAMES frames forwarded"
+}
+
+test_forward_same_index()
+{
+	RET=0
+
+	setup_topology 0
+	[ "$(ifindex "$NS_GW" bus0)" = "$(ifindex "$NS_BOX" can0)" ]
+	check_err $? "bus0 and the vxcan peer did not get the same index"
+	check_forwarding
+
+	log_test "forward, peer and destination with the same index"
+}
+
+test_forward_other_index()
+{
+	RET=0
+
+	setup_topology 1
+	[ "$(ifindex "$NS_GW" bus0)" != "$(ifindex "$NS_BOX" can0)" ]
+	check_err $? "bus0 and the vxcan peer got the same index"
+	check_forwarding
+
+	log_test "forward, peer and destination with different indexes"
+}
+
+test_no_return_to_sender()
+{
+	local returned
+	local peer
+
+	RET=0
+
+	if [ "$(cat "$MAX_HOPS")" -lt 2 ]; then
+		log_test_skip "no return to the sender" "can_gw max_hops < 2"
+		return
+	fi
+
+	# The peer's index has to differ from bus0, or the frames are dropped
+	# before they reach the bus, and from pair0, or the index the frames
+	# carry is by chance the right one and they are not returned without
+	# the fix either.
+	setup_topology 2
+	peer=$(ifindex "$NS_BOX" can0)
+	[ "$peer" != "$(ifindex "$NS_GW" bus0)" ] &&
+		[ "$peer" != "$(ifindex "$NS_GW" pair0)" ]
+	check_err $? "the vxcan peer shares its index with bus0 or pair0"
+
+	# The echo makes the bus hand the frame to the job towards the pair.
+	gw add-job bus0 pair0 && gw add-job pair0 bus0 echo
+	check_err $? "cannot add the gateway jobs"
+
+	returned=$(box send-count-rx can0 "$FRAMES" "$QUIET_MS")
+	all_forwarded
+	check_err $? "$(gw handled pair0 bus0) of $FRAMES frames forwarded"
+	[ "$returned" = 0 ]
+	check_err $? "$returned of $FRAMES frames returned to their sender"
+
+	log_test "no return to the sender"
+}
+
+# Removing can-gw removes the jobs of every namespace. From here only the
+# current namespace and the named ones can be looked at.
+no_jobs_anywhere()
+{
+	local ns
+
+	"$test_dir/test_vxcan_gw" no-jobs || return 1
+	for ns in $(ip netns list | cut -d' ' -f1); do
+		ip netns exec "$ns" "$test_dir/test_vxcan_gw" no-jobs ||
+			return 1
+	done
+}
+
+# rtnetlink does not load can-gw on demand, and max_hops can only be set when
+# the module is loaded. The last test needs two hops: load the module with
+# them, or load it again when another test left it with the default of one
+# hop and no job is in use.
+GW_MODULE=kept
+if [ ! -d /sys/module/can_gw ]; then
+	modprobe -q can-gw max_hops=2 2>/dev/null && GW_MODULE=loaded
+elif [ "$(cat "$MAX_HOPS")" -lt 2 ] && no_jobs_anywhere &&
+     modprobe -q -r can-gw 2>/dev/null; then
+	modprobe -q can-gw max_hops=2
+	GW_MODULE=reloaded
+fi
+if [ ! -r "$MAX_HOPS" ]; then
+	echo "SKIP: no CAN gateway (CONFIG_CAN_GW)"
+	exit "$ksft_skip"
+fi
+
+# Leave can-gw as it was found.
+cleanup()
+{
+	cleanup_all_ns
+	case "$GW_MODULE" in
+	loaded)
+		modprobe -q -r can-gw
+		;;
+	reloaded)
+		modprobe -q -r can-gw
+		modprobe -q can-gw
+		;;
+	esac
+}
+
+trap cleanup EXIT
+
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.53.0

