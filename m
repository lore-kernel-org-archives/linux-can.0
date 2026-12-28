Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459615;
	b=juKa30Hb1mDVjs2xGFz/uvxsC2g5OJcy9dk0V52mBzJOUZM7y1csb15oMj2IWqyUl8fl
	 7r4/pcTyK4IsdmnULOBqTM+hOwHuoJnWIW8Z3SOkavAtmA7ME4HTsgzzYxH48fwcZoAMf
	 1poswCDmnScxPhT1RtgH2mK7w9SIF3SGhVmnnnY/Iw0qgn69GcEXpdPA4mti2TtHaZ3XZ
	 vK6MJV3VMEILrDRwG3BnqFLp1fXyE7BJ1BDDIHpotld7swO/d8zUnZA5GxnFF1mXl/iqv
	 qcDvO82DZHj2Q1C3XYYw3JLBVru2rLkHXGdtOL1JDAO91RF6SbJKYnkjQbPbLK+G73A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Originating-IP:
	 X-Spampanel-Domain:X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=bg07GKive2iIim0h9clJkzfiJp3LTI0hdBLnpBPLJso=;
	b=3Z/zl6EJ9/wWzzBMMOGKAZfTTFzqkgJp5lgc1YlgJ6oY/KjbV24agOyUWvwLWRaWrUl/
	 hmjOJOKRC9llFkp+PZJZ0qPe4f2NaP0NGbUdytiyI3SrGPaq2hU4mqeMCkkuZMPRjn0xA
	 M8cygf/0GrvviQZcTn0Ti+8eqIrAczXtq1YAngXUuOhLnhxV2fzS66LXxp+2NOx5eMaen
	 HusJziTT7y6mn5MSQXVTpcAtd0zFm8g0WfHigTC0QACPCBAtn7EtTQj8oz4pkfIegw3KA
	 yMSXhHDlgmsU/hxzMoiDXBh5ZxRQBYfUNaVeEltNnM8Bk0js1Dt59SXOueQzgKwQMuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=LLxYysYP;
	arc=none smtp.remote-ip=46.232.182.215
Received: from out6.tophost.ch (out6.tophost.ch [46.232.182.215])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA25606A31F;
	Mon, 28 Dec 2026 12:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=LLxYysYP
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter2.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xi9Ul-005eep-PE; Mon, 28 Dec 2026 13:06:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=bg07GKive2iIim0h9clJkzfiJp3LTI0hdBLnpBPLJso=; b=LLxYysYPL2sbOx5tRexyGJrgM7
	5qgekr0fnAnUHiafJr1O8bHhXef3DEH01S+2e8bRABOlJwBaTBs8INDlq3IWEy0WrUcVxVXPH+M9J
	zpF0o7c78WxvsRuK5YC2dG5D2snPcj+LQmLNvTFpQtYsddPsqrFOg7odkgbLC4pQuqYpg0B76zg6y
	7omC8YnLDXOAzjgqvqTRNnRsUBno+BEdmTaSxXmpxkEj7IrMpWwO5ZiBg/hItY5SKikxuARX2SY2/
	2SbzrXlpPEjqurC47XBKLqCgbV3Yk4B4pBLP4ejPEJvu0LeslIB9e+xn/g558pHG5MGE+gp3qmHWs
	Zp8KUxVQ==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:56708 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xi9Uk-000000045SC-2XLf;
	Mon, 28 Dec 2026 13:06:30 +0100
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
Subject: [PATCH can v5 0/3] can: vxcan: fix can-gw routing across network namespaces
Date: Mon, 28 Dec 2026 13:06:26 +0100
Message-ID: <20261228120629.2800847-1-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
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
X-Spampanel-Outgoing-Evidence: SB/global_tokens (0.00687370899072)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuXowb5poP/wG66AaZLDZ2Zky209w6g3Tb29
 jVoNFL/E/Su2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMWVxdtWtN7hWhXb1tq1Gu4GBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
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
 dWqkMjPt7vk4Cy6fxH6au0QR8M8cA5riwZALhVScsBsALXFa3eta6dcQ+U8m5ua99U1AahDFKT5N
 kmsHValO+kiLLsVqn5v+ac8QYRq2n2u/DR6gjQepQNhKydt4txuZ7HY7SSWldjeBvho9MLwpf/PK
 w2/V2xHH0iGFMs+AseKuV+w0d4Q+EwJnAa4HF9mgDvjN2xZE3MiHHHASJNUmoOHSoqgqxfHmWXK6
 lvryG3CEd0C89ccipeHMaa9saLQwGrhY80MwKh4l7Coksm7UK1kHiNOgoWN7TL4aPTC8KX/zysNv
 1dsRx9IU1/N1BYyP6CTSvFuB/ivbGlK+QStG/T4eta6JZGr387EdN2bil7o2vvtQWkJjh/SIKhfp
 /x22T8C5srUFm0mpOZjtRv9x0vgNRwblAWzmMg==
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

Hello,

this is v5 of my first kernel submission. It is AI assisted (details at
the end), so please keep telling me what I get wrong in the process. I
found the problem at work at HESS AG (Bellach, Switzerland), in a setup
that bridges the CAN interfaces of a host into containers with vxcan
pairs and can-gw jobs.

can-gw does not send a frame back to its incoming interface and limits
the number of hops. vxcan handles both values wrongly. It keeps the
incoming interface when a frame enters another network namespace, where
that index has no meaning, and it resets the hop counter also when both
ends of a pair are in one namespace. So frames are dropped or routed
back to their sender, and a frame can loop forever. Every kernel with
vxcan has this, since v4.12.

Patch 1 is the fix, with the code Oliver proposed in the review of v1.
Kernels up to 6.19 need a variant of it. I will send that one for the
stable lines when this patch fails to apply there.

Patch 2 adds a selftest that fails without patch 1. It loads can_gw
again with two hops when it finds it with one.

Patch 3 documents CGW_FLAGS_CAN_IIF_TX_OK: the incoming interface, and
with it the check that the flag turns off, is only valid within one
network namespace, so routing loops across namespaces are not detected.
Such a loop is documented and not stopped. The patch is not for stable
and can go through can-next once patch 1 is there.

The selftest changed in v5, so the tests were run again with it. All
in QEMU/KVM on x86-64 with vcan and vxcan, without CAN hardware; all but
the last on kernels built from the net tree (base commit below):

 - test_vxcan_gw.sh fails without the fix and with v1. With the fix it
   passes with can_gw not loaded, loaded with 1 hop (it is then loaded
   again with 2 and put back) and loaded with 2 or 6 hops, and 20 times
   in a row with can_gw not loaded. With a job of somebody else in place
   the module is left alone: the check for returned frames is skipped,
   the others pass and the job is still there.
 - The six existing net/can selftests pass on the kernels without the
   fix, with v1 and with the fix, also with can_gw loaded with two hops
   before them.
 - Under "run_kselftest.sh -n" the six existing tests pass next to each
   other and the new one is skipped. This holds when the runner runs
   under bash. Under dash it does not start every test: its "&>" puts
   the test in the background, and the runner removes the name of the
   namespace, often before the test enters it.
 - Oliver's script from the review [1] shows the three problems without
   the fix and passes with it.
 - When the vxcan pair cannot be created, the six checks of the new
   test are skipped. When it exists but cannot be set up or gets no
   carrier, they fail. An "ip" wrapper that refuses or leaves out these
   commands was used for this.
 - On the kernel with the fix and with lockdep, PROVE_RCU, KASAN and
   UBSAN, no selftest fails and the kernel log stays clean. The new
   test took 52 to 69 seconds there in this round and 35 to 51 in the
   round of v3. That can be more than the default time limit of 45
   seconds of the selftest runner, so patch 2 gives each test of the
   directory 180 seconds.
 - The code of vxcan.c is unchanged since v2, so the runs of v2 on
   released kernels stand: with only vxcan.ko rebuilt on the mainline
   builds from kernel.ubuntu.com, all three problems show as released
   and none with the fix (7.4 and 7.3.11 with patch 1; 6.18.70,
   6.12.123, 6.6.166 and 6.1.196 with the variant for <= 6.19).

The fix has not run in the original setup with real CAN interfaces yet.
That setup runs a distribution kernel and now avoids the problem by
creating each vxcan pair with the same interface index on both ends;
this runs on two machines.

Checks: vxcan.o builds without a warning with W=1 under allmodconfig and
allyesconfig, and with sparse. checkpatch --strict reports a Reported-by
without a link on patch 1 (the report is not public) and asks whether
MAINTAINERS needs an update for the new files of patch 2 (the CAN entry
already covers the directory).

Both Sashiko reviews of v4 have arrived. Their remarks are answered in
Oliver's mails on v3 and v4 or addressed by the changes of v5, except
three new points, the first raised by both bots. v5 leaves these as
they are:

 - Patch 1: a frame that is still in the backlog while the peer is moved
   to another namespace is delivered there with the hop counter from
   before the move, and with the old can_iif as before patch 1.
 - Patch 2: the config fragment does not set CONFIG_MODULE_UNLOAD, which
   the reload of can_gw needs.
 - Patch 2: when "ip netns" does not work, a test that loaded can_gw
   itself leaves it loaded with two hops.

v4 => v5, as Oliver asked:
 - Patch 1: Acked-by and Tested-by from Oliver, no other change.
 - Patch 2: a vxcan pair that exists but does not come up makes the test
   fail instead of skipping it, a trap for HUP, INT and TERM, and a
   corrected comment.
 - Patch 3: only the documentation in gw.h is left, without the words
   "without counting them".

v3 => v4, as Oliver asked:
 - All patches: shorter AI notes.
 - Patch 2: shorter description, no change in the files.
 - Patch 3: reduced to CGW_FLAGS_CAN_IIF_TX_OK and the comment in
   vxcan_xmit(). The sentence on CGW_LIM_HOPS and the change in
   include/net/can.h are dropped. New subject.

v2 => v3:
 - Patch 1: shorter description, no change in the code.
 - Patch 2: skipped as a whole when it is not in the network namespace
   of init, as under "run_kselftest.sh -n". The check for returned
   frames has a control for the echo, and a new check guards the can_iif
   that stays as it is in one namespace. The helper uses typed netlink
   structures and checks the answers. A settings file sets the time
   limit of the directory to 180 seconds. The remarks of sashiko-bot on
   v2 and of netdev-bot on v1 and v2 are addressed.
 - Patch 3 is new. Besides the flag and can_iif it documents the first
   hop rule of CGW_LIM_HOPS and updates a comment in vxcan_xmit().

v1 => v2:
 - Patch 1 is Oliver's version: the hop counter is reset only when the
   namespace changes, and the peer's namespace and index are read with
   dev_net_rcu() and READ_ONCE().
 - Patch 2: the six remarks of Sashiko are addressed, and two checks
   are new: the hop limit in one namespace, as Oliver suggested, and
   the fresh hop counter in another namespace.
 - New subjects, based on the net tree.

v4: https://lore.kernel.org/linux-can/20261226213526.238269-1-benjamin.aregger@kognetwork.ch/
v3: https://lore.kernel.org/linux-can/20261225212533.1586186-1-benjamin.aregger@kognetwork.ch/
v2: https://lore.kernel.org/linux-can/20261224205231.1118914-1-benjamin.aregger@kognetwork.ch/
v1: https://lore.kernel.org/linux-can/20261223182614.3041744-1-benjamin.aregger@kognetwork.ch/

About the AI assistance: the problem was found by people. I first ran
into the missing frames about a month ago. Now a colleague saw them
again on a running system, and together we narrowed it down to the
interface indexes. From there I used Claude Code (models Claude Fable
5.2 and Claude Opus 5.6) as a tool: to trace the code path, and to
write the reproducer, the first fix, the selftest, the tests and most
of these texts under my direction. The change in vxcan.c is Oliver's.
Other Claude models reviewed the patches and the texts. I reviewed the
patches and the test results, I understand the change and I take
responsibility for it.

[1] https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/

Benjamin Aregger (HESS AG) (3):
  can: vxcan: set can_iif and reset the hop counter only across
    namespaces
  selftests: can: add a test for vxcan with can-gw
  can: gw: document CGW_FLAGS_CAN_IIF_TX_OK

 drivers/net/can/vxcan.c                       |  12 +-
 include/uapi/linux/can/gw.h                   |   8 +
 tools/testing/selftests/net/can/.gitignore    |   1 +
 tools/testing/selftests/net/can/Makefile      |   1 +
 tools/testing/selftests/net/can/config        |   2 +
 tools/testing/selftests/net/can/settings      |   1 +
 .../testing/selftests/net/can/test_vxcan_gw.c | 375 ++++++++++++++++
 .../selftests/net/can/test_vxcan_gw.sh        | 404 ++++++++++++++++++
 8 files changed, 801 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/net/can/settings
 create mode 100644 tools/testing/selftests/net/can/test_vxcan_gw.c
 create mode 100755 tools/testing/selftests/net/can/test_vxcan_gw.sh


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.53.0

