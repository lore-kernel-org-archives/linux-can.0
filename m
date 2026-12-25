Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233770;
	b=RluKt6eve6usKi3wOIQ+lUuUSzz9UhcUpTzcU/jsDDeAdrZe8T5pporBLaZrFcgCEoEB
	 Fj0OW5LFW2SNC0U5tKPBtvIiNjfA88bGo5IYUd/Rz7rcnFxWCIMat7z/uGiukvFpo/RbI
	 ys54DiqH6+5JkfWn5ZIogx46lncio2NOQawHKmaqPkwwhflg1Hp0ciuT3gHhAcmCroX08
	 SkKbbAIbBatHYcAWiq3A+RJwkysgQrimAyogG41UKYp5P2Hr3y/WJmhjZZyPFva+K958A
	 pDUXZdbQsLsp09CEZDnNQZHCkS9wHf0Q1nXmy5gwoJ8xl8vOqBbqZkdYEFscX+XkY5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=ldhp/qCon+eQYD4MGrO3GhoxIxLJuhQFJIAXUUYNPeg=;
	b=4l6zApebCcvvIhbmRKo/l3u0wwkkXhtiIT2ryxVbAYFZJW0Kgrxve8lZwTYlA6kn8YsJ
	 9t68cLdyaH3cCQElievBQqzRzdPX1xcKExrL31LzrYDfGWJlONxpOHjs9wYK0pUvzUlQN
	 gAtYdyByMfF85M/qOpHBaVv9esCLHP8RIime/nnoKJ3lAwLzz7NMzm2KGq8VfMMOoPnLW
	 dCxc6iVY2zXCVFaXPQpD2jhfI0Wf8H4cWoota4KLQq3HKR8F1eqgwZLRR1P3W0yGOMmko
	 6XVHAuQYBRH6A6eRtRrVnDaL9XbKmHpAK3gJH3M2txi8niA9mjIE61PWGYR2VDaFk3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=Jv99eq7V;
	arc=none smtp.remote-ip=46.232.182.229
Received: from out20.tophost.ch (out20.tophost.ch [46.232.182.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AF8606A31A;
	Fri, 25 Dec 2026 21:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05AF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=Jv99eq7V
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter1.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhClv-00GTTu-KF; Fri, 25 Dec 2026 22:22:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=ldhp/qCon+eQYD4MGrO3GhoxIxLJuhQFJIAXUUYNPeg=; b=Jv99eq7VKfbh
	DfyafJPAModa8MEuUBfNvILU3NPfI2svtwcliU6+zz3RH6yMONIwmwjNwphuJGNVEDOlgjJxTWKI9
	7qnJCxH7ddeMUNnAjddeD2n+bManDLOUjFLle8H1mKO2Q3Rg4suozCYSimxLpO8E5ueqd4qDKTVn7
	/iQTEJz/lkEFE3STr+TTP9irdrV0bDtQ68KJqGJZFPRXIYUywhdm2R2cPept/BZoqsnPDl+Sr1hRR
	PsI8bx8Il2PP8jY6vtGUHOnw1FFooio+6FB70/r+WkkBSISoP9jZdUwSSl3jn4oqlPA0mmhTvpiJY
	koPhiCP1g2FNtyDowATlkg==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:55906 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhCkH-00000002Qt2-0b5Q;
	Fri, 25 Dec 2026 22:22:36 +0100
From: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
To: netdev-bot+sashiko@kernel.org
Cc: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Shuah Khan <shuah@kernel.org>,
	Luca Niederhauser <luca.niederhauser@joluna.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-can@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH can 2/2] selftests: can: add a test for vxcan with can-gw across namespaces
Date: Fri, 25 Dec 2026 22:22:35 +0100
Message-ID: <20261225212235.1576364-1-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179818392897.3130.6471531445467693828@kernel.org>
References: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch> <20261223182614.3041744-3-benjamin.aregger@kognetwork.ch> <179818392897.3130.6471531445467693828@kernel.org>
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
X-Spampanel-Outgoing-Evidence: Combined (0.03)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuUYrH5BmT7psXigcRMp6Jr7hycBgYyT9SkL
 RmO6HQf8liu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMUd3brc1CncCDXeTS/U1v/MBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKCCRzxM
 qBPch4y1a9An1moNx+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/fSXnG9UVGwwG3TVan7mvtuGUA53b3S89drsuiZrSO2EcaLmwl4QGBIEi5PMA6UtW2KfuIO9F
 kC2RL19bjclMsn6SBqgOuYtAewjaK9Qn8iPg2FBCoIK+/9vZIA2XUK0JGiyE1kY5MPT/ZNVotRtA
 7G3kiHpLUaVEyN4hNgCkaWY52Lv3upO97eBJGVf3ODJkgoAFpdtrnyZrr132NVAPB55zpdC4nSX+
 DTJRsxPz7QiZlkoln8ffCe0u/BY5nJIQ/yrg3VqHnaZx3QeqbiomYtlcGEKiSAu1rkYgqqkRp+iJ
 0yWEKej9CxhpOWHLLCQZjmCvUZyHZUK0Abr8SaXg7blsh+sxDEfyA6nAplzbuUBVgKJfj2P4hOaM
 4ZNKs5UAy6a4SYG4QmOhFelbMrwmgrDT48F9QpPSbAQariebhGI48jAHobXV08huR85mm/SgdR7i
 6izqMMmRe2cPvpc10tajNnGFXoA0SlNLqGCyLCgVRODvBSPKIuoOXb8PekP9ztX8N1erSFsSaKDM
 b15Ck03w+nMbHRSg12OSAEHyDPWaARB/U5Igr0I9SQSOpz+4Y7HHdxKZinlEpvVDXWOBSHhZT++G
 57RvkmT5j7PfYfUvUpM3I2eelERWFBtWisVxB5hQ6nsDvccjqgmDvD9Wh1JtlA2C2gLYLnryxRe0
 rtWOBFlupsumddn1vjrcg+U55IE7WyBl+BpLY+3NgjjaJe4sD+ydJGurGKP2DYNuPEt/1vWTYflu
 i02Cdn863QtcoySM/LX5CnRrxdhDi6pjVMsK1vww2bZXufQbmp47JRwYek2nDW4ig3yUxQ5Rfosb
 nW+y0LGbYE6iXzvtaYweXPGM2dTl3QCYaxBp/L42XX0wN6oBkuhcUlGIkJ3Xe9QqglMmbGDjQ1hj
 YkTYlRR9cGxWx4L2HmQMwO3Wwy7taUXuwvC58nQF+R/IYqHh4q0wp3umZdpUBw5D39h1kYrO+Io5
 BuU9l2lk7voIR0uCxrGC/odLIwOyYggzVqHiDVVE
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

On Fri, 25 Dec 2026 07:32:08 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 9 potential
> issue(s) to consider.

This is a review of v1. v2 is on the list:
https://lore.kernel.org/linux-can/20261224205231.1118914-1-benjamin.aregger@kognetwork.ch/
What v2 does not cover comes in v3.

> This doesn't look like a bug that can be hit today, but should
> count_received() in test_vxcan_gw.c tell a poll() error apart from a timeout?

Yes. For v3: retry on EINTR, exit with an error otherwise.

> Could the receive buffers be a union with struct nlmsghdr, or could this use
> typed request and ack structures as j1939_gw.c does with struct cgw_req and
> struct cgw_ack?

v2 receives into a union with a struct nlmsghdr. The request still gets
its attributes through a struct rtattr pointer into a char array. For
v3: a typed request as in j1939_gw.c.

> This isn't a functional problem, but which end does "the peer" refer to in the
> file header of test_vxcan_gw.sh?

The header of v2 is new, but it still says "the peer" once for the
receiving end, while the rest of the file means can0. v3 names the end.

> Can these exits in setup_topology() in test_vxcan_gw.sh hide a failure from an
> earlier test?

They can. In v2 setup_topology() returns an error and the test logs a
skip, so an earlier failure stays in EXIT_STATUS.

> Could the test also check that the job from bus0 to pair0 has handled 0
> frames, and perhaps add a positive control with CGW_FLAGS_CAN_IIF_TX_OK?

Yes to the first. As a control I plan a second job from bus0 to another
vcan, which has to have handled every frame: that shows that the echo
reaches the jobs on bus0, and it needs no second run with the flag.

> Can this delete gateway jobs that no_jobs_anywhere() in test_vxcan_gw.sh did
> not see?
[...]
> Would it be better to skip the two-hop check when the module is already
> loaded, or to make the reload opt-in?

It can, in v2 as well. I plan to keep the reload in v3: without it this
check never runs in a normal run, where the J1939 tests load can-gw with
one hop first, and a machine that runs selftests has to expect that
modules are loaded and removed. The description will name what it can
cost: jobs in a namespace without a name and jobs that another process
adds between the check and the removal are lost, and requests to can-gw
fail while the module is away. The other way, to leave a loaded can-gw
alone and to skip the check, stays open if the maintainers prefer it.

What v3 will not do any more is run next to other tests. can-gw and
max_hops exist once in the system, so the whole test is skipped, before
it touches the module, when it is not in the network namespace of init.
That is the case under run_kselftest.sh -n, which starts the tests of a
directory at the same time, each in its own namespace.

> What restores can-gw in test_vxcan_gw.sh if the load with max_hops=2 fails
> after the unload has succeeded?

In v1 nothing did. v2 sets the trap before the first modprobe and notes
the removal before it loads the module again, so cleanup() puts a failed
reload right.

> Can cleanup() in test_vxcan_gw.sh remove jobs that another process added while
> the test was running?
[...]
> Checking for jobs again after cleanup_all_ns would narrow the window but not
> close it. Could the test avoid unloading a module that was already loaded?

v2 checks again in cleanup(), which narrows the window but does not
close it, as you say. Your example, the J1939 tests running next to this
one under run_kselftest.sh -n, is the case in which v3 skips the whole
test. In a normal run the tests of the directory run one after the
other. When another process loads can-gw between the removal and the
reload, the test finds it with one hop and skips the check. At the end
it removes the module and loads it again only when it finds no job.

> Should test_vxcan_gw.sh skip instead of fail when the kernel is built
> without CONFIG_CAN_RAW?

Yes. v2 probes for a raw CAN socket before it touches the module and
skips on the two errors you name.

Benjamin
