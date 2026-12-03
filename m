Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301794;
	b=u1EYDp/rcGzZJHNbmjctJcXVfcJdfixSmIt8iphUiJBz19hSBUMK9KePVENKhW/fAKmk
	 EqpC8lzNsbEiYA1ufsUe4cZ9OgTty/RrZHNJiU65m4mqsfx859lf5aqECAj/O/4U/5Eq4
	 iFT4Gvos9gyZMD0c4T0jvntAoMDHJQZhUmgZ77xCaoeQ42WJy+TTRJQdSlIEhdYfg94Ih
	 f89LCMkQm7ymbHQXSrGM1d4Qnzz5GnX7dCBKfyJMayBGwvQMQuCNfGzw3Vk/s438NcAwl
	 gmdm7KFWP0IqO3zfDWPrbRCIlFZLvHPngBY9pNdgwiyVwL8CqqCLW+y51Hw7KVnHZJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301794;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xn+BonpyU3HxmZVwJsOAdG95wwSdNojpU0Pg27XuDLs=;
	b=hoW6IXo2fS88MGhtxJz6K62CHMAVNBycNT5Mzl5k+mnUIOzodjprO1VgPAW8OSk6Vhn1
	 BAg0w7+Q0QvgLNsMdewWgKaS09IU8yhyyMj1nrZwpYkYXXCKu/ieP3/nn3WzSh62/jxEh
	 GyEbM3+eCOhKZ+X1cs5t/yNZF3MITl1g8nLOXGPUHS7GpmtR43hhDQVgQ8iyznuqQDV9D
	 6uFgLez8Gda8LYcurrK6BKBnbet1RLaVZFz8p0ugcbFFkzwFTZCJ542GIeN1JT8z5iJkQ
	 JOoULW11scCtJJZCufxhf8VC9SNGNAznx4h9oULTR3Co7i7sNWXXDmweisY8qzvRNPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=iGgaErrK;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=itS5WfE9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0890D606A322
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 12:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0890D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=iGgaErrK;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=itS5WfE9
ARC-Seal: i=1; a=rsa-sha256; t=1796301782; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=n129sYE2H+9dEBTbUsVJCT5jGxxRuK0mANARA5M+F4f23a5OF6yUwKNQiibs1g7fzP
    tOk2s+IC/ERvyTKK0Z2e/yWyMms7JLK/+Z7xvTqK82BL2fdwOSeH3qJ1r1RzCMCo9HRD
    K7+6Jakx/Tv9s+h1v6NFzvAR3bkp/3E4dWuTvr/80y0DlCcjbnDk87iA1hIE7a40y8ti
    whDyxz0o5prz4Mc7yyqZW0biKh1jzkI4by8UnwlwEwqKsjbM9/PFOGz2D/FITNl9sDC8
    yZOqmqUb4psaa0J3VcrkY97aSzrW192mYAjaiGi8qExFTcfet5FdUlYn5YzVNT8YYBmq
    HRRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796301782;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=Xn+BonpyU3HxmZVwJsOAdG95wwSdNojpU0Pg27XuDLs=;
    b=DFj0NmDWjOW1v+U5D3SMnhtyhgV76i1/8JXywcZVljy7o8oJ3UoNwkIADaPXusZCV8
    sMmndjWoS3SEqsUJwF+Rfy818WDuAlMvoitr19P63UBmwL5tShakpyG+R1Fw4mlIKwVS
    +hVX9m1HnN4+fK6o+RagA3LFoYyQsIYI/bxnU7l3AfN4whD5Y02x+LRI6vef2LSMdG+h
    nsxGgQMxS3OFE2Ty3xuasdKA3qz3P5qUdOfuhlulX7/GSDaMK6QIX8UbIavvXZBZX9fs
    doV7YO8ushxJceQEevqfqdv9taQiyLaB5oq6d6q/ELqynctFtswVCYVd4kG6fvF1Ufp9
    vMPw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796301782;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=Xn+BonpyU3HxmZVwJsOAdG95wwSdNojpU0Pg27XuDLs=;
    b=iGgaErrK/B+Hc0JShME0O0MJZzR/grTwZVf8djfynGMQvHZz7jPN0iR2cxbfVjVt2k
    yM4G9Io3987uR2ughDW4OaEZrvUS9dUI476gCHw9i3eGfYdJBDfcLWTfrJjwdsJ6Esf9
    82r1SkOxwdqe1gYVmR6YvU9Agcn9rkL4sLx0W0TxQU3wUvOJKaelK9AaYB5K46GYmbiC
    VROy+6ie+icwu1F0Rkk6ZmMLHCNkfVb/p03DIF+zoEmurL7uI5usFl9Z9/zwPKZ9fJrt
    pd9oWDiU6yQD3IutrhvPtcvu4xLF8kxWLyiZ0Wxs1kXRkvByg+qkzwGNRSB+X9135HGH
    z+0g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796301782;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=Xn+BonpyU3HxmZVwJsOAdG95wwSdNojpU0Pg27XuDLs=;
    b=itS5WfE9jlhz7hT4/v/BpBL1/1RdBD9Yd7IFknUIow33aCA9PAwpQiuHInaJB3SlpZ
    hlm/7V0OeuXDuY2JTFBA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3Ch2SfC
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 13:43:02 +0100 (CET)
Message-ID: <60d6e254-8f44-4027-a027-9a0b480b4111@hartkopp.net>
Date: Thu, 3 Dec 2026 13:42:56 +0100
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
Subject: Re: [PATCH can-next v4 08/23] can: isotp: use the N_As timeout for
 the local echo
To: netdev-bot+sashiko@kernel.org
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, sashiko-bot@kernel.org,
 zihanx@nebusec.ai, o.rempel@pengutronix.de, yewentian395@gmail.com,
 kuba@kernel.org
References: <20261201-getsockopt-memcg-isotp-v4-8-97261be8e38e@hartkopp.net>
 <179627852959.3142.15390680073027573555@kernel.org>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <179627852959.3142.15390680073027573555@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 03.12.26 07:15, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] The commit message's reason for halving the local echo timeout
>    does not hold up numerically.
> 
> --
> 
> can: isotp: use the N_As timeout for the local echo
> 
> This commit cuts the local echo timeout in net/can/isotp.c from 2 s to
> 1 s, matching the ISO 15765-2 N_As value. It also merges ISOTP_FC_TIMEOUT
> and ISOTP_ECHO_TIMEOUT into a single ISOTP_TIMEOUT. ECOMM is now documented
> as the error reported for a local echo timeout.
> 
>> So far the local echo
>> timeout was 2 s to cover the frame transmission time (N_As) that was
>> not added to the timeouts, while the flow control timeout (N_Bs) and
>> the consecutive frame timeout (N_Cr) use 1 s.
>>
>> As the frame transmission time is now added to all timeouts that are
>> started with the transmission of a CAN frame, use the timeout of 1 s for
>> the local echo as well and replace ISOTP_FC_TIMEOUT and
>> ISOTP_ECHO_TIMEOUT with ISOTP_TIMEOUT.
> 
> [Severity: Low]
> Is this rationale accurate?
> 
> Every echotimer start already added so->frame_txtime before this patch.
> In isotp_rcv_echo(), for example, the patch only changes the seconds term:
> 
> -			      ktime_set(ISOTP_ECHO_TIMEOUT, so->frame_txtime),
> +			      ktime_set(ISOTP_TIMEOUT, so->frame_txtime),
> 
> isotp_rcv_fc(), isotp_txfr_timer_handler() and isotp_sendmsg() follow the
> same pattern.
> 
> The default frame_txtime is CAN_ISOTP_DEFAULT_FRAME_TXTIME (50000 ns). With
> default settings, the echo deadline goes from 2 s + 50 us to 1 s + 50 us.
> Adding frame_txtime gives back only 50 us of the second that was removed.
> 
> The real reason for the change appears to be the 1000 ms N_As limit from
> ISO 15765-2, which the message already cites. Could the message give that
> as the reason, instead of tying the change to the frame_txtime addition?

Thanks for the review.

The problem in this approach is that we would need a separate N_As 
timeout of 1 sec but only add so->frame_txtime to the existing N_Bs/N_Cr 
timeout. This is some short cut from the initial isotp implementation 
where we had no echo frame handling as a proper "tx confirmation" 
trigger - as specified by ISO 15765-2.

With the latest cleanups it became possible to rework this timeout 
handling to create separate timeouts.

This patch 8 has been replaced with patches 8 & 9 in v5 that implement a 
proper timeout handling based on tx confirmation triggers:

[PATCH can-next v5 08/24] can: isotp: add N_As timeout monitoring for 
SF/FF/CF
https://lore.kernel.org/linux-can/20261203-getsockopt-memcg-isotp-v5-8-bbe89b3d3b71@hartkopp.net/

[PATCH can-next v5 09/24] can: isotp: add N_Ar timeout monitoring for FC
https://lore.kernel.org/linux-can/20261203-getsockopt-memcg-isotp-v5-9-bbe89b3d3b71@hartkopp.net/

pw-bot: cr

Best regards,
Oliver

> 
>> A CAN frame that can not be sent, e.g. due to a missing acknowledge on
>> the bus, is now reported with ECOMM after 1 s instead of 2 s.
> 
> Should this also say that some frames which do reach the bus will now fail?
> This applies when the local echo arrives between roughly 1 s and 2 s after
> sending, for example on a congested bus, with a qdisc backlog from other
> sockets, or with slow USB adapters.
> 
> In that case isotp_echo_timer_handler()->isotp_tx_timeout() reports ECOMM
> and sets tx.state to ISOTP_IDLE. The same transfer completed successfully
> before this patch.
> 
> The iso15765-2.rst update doesn't give the timeout value or mention this
> case either.
> 

