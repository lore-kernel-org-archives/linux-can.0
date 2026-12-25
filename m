Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233758;
	b=JQ8CL90AlhqInne2OYLLHO64e3+voVC9StzDfjETtzXBusEpTs9VWY0Y6IW5ALmbPr+o
	 9idCd1o80jicmUvQlOYefelRvUQDUgXxctCRrxxLx9KWTSytUhVyWDkSBmiejO595FgCh
	 ijb1du+aWxakD4kSarFjotmDTERFgSlYM99V3eixR7zjbIW3Te2OwArizgiVomJ6Om+yo
	 F9+8h11CmHThwjmnl1rm3UKzC39hgDWWXB8X1V1FSUHa+uxQxYK1vzgcBqCDdXXrBoKGR
	 jCZ9mDGopbp/NuEF3oDGbkswXCidvv5DmKLAZr05VtQXJ0LLmC3a1vyk1iT44RNkf0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=K5j13mk+HfdGzwRkutcUE+OYqfXZdHivsAA2sJL+eHM=;
	b=rtWnbTGI33AR5dOTARJEIu+Ogb2lppmZUVNwKptvO5cujgMEPX8WnIkjxr+dX7hWpgg4
	 WbcF+PIA/mdfaaDUcf4Ph9NTSr99FZ59SGTiTatj8mX8NLxBxa4Bqcb2IR/wEsWlW6K8d
	 GtoeIZRll/EipvIOFX8SUxcXIYm6ZGTj2y1UC4LnCTD/YsoU7dPfQOSHbwReK8e+CTwea
	 ZoW1EmRD2uBI3ZhG7xhqZdV7I+fvU9Es5Iw6qC4XLZILiWapfU/vZRLMVWXu9ybGT+hW8
	 9bid6cinxYweeap77tIw/l7jYwQ7t0AFfXW6D9HOjSeB1eVwkkCsQicifudv0lmjqww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=dfcuHaYC;
	arc=none smtp.remote-ip=46.232.182.223
Received: from out14.tophost.ch (out14.tophost.ch [46.232.182.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466F6606A31A;
	Fri, 25 Dec 2026 21:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=dfcuHaYC
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter3.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhCk5-0068hO-KH; Fri, 25 Dec 2026 22:22:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=K5j13mk+HfdGzwRkutcUE+OYqfXZdHivsAA2sJL+eHM=; b=dfcuHaYCg0Im
	o8BaR1QMcUXrw2oyh1ErCjlZmMzquPwwelFKT0+7jzFRUMKCJKRHrXZz8GD9mEGVAC4/yeTcp1lX+
	vB6Qy03WG/mu8j8Z9IxVlaIvgxgYFf9PzaGRweVeZyNJt0DVp0syx9u8jNsRLx1fKRFB8A/CG1bF7
	73JhFgs6xESkz6B4bSKcrWBM54OboKqW9RqbQdK5WiTLHISseEr87lWBlbIA9Wmc1yPV4MNGXTWz5
	wBRYwmU9T36Pol2LJ0cDaKfzQ8OEBLq6L2kA71/an2po0qAFMI2Ep+bvkpr/cH5BeNn388COCxoO2
	3E7tM0ev2jHHBqvEhnXFlw==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:34628 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xhCk6-00000002Qpd-10Sw;
	Fri, 25 Dec 2026 22:22:25 +0100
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
Subject: Re: [PATCH can 1/2] can: vxcan: vxcan_xmit(): set the incoming interface to the peer
Date: Fri, 25 Dec 2026 22:22:24 +0100
Message-ID: <20261225212224.1576163-1-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179818392786.3130.16072019715353638818@kernel.org>
References: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch> <20261223182614.3041744-2-benjamin.aregger@kognetwork.ch> <179818392786.3130.16072019715353638818@kernel.org>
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
X-Spampanel-Outgoing-Evidence: Combined (0.04)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuVk339+BAcoy2jrez8cLaephbbiCSTNIml7
 hqQ/57VDHiu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMXQzQ67IHa6SXi5MK37sIL6BMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKC0dSPA
 WF5lX33NAMOfDhW5x+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/fSXnG9UVGwwG3TVan7mvtuGUA53b3S89drsuiZrSO2EcaLmwl4QGBIEi5PMA6UtW2KfuIO9F
 kC2RL19bjclMsn6SBqgOuYtAewjaK9Qn8iPg2FBCoIK+/9vZIA2XUK0JGiyE1kY5MPT/ZNVotRtA
 7G3kiHpLUaVEyN4hNgCkaWY52Lv3upO97eBJGVf3ODJkgoAFpdtrnyZrr132NVAPB55zpdC4nSX+
 DTJRsxPz7QiZlkoln8ffCe0u/BY5nJIQ/yrg3VqHnaZx3QeqbiomYtlcGEKiSAu1rkYgqqkRp+iJ
 0yWEKej9CxhpOWHLLCQZjmCvUZyHZUK0Abr8SaXg7blsh+sxDEfyA6nAplzbuUBVgKJfj2P4hOaM
 4ZNKs5UAy6a4SYG4QmOhFelbMrwmgrDT48F9QpPSbAQariebhGI48jAHobXV08huR85mm/SgdR7i
 6izqMMmRe2cPvpc10tajNnGFXoA0SlNLqGCyLCgVRODvBSPKIuoOXb8PekP9ztX8N1erSFsSaKDM
 b15Ck03w+nMbHRSg12OSAEHyDPWaARB/U5Igr0I9SQSOpz+4Y7HHdxKZinlEpvVDXWOBSCxYhEeT
 1oj+op1G2GpaMJqmL1d/TBO8uTa/5x/qy4pkB5hQ6nsDvccjqgmDvD9Wh1JtlA2C2gLYLnryxRe0
 rtWOBFlupsumddn1vjrcg+U55IE7WyBl+BpLY+3NgjjaJe4sD+ydJGurGKP2DYNuPEt/1vWTYflu
 i02Cdn863QtcfzyVfo1+plACB6kDPc+ofxpu9Rb8+LGvqA6bAQHHDAcYek2nDW4ig3yUxQ5Rfosb
 nW+y0LGbYE6iXzvtaYweXPGM2dTl3QCYaxBp/L42XX0wN6oBkuhcUlGIkJ3Xe9QqglMmbGDjQ1hj
 YkTYlRR9cGxWx4L2HmQMwO3Wwy7taUXuwvC58nQF+R/IYqHh4q0wp3umZdpUBw5D39h1kYrO+Io5
 BuU9l2lk7voIR0uCxrGC/odLIwOyYggzVqHiDVVE
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

On Fri, 25 Dec 2026 07:32:07 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.

This is a review of v1. v2 is on the list:
https://lore.kernel.org/linux-can/20261224205231.1118914-1-benjamin.aregger@kognetwork.ch/

> This is a pre-existing issue and was not introduced by this patch, but should
> the can_gw_hops and can_skb_uid resets in drivers/net/can/vxcan.c:vxcan_xmit()
> also depend on a namespace change?
[...]
> Would a frame first seen on vcan0 then be forwarded indefinitely, even with
> max_hops=1?

Yes, until an end of the pair goes down. I asked about this loop in the
v1 cover letter, Oliver Hartkopp confirmed it, and v2 resets the hop
counter only when the frame enters another namespace. With these two
jobs the second one now handles the frame max_hops - 1 times and then
deletes it, which the selftest of v2 checks. The skb UID still starts
afresh on every crossing, as it is not part of the loop protection.

> Can this assignment in drivers/net/can/vxcan.c:vxcan_xmit() let a frame
> circulate forever in a ring built from two cross-namespace vxcan pairs?
[...]
> Before this patch, can_iif still held the ifindex of a0 at the last step, so
> job b0->a0 returned and the frame stopped after one round.

Yes. I ran this ring: without the patch the frame stops when it comes
back to a0, with it the frame circulates. It is the same in v2, as it
comes from setting can_iif. The commit message of v2 says so, and v3
keeps it.

Without the patch the stale index stops the ring for a frame that a
socket sent on a0 or b1, the interfaces the two jobs route to. With a
job from a bus in front (bus0 -> a0 in A) the frame circulated without
the patch as well in my test, as the hop counter starts afresh in each
namespace. Such a ring takes jobs in both namespaces, and can-gw only
accepts a job from a process with CAP_NET_ADMIN in the initial user
namespace.

So for v3 I plan to document this and not to add a new check: the
incoming interface, and with it the check that CGW_FLAGS_CAN_IIF_TX_OK
turns off, is only valid within one network namespace, and routing
loops across namespaces are not detected.

> Should this read of peer->ifindex in drivers/net/can/vxcan.c:vxcan_xmit() use
> READ_ONCE()?

Yes. v2 uses READ_ONCE() and dev_net_rcu(), as in the patch that Oliver
proposed.

> This isn't a functional bug, but does the kernel-doc for struct can_skb_ext in
> include/net/can.h need an update to match this assignment in vxcan_xmit()?

It does, and v2 missed it. For v3 I plan a separate patch with the
documentation named above. There the line becomes "ifindex of the first
interface the CAN frame appeared on since it last entered the current
network namespace". "In the current network namespace" alone would be
wrong for a frame that comes back over a second pair: in that namespace
it first appeared on another interface.

Benjamin
