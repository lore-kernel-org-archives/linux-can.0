Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145470;
	b=M2eFSBayWdlFBUcXc5htBKmRX1aVzBl+F5q+61+YAMMabLra2jiaQgTAfKEBt+BlCzSR
	 nzJP783cBLm1hLwdhGJEgWau2l1DKTurWA4BLEirNfJSbgFvMKCrflNJUs5j7RfIccVUK
	 4+ju4lEpiGDJwd024u9o+kYx1hP12vN4cQmF7arVpt7dO5M+/ASIWLWhDaYBZpibRwyy6
	 ywlfJzel7AlKwTWV9M5AXxTaWfXfBT7WfNh2CoFMDAo8A7FlTUFEBnro6tElWz7YJoWjg
	 u6dF7e1ZjqjivGmaeqeR0bMtsAoGnK2X6qczRYYm6Bkq8ldrrRntzX25vzpxgTrZU4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=HdLBTngW/MJ4ya1EIWXdDiLVzHYbKsFT0aIbCN7nStw=;
	b=3nIEqZ84DCzzM6UzqKDcTN+orM95mCA9pn0oz+NSElvz5010+UcyBTz/yMCHwZvSpQ+Y
	 z24lrsDrlKhTs+HKv7tsq0dIYbRO7Lri9ypjifIgTQPxqhEGeFhJa3vxbs11k4dv82Y4X
	 QcHncULyzCn/cOoiv+kMBW9xLFGmiFpt3A9MqZIq5xNjvzdfFWNt2/TUSKSQWKj4SALYp
	 /27BUKn1NLgi2Q5bACyIJ1/zfhyD2tI7fSDYneSt8d6v8e3hiGThp/qx3CdTG2uGYR/E8
	 sO62JILWRvLpRO3sNmXC3W/gYMaWSM5E16ikQ85E5bjrExPrryD3rPEq4p2VmNHsj4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=CDReNEZM;
	arc=none smtp.remote-ip=46.232.182.235
Received: from out26.tophost.ch (out26.tophost.ch [46.232.182.235])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6BD606A31A;
	Thu, 24 Dec 2026 20:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=CDReNEZM
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter4.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgpm3-00HXAi-7M; Thu, 24 Dec 2026 21:50:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=HdLBTngW/MJ4ya1EIWXdDiLVzHYbKsFT0aIbCN7nStw=; b=CDReNEZMagWF
	5wDGSWdvSxiPEsWDTeLiSP/RCclIuRm2WYcohatPGboVpJVvSgZsuexqHQLXcGmtw1wdykhsKE3lX
	VsZO4nDgWpy5dmm+sBwPew0z00PqLNKs/dsJDd9FdUIaiI/ewUPZ1gx+UJi2xGXOmkPmcFWIzDqAZ
	kf1D6eXaB0GZ5EdfFdGBsHp9MYwf5fdLqvvxtoNLPAYKKS/NVzhH+RqA09jcSpXxI8RhrTgxbxGoC
	WG2K/Yy0pTsWCWYX7x1mPUHu06knHz8dgB5N6ITww6mY2ZptoHBSFC1XUSYDq6Wz2RMknzU96Lv0Q
	F88Mm/GLd9bAsQm/VLPBYA==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:35826 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgpm3-0000000CgMx-2cwu;
	Thu, 24 Dec 2026 21:50:54 +0100
From: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
To: Oliver Hartkopp <socketcan@hartkopp.net>
Cc: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Luca Niederhauser <luca.niederhauser@joluna.ch>,
	linux-kernel@vger.kernel.org,
	linux-can@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH can 0/2] can: vxcan: fix can-gw routing across network namespaces
Date: Thu, 24 Dec 2026 21:50:43 +0100
Message-ID: <20261224205044.1049870-1-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net>
References: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch> <c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net>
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
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuWUoPxtBqwHzGbiFV/2ZNcJQvj6X3iSsRHK
 RPPWkCMCRyu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMUi3pRsomZ8tQ9H3ltTDcs/BMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKDMhj1H
 nM8x8t5/j4Ow4ZuDx+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/fSXnG9UVGwwG3TVan7mvtuGUA53b3S89drsuiZrSO2Hj0TvULrjrcF24gWPBh5YK22jtumxu
 Wd2gDNwtl2L2CrXqm+xza7GH9uhVXdPzQBlOxk0kSvbQRBrw+NMG0eiM0tg9OMo7ofRjQlRaV/Qk
 x32QgmpamQdvoSGtf4pAUPIjvWgaTiQNwdq+J6ZoZjK3beQq1sla1DX+IAwhb/ZBgzdgXRkNeFX+
 g84bmAMKPUAdppT9lvbvmoHXGpx+nFAzZppIg2vYc2CN6NUiczeswTuYxgT/sBDqzMEgHxyGJzSL
 p+XRDDsDmUAtr8Vr+5isu5DIV961Kv1hpp39Vrf9krS9n7EUvqcNESbchDRq8HTRYv+LNKEag313
 NHswJIvavCrJPmnnTHzVkpybMK7ZTQEHilQeNTxq8tm5gGJVdbgapOn76xJ5aH7Sqzhw3D7sZeNT
 jsBsAVsSDBdIyV30cjiTn8yRL2/Uf5HMw6Jqki0amUdylUIKhf3z2GAHxH7IM/t1WfN2exV9+AQL
 YH4wBHrCPUK0o95GeSSFockJEJPSI1VpR6byWhIRuDXo7tbR3Mx5f9DbSzNtE7ZOYtAFFUokCV70
 f8tN39lUlCt/NpQRhEV6PK+8oGuWmsDrfhhyiwQzKw+6v3CaIMG6s7LqJPTI+qdArPTiTohCmEME
 wFNChZEyVgTwUp5znrL2Bp3n3Jfq+RawcQGACGWREeypOM13z1C5GBsC/pqtKl/We/Dqq+yW9MbM
 MCtQshI8ALFVrj2rWut/yyQ7acs1+fcLT36m+UeFXprlCOm3BAEbJtA99D6cTD+qJhGLcExMb//V
 4rJFTc1QvTUKV/W72iE8eiqxvmtPRyYwzPLk2qowhmEjjwzv0D9vj/FZtElAvGTOXMNwWUxBD3wl
 V4OEmwalKR0kcVrBcyOHw2grGudebK4/uxmVscHLqhBTxiHjGhfm
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

Hi Oliver,

On 24.12.26 13:16, Oliver Hartkopp wrote:
> thanks for tracking this down and for the detailed analysis and selftest!
> The can_iif fix makes sense to me. Some comments for v2:

thank you for the quick review, for the patch and for the test script.
They made v2 easy.

> Please move the hop counter reset into your new if statement. The
> can_skb_uid reset can stay unconditional, as it is not related to the
> loop protection.
>
> This patch (against mainline, replacing your patch 1) works for me and also
> addresses the Sashiko review regarding the lockless accesses to the peer's
> network namespace and ifindex, by using dev_net_rcu() and READ_ONCE():

v2 takes your patch as it is, with a Suggested-by and a Link to your
mail. Tell me if you prefer another tag.

I ran your script on kernels built from the net tree and see what you
saw: three failures without the fix, the frame still looping with my v1,
and all checks passing with your version, where the hop limit check
gives 1.

As a consequence, jobs on both sides of a pair in one namespace now
share one hop limit. I tried bus0 -> enda, endb -> bus1 with the default
max_hops=1: before, the second job handled 10 of 10 frames, now it
deletes all 10, and with max_hops=2 all 10 are forwarded. A private hop
limit of the second job (cangw -l) no longer applies either, as can-gw
only looks at it on the first hop of a frame. This follows from counting
the hops across the pair, so I take it as intended. The commit message
says so.

One more thing turned up in the tests. It is the same with your version
and with my v1, as it comes from setting can_iif. A frame that leaves a
namespace over one pair and comes back over a second pair is a new frame
when it returns, because can_iif is then the peer of the second pair.
With p1 and p2 in one namespace, their peers c1 and c2 in another and
max_hops=1:

 - bus0 -> p1, c1 -> c2, p2 -> bus0: before, no frame was sent to bus0
   again; now 10 of 10 are.
 - a socket on p1, c1 -> c2, p2 -> p1: before, the frame stopped when it
   came back to p1; now it circulates.
 - bus0 -> p1, c1 -> c2, p2 -> p1: the frame circulates before and after,
   as the hop counter starts afresh in each namespace.

So a circle through two namespaces is unbounded today, except where the
stale index happens to stop it, and with the fix that exception is gone.
I take this as the consequence of a clean start in each namespace and
say so in the commit message. Tell me if you want it handled differently.

> Please mention that hops are now counted across a vxcan pair when both ends
> are in the same namespace. The sentence about every crossing resetting the
> hop counter needs an update, too.
>
> Please also move the QEMU details and the list of tested versions below the
> '---' line.

Done. One short paragraph stays in the message that says how the problem
was found and how the fix was tested, because the netdev rules ask for
that there. The setup and the versions are below the '---' line.

> The remaining race reported for patch 1 looks harmless to me from reading
> the code: the peer is closed before its namespace and ifindex are changed,
> and netif_rx() drops frames for a device that is not running.

I read __dev_change_net_namespace() and enqueue_to_backlog() and come to
the same result, so v2 has no IFF_UP check. I also moved the peer between
two namespaces 300 times while frames were sent on the other end the
whole time, on a kernel with lockdep, PROVE_RCU and KASAN: the kernel log
stayed clean.

> For patch 2 please have a look at the remarks, especially the late
> 'trap cleanup EXIT'.

All six are addressed in v2. I answer them one by one in a reply to
that mail.

> If you like, you can also add a test for the hop limit with both vxcan ends
> in the same namespace.

Added, modelled on your test_same_ns_loop(). It also checks that the
second job deleted the frame once, so that it cannot pass at max_hops=1
without the frame having arrived. I added your check of the fresh hop
counter in the other namespace as well, as that reset stays.

v2 follows as a new thread. The selftest, the texts and my answers in
this thread were written with the help of the AI coding assistant Claude
Code, as in v1; the details are in the cover letter.

Best regards,
Benjamin
