Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738513;
	b=XTF37uaLEREd6Bp2QhM6E8USRF1SzhAne2HXUtZEfAWUzKJRULagkiHHrP7yDQ/Z9ZCV
	 Ra6h2r+9Cfxg5bDwQJWcpxROHcLxQeqQH7/opzgdV8TuhFeiMOp2lXIlAfYxumltEWu2T
	 inJw8ARkaFGOdWoY/ryOTM0BzPdovC213T/hU4+Ta8ovXuj5VaFHw9NZmggz4nvyal6Yh
	 Cgf+Xu/Aq8KAJpQAayLik+Wnt3p5ettiZRYy9qftL1qhsAOPjcVZLw5oMfcmq5emDAjkm
	 28HHClwlfqs+AldMBgXv4+TklAdd9oJg/rAbjcczRWqZ9Ojk389Z21SFLkZnL0SGQ+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738513;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=c5Bv63a+htEwAaaXxQ81+54gEg5rNqp2ha7v4+d2cQ8=;
	b=a1J6t7Wq08GBFRxN2IGzR8UaIjKuvXww8f8ofUuJSFax1AkpTJc33Hw8VvRYr219Y4Tc
	 eEhyOlHuUzsLWR6q5kElvHvXkBziWsKlAM6hSdcZi0ZcDEUDuOcXt2s46dllkmBQ4niia
	 BppBE8Cxgtipfd5Cbvy++jbneuTp9rjjRVz94HvVlhR4cCL4m2dp1v/+a5wZoxVng4kuX
	 tBucvuna23AmdSh0x4cDthKiaC+pn11x0VDzV9gRmAUUpooBn0uf6QF8E7y/roce6/kMl
	 8l+3LynpgjKmGM8AoS9w9jz265n3CFRGA9lMN+gCj7fFqUQ+V6evdqFc8oM92njwqJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=bQH0pBw9;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=VR6iPug5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E010D606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 14:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E010D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=bQH0pBw9;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=VR6iPug5
ARC-Seal: i=1; a=rsa-sha256; t=1796738496; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=ZIffp9cuCiiWlbuHj4NuYxyajHWsAaobbjh2ZQ7NaPHdJC3kQbcoAU7HErbrQrTa2U
    gewh+ewPd2NOKwIlCRQ5SiPQimJqhXQU/wDTXnSPtOV5TSmwtXxKOYXlqpm07GtZ0AqP
    2sVCkTz17KrnvSyPtsiKELRPXEiSUcJHwztT7MGqxNjcB5kYBgsWBIpWfCIJGRKWFSCV
    kms0VND94L5xU++d9qRLGkGzJtx0ihfq3jnNRu0qLpi6FwDxSy+GAhFUbLa8AMWLstNT
    9UnE6hL9oMKTN5xRtjaWcTeb/xKv2M0HClzWMpb03x3ZH5idTXX2osk89kjWyDQ/8Ujb
    M3KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796738496;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=c5Bv63a+htEwAaaXxQ81+54gEg5rNqp2ha7v4+d2cQ8=;
    b=n0lgHYJagul0Usd+ryICkB1PiXkeZ7Yb7pr/52LL1LR8r4a2rEZQBWw0DU1yps/DTJ
    JFWDhkGgtgcw3r5LQLJdSKdAY2PZlDdWsdkACA98uWBzE9WN6kTklk3QYXuefGc7NgFA
    fi25b6kN1KcX3dO4qECEfisvVGMu1iGykILPGyu2Vf7H9roRAAGc5PHOKTMa6sV844ve
    BadNu1h63CUqLtA9wmMQSBQ5WWLuIOk/zJWoLXDA38ZshWrNlN1YeCaDwlEwg59sdXBq
    WjXezDOiAJv7VU3c9pnQ4eAorfi9pnsJY4pSQgjgNR2uq00M5s46fadOp9xMNJ8DFozq
    M8Hg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796738496;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=c5Bv63a+htEwAaaXxQ81+54gEg5rNqp2ha7v4+d2cQ8=;
    b=bQH0pBw93VayVeKkSRRt3aaElxv7U7fgTqt+aChYfimmwdPY2du+8+NlfceF2jyjLS
    RjttxPiIZlMaXhodGcOQqqSFnKHDQabCW2qzZk6gVBOn1p40NQGCmGN/cm1vBfiXrQa6
    pIfNdtlJGsYgRC9kyyu0SQvTksSSzYVj/0TYmMkjJrtwj+b2a70h/ish4/K4U7NvDC17
    FKrn0yH2kO8+WgkYflF/Jz5oNMaZ/ld3y1GqJC388BvUvQ3GFikCbBmGprxWpqLfvOUS
    SK8oXFw2ENHT6/3/RsV0/65ayjPxskWbSwLpWC4Cuw3C7PvBt6cwOTTQTQBHmFKv5esP
    fQJQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796738496;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=c5Bv63a+htEwAaaXxQ81+54gEg5rNqp2ha7v4+d2cQ8=;
    b=VR6iPug5ntoWG9bBnAqrQ6E5jLT7o9FO9o2u8fxTT5yNhe8brd7sqD+qjjzXOuw40n
    fbyxg2fhgo5HSxbm4nDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8E1awnn
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 15:01:36 +0100 (CET)
Message-ID: <2cdd47e3-3ff2-4d3a-b064-99de021509bf@hartkopp.net>
Date: Tue, 8 Dec 2026 15:01:36 +0100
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
Subject: Re: [PATCH can-next v8 10/24] can: isotp: check the CAN FD tx_flags
 in CAN_ISOTP_LL_OPTS
To: sashiko-reviews@lists.linux.dev, linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
 <20261208-getsockopt-memcg-isotp-v8-10-9048c0f3919d@hartkopp.net>
 <sashiko-outbox-256696@kernel.org>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <sashiko-outbox-256696@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 08.12.26 14:59, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] can: isotp: isotp_setsockopt_locked() mutates tx_flags
>    breaking getsockopt()
> --
> 
> commit e006b5191e4cb9db4369a07f7e480d5f34cbe3d5
> Author: Oliver Hartkopp <socketcan@hartkopp.net>
> 
> can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS
> 
> This commit rejects unsupported CAN FD tx_flags in CAN_ISOTP_LL_OPTS with
> -EINVAL, sets CANFD_FDF in so->ll.tx_flags for CAN FD sockets, and updates
> the uAPI header comments and documentation.
> 
>> diff --git a/net/can/isotp.c b/net/can/isotp.c
>> index 523f0412ce483..4352cf3e7e0b6 100644
>> --- a/net/can/isotp.c
>> +++ b/net/can/isotp.c
>> @@ -1820,8 +1820,17 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
>>   		    (ll->tx_dl > CAN_MAX_DLEN || ll->tx_flags != 0))
>>   			return -EINVAL;
>>   
>> +		/* allow only CANFD_FDF and CANFD_BRS for CAN FD frames */
>> +		if (ll->mtu == CANFD_MTU &&
>> +		    (ll->tx_flags & ~(CANFD_BRS | CANFD_FDF)))
>> +			return -EINVAL;
>> +
>>   		memcpy(&so->ll, ll, sizeof(*ll));
>>   
>> +		/* compat: CAN FD frames are always marked with CANFD_FDF */
>> +		if (so->ll.mtu == CANFD_MTU)
>> +			so->ll.tx_flags |= CANFD_FDF;
>> +
>>   		/* set ll_dl for tx path to similar place as for rx */
>>   		so->tx.ll_dl = ll->tx_dl;
>>   		break;
> 
> [Severity: Medium]
> Does mutating so->ll.tx_flags here break getsockopt() round-trip
> compatibility for existing CAN FD applications?
> 

No. See commit message.

> isotp_getsockopt() returns so->ll directly, so sockets configured with
> tx_flags = 0 or CANFD_BRS now read back CANFD_FDF or CANFD_BRS | CANFD_FDF.
> This breaks callers that compare the getsockopt() result against the
> configured options (for example via memcmp() or tx_flags == CANFD_BRS).
> 
> can_send() in net/can/af_can.c already sets CANFD_FDF unconditionally on
> every transmitted CAN FD frame, so mutating so->ll.tx_flags has no effect
> on the wire.  Leaving so->ll.tx_flags unmodified while keeping the -EINVAL
> check above avoids this uAPI regression with identical transmitted frames.
> 

