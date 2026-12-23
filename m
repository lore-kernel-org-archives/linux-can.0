Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050400;
	b=4yaiUKKeja762wqzfueFTvyqBdsEO8seZHo0mADMjYfxrvQn6CtFrvHHzNUCxyYo7jjO
	 4jNSszWaGjPe99XwClESZXH030pAk2mFLsQUdbtNQ7rupnZ2QrSW+/gfPMF9pyrRGci2N
	 27y38J88RuAAYexqpUoqPo1KbGknUTi5jqKtWpasnVvgsdswIqE25wf5i8q4y5Kjuz3q7
	 DA7HHQJ9i9TvEedG1pJsJb160eyOsaHtmS5Glz9tF7kpHmLslWQ7hKdArQUOyedgUWjGv
	 uyH2xTeiaePAiL1dzrmyiOY65AEXFVW/5eHxJBl70a4K0KnWW8lwSZwsGsoZQ8IveJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050400;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Originating-IP:
	 X-Spampanel-Domain:X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=NeYYytGO7ETHTK/McCy1bEzYG/PUCWPhHHGjdMA7hc8=;
	b=yID8uJ2I38/uX4A+mEkOvwDFMwLwFepjhnpuYJwJER1YVhjlFSzBj35xNAC1zJQ7rF1s
	 XyMAWUVsre+JpzY7VrVLNFZFsceg+Tt2ja3z9nGsKXIFjcJb9peFviWygFr6Ja/fdZpNK
	 SJAgKtY4ZnA5tlEY1nf8ti2AXpyCFCfRy7G/S6ByD7W7ci3QaY5O9XZnQYgOaaHle8B2z
	 O5lGY1l4t9PW0guewsh4LB0EO35OvRkohZ1zaqQBV6QvnAv/nbiY1etrudIrYuCcABi48
	 1RP1Im54vEpQ07r2UAyqEInB7XQ54U0GWneSJ1mm/Nvo/YpSjrOJzZpf3g7oIdNURCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=aZRJrfEL;
	arc=none smtp.remote-ip=46.232.182.223
Received: from out14.tophost.ch (out14.tophost.ch [46.232.182.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB3C606A33F;
	Wed, 23 Dec 2026 18:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB3C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=aZRJrfEL
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter3.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgR2f-008auW-Ii; Wed, 23 Dec 2026 19:26:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=NeYYytGO7ETHTK/McCy1bEzYG/PUCWPhHHGjdMA7hc8=; b=aZRJrfEL5qM69laZtm24mi7SDp
	WE7X2YNJsqniDbUUJh+xPAVPEQXyOrqJ0uiN+k2j4duB58SyZNNXeN9lPZFcoAk451e9stTAUtxy+
	z+hTXD6qGQ2I8fFDjfU0+iUxnDNN1XouDJs2U0iAWu4UwHSgMh0Pria/k0HkdWwRnj9UfLeJumu9e
	/13pRioqkAPf9fHUmC7ZgfnmVcroDQgrtjxN8TI6kwc/UMRxKyib7ERro3NNIq20X25qIv8pNGK+0
	s/u0HzDKcFfP1QeqbQJx77qxZ+VPBBY1r9qMlzuKQMnwWY5j2rqsuty4sKu5Mc8740GswDc6k1ACG
	ozJxLN7w==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:36888 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgR2f-00000004aWn-0Bhf;
	Wed, 23 Dec 2026 19:26:25 +0100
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
Subject: [PATCH can 0/2] can: vxcan: fix can-gw routing across network namespaces
Date: Wed, 23 Dec 2026 19:26:12 +0100
Message-ID: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch>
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
X-Spampanel-Outgoing-Evidence: Combined (0.05)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuX8Zd+N3JRsAomsvHM6TVBrJ1ene4ShCdEO
 nKIfOQcwQiu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMWjzJbYwVmTC4Gc+mB/BibTBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKC0dSPA
 WF5lX33NAMOfDhW5x+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/fSXnG9UVGwwG3TVan7mvtuGUA53b3S89drsuiZrSO2GbrPkqCZAQy+sLrCYCjZuMFJ3SLDwh
 GMtfqmIozIhF4Qo820ZADfGOOPKhfOJP25GWGobKlla3n8NQGL7KqURIbruKGTqhsPubELOW3uAz
 8QJgwGjqfgWRBBgDfLPcSzgjvWgaTiQNwdq+J6ZoZjK3beQq1sla1DX+IAwhb/ZBgzdgXRkNeFX+
 g84bmAMKPUAdppT9lvbvmoHXGpx+nFAzZppIg2vYc2CN6NUiczeswTuYxgT/sBDqzMEgHxyGJzSL
 p+XRDDsDmUAtr8Vr+5isu5DIV961Kv1hpp39Vrf9krS9n7EUvqcNESbchDRq8HTRYv+LNKEag313
 NHswJIvavCrJPmnnTHzVkpybMK7ZTQEHilQeNTxq8tm5gGJVdbgapOn76xJ5aH7Sqzhw3D7sZeNT
 jsBsAVsSDBdIyV30cjiTn8yRL2/Uf5HMw6Jqki0amUdylUIKhf3z2GAHxH7IM/t1WfN2exV9+AQL
 YH4wBE5xrkWqiE1jWsidODnx3vYiJf9M91a4WFar4a/PdYEJ3Mx5f9DbSzNtE7ZOYtAFFUokCV70
 f8tN39lUlCt/NpQRhEV6PK+8oGuWmsDrfhhyiwQzKw+6v3CaIMG6s7LqJPTI+qdArPTiTohCmEME
 wFNChZEyVgTwUp5znrL2Bp3njIrm0sUJVRSFnw7gVwtKpLEEm7FNJzmhUoVrmpF18f7qq+yW9MbM
 MCtQshI8ALFVrj2rWut/yyQ7acs1+fcLT36m+UeFXprlCOm3BAEbJtA99D6cTD+qJhGLcExMb//V
 4rJFTc1QvTUKV/W72iE8eiqxvmtPRyYwzPLk2qowhmEjjwzv0D9vj/FZtElAvGTOXMNwWUxBD3wl
 V4OEmwalKR0kcVrBcyOHw2grGudebK4/uxmVscHLqhBTxiHjGhfm
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

Hello,

This is my first kernel submission, and it is AI assisted (details at
the end), so please tell me what I got wrong in the process. I found
the problem at work at HESS AG (Bellach, Switzerland).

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

Every kernel with vxcan has this, since v4.12.

Patch 1 sets the stored index to the peer's when a frame enters another
namespace. Its description has the reproducer, how the problem was
found and how the fix was tested. Kernels up to 6.19 need a variant of
it (skb_copy() in place of skb_clone()). I will send that one for the
stable lines when this patch fails to apply there.

Patch 2 adds a selftest that fails without patch 1. No selftest sends
frames over a vxcan pair yet; the thread "Advancing the testing for the
CAN subsystem" [1] named vcan, vxcan and the cangw netlink interface as
areas to cover. I found no earlier report of this problem in the
linux-can archive.

Oliver, one question on the same-namespace case. Patch 1 does nothing
when both ends of a pair are in one namespace, because the index is
valid there. In that case I noticed a loop that exists with and without
these patches: with one job bus0 -> enda and one job endb -> enda, where
enda and endb are the two ends of one pair, a single frame circulates
forever, because vxcan resets the hop counter on every crossing. Should
the hop counter also be reset only when the namespace changes? I can
send that as a follow-up.

All tests ran on my workstation in QEMU/KVM. The fix has not run in the
original setup with real CAN interfaces yet.

Checks:

 - vxcan.o builds without a warning with W=1 under allmodconfig and
   allyesconfig, and with sparse.
 - checkpatch --strict reports a Reported-by without a link on patch 1
   (the report is not public) and asks whether MAINTAINERS needs an
   update for the new files of patch 2 (the CAN entry already covers
   the directory).

About the AI assistance: the problem was found by people. I first ran
into the missing frames about a month ago. Now a colleague saw them
again on a running system, and together we narrowed it down to the
interface indexes. From there I used Claude Code (models Claude Fable
5.2 and Claude Opus 5.6) as a tool: to trace the code path, and to
write the reproducer, the fix, the selftest and these texts under my
direction. I reviewed the fix and the test results, I understand the
change and I take responsibility for it.

[1] https://lore.kernel.org/linux-can/0feda774-853b-42c3-8bae-5d84f7881171@redhat.com/

Benjamin Aregger (HESS AG) (2):
  can: vxcan: vxcan_xmit(): set the incoming interface to the peer
  selftests: can: add a test for vxcan with can-gw across namespaces

 drivers/net/can/vxcan.c                       |   6 +
 tools/testing/selftests/net/can/.gitignore    |   1 +
 tools/testing/selftests/net/can/Makefile      |   1 +
 tools/testing/selftests/net/can/config        |   2 +
 .../testing/selftests/net/can/test_vxcan_gw.c | 284 ++++++++++++++++++
 .../selftests/net/can/test_vxcan_gw.sh        | 202 +++++++++++++
 6 files changed, 496 insertions(+)
 create mode 100644 tools/testing/selftests/net/can/test_vxcan_gw.c
 create mode 100755 tools/testing/selftests/net/can/test_vxcan_gw.sh


base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.53.0

