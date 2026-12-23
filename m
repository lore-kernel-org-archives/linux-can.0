Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009052;
	b=wL38MD9Qeasq2XPRignr9zRgJGw/D7kPuzNfHvugPMD8dEpJ0gNkf1XQG9/5phqMPP8y
	 aQq0EI+jFl4O8odmNM6gIUKYOpMpC7nFWAkzhUlKLu9ZyyMZHSAzq7uwJLm1VURhFsYPo
	 kolnOKXU/rcMYxu4cWwv8nBVWeBPSL6OR8EwipXUMZXxzz3v+Eez6hkN2cuSvwf0czct1
	 zOBbmj131s4KwlGXuEdfgdi5lzfoO5xjaQOOu6iZgAxkaDOh751lSKVSLM2nCisfaGRT6
	 /PzMNhZjt0ojA6+6RGflPZ2XNGo+LULdgYeOUhuYH5I9qgEJhn3K5s4YzKBUksA5lWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009052;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SCD9BVdy/32PYy8XbsiBC7K2C6pFkRSyERQJzsEHkuU=;
	b=XL1a7MjvfGxSoikNacLj56vLYtoflp5QvNuaphru+nhGBdKcYzgb/jOkQZ+p+D18FHH1
	 VYPLfntb5BlACuBWDu+KoH8M/Qes/Zwr6HzyhL+rvvoO2VP5BQ6x21BVtTTLYlsRiW8hU
	 hiWv9XcNP2vq+BtQm8CeRJN9gkg878CgGnCmc3OrXOZkpdSDkyGrp6ZvtpgRBGwsLdpFg
	 YU41tftMeIe+kJug8zU85YTR9SeIE2D4QTG2cFriY4u7HqKtw9L97Ya7wlHohr5btoRDC
	 fiVgMgkpa05Gh24qKjKcua0yGWT3kdhlmtcKGUpgALUP2RMYsQ25w5zigQ1lKaAXiTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZR39RDD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3156606A31A
	for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 06:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZR39RDD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFBFE1F000D9;
	Wed, 23 Dec 2026 06:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798009052;
	bh=SCD9BVdy/32PYy8XbsiBC7K2C6pFkRSyERQJzsEHkuU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gZR39RDDuwFt3yvZd+BGuze306eBj9wAymiapRzkgf0MMphzLNroXnn97fEuyB/A7
	 5ms/TEz62Nxn9tCg9WvUCiubZlYXUDIE1c9fqSKqnIOhqr4iO2+vk5j34UIaFiQTCj
	 7G7ms2ebxaWua13Ik1lfOqMfMm1DodmCbl4vchx68dAnT+i7XKKR5ArEq8EIUNFDwF
	 5FNI1sj9bvN+btV6J8fHJQ3SysagCdvBMzX8F0lrj7kYa4g0vxr040vgWExAdd8rR8
	 rjU/HRxmZy9a8XAtlLbjuXgU/R01LZXwna1yS1zeLabV9wJicAm9Kdzy/QR4OVczD+
	 aiRmaf3t34T0Q==
Subject: Re: [PATCH can-next v5 3/3] can: add can diag interface
From: netdev-bot+sashiko@kernel.org
To: fstornio@redhat.com
Cc: socketcan@hartkopp.net, mkl@pengutronix.de, robin@protonic.nl,
 o.rempel@pengutronix.de, kernel@pengutronix.de, urs.thuermann@volkswagen.de,
 pabeni@redhat.com, horms@kernel.org, linux-can@vger.kernel.org,
 dcaratti@redhat.com, kuba@kernel.org
Date: Wed, 23 Dec 2026 06:57:31 +0000
Message-ID: <179800905143.3130.2842449293381410825@kernel.org>
In-Reply-To: <20261221-feat-can-diag-v5-3-b5d268f42cfd@redhat.com>
References: <20261221-feat-can-diag-v5-3-b5d268f42cfd@redhat.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] can_diag_dump() (net/can/diag.c) holds the per-netns mutex
  net->can.sklist_lock (via lock_can_diag_mutex()) for its whole walk of…
- [High] can: diag: 64-bit cdiag_ino in can_diag_msg violates 4-byte
  Netlink alignment
- [Medium] can_diag_dump() (net/can/diag.c) resumes a multi-part dump by
  position.
- [Low] The new UAPI request struct can_diag_req
  (include/uapi/linux/can/diag.h) has `pad16` and `cdiag_cookie[2]`…
- [Low] sk_diag_fill() (net/can/diag.c:53) fills the UAPI response field
  can_diag_msg.cdiag_state from sk->sk_state.
- [Low] CAN_BCM sets `.getname = sock_no_getname` (net/can/bcm.c:2167),
  which returns -EOPNOTSUPP.
- [Low] The commit message for "can: add can diag interface" does not
  describe the netlink attributes it makes UAPI (CAN_DIAG_UID,…

--

can: add can diag interface

This adds a sock_diag handler for AF_CAN (the can-diag module) so ss(8)
can list open CAN sockets. The new UAPI header <linux/can/diag.h> defines
the request and response structs, plus netlink attributes for the UID,
the ISO-TP ids and J1939 addressing. Sockets are walked on a per-netns
list protected by net->can.sklist_lock.

> The userspace ABI is defined in <linux/can/diag.h> and includes
> netlink request and response structs.  The request queries open
> can sockets and the response contains socket information fields
> including the interface index for bound sockets, inode number,
> transport protocol etc.
>
> Support can be added later by extending can_diag_dump().

[Severity: Low]
The commit message does not describe the netlink attributes that become
UAPI here (CAN_DIAG_UID, CAN_DIAG_ISOTP_TX_ID/RX_ID,
CAN_DIAG_J1939_NAME/PGN/ADDR, CAN_DIAG_PAD), or say when each one is
emitted.

CAN_DIAG_UID is gated by CDIAG_SHOW_UID. The ISO-TP and J1939 attributes
are always emitted from sk_diag_fill() and have no cdiag_show bit. Could
the commit message describe these attributes and explain why they are
handled differently?

Also, what support does "Support can be added later by extending
can_diag_dump()" refer to? The per-protocol attributes are filled in
sk_diag_fill(). The sdiag_protocol and cdiag_states filters are rejected
in can_diag_handler_dump(), not in can_diag_dump().

> diff --git a/include/uapi/linux/can/diag.h b/include/uapi/linux/can/diag.h
> new file mode 100644
> index 0000000000000..fc906d30f4565
> --- /dev/null
> +++ b/include/uapi/linux/can/diag.h
> @@ -0,0 +1,50 @@

[ ... ]

> +/* Request */
> +struct can_diag_req {
> +	__u8	sdiag_family;	/* must be AF_CAN */
> +	__u8	sdiag_protocol; /* for future filtering of transport protocols */
> +	__u16	pad16;
> +	__u32	cdiag_states;
> +	__u32	cdiag_show;
> +	__u32	cdiag_cookie[2];
> +};

[Severity: High]
Can this 64-bit field end up at an address that is only 4-byte
aligned?

Netlink only guarantees NLMSG_ALIGNTO, which is 4 bytes, for each
message and for nlmsg_data(). cdiag_ino sits at offset 24 of the fixed
header. It is therefore only 8-byte aligned when the nlmsghdr happens
to start on an 8-byte boundary. sk_diag_fill() then does a plain
64-bit store through rep->cdiag_ino.

In a multi-part dump that alignment is lost after a J1939 socket. On
architectures with CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS,
nla_put_u64_64bit() emits no CAN_DIAG_PAD. A J1939 message is then
16 + 32 + 12 (CAN_DIAG_J1939_NAME) + 8 (PGN) + 8 (ADDR) = 76 bytes.
The next message in the same skb starts at 4 mod 8, so its cdiag_ino
is misaligned.

The kernel side trips UBSAN alignment checks. A user space ss(8) that
casts NLMSG_DATA() to struct can_diag_msg * also reads a misaligned
__u64.

On strict-alignment architectures the CAN_DIAG_PAD padding keeps the
J1939 case aligned. However, netlink_dump() trims the dump skb with
skb_reserve(skb, skb_tailroom(skb) - alloc_size), and alloc_size can
come from the recvmsg() length the user passed. A length that is
4 mod 8 and larger than NLMSG_GOODSIZE leaves nlmsg_data() at 4 mod 8.
The store to cdiag_ino then becomes an unaligned 64-bit access. Any
future attribute whose aligned size is 4 mod 8 would cause the same
problem.

The other sock_diag families (unix_diag_msg, packet_diag_msg,
xdp_diag_msg, vsock_diag_msg) use only 32-bit fields in their fixed
headers. With the __u64, struct can_diag_msg also has 8-byte alignment
on 64-bit but only 4-byte alignment on i386.

This layout becomes UAPI and cannot be changed after release. Could
cdiag_ino be split into two __u32 halves like cdiag_cookie[]? The
other option is to move it to its own attribute, emitted with
nla_put_u64_64bit() and CAN_DIAG_PAD.

[Severity: Low]
Should pad16 and cdiag_cookie[] be rejected when they are non-zero?

can_diag_handler_dump() rejects the other unused fields:

	if (req->sdiag_protocol ||
	    req->cdiag_states ||
	    (req->cdiag_show & ~CDIAG_SHOW_MASK) ||
	    !(h->nlmsg_flags & NLM_F_DUMP))
		return -EOPNOTSUPP;

However, it accepts any value in pad16 and cdiag_cookie[], and
sk_diag_fill() only reads cdiag_show from the request.

Once this is released, user space can put arbitrary values in these two
fields. Giving them a meaning later (flags in pad16, or a cookie filter)
would then change behaviour for existing callers. The commit message
also does not say that these fields are reserved.

[ ... ]

> diff --git a/net/can/diag.c b/net/can/diag.c
> new file mode 100644
> index 0000000000000..9cdbd7863efe9
> --- /dev/null
> +++ b/net/can/diag.c
> @@ -0,0 +1,206 @@

[ ... ]

> +static int sk_diag_fill(struct sock *sk, struct sk_buff *skb,
> +			struct can_diag_req *req, /* will be used for filtering */
> +			struct user_namespace *user_ns,
> +			u32 portid, u32 seq, u32 flags, u64 sk_ino)
> +{

[ ... ]

> +	rep->cdiag_family = AF_CAN;
> +	rep->cdiag_type = sk->sk_type;
> +	rep->cdiag_ino = sk_ino;
> +	rep->cdiag_protocol = sk->sk_protocol;
> +	rep->cdiag_state = READ_ONCE(sk->sk_state);

[Severity: Low]
Can cdiag_state ever hold anything other than TCP_CLOSE?

None of af_can, raw, bcm, isotp or j1939 writes sk->sk_state. The field
keeps the TCP_CLOSE value set by sock_init_data() in can_create(),
whether the socket is bound, connected or idle.

The real per-protocol state (j1939 jsk->state, the bcm/isotp bound
flags) is not exported. The UAPI header defines no CAN state values, and
the request-side cdiag_states must be zero.

Would an ss(8) built on this field show every CAN socket as closed?
Since the field becomes UAPI, giving it a real meaning later would
change what existing users see.

> +	sock_diag_save_cookie(sk, rep->cdiag_cookie);

[ ... ]

> +	err = kernel_getsockname(sk->sk_socket, (struct sockaddr *)&can_addr);
> +	if (err < 0) {
> +		/* Some protocols (e.g. CAN_BCM) do not implement kernel_getsockname().
> +		 * No error returned because the netlink message is still valid.
> +		 */
> +		if (err == -EOPNOTSUPP)
> +			goto exit_no_err;

[Severity: Low]
For CAN_BCM, bcm_ops uses sock_no_getname, so this path skips the
cdiag_ifindex assignment. cdiag_ifindex stays at 0 from the memset.

A BCM socket connected to can0 (bo->ifindex set in bcm_connect()) is
then reported with ifindex 0. For CAN_RAW, ifindex 0 means bound to all
interfaces.

Can user space tell "ifindex unknown" apart from "ifindex 0" here? The
commit message says the response includes "the interface index for
bound sockets", and it does not mention that BCM sockets are excluded.

> +
> +		goto cancel_nlmsg_err;
> +	}
> +
> +	rep->cdiag_ifindex = can_addr.can_ifindex;

[ ... ]

> +static int can_diag_dump(struct sk_buff *skb, struct netlink_callback *cb)
> +{
> +	int num = 0, s_num = cb->args[0];
> +	struct can_diag_req *req;
> +	struct net *net;
> +	struct sock *sk;
> +
> +	net = sock_net(skb->sk);
> +	req = nlmsg_data(cb->nlh);
> +
> +	lock_can_diag_mutex(net);
> +	sk_for_each(sk, &net->can.sklist) {
> +		if (num < s_num)
> +			goto next;
> +
> +		if (sk_diag_fill(sk, skb, req,
> +				 sk_user_ns(NETLINK_CB(cb->skb).sk),
> +				 NETLINK_CB(cb->skb).portid,
> +				 cb->nlh->nlmsg_seq, NLM_F_MULTI,
> +				 sock_i_ino(sk)) < 0)
> +			goto done;

[Severity: High]
Can this sleep on a J1939 socket lock for an unbounded time while
holding net->can.sklist_lock?

For each socket, sk_diag_fill() calls kernel_getsockname(). For
CAN_J1939 that ends up in:

net/can/j1939/socket.c:j1939_sk_getname() {
    ...
	lock_sock(sk);
    ...
}

j1939_sk_sendmsg() holds lock_sock() across j1939_sk_send_loop() ->
j1939_sk_alloc_skb() -> sock_alloc_send_skb(). Without MSG_DONTWAIT,
this can sleep in sock_wait_for_wmem() with the socket lock still held.
sk_sndtimeo is infinite by default.

__sock_diag_cmd() does no capability check for dumps, and can-diag is
autoloaded through MODULE_ALIAS_NET_PF_PROTO_TYPE. That allows this
sequence:

task A (unprivileged J1939 sender)
j1939_sk_sendmsg()
  lock_sock(sk)
  j1939_sk_send_loop()
    sock_alloc_send_skb()
      sock_wait_for_wmem()       <- sleeps with socket lock held

task B (any user, or ss)
can_diag_dump()
  lock_can_diag_mutex(net)
  sk_diag_fill()
    kernel_getsockname()
      j1939_sk_getname()
        lock_sock(sk)            <- waits for task A

task C
socket(AF_CAN) or close()
  can_add_sock_sklist() / can_remove_sock_sklist()
    lock_can_diag_mutex(net)     <- waits for task B, uninterruptible

Wouldn't every CAN socket create and release in the namespace then stall
in D state behind the dump? Before this patch, a slow J1939 sender only
blocked its own socket.

> +next:
> +		num++;
> +	}
> +done:
> +	unlock_can_diag_mutex(net);
> +	cb->args[0] = num;

[Severity: Medium]
Can this resume point skip or repeat sockets?

can_diag_dump() resumes by position through cb->args[0] and drops
sklist_lock between rounds. can_add_sock_sklist() inserts at the head
with sk_add_node(), and protocol release removes sockets from anywhere
in the list with sk_del_node_init().

If a socket is created between two recvmsg() rounds, every saved
position shifts by one. The last socket of the previous batch is then
sent again. If an already-dumped socket is closed, the first unsent
socket is skipped instead.

There is no generation counter, cb->seq or nl_dump_check_consistent()
here, so NLM_F_DUMP_INTR is never set. Should the dump set it so ss(8)
can tell that the listing was inconsistent?

> +
> +	return skb->len;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-feat-can-diag-v5-0-b5d268f42cfd%40redhat.com
