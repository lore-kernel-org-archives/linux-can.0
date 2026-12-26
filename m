Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320954;
	b=5oYhim3Mztklscs63UKj1TYzYuVaZf4V/RSX6E0itIkVAsDaOIFkDrRC2xZIMKOiH/h8
	 XfJwmlV9Ej6Ud/XrR+U0ozJ6KH0yIzKHNXCICsD9ePPG5LcUqpC1/GnCqpDTwceSseE6X
	 RS2eMkTli3UwrOJHN9NiNk7OwZ4/Cmzofh/yVEIY6PTFVGF063rzKorcptaygcvRxTCiL
	 8bHknrKG/xm8aemJFk/F6hhL6jmTm4vPPLYo0hAoSSlQM5s5E2Ko45cUwHi06K7//nzZc
	 VCBdRC1rHDd9wL502XADLocKh4PZNWG92gD3BJRr0AV7yNynS/jnPMCng5iIEykqcUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Originating-IP:
	 X-Spampanel-Domain:X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=2vB9Idbb+aoGoyt1ytvZpTcy67NhibejxjiCY1hsCU0=;
	b=TgZo4lNBtLN1WvhZq5cxnn4rGeMIL6n7TKtENksIs8QOeKpBZ2y/osxIuMiEpMHSkp5S
	 25rBLNcQqkDROLixVr+XHU8sxKyXvmeOxl/2zZI+MsrTghdXQTOYs9xKd+7gsVnFI4vvF
	 dWCMbXq2i6v5+Iq5ctMUbuOh9f48IPfSVnQrKhoDGbUb6KqMAjOoAqS4S5AxRXyEH6dmQ
	 8eSkdKfOVZLR9hvYNtSSNvDTf7rMpVWyzCF6Imo7w6PZG+JuwRCFY6wSQPM/WAq1ti41E
	 YHVh0X1xTNm/JsfhX8smss+4o7+XWf+a8E+uBlneEg0LwrI0FQqNs0tv0xN0XH//gfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=E2Dkr7rX;
	arc=none smtp.remote-ip=46.232.182.240
Received: from out31.tophost.ch (out31.tophost.ch [46.232.182.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC0A606A31A;
	Sat, 26 Dec 2026 21:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=E2Dkr7rX
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter1.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhZQm-003VTc-Hq; Sat, 26 Dec 2026 22:35:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=2vB9Idbb+aoGoyt1ytvZpTcy67NhibejxjiCY1hsCU0=; b=E2Dkr7rXssmgJbar+Oa7sdwSjr
	ndsZR4RMPE393UAF+BH2eZIl/XtfYkFz6azoZixHspnksYpYkSHolrj379ny8JerGpF8iq0fbPAYk
	sKtytKVHf7QDOsHDhXdiVRyAxqA/UKkehLGOtyEDnbTw8hGOmTGi2wruohOidqKCs8YPXNxyyop5m
	hTS9aa89fW8pTPM6jcvqMHKVpxQXsRLjt7P3Ndqj52k2BNYMkkX9dSK/wdRqMMxSw3ntP3EmaD8Bs
	8ptCcPmTKP6XP7mfwoYyTRHkRFVsYoBeTvnzA/tXasjjjTZNyUosCaNW4AzmQ4xU4peFpmEogmu5m
	Zn5oFNJQ==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:49272 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhZQH-00000009bSv-2Ffb;
	Sat, 26 Dec 2026 22:35:27 +0100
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
Subject: [PATCH can v4 0/3] can: vxcan: fix can-gw routing across network namespaces
Date: Sat, 26 Dec 2026 22:35:23 +0100
Message-ID: <20261226213526.238269-1-benjamin.aregger@kognetwork.ch>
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
X-Spampanel-Outgoing-Evidence: Combined (0.01)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuVLq9+MsaHc9z4Zg5ELhm1aZ0c1puG3HdnH
 E5DX+thx7iu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMXd978TcsgOsDFlAshPjDwnBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKCCRzxM
 qBPch4y1a9An1moNx+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/fSXnG9UVGwwG3TVan7mvtuGUA53b3S89drsuiZrSO2GbrPkqCZAQy+sLrCYCjZuMFJ3SLDwh
 GMtfqmIozIhF4Qo820ZADfGOOPKhfOJP25GWGobKlla3n8NQGL7KqURIbruKGTqhsPubELOW3uAz
 8WT7M/t9t1Ob+Z7hkUEDwVvJxwyeXTpoejTtH5XZVu8NR+1r0Up/PQPcAWKAToASOLduUp/BCmCB
 emviKMjlX3ueLPOCIGVxTAuFkr9kfDVFxFurgB7Qs5L0RCsEO4UsDk/e7o1xKv3QhTSG7cE8XAkN
 EKFvAA4fbQf4TuhNZGIc+nV8WKG3TLSJLJsdgthhLAQmEiSwEv1m0cEU91trVWht5CrWyVrUNf4g
 DCFv9kGDlKt7PyLxMfec55AjijXFdR2mlP2W9u+agdcanH6cUDPOoI2gBnWrp3GCyD+NjFSiO5jG
 BP+wEOrMwSAfHIYnNLcIFe8HISL+TZZcQC5HwuUQlNvvGN+yL7LVaSql91wqEyRmlew+agiQ7yCc
 /1lapJdF+Oitd7trPoY3F+biJe/DbbmiLkWYIL93yesWGiq88GK36GRfUKnNLDTiPGUkzv+nCpyC
 SdscG09FH1xvLyxbmaor2hsWrh+43zN5DYfnTztchDkALNhB8mgCnqFxXOXqUyEKIT7QEOHjMWNS
 euiY5GPk+Dazphj8R9OuQBHCMwtyaRk3TDByirKyqjjsLRjliCEhWa613zNRvRli/xwYcTLOB57Y
 9IpWy2yUu3DFVd+hDaXpf+muMC4GmdavzdEQJng8HXXBHqfw8sK/PIBz8iIfcFyE6qs4BAATsueY
 TsYd4JqK1bBzK6hSIlrIvGdG4bJRq4PtIvAI65fGmIG2R2NstTDsvJsT5r4FFJ2c2/c7ya56eV8N
 cgb6+DS1fWga9KCq61ijQhXx3k9xQlY8CVsONrMJuGzuoGnKTKcyBiUjniXojEMh7L8KmEpAtGY7
 QSEVk0r9ATapt/dsQv1t9mgq/tSRpMD3OUs7/hbjSE0A3nsAb260+XThZt70AgTx5m0ZMm3zdxsf
 067Mym9KvvBgSB1W26m5nnQqmRMYjbZrVn+m2GvGbxYX4OftMvjoe+qPM6HFn83kG2hSnry2VdOb
 iSs/YA4g2iPoQ2Vt
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

Hello,

this is v4 of my first kernel submission. It is AI assisted (details at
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

Only descriptions and comments changed since v3, so the tests were not
run again. They are the ones of v3, all in QEMU/KVM on x86-64 with vcan
and vxcan, without CAN hardware; all but the last on kernels built from
the net tree (base commit below):

 - test_vxcan_gw.sh fails without the fix and with v1. With the fix it
   passes, also 20 times in a row, with can_gw not loaded, loaded with
   1 hop (it is then loaded again with 2 and put back) and loaded with
   2 or 6 hops. With a job of somebody else in place the module is left
   alone: the check for returned frames is skipped, the others pass and
   the job is still there.
 - The six existing net/can selftests pass on the kernels without the
   fix, with v1 and with the fix, also with can_gw loaded with two hops
   before them.
 - Under "run_kselftest.sh -n" the six existing tests pass next to each
   other and the new one is skipped. This holds when the runner runs
   under bash. Under dash it does not start every test, as its "&>"
   removes the namespace of a test before the test runs.
 - Oliver's script from the review [1] shows the three problems without
   the fix and passes with it.
 - On the kernel with the fix and with lockdep, PROVE_RCU, KASAN and
   UBSAN, no selftest fails and the kernel log stays clean. The new
   test takes 35 to 51 seconds there, which can be more than the
   default time limit of 45 seconds of the selftest runner, so patch 2
   gives each test of the directory 180 seconds.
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

 drivers/net/can/vxcan.c                       |  16 +-
 include/uapi/linux/can/gw.h                   |   8 +
 tools/testing/selftests/net/can/.gitignore    |   1 +
 tools/testing/selftests/net/can/Makefile      |   1 +
 tools/testing/selftests/net/can/config        |   2 +
 tools/testing/selftests/net/can/settings      |   1 +
 .../testing/selftests/net/can/test_vxcan_gw.c | 375 ++++++++++++++++
 .../selftests/net/can/test_vxcan_gw.sh        | 399 ++++++++++++++++++
 8 files changed, 798 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/net/can/settings
 create mode 100644 tools/testing/selftests/net/can/test_vxcan_gw.c
 create mode 100755 tools/testing/selftests/net/can/test_vxcan_gw.sh


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.53.0

