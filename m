Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197457;
	b=pQg31x/s8x4PCLncWodbx0TxKIKppVROftj8q7OaQsiS2TeR7fAX4GHwjo6kU1SlWXU+
	 tKM5adR8ZZ80X0HErp4heL0INbSo7IHSQLTDEPHGCtcpIHL+UO+K55vQGTx2fCqJVLUvN
	 /pb5VoBu2KpCAyxveAUSjEanKaZB3g2ukLvb3226Y0ouBEtdz9DNyp/9ErUd6rSSlX4wd
	 WZ+C2cX/bELwmF5CQ63wAT0Dg2WvGqokFtSArtYBBXKvoTM+8A9+ptq+QOiygWQMIAECw
	 05YiAyWGnw1oc98ruG6JERwR2RNVdHfnrQe5X/1UkCmmYTrg1eLZDG5ZYlobzApANjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197457;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0MOV2XJs4R5f5dGihhvVQTEpi4bY0nHY+7KqGJLolwA=;
	b=3VKbPmb+aLjuob7NKZlY4gYTWpcTV6ODbRHJo85OGTpDXRIlJsPmnktL1vsSrpn3Xmht
	 HXmsjc232H8Y87FmVXGRJ9dppbh25yq7yKGoUT25pD4kBqT0kkD9guFXPuzEq1pcq6vEL
	 IbUhXeealxcCpMgkj3UG3xc63kIXmSByHEkaoz4ikKjmumeAKM4J6Pu4TimZtKLvBrL1T
	 VINhehvh2nNrfrRBAK8Hfo1WbR2i7iTZChrTxBw1JgxciGQUuqhQcdi0dU8uS8CPXeEHG
	 xs+8bdeIi14kr6gJnDN4Af0Z66yUCqf6r8+AE7oTRCTWPbuZymt8iGISmaLTwrWhcfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UjObkonc;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lchA5F10;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.22
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [85.215.255.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61284606A31A
	for <linux-can@vger.kernel.org>; Wed,  2 Dec 2026 07:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61284606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UjObkonc;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lchA5F10
ARC-Seal: i=1; a=rsa-sha256; t=1796197446; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=YBQPJGG5L4QMh4C+rpG4RapJ9uQHRG006ZvXzWJ+Jl6i0x6KeO1ATYIGY2VsV/E30a
    +DqD6GFLwjMqiHNs7pHr6QzYyRKUZ3kOnPGPb57NXWPwDGhCButijO2mnqZCXSxLSL7a
    FnBFgMf48EH/gPMZ5qUdmwVNLrJPd5DunCGwMa0sZOzJlyH2FXlGELM01OuiEbCAPWO8
    TXnJWo2iaw0KQci3B84eOpV9aUa98nMHSysJtofKqc31gUi52vgam7xkd1GJfEWPmDYR
    +Qp+sxR6LDOj6nm6i5JkKDnbBSlLnqlotIBSNhNZRe14bkvDl89jQLM4Cwf/TJAZ2ImS
    OS/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796197446;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=0MOV2XJs4R5f5dGihhvVQTEpi4bY0nHY+7KqGJLolwA=;
    b=kXEAvEtvYnwsVMDiF1Xzu2L94IRWQ0xloczGgXrLkORRQclReNbLS8exPr2fTZuHx9
    J+5W5+GhvXPX//7V9CRfPTIeQ2nOVk1fqs6jA/Nh5Zfw2w5rZahz09ruGauI6K+1QJvS
    SwjYveoZtS8ubgzpRakyHL/rM/ry0JjB4FXqLHyGyU+tWt/OGLRjnKdC2vqGy6mAVi/B
    gU36eBLHjfteidemlRQOBZ2HcGq62nw7uygSukIQul1XNaWgddyzqRTpNbmQQB7//1kx
    G82tIJIt+UpGYsQ8kDToDs5QC37YdAdl+gXdjCoejRj6/q/lROaXOCFweICJxUAtFLMd
    8ZFw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796197446;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=0MOV2XJs4R5f5dGihhvVQTEpi4bY0nHY+7KqGJLolwA=;
    b=UjObkoncZ+qfvbmKnEEmHKJpY72FdwbNB/Ffxgx2s+uK1DK75xRbCP0Tp/xOQGX4Oj
    W9j7w8Bw7vtNsTHl7b/fQ+KhHKI08lGnxhCSlw8VBXF9K6y2fWqPGvfRIwhmikfz/RwB
    oEvqYnr6DqkC72iR3wq02BeF0W+VFcZ0lH1vmUMMYofBLy3jNWQfcYwHDb641Irwks7X
    a6iZdHRXREJwRcSTzqesTxh5BjwP8aCOzNyxwauW/fyhd6ifrVcF0is9Due0Yt9YcBot
    p6qH6k5dYHzOCuSY1simpOVPaDUcPRso0ZTN7Rn+G87zo5cjkquxlbyWj9uFJ+WMx4fU
    XnjQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796197446;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=0MOV2XJs4R5f5dGihhvVQTEpi4bY0nHY+7KqGJLolwA=;
    b=lchA5F10HZW0qY6fjK0Rdz9MciQmaZyHdlS9tC1Cdrfgp4xESevGMBfT38YpGRmgvK
    mSSB7eLjOU9Vr9OfczDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tRkI16oOSW1Ti/f4Kp38="
Received: from [192.168.20.237]
    by smtp.strato.de (RZmta 55.6.3 SBL|AUTH)
    with ESMTPSA id Kfdf2a2B27i6J77
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Wed, 2 Dec 2026 08:44:06 +0100 (CET)
Message-ID: <c2bf625b-2713-400b-b1f4-f3391e39fd15@hartkopp.net>
Date: Wed, 2 Dec 2026 08:44:00 +0100
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH can-next v3 03/23] can: enable memcg accounting for user
 triggered allocations
To: netdev-bot+sashiko@kernel.org
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, kuba@kernel.org
References: <20261130-getsockopt-memcg-isotp-v3-3-21d72c15ad1d@hartkopp.net>
 <179618333256.3142.17369194225824791952@kernel.org>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <179618333256.3142.17369194225824791952@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 02.12.26 04:48, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] Two CAN allocations that a user can trigger are still not
>    charged to any memory cgroup after this patch, so the memcg bypass the…

Will answer this in v4 (again).

> - [Low] The commit message says the can-gw jobs 'are not changed', but
>    adding SLAB_ACCOUNT to the shared rcv_cache in can_init()…

Yes. And the can-gw jobs 'are not changed'. The rcv_cache in af_can.c is 
changed.

Btw. there is a v4 out with 3 commit message clarifications (no code 
changes):

https://lore.kernel.org/linux-can/20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net/

Best regards,
Oliver

And for the record:

pw-bot: cr


> 
> --
> 
> can: enable memcg accounting for user triggered allocations
> 
> This commit charges CAN allocations that unprivileged users can trigger to
> the memory cgroup of the allocating process. That covers socket structures,
> receivers, per-netns lists, bcm_op frames, raw and j1939 filters, the isotp
> TX buffer and j1939_priv. A few softirq-context and privileged allocations
> are left out on purpose, and the commit message gives the reasons.
> 
> Link: https://lore.kernel.org/linux-can/350df96b-5f69-490e-b39e-ed6e9bca4754@hartkopp.net/
> 
>> diff --git a/net/can/af_can.c b/net/can/af_can.c
>> index 0f3051a61aab5..6f958c2bb49d0 100644
>> --- a/net/can/af_can.c
>> +++ b/net/can/af_can.c
> 
> [ ... ]
> 
>> @@ -919,7 +921,7 @@ static __init int can_init(void)
>>   	pr_info("can: controller area network core\n");
>>   
>>   	rcv_cache = kmem_cache_create("can_receiver", sizeof(struct receiver),
>> -				      0, 0, NULL);
>> +				      0, SLAB_ACCOUNT, NULL);
> 
> [Severity: Low]
> 
> The commit message says the can-gw jobs "are not changed". Doesn't
> SLAB_ACCOUNT on the shared rcv_cache also charge the receivers that can-gw
> registers?
> 
> cgw_register_filter() in net/can/gw.c gets its receiver from
> can_rx_register(), and can_rx_register() allocates from rcv_cache:
> 
> static inline int cgw_register_filter(struct net *net, struct cgw_job *gwj)
> {
> 	return can_rx_register(net, gwj->src.dev, gwj->ccgw.filter.can_id,
> 			       gwj->ccgw.filter.can_mask, can_can_gw_rcv,
> 			       gwj, 0, NULL);
> }
> 
> So for each can-gw job created via RTM_NEWROUTE, the receiver is now
> charged to the memcg of the sending process. The cgw_job itself still comes
> from cgw_cache, which cgw_module_init() creates without SLAB_ACCOUNT:
> 
> 	cgw_cache = kmem_cache_create("can_gw", sizeof(struct cgw_job),
> 				      0, 0, NULL);
> 
> This isn't a functional bug. Could the commit message say that can-gw
> receivers are now accounted while the jobs are not, so that it matches the
> code?
> 
>>   	if (!rcv_cache)
>>   		return -ENOMEM;
>>   
> 
> [ ... ]
> 
>> diff --git a/net/can/isotp.c b/net/can/isotp.c
>> index 98a7e489ca3e5..3b83507a8c21b 100644
>> --- a/net/can/isotp.c
>> +++ b/net/can/isotp.c
>> @@ -609,7 +609,12 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
>>   	if (so->rx.len + ae + off + ff_pci_sz < so->rx.ll_dl)
>>   		return 1;
>>   
>> -	/* PDU size > default => try max_pdu_size */
>> +	/* PDU size > default => try max_pdu_size
>> +	 *
>> +	 * This buffer is not accounted to a memory cgroup: In softirq
>> +	 * context the charge would either have to be forced beyond the
>> +	 * limit of the cgroup or the reception would fail at the limit.
>> +	 */
>>   	if (so->rx.len > so->rx.buflen && so->rx.buflen < max_pdu_size) {
>>   		u8 *newbuf = kmalloc(max_pdu_size, GFP_ATOMIC);
> 
> [Severity: Medium]
> 
> Is the memcg bypass from the commit message still reachable through this
> buffer?
> 
> The buffer can be up to max_pdu_size (MAX_PDU_SIZE, 1025 KiB) per socket. A
> local user can trigger it by sending First Frames with a large FF_DL to
> their own isotp sockets via loopback. The buffer then stays allocated until
> the socket is released. This only applies when max_pdu_size has been raised
> above the default.
> 
> The commit message points out that a forced GFP_ATOMIC charge could exceed
> the limit by up to max_pdu_size per socket. Would a forced charge still be
> preferable to no charge at all? A forced charge counts against the cgroup
> that owns the socket. An uncharged buffer is invisible to the memcg limit
> and to OOM-killer attribution.
> 
> A related question about this part of the commit message:
> 
>      The j1939 RX sessions are allocated in softirq context
>      before a socket is involved and can not be attributed to a process.
> 
> Is that accurate? j1939_xtp_rx_rts_session_new() in
> net/can/j1939/transport.c returns early unless a local j1939 socket
> matches:
> 
> 	if (!j1939_sk_recv_match(priv, &skcb))
> 		return NULL;
> 
> Only after that does it call j1939_session_fresh_new(), which does:
> 
> 	skb = alloc_skb(size, GFP_ATOMIC);
> 
> The only upper bound on size here is priv->tp_max_packet_size. It defaults
> to J1939_MAX_ETP_PACKET_SIZE (about 117 MB), although in practice kmalloc
> caps a single buffer at KMALLOC_MAX_SIZE. Point-to-point ETP sessions also
> require J1939_ECU_LOCAL_DST, so a locally bound ECU is involved too.
> 
> j1939_session_activate() allows one active session per address pair. A
> single bound socket could therefore hold sessions from up to about 254
> source addresses, each with an uncharged buffer of several MB.
> 
> Since a socket is always involved, could these session buffers be charged
> to the memcg of the matching socket, or of the now-accounted j1939_priv,
> rather than being left unaccounted?
> 
>>   
> 
> [ ... ]
> 

