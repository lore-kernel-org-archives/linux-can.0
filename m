Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873865;
	b=r9jGMT5l3ykkew4Ulb5Zrt6cw1mHEW+t4sSXc7ly2FhDfLcYev3OVFWkZs2WOIwnBy13
	 ClOX23kvKlHcrAkSGe5QcHkim6rhpoAl3ygT58irjZXt+ejVPKqNPcSfopf006muFyJuy
	 lP6BmOZY8vvGfaJnCiv8gQoamUguVZqkLzG3GsNqMbbG4CUJTJlbFmp7MZhzoMN4Q2smo
	 NQG2IbuP5Yp2cNW39fFRdPW4gPhW/rWKo20YEcItJMxpkpkLThD+606V3MR7hJr5PUBz0
	 AZbIDZjoX+st4I5buFpildES3Gz6CoHAKGt1tOSk9qNFiaALQW9wl0iEXziccG3+Nbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YD/8F/QClTw0Xd7WRyq2EEyhRPCCD0t4hTfPTtRzs/k=;
	b=KZHq6o5fZ8gAkGSOL9y9N0QvWNZA28tMZFB026EikzznerZugADfj0TA5QTZiKsUrOKY
	 v2yILc+M9xFBxPtaXLXhh+Q88dccIB84Yn/j75WcrQbCZJi+gL0ZhiMNdwefSOcSvUVvA
	 84hquBfEIRwjKFSEW7M6klxRTv5YfKwqH+N4wAzcZAPYIBFKZ+m6ElxwX9NmxKmMXX3yq
	 wYA4MzYzE/TS70NO/qnOl9kMJPpNwqC0njDEdU926CjnppSfhU7mMGf12DNY/bWtdWgWM
	 emf7tQCs4nk1NKI+WzaXpi6+oVU/tfFYagx72AdPgS4wx/l9GfmWdh1DvviM6iA4wOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXsxnydg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6CC60730ED
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 17:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXsxnydg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1851F000E7;
	Mon, 21 Dec 2026 17:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873865;
	bh=YD/8F/QClTw0Xd7WRyq2EEyhRPCCD0t4hTfPTtRzs/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nXsxnydgHSOslRwneIEszhxg5QJcIrDHVdDwq4vw6ECgoMD3Jb3/b3HfSOBVzIAdb
	 twDDLjXvElrCL4ea4jMSz1NnhSanHaOZ5O6mx7xHVmwgJgVf5lCigT0rHB7hF5tL62
	 2heMRODrc7v3xfPDv7XBtNHpXJJ3queq506NFSaRYEHOLhyZPnv/Ns31rkIWGE2nN+
	 De2dl1wu6i66EXXSW10PLeLK/eszpJZVBxP5kZhEwEbzOnopQPG4OYslLg6QlvMgF7
	 0VpCB9fPTQXgKBL6FPjcVaraZMWY5RyLs0seK/E9fcEchjJ6rmtuLxDejIwVR1MUAZ
	 968fxUNdO+VHg==
Message-ID: <sashiko-outbox-282038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v5 2/3] can: store socket pointers in struct
 netns_can
Reply-To: sashiko-reviews@lists.linux.dev
To: "Filippo Storniolo" <fstornio@redhat.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261221-feat-can-diag-v5-2-b5d268f42cfd@redhat.com>
References: <20261221-feat-can-diag-v5-0-b5d268f42cfd@redhat.com>
 <20261221-feat-can-diag-v5-2-b5d268f42cfd@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 17:24:24 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] can: undisclosed CONTEXT_ANALYSIS :=3D y breaks
  j1939/transport.c Clang builds
- [Low] can: missing linux/mutex.h include in include/net/netns/can.h
- [Low] can: redundant exported
  lock_can_diag_mutex()/unlock_can_diag_mutex() wrappers
- [Low] can: missing mutex_destroy() on can_pernet_init() error unwind
  paths
- [Low] can: unused export of can_add_sock_sklist() and undocumented
  sklist contract
--

commit 59c5baec469f22ea64653de16808dcde72c6bd98
Author: Filippo Storniolo <fstornio@redhat.com>

can: store socket pointers in struct netns_can

This commit adds a mutex-protected socket list to struct netns_can,
inserts AF_CAN sockets on creation in can_create(), and removes them in
each CAN protocol's release handler under CONFIG_CAN_DIAG.

> diff --git a/include/net/netns/can.h b/include/net/netns/can.h
> index 54f23681e0d45..691dcb808b3a2 100644
> --- a/include/net/netns/can.h
> +++ b/include/net/netns/can.h
> @@ -36,6 +36,12 @@ struct netns_can {
> =20
>  	/* CAN GW per-net gateway jobs */
>  	struct hlist_head cgw_list;
> +
> +#if IS_ENABLED(CONFIG_CAN_DIAG)
> +	/* CAN diag support */
> +	struct mutex sklist_lock;
> +	struct hlist_head sklist __guarded_by(&sklist_lock);
> +#endif
>  };
> =20
>  #endif /* __NETNS_CAN_H__ */

[Severity: Low]
Should include/net/netns/can.h include linux/mutex.h (or
linux/mutex_types.h) for the new struct mutex field?

Right now the header only includes linux/spinlock.h and linux/timer.h,
so it is no longer self-contained under CONFIG_CAN_DIAG and only compiles
because include/net/net_namespace.h happens to include net/netns/packet.h
first.

[ ... ]

> diff --git a/net/can/af_can.c b/net/can/af_can.c
> index 5fec3200e5611..7e9ba2072a7e5 100644
> --- a/net/can/af_can.c
> +++ b/net/can/af_can.c
> @@ -111,6 +111,46 @@ static inline void can_put_proto(const struct can_pr=
oto *cp)
>  	module_put(cp->prot->owner);
>  }
> =20
> +#if IS_ENABLED(CONFIG_CAN_DIAG)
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

[Severity: Low]
Are lock_can_diag_mutex() and unlock_can_diag_mutex() needed as exported
wrappers?

net->can.sklist_lock is already a public field of struct netns_can, is
exposed directly in the __acquires()/__releases() annotations in
include/linux/can/core.h, and is locked directly via scoped_guard() in
can_pernet_exit().  Using mutex_lock()/scoped_guard() directly on
&net->can.sklist_lock (as net/packet/diag.c does for
net->packet.sklist_lock) avoids two unnecessary exported symbols and
names that break the can_* prefix convention in include/linux/can/core.h.

> +void can_add_sock_sklist(struct sock *sk)
> +{
> +	struct net *net;
> +
> +	net =3D sock_net(sk);
> +
> +	lock_can_diag_mutex(net);
> +	sk_add_node(sk, &net->can.sklist);
> +	unlock_can_diag_mutex(net);
> +}
> +EXPORT_SYMBOL(can_add_sock_sklist);

[Severity: Low]
Can can_add_sock_sklist() be made static to net/can/af_can.c instead of
being declared in include/linux/can/core.h and exported?

can_create() is its only caller and inserts every socket created for any
protocol registered via can_proto_register(), so no protocol module can
safely call it without double-inserting sk into net->can.sklist and
leaking a sock_hold() reference.

Also, because can_create() now takes a socket reference via sk_add_node()
while relying on each protocol's release callback to call
can_remove_sock_sklist(), this mandatory teardown requirement and the
locking/reference-count expectations of the exported diag helpers should
be documented on struct can_proto, can_proto_register(), or
include/linux/can/core.h.

[ ... ]

> @@ -830,6 +872,11 @@ EXPORT_SYMBOL(can_proto_unregister);
> =20
>  static int can_pernet_init(struct net *net)
>  {
> +#if IS_ENABLED(CONFIG_CAN_DIAG)
> +	scoped_guard(mutex_init, &net->can.sklist_lock)
> +		INIT_HLIST_HEAD(&net->can.sklist);
> +#endif
> +
>  	spin_lock_init(&net->can.rcvlists_lock);
>  	net->can.rx_alldev_list =3D kzalloc_obj(*net->can.rx_alldev_list,
>  					      GFP_KERNEL_ACCOUNT);

[Severity: Low]
Does the error unwind path in can_pernet_init() leave
net->can.sklist_lock without a matching mutex_destroy()?

When one of the kzalloc_obj() calls fails, ops_init() does not invoke
can_pernet_exit(), so net->can.sklist_lock is never passed to
mutex_destroy() unlike normal teardown.  Moving the sklist_lock
initialization after the allocations succeed (or calling mutex_destroy()
under the out label) would keep initialization and cleanup symmetric.

[ ... ]

> diff --git a/net/can/j1939/Makefile b/net/can/j1939/Makefile
> index 19181bdae1736..113595c257309 100644
> --- a/net/can/j1939/Makefile
> +++ b/net/can/j1939/Makefile
> @@ -1,5 +1,7 @@
>  # SPDX-License-Identifier: GPL-2.0
> =20
> +CONTEXT_ANALYSIS :=3D y
> +
>  obj-$(CONFIG_CAN_J1939) +=3D can-j1939.o
> =20
>  can-j1939-objs :=3D \

[Severity: Medium]
Does enabling CONTEXT_ANALYSIS :=3D y here break Clang builds of
net/can/j1939/transport.c under CONFIG_WARN_CONTEXT_ANALYSIS=3Dy and
CONFIG_WERROR=3Dy?

Clang context analysis does not infer locks acquired or released by
inline functions, and net/can/j1939/transport.c defines unannotated
inline lock wrappers:

net/can/j1939/transport.c:
static inline void j1939_session_list_lock(struct j1939_priv *priv)
{
	spin_lock_bh(&priv->active_session_list_lock);
}

static inline void j1939_session_list_unlock(struct j1939_priv *priv)
{
	spin_unlock_bh(&priv->active_session_list_lock);
}

With CONTEXT_ANALYSIS :=3D y enabled, compiling transport.c triggers
-Wthread-safety-analysis warnings on these wrappers (failing builds with
CONFIG_WERROR=3Dy).  Enabling CONTEXT_ANALYSIS :=3D y in net/can/Makefile a=
nd
net/can/j1939/Makefile is also not mentioned in the commit message; those
wrappers need __acquires()/__releases() annotations before turning it on,
and the opt-in should be documented or split into its own commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-feat-can-d=
iag-v5-0-b5d268f42cfd@redhat.com?part=3D2
