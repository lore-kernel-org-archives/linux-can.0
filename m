Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145566;
	b=wXMNdhjD8zrgljZRzGynI5lEp0ogi99tl7mZ/YHr1NZqdytSSvdGQ6+krTekGaK3YAys
	 drYZj+Qhkgr/IBrTj7VTjJ3V6/eLdiECuY13PegsJJWFYbpIFgUs92RrG6AYT2aHaBFH6
	 OE73fiHRTPBMhT0jce6eZftnAXKR4coSerg1FpzbAEpkiJwU1RjXiubuktH0jqui68eAR
	 CtXSUV9OjN/8ogngGox/a2OIgFu2yQ3o/nooSQf0757PjmuPezx7RKsZqgyA6Wlbrwg1I
	 ZxcbcYXT9Mn1saNcUWkdcDARKtHMEP0gR+R96I9QP35Ner1imRaKQG6gEBofswDyWCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Originating-IP:
	 X-Spampanel-Domain:X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=UAtK/fyLoqNUn/z4OcsggVyHXczobEhTHJLohvlwthk=;
	b=5BFUiuTh9AusYlc5w7AFgQSkLx7LiqUAfXpLE/4rPWdjNcixFniuwOn50HWs0CYJiuM1
	 Hh5zPlLrR3y8drb1vDQhalES3028mAmoWV3Mh9ZW1fY9Qnod4Qcmo0+lO1P3ydK+24d7y
	 ZLPmhSbUOEDP8z/xG+fGleelmybBo3q+8NbkEYDYeZpxKWjJJb+tcDWlbqcaZkxy/fTpS
	 WP4OVCOpqPo2NB+9vFz3IbYesSMLmXM9S5bsu3+dq/09pm03CRBXu9ILJrsK5/yt5diIJ
	 2jHhzIQ7VnJjNx0kEi2LHEm/MGyhxaLcgkxGv5dmKq++ompArW+RQ5vzoSckY78qeIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=Qa2ihet8;
	arc=none smtp.remote-ip=46.232.182.226
Received: from out17.tophost.ch (out17.tophost.ch [46.232.182.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DA3606A31A;
	Thu, 24 Dec 2026 20:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3DA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=Qa2ihet8
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter1.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgpoi-00C34p-Rr; Thu, 24 Dec 2026 21:52:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=UAtK/fyLoqNUn/z4OcsggVyHXczobEhTHJLohvlwthk=; b=Qa2ihet8PJ7SuKJhUI3DU9oSiS
	biAPxqbyszsbauSt7RPMn/07GtQm/iz3Pz3n8VwNMRGiYsDRga95k5Ia5xwzq9bDLdRvtp9BDIbjw
	b7cCtcaK26/2Y9diOxhedh/gUBO2pdbLhmwLjQCSD0YU7j4n3R62Tu61CHXcXbJNj5Lvs7Q/Ux45z
	in9hrDEWTV8M2NJy3RI2hHvt+c/LZIMnmY/PMSHNL0WTv1u7TZaonoAVJgT7QZfV87iihG/IwaRMR
	dFn3FDlZiVyi29I5em9JC9lEI+Zwm1Trg6M6JvgKlyv/CcXNND7LN+ncPqQagb/1qlo3impQBwBnc
	wIYPjhSQ==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:33624 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgpnd-0000000CgxH-17BS;
	Thu, 24 Dec 2026 21:52:32 +0100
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
Subject: [PATCH can v2 0/2] can: vxcan: fix can-gw routing across network namespaces
Date: Thu, 24 Dec 2026 21:52:29 +0100
Message-ID: <20261224205231.1118914-1-benjamin.aregger@kognetwork.ch>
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
X-Spampanel-Outgoing-Evidence: SB/global_tokens (0.00615548624657)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuVGGMNMSlHc2B2AgMnS9Mk22waxR89e3LBX
 cPQVZn5H4Su2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMUSzQhLzq7K6F4Lz5hVSbkZBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKCCRzxM
 qBPch4y1a9An1moNx+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/Qe+bc+r9MxWEuItVKVsOcgaWZebLForKfrUVUaaaBLpr/xSif3CfLfscPZHu3S83Prrgu04P
 VFZHtUBmGzDRzG4qUbap909k6dNRcnDwstDD277fVWfJx4jr/kBOV0D3vmHac32RMftuxlmX6fDa
 uFCc4sSlvPQ5LwtENdhrUPJEpXWvVR/rXZRYqyWt/10IZmTcERkvAJIjPDLKud1Qwdldc8ay/ks4
 ywd0zJU7JUw3em611Wkx+Ed7DR5A3FV/xkHXgTSJC2+q+O2n2sPwh7KdhyhusC7O3XHcETWbARDN
 brdhnvVfmbUzASi1PBFScTMHLCIw3lQN9T/h4bFafu7zgItqaztHDCaQ+AD2M0Dyl0wUHvsdx7zj
 6I12oGCg/JFYhOIQCKafwklsVQRM1dObDJaQUApfrbfRIzgsIx4ukgNzmNld4E3qY1eXXb53PUls
 l495uInJUXu+VbEixfDmFXUguYY94jIgHLgmH2EQOJ++KnKyzbSfl29jHFoCcxw3qqhc+N6cuEg4
 XWh5Fouvz7MecFFQG88TXP9BV9Yc+VUt08e+NeBah0NmG32VkKLNw5LB3KSnCpr38exiv2YY/jwB
 km3WsW+Zs2vuk6Gdb7LQsZtgTqJfO+1pjB5cKWtv/175SjGJy/NWnSacofdjzQ6YC7Heg3Xf7O1T
 Od6+b/34zi/rLwKLhmeI0s3016+LnFDfVItZsMm4yHAlkhsborydr2xTdM5FuxF/7P+I01I5GTww
 gTtnCNAo1Xp0MzjrEHSA2dmr6tzwahc1clmKR50ldoFGj7IL1KT2PfHrjuU3A3io6xJmD59iFVkb
 8GCrbKs8Evw10IuR0nUKx+D4O55rC0XAolTzFR7zdH1erWeWlcPDF48GM7Po3b3Bj12MU2t9soSz
 8F/gasLeyI9J2Azn8zIr25//VG9xHaH+sEh+cxriK1Ym2oOMWX+mHXws/jErHZ4RykRSnXY+Yg==
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

Hello,

this is v2 of my first kernel submission. It is AI assisted (details at
the end), so please keep telling me what I get wrong in the process. I
found the problem at work at HESS AG (Bellach, Switzerland).

Oliver, thank you for the review, the patch and the test script. Patch 1
is now your version.

The setup: a host has a CAN interface. Each container gets one end of a
vxcan pair in its network namespace. can-gw jobs on the host route the
frames between the CAN interface and the host end of each pair.

can-gw refuses to send a frame "back to the incoming interface". For
that it compares the interface index stored in the frame with the index
of the job's destination. vxcan hands a frame to its peer in another
namespace without touching that index, so an index of one namespace is
compared with an index of another:

 - Equal by chance: when the container's interface has the same index
   as the host's CAN interface, every frame the container sends is
   dropped, and no counter of the job shows it.
 - Not equal when it should be: the job from the CAN interface to the
   pair does not recognise a frame that came from that pair. With echo
   on the job towards the bus and can-gw loaded with max_hops of 2 or
   more, every container receives its own frames back.

The same lines of vxcan_xmit() have a third problem, which I asked about
in v1: the hop counter is reset on every crossing, also when both ends
of a pair are in one namespace. There a frame that two jobs route in a
circle over the pair never stops. Oliver answered that the counter
should only be reset when the namespace changes.

Every kernel with vxcan has all three, since v4.12.

Patch 1 sets the stored index to the peer's and resets the hop counter
when a frame enters another namespace, and only then. Its description
has the reproducer, how the problem was found and how the fix was
tested. Kernels up to 6.19 need a variant of it (skb_copy() in place of
skb_clone()). I will send that one for the stable lines when this patch
fails to apply there.

Patch 2 adds a selftest that fails without patch 1. No selftest sends
frames over a vxcan pair yet; the thread "Advancing the testing for the
CAN subsystem" [1] named vcan, vxcan and the cangw netlink interface as
areas to cover.

Two things behave differently with patch 1, and both are in its
description:

 - With both ends of a pair in one namespace, the jobs on both sides of
   the pair share one hop limit. bus0 -> enda, endb -> bus1 with the
   default max_hops=1 forwarded 10 of 10 frames before and forwards none
   now. With max_hops=2 it forwards all 10. A private hop limit of the
   second job (cangw -l) no longer applies to these frames, as can-gw
   only looks at it on the first hop of a frame.
 - A frame that leaves a namespace over one pair and comes back over a
   second pair is now a new frame when it returns. With p1 and p2 in
   one namespace, their peers c1 and c2 in another and max_hops=1:

    - bus0 -> p1, c1 -> c2, p2 -> bus0: no frame was sent to bus0
      again before; now all 10 are.
    - a socket on p1, c1 -> c2, p2 -> p1: the frame stopped when it
      came back to p1; now it circulates.
    - bus0 -> p1, c1 -> c2, p2 -> p1: the frame circulates before and
      after, as the hop counter starts afresh in each namespace.

   v1 gives the same result in these three cases. Oliver, this is in my
   answer in the v1 thread as well. If such a circle should be stopped,
   tell me how and I do it in v3.

Tests. All of them ran on my workstation in QEMU/KVM on x86-64 with vcan
and vxcan, without CAN hardware.

I built kernels from the net tree (base commit below) without the fix,
with v1 and with v2, and ran Oliver's script from the review on them
(max_hops=2):

                                      expected   no fix       v1   v2
  forward, same ifindex                     10        0       10   10
  forward, different ifindex                10       10       10   10
  no return to sender: forwarded            10       10       10   10
  no return to sender: returned              0       10        0    0
  fresh hop counter in other netns          10       10       10   10
  hop limit in same netns (1 frame)          1  1646556  1249676    1

The last row is how often the second job handled the one frame until
the script set the pair down.

The six existing net/can selftests pass on all three kernels.
test_vxcan_gw.sh fails without the fix and with v1 and passes with v2,
also 20 times in a row, and with can_gw not loaded, loaded with 1 hop
and loaded with 6 hops before the test. With a job of somebody else in
place the module is not loaded again: the check that needs two hops is
skipped, the other four pass, and the job is still there afterwards.

On the v2 kernel with lockdep, PROVE_RCU, KASAN and UBSAN,
test_vxcan_gw.sh and Oliver's script pass and the kernel log stays
clean, also while the peer is moved between two namespaces 300 times
with frames being sent on the other end the whole time.

On the mainline builds from kernel.ubuntu.com I rebuilt only vxcan.ko:
7.4 and 7.3.11 with patch 1, 6.18.70, 6.12.123, 6.6.166 and 6.1.196 with
the variant. All three problems show as released, none with the fix.

The fix has not run in the original setup with real CAN interfaces yet.
That setup runs a distribution kernel and now avoids the problem by
creating each vxcan pair with the same interface index on both ends;
this runs on two machines.

Checks:

 - vxcan.o builds without a warning with W=1 under allmodconfig and
   allyesconfig, and with sparse.
 - checkpatch --strict reports a Reported-by without a link on patch 1
   (the report is not public) and asks whether MAINTAINERS needs an
   update for the new files of patch 2 (the CAN entry already covers
   the directory).

Changes in v2:

 - Patch 1 is Oliver's version: the hop counter is reset only when the
   namespace changes, and the peer's namespace and index are read with
   dev_net_rcu() and READ_ONCE(). No IFF_UP check: the peer is closed
   before its namespace and index change, and frames for a device that
   is not running are dropped.
 - Patch 1: the description covers the hop counter and the two changes
   in behaviour above. The test setup and the versions moved below the
   '---' line.
 - Patch 2: the six remarks of Sashiko are addressed, two checks are
   new (the hop limit in one namespace, as Oliver suggested, and the
   fresh hop counter in another namespace), and the test waits for the
   link of a new pair before it sends over it.
 - Both patches have a new subject and are based on the current net
   tree.

v1: https://lore.kernel.org/linux-can/20261223182614.3041744-1-benjamin.aregger@kognetwork.ch/

About the AI assistance: the problem was found by people. I first ran
into the missing frames about a month ago. Now a colleague saw them
again on a running system, and together we narrowed it down to the
interface indexes. From there I used Claude Code (models Claude Fable
5.2 and Claude Opus 5.6) as a tool: to trace the code path, and to
write the reproducer, the first fix, the selftest, the tests and these
texts under my direction. The code of patch 1 is now Oliver's. I
reviewed the patches and the test results, I understand the change and
I take responsibility for it.

[1] https://lore.kernel.org/linux-can/0feda774-853b-42c3-8bae-5d84f7881171@redhat.com/

Benjamin Aregger (HESS AG) (2):
  can: vxcan: set can_iif and reset the hop counter only across
    namespaces
  selftests: can: add a test for vxcan with can-gw

 drivers/net/can/vxcan.c                       |  12 +-
 tools/testing/selftests/net/can/.gitignore    |   1 +
 tools/testing/selftests/net/can/Makefile      |   1 +
 tools/testing/selftests/net/can/config        |   2 +
 .../testing/selftests/net/can/test_vxcan_gw.c | 322 +++++++++++++++++
 .../selftests/net/can/test_vxcan_gw.sh        | 326 ++++++++++++++++++
 6 files changed, 661 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/net/can/test_vxcan_gw.c
 create mode 100755 tools/testing/selftests/net/can/test_vxcan_gw.sh


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.53.0

