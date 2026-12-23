Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009051;
	b=36UYYVYFtFAfCHDo6VrDJjxL+Q9YcfMsqw3kxZtZ5PwLS+A5oxTP2/6XAAFQiSBkO3Xk
	 O00ADK20jR8p1GXGxgwufa4VBAowvefUoWjj+XI/gly93mlNL0g+WPDrdOc/wSD/7MR+F
	 lnoqvY9cTzJP/aSDzdH4qaVo+ryfhbEZ+nFMT69F7ch/7875yso4isGh27s/gEz2Ab8le
	 hBCHZV7lKF6Fj455JB4Fq+NtC3tR2M9g+CDqG3iB5g0IyuDeNbqjLxAqcqIwq/PeLS7pi
	 e32aaUFfA0kWcXssWzk55We+T3i8WwKUpd8JNXyHzoJIk3Jlse59/w9F03zH5xcj8pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009051;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FGkNQ+2zo3R/JODkBJJjxb9lPgW9RR3WNZismHl1ijY=;
	b=e3bvuUALA8iigAZJJfUS6ce8i5vpq1qllgX3FT8E4tbNOq3vGuA7mfWd+5BBKmyMB7hF
	 fnozFvPds04nLQLOKqrok7eW/yIVSB/ArzUAFEX7/hZMv59XFeQn+yOjrp8GL32oXW2/v
	 v78VrVMEzBO5+QtbisKXmY8aw0ofri3c238zWBsDfdr9UIu1dRXmA9vpcLSAfi0GsSkZT
	 1aj2OBsIoJEHpt1EpStwepSB8ylqy8X8HG2KhIheGYgBrd0i4nwrFmTfXDm3FEHizFu16
	 IDJ8ERHbJ86tS/ImlcCAxvGhll5CBLpSvPLjA2j/w/rOeIiftSP2xaN2UGrAZGWUR0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VebcHEx2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7962B606A31A
	for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 06:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VebcHEx2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8EA31F000D9;
	Wed, 23 Dec 2026 06:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798009051;
	bh=FGkNQ+2zo3R/JODkBJJjxb9lPgW9RR3WNZismHl1ijY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VebcHEx28/oDf7zfVyoDE8q0rx97M+RtS1O2HYTQGpM2X9ijZVBQVtstMvQhBEbk0
	 UJmVVEyx5M7XyFfubDtz0+tK8R3U2cwXCjTI+5E7oXZuoIuw0ixvPgW6d/bwMj+5Vj
	 uXTkVenndtLHn3STCPGCNG4ymVkRO1FikimMPm9ynXUMC7VaPFkyXUYda6x1ftoXW9
	 mEps5+Ob6h4kViCS7+ONuft4gkm9IeH+cIkF4GnNq4bL2NxhvZjTfoxBO+iWKt9nJg
	 lMnAx6D/qWWvVswX8KSX47SGo1yoz7amdwd2y1/Of2xurGsTcEv4BVN0W3thHlX1Hd
	 5/hEorwI0zW8w==
Subject:
 Re: [PATCH can-next v5 2/3] can: store socket pointers in struct netns_can
From: netdev-bot+sashiko@kernel.org
To: fstornio@redhat.com
Cc: socketcan@hartkopp.net, mkl@pengutronix.de, robin@protonic.nl,
 o.rempel@pengutronix.de, kernel@pengutronix.de, urs.thuermann@volkswagen.de,
 pabeni@redhat.com, horms@kernel.org, linux-can@vger.kernel.org,
 dcaratti@redhat.com, kuba@kernel.org
Date: Wed, 23 Dec 2026 06:57:30 +0000
Message-ID: <179800905023.3130.17818343134751681032@kernel.org>
In-Reply-To: <20261221-feat-can-diag-v5-2-b5d268f42cfd@redhat.com>
References: <20261221-feat-can-diag-v5-2-b5d268f42cfd@redhat.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch adds `CONTEXT_ANALYSIS := y` to both
  net/can/Makefile (line 6) and net/can/j1939/Makefile (line 3), and the…
- [Low] can: unused export of can_add_sock_sklist() and undocumented
  sklist contract
- [Low] can: missing linux/mutex.h include in include/net/netns/can.h

--

can: store socket pointers in struct netns_can

This commit adds a per-netns list of AF_CAN sockets, protected by a mutex,
so that a future CAN diag module can enumerate them. Sockets are added in
can_create() and removed in the raw, bcm, isotp and j1939 release
handlers when CONFIG_CAN_DIAG is enabled.

> diff --git a/net/can/Makefile b/net/can/Makefile
> index 58f2c31c1ef37..7116c8c7f331d 100644
> --- a/net/can/Makefile
> +++ b/net/can/Makefile
> @@ -3,6 +3,8 @@
>  #  Makefile for the Linux Controller Area Network core.
>  #
>  
> +CONTEXT_ANALYSIS := y
> +
>  obj-$(CONFIG_CAN)	+= can.o
>  can-y			:= af_can.o
>  can-$(CONFIG_PROC_FS)	+= proc.o

[ ... ]

> diff --git a/net/can/j1939/Makefile b/net/can/j1939/Makefile
> index 19181bdae1736..113595c257309 100644
> --- a/net/can/j1939/Makefile
> +++ b/net/can/j1939/Makefile
> @@ -1,5 +1,7 @@
>  # SPDX-License-Identifier: GPL-2.0
>  
> +CONTEXT_ANALYSIS := y
> +
>  obj-$(CONFIG_CAN_J1939) += can-j1939.o
>  
>  can-j1939-objs := \

[Severity: Medium]

Is it intended to turn on context analysis for all of net/can and
net/can/j1939 here? The commit message doesn't mention either Makefile
change.

These lines enable the analysis for raw.o, bcm.o, gw.o, isotp.o, proc.o
and every j1939 object. The new __guarded_by sklist is only used in
af_can.o.

For j1939 in particular, transport.c has lock wrappers with no
annotations:

net/can/j1939/transport.c:
static inline void j1939_session_list_lock(struct j1939_priv *priv)
{
	spin_lock_bh(&priv->active_session_list_lock);
}

static inline void j1939_session_list_unlock(struct j1939_priv *priv)
{
	spin_unlock_bh(&priv->active_session_list_lock);
}

Documentation/dev-tools/context-analysis.rst says the analysis does not
infer locks acquired or released by inline functions, and that explicit
annotations are needed.

Won't Clang then warn that the lock is still held at the end of
j1939_session_list_lock(), and that it is released while not held in
j1939_session_list_unlock()?

WARN_CONTEXT_ANALYSIS defaults to y for Clang 23 and newer. With
CAN_J1939 enabled, these would show up as new warnings, and as build
errors under CONFIG_WERROR.

j1939/socket.c only calls can_remove_sock_sklist(), which has no
annotations. Would a per-object opt-in such as
CONTEXT_ANALYSIS_af_can.o := y be enough for this patch?

The later "can: add can diag interface" patch in the series keeps both
Makefile lines and doesn't annotate the j1939 wrappers either.

[ ... ]

> diff --git a/net/can/af_can.c b/net/can/af_can.c
> --- a/net/can/af_can.c
> +++ b/net/can/af_can.c
> @@ -111,6 +111,46 @@ static inline void can_put_proto(const struct can_proto *cp)
>  	module_put(cp->prot->owner);
>  }
>  
> +#if IS_ENABLED(CONFIG_CAN_DIAG)

[Severity: Low]
This adds a struct mutex to struct netns_can. However,
include/net/netns/can.h only includes linux/spinlock.h and
linux/timer.h, and neither of them pulls in linux/mutex.h.

The build works today only because include/net/net_namespace.h
includes net/netns/packet.h before net/netns/can.h, and packet.h
includes linux/mutex.h. With CONFIG_CAN_DIAG enabled, including
netns/can.h on its own, or reordering the includes in
net_namespace.h, would fail because sklist_lock has an incomplete
type.

The sibling netns headers that embed a mutex, such as netns/packet.h,
netns/mctp.h and netns/smc.h, include linux/mutex.h explicitly. Could
you add linux/mutex.h (or linux/mutex_types.h) here too, so the header
stays self-contained?

> +void lock_can_diag_mutex(struct net *net)
> +	__acquires(&net->can.sklist_lock)
> +{
> +	mutex_lock(&net->can.sklist_lock);
> +}
> +EXPORT_SYMBOL(lock_can_diag_mutex);
> +
> +void unlock_can_diag_mutex(struct net *net)
> +	__releases(&net->can.sklist_lock)
> +{
> +	mutex_unlock(&net->can.sklist_lock);
> +}
> +EXPORT_SYMBOL(unlock_can_diag_mutex);
> +
> +void can_add_sock_sklist(struct sock *sk)
> +{
> +	struct net *net;
> +
> +	net = sock_net(sk);
> +
> +	lock_can_diag_mutex(net);
> +	sk_add_node(sk, &net->can.sklist);
> +	unlock_can_diag_mutex(net);
> +}
> +EXPORT_SYMBOL(can_add_sock_sklist);
> +
> +void can_remove_sock_sklist(struct sock *sk)
> +{
> +	struct net *net;
> +
> +	net = sock_net(sk);
> +
> +	lock_can_diag_mutex(net);
> +	sk_del_node_init(sk);
> +	unlock_can_diag_mutex(net);
> +}
> +EXPORT_SYMBOL(can_remove_sock_sklist);
> +#endif
> +
>  static int can_create(struct net *net, struct socket *sock, int protocol,
>  		      int kern)
>  {

[Severity: Low]
Is there a reason to export can_add_sock_sklist() and declare it in
include/linux/can/core.h? Its only caller in the tree is can_create()
in af_can.c.

can_create() already inserts every PF_CAN socket into
net->can.sklist, so no protocol module can validly call this a second
time. If one did, sk_add_node() would run on an sk_node that is already
hashed. That corrupts the list and leaks the sock_hold() reference.
Could this be made static in af_can.c and dropped from core.h?

The other direction needs documentation. After this patch, can_create()
takes an extra reference through sk_add_node() for every protocol
registered via can_proto_register(). Dropping that reference is left to
each protocol's release callback. raw, bcm, isotp and j1939 all call
can_remove_sock_sklist().

However, nothing in struct can_proto, the can_proto_register()
kernel-doc or core.h tells a new protocol it must do this. A protocol
that skips it would leave its socket on net->can.sklist with an
elevated refcount, and the socket would never be freed. The locking
expectations of the exported lock_can_diag_mutex() and
unlock_can_diag_mutex() helpers are not described either.

Could you document the release requirement next to
can_proto_register(), or is there a way to handle the removal
centrally in af_can so that protocols can't get it wrong?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-feat-can-diag-v5-0-b5d268f42cfd%40redhat.com
