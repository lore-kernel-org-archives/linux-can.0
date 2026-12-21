Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874111;
	b=jMSzNW+oQE0fa+IxBh2Q7wgC1+8ko3H2Q+WwuYU+YNgAuD8q8KBR7tzOnAoY6Em5HWW/
	 bpp505XQ7SR/1EBo4ClmEP5gSFSV4NxrhX0JghhLB7j84VidFgdHbVyAC8v+DZuvtIetJ
	 lKFwEr6S6XbtPE51fGR74RPUKVynULTxBlJggZznBceyLucHANEjfJS9Zi8M2vrljHLo1
	 omcPNKf5pmB4PP5CJ1SobEMJ3ubA43sLJC0e3vHKWfvJslLuTAGPxPFTy0N2hJfZI6VNR
	 HIjq1b9JRqtLVZd6tsYytaPrqBhQ/KXPTB2hYqu3l88YNzRh8+savsRPDCwROvHDQwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hRwAEm/kENWpmrFNST6rkTFtm0SXAySUUZkKCWEMMLg=;
	b=cQdxBPyyuOBEs1c+g0meitLuji96q/+u7Wgj4f6jXhFgla1bIAgWVoUWAYsJ5CODh88F
	 usRzbefFRnRNjq0mqD13mvAiDJUyBtTmNzaRYjFL+eLmYl/JJvGEinAy5tbjYH6aetiHa
	 ehY1d9EFPrtFFHLY8R1teQtxMSMCQ9ek0O2K/nzhZD1H05H+KjD8/hUXi3LhxboWh5ygL
	 3GpavICTIR7xMx4TZaURx5ARBf/BqiARRYdWOdKyAyUVCRJcvUHf/qYvB4M0YhnFGjySW
	 Eljll5rvTHwULy44wkntBxE1Eg0rHCd4EHgWlguC5ub4IbT4//7+IPU5Gl5SazoXfEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJKaWHGB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5F960A44FF
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 17:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJKaWHGB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A52011F000DB;
	Mon, 21 Dec 2026 17:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874110;
	bh=hRwAEm/kENWpmrFNST6rkTFtm0SXAySUUZkKCWEMMLg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AJKaWHGB7UU9e0w/lvHO2dfzAICeJ3oCs53LRWLuRW7PhsflblStG0AIuyEZqrKtK
	 GnfKEvHkC5rXM6R1gwwoqdq7/3rX1BkAXGOow3h+CGZ+vW+x9WtUhlIh8dA9WTOzlI
	 EZLBrn0GeE8leKM13qfc+AQTSPwxm0QfGKxbpWqxX4nzLjlSqYeOF3Ta/b+Js5JIQZ
	 4vvG9Mw1ZhJ6JEmuDT3Hq4HaKaoSLwUtJxxjYul/7I2UpREhUk/KDrZnFR8+Ce96S/
	 ucPSKVnLXDglTNSzyGiwgdYFkwSPetvZllaAG4zB1e4bm5hF/kTRxMFQqI0cfE/5sQ
	 6G++OjaXmv2/A==
Message-ID: <sashiko-outbox-282058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v5 3/3] can: add can diag interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Filippo Storniolo" <fstornio@redhat.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261221-feat-can-diag-v5-3-b5d268f42cfd@redhat.com>
References: <20261221-feat-can-diag-v5-0-b5d268f42cfd@redhat.com>
 <20261221-feat-can-diag-v5-3-b5d268f42cfd@redhat.com>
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
Date: Mon, 21 Dec 2026 17:28:30 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] can: diag: 64-bit cdiag_ino in can_diag_msg violates 4-byte
  Netlink alignment
- [High] can: diag: can_diag_dump() holds sklist_lock across j1939
  lock_sock()
- [Medium] can: diag: unvalidated pad16 and cdiag_cookie in
  can_diag_handler_dump()
- [Low] can: diag: quadratic net->can.sklist rescan under sklist_lock
--

commit 7f31e039c1448ffe23d9b14cf6fc1dbbe24fb60d
Author: Filippo Storniolo <fstornio@redhat.com>

can: add can diag interface

This commit adds a SOCK_DIAG netlink interface (can_diag) and its uAPI
header <linux/can/diag.h> so userspace tools such as ss(8) can list open
AF_CAN sockets.

> diff --git a/include/uapi/linux/can/diag.h b/include/uapi/linux/can/diag.h
> new file mode 100644
> index 0000000000000..fc906d30f4565
> --- /dev/null
> +++ b/include/uapi/linux/can/diag.h
> @@ -0,0 +1,50 @@

[ ... ]

> +/* Response */
> +struct can_diag_msg {
> +	__u8	cdiag_family;	/* AF_CAN */
> +	__u8	cdiag_state;
> +	__u8	cdiag_protocol;
> +	__u8	pad8;
> +	__u16	cdiag_type;
> +	__u16	pad16;
> +	__u32	cdiag_cookie[2];
> +	__s32	cdiag_ifindex;
> +	__u32	pad32;
> +	__u64	cdiag_ino;
> +};

[Severity: High]
Can embedding __u64 cdiag_ino directly in struct can_diag_msg cause
unaligned 64-bit accesses?

Netlink messages are only guaranteed 4-byte alignment (NLMSG_ALIGNTO is 4).
In a multi-part dump, a CAN_J1939 message emits CAN_DIAG_J1939_NAME without
CAN_DIAG_PAD when CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS is set, making the
message 76 bytes (4 mod 8) and misaligning the next struct can_diag_msg.

On strict-alignment 64-bit architectures, netlink_dump() can also trim the
skb to a 4-mod-8 max_recvmsg_len and trap on rep->cdiag_ino =3D sk_ino in
sk_diag_fill().  Because this layout becomes permanent uAPI, carrying the
64-bit inode via nla_put_u64_64bit() with CAN_DIAG_PAD would avoid this.

[ ... ]

> diff --git a/net/can/diag.c b/net/can/diag.c
> new file mode 100644
> index 0000000000000..9cdbd7863efe9
> --- /dev/null
> +++ b/net/can/diag.c
> @@ -0,0 +1,206 @@

[ ... ]

> +static int can_diag_dump(struct sk_buff *skb, struct netlink_callback *c=
b)
> +{
> +	int num =3D 0, s_num =3D cb->args[0];
> +	struct can_diag_req *req;
> +	struct net *net;
> +	struct sock *sk;
> +
> +	net =3D sock_net(skb->sk);
> +	req =3D nlmsg_data(cb->nlh);
> +
> +	lock_can_diag_mutex(net);
> +	sk_for_each(sk, &net->can.sklist) {
> +		if (num < s_num)
> +			goto next;

[Severity: Low]
Will rescanning net->can.sklist from the head on every dump chunk scale
poorly when many CAN sockets are open?

Skipping s_num entries linearly on each netlink chunk turns a multi-chunk
dump into O(N^2) list traversal while holding net->can.sklist_lock
exclusively, delaying concurrent can_create() and socket release calls.

> +
> +		if (sk_diag_fill(sk, skb, req,
> +				 sk_user_ns(NETLINK_CB(cb->skb).sk),
> +				 NETLINK_CB(cb->skb).portid,
> +				 cb->nlh->nlmsg_seq, NLM_F_MULTI,
> +				 sock_i_ino(sk)) < 0)
> +			goto done;

[Severity: High]
Can holding net->can.sklist_lock across sk_diag_fill() stall all CAN
socket creation and teardown in the namespace?

sk_diag_fill() calls kernel_getsockname(), which for CAN_J1939 enters
j1939_sk_getname() and takes lock_sock(sk).  j1939_sk_sendmsg() holds
lock_sock(sk) across j1939_sk_send_loop() -> sock_wait_for_wmem(), where
it can sleep up to sk->sk_sndtimeo waiting for send buffer space.

While can_diag_dump() sleeps in TASK_UNINTERRUPTIBLE on lock_sock(sk)
with net->can.sklist_lock held, every CAN socket() or close() and netns
teardown in that namespace hangs unkillably.  An unprivileged local user
can trigger this whenever a J1939 socket blocks on send.

[ ... ]

> +static int can_diag_handler_dump(struct sk_buff *skb, struct nlmsghdr *h)
> +{
> +	int hdrlen =3D sizeof(struct can_diag_req);
> +	struct net *net =3D sock_net(skb->sk);
> +	struct netlink_dump_control c =3D {
> +		.dump =3D can_diag_dump
> +	};
> +	struct can_diag_req *req;
> +
> +	if (nlmsg_len(h) < hdrlen)
> +		return -EINVAL;
> +
> +	req =3D nlmsg_data(h);
> +	if (req->sdiag_protocol ||
> +	    req->cdiag_states ||
> +	    (req->cdiag_show & ~CDIAG_SHOW_MASK) ||
> +	    !(h->nlmsg_flags & NLM_F_DUMP))
> +		return -EOPNOTSUPP;

[Severity: Medium]
Should can_diag_handler_dump() also reject non-zero req->pad16 and
unhandled req->cdiag_cookie values?

Silently ignoring arbitrary values in pad16 or a requested socket cookie
in cdiag_cookie means existing userspace could leave garbage there,
preventing future kernels from repurposing pad16 or adding cookie
filtering without breaking uAPI compatibility.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-feat-can-d=
iag-v5-0-b5d268f42cfd@redhat.com?part=3D3
