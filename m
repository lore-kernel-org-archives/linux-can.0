Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737759;
	b=ZbHPid5I/jw1eeozx/wjMXQ5+Ocnln0E99I6EH//gcPodmYq2DSUkg4HzZSw4OFp8SBU
	 zCsZ/xfvDAOTy9o09QYYS3Pt5bZAec4gApWR+Fia4u8sUboScDCeLtYW2DmrGIe0CxJ0D
	 Ssc59jFzj39Wv8rBt5qidgXb+w9Dqw08WYpibdVa/qrTPSvms3oMHHtjfF3s/WACKhwjB
	 sHhF+5fqC8GsnrIpYnU6FtmgI9dTzI9bFU+jVHJvLHfo3GTtIcQ4f5xzl80nN6olavejc
	 2R56EwyhKVvuvr1/bIk1KfsAdSGviPxIdBatkYfpDM0BDN2RwTjX+gBgI7wOi9JwosA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737759;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xzTAPORYsLiziWAV3iizClwi9Fs7mT/MijmJQFBIJOY=;
	b=lVSfhjk9lpQRuGc2uxHvg0QMUehU8S7V/Aytfs8Eo4lTETyScXA2CCWVl9/LcVQ751rw
	 LS+Nh8dXawzH3AqLfCDXfEpPx2wxJ5Yyv3iQ+Ba5xh9Ngob6nf8eKMfzTcDT4dwmioQn7
	 V+F2nq558totnDvMXMYEJgdqWoGxVEmYf9coqA7CBTZC/lW0EZy0cLCnqD+vwejjIAxbw
	 gMYF3lwRUz5uZtKfKyg+npiuf2/Vvd9BPzjUgWsCB/Z8WyYW845x2h619HD0m+8oHS5lz
	 LNwBbwcR1KEagPKfOCJ83rLv4lEj3J+L6MvAKYyJCzmrGCzhsexKQsr/xmusr88h6JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=CtUcYoGW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=phcKywQh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5F5606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA5F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=CtUcYoGW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=phcKywQh
ARC-Seal: i=1; a=rsa-sha256; t=1796737747; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=JSfxy/vk8M985VR1nQoLii4ab/1ff8rt4G0orwFRz90Zzl8A8u2fdg7w+LFwzwrkxg
    NeAaw7MdtT3mj7VtNODX7aPbi/yZzVE4J5c6QZ7NMf1gQ+uCNBrDhVAPgZSmrRjc736K
    joxvXAZNVZ/VTZxoyz9Y1jeVtQXoQIy/RL+RP/STjD2yNR5kYRn9uQqSsj/ts3wl+j8w
    Bfl332EB8hIECLFIqfwBbJubuhcVCdSxPGlUt2I2HRCH8wz/qFNSnYLwMZ3P6R5QJ1tl
    9567+R7Z8UojsADi/cnQgOYEFvWr8y2594wYcNeZxeBWRt1OPkbIQZqEK/7hkbzApVvC
    YdJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737747;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=xzTAPORYsLiziWAV3iizClwi9Fs7mT/MijmJQFBIJOY=;
    b=UQS8SbCILDBc9y32yAtAmHPTlfyXyTg3ynSOih+3u4vNIrqSc+8vVMy0sQjadTTce9
    Pb61RoLWarOr6J0kdCuCS9ZYpP0bl03/mi1i9xgtO2SlNTwdevTE9TmUw6b0GmoVzhfl
    uue5Z4Z1NRIFMWFCDCQar3Gul/IpZshGI0Yfuync7nuWbDw7Xtm4M2VdwBuUB7MM5aC8
    oxvlRQfA5tgPvmMlmo0LYEwI1xK4R9KymvX7F814eMim7aWuy4UjSEwdNtg2u9O3bBnt
    9Eaq30LuNbe0hEODyMhQnZiK1/3sdByKvQxBK2Ggplpm6FQT6tPbK0uNafa4i7tUdX3q
    gDrg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737747;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=xzTAPORYsLiziWAV3iizClwi9Fs7mT/MijmJQFBIJOY=;
    b=CtUcYoGWWnKPoJOt8RmlfP6biNFxvzpfxZ/g0kz4bX0MxXEgmeTZi9GCkDy6yGuIta
    Fd3XZHAAIpiwdyKl99oWYOpOfSfYclkBDcMpdbapmox6Lc1abJNXfHR66BImcLSO9yW3
    BGqCf03FoC0qW4mH3vPbRu59keCNlKWkV4bnh1Saz8BDdgORsSRhIhofk8v6c8pznutI
    Yu65cAXdohdH+sjAEH8zh0CBZ+t7leEnT2JK550bCc37wqTQbtkK2xM5HKbszg2HdiI8
    FIR41P5xjFyGqCkoz+qftecNF/EF79uzfXjLYOgW5+otmnkGWUo85ildrLT/TGAsIZta
    h0ig==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737747;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=xzTAPORYsLiziWAV3iizClwi9Fs7mT/MijmJQFBIJOY=;
    b=phcKywQh96PObzl59s4rwyTrKaMO1aHzWQm6QN0pby5G5tYGpSKnJYdXaUZrbEZmPI
    WrMEnE4Cfqh5DAiz4DDw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8Dn7wjh
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:49:07 +0100 (CET)
Message-ID: <ffe12e6d-dfd5-4467-857e-03edf50c85c9@hartkopp.net>
Date: Tue, 8 Dec 2026 14:49:02 +0100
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
Subject: Re: [PATCH can-next v7 08/24] can: isotp: add N_As timeout monitoring
 for SF/FF/CF
To: sashiko-reviews@lists.linux.dev, linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
 <20261207-getsockopt-memcg-isotp-v7-8-7f0eff3b5354@hartkopp.net>
 <sashiko-outbox-254199@kernel.org>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <sashiko-outbox-254199@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 07.12.26 15:05, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] can: isotp: duplicated cfecho set and timer cancel in
>    isotp_sendmsg()
> - [Low] can: isotp: inaccurate FC echo uid-0 rationale in commit message
> --
> 
> commit 8f445538a481d03c4a8e6e2a36df34e90ad38c79
> Author: Oliver Hartkopp <socketcan@hartkopp.net>
> 
> can: isotp: add N_As timeout monitoring for SF/FF/CF
> 
> This commit adds 1-second N_As local echo timeout monitoring for SF, FF,
> and CF transmissions, starts the N_Bs flow control timeout upon FF echo
> confirmation, and unifies ISOTP_FC_TIMEOUT and ISOTP_ECHO_TIMEOUT into
> ISOTP_TIMEOUT.
> 
>> The SF/FF/CF echo tag so->cfecho is set to zero when no local echo is
>> pending. The local echo of the FF is now monitored and starts the FC
>> timeout (N_Bs). A FC echo with skb uid 0 would restart this FC timeout,
>> as it matches the zero tag ("no pending echo"). Set the skb uid for the
>> FC, so that its local echo is not mixed up with the SF/FF/CF echo
>> frames.
> 
> [Severity: Low]
> Is the commit message rationale for setting the skb uid in
> isotp_send_fc() accurate?
> 
> can_rcv(), canfd_rcv(), and canxl_rcv() in net/can/af_can.c all call
> can_set_skb_uid(csx) before can_receive(), and can_set_skb_uid() loops
> until csx->can_skb_uid is non-zero.  An FC echo therefore cannot reach
> isotp_rcv_echo() with uid 0 or match so->cfecho == 0.

Correct. This paragraph and the move of can_set_skb_uid() for the FC
from the N_Ar patch into this patch have been added in v7 to follow the
Sashiko review of v6. That review claimed that a FC echo with uid 0
would match the zero SF/FF/CF echo tag and restart the N_Bs timeout.
This analysis was wrong, as af_can assigns a non-zero uid to every
received frame including the local echo.

v8 moves the can_set_skb_uid() call for the FC back to the N_Ar patch,
where it is needed for the FC echo tag, and removes the paragraph.

> 
> The follow-up commit "can: isotp: add N_Ar timeout monitoring for FC"
> uses this uid for so->fcecho, so can_set_skb_uid(csx) could move there,
> or this paragraph could be updated.
> 
>> diff --git a/net/can/isotp.c b/net/can/isotp.c
>> index d327b56333a07..37fc3d9fddc44 100644
>> --- a/net/can/isotp.c
>> +++ b/net/can/isotp.c
> 
> [ ... ]
> 
>> @@ -1308,12 +1325,8 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
>>   			/* standard flow control check */
>>   			new_state = ISOTP_WAIT_FIRST_FC;
>>   
>> -			/* start timeout for FC */
>> -			hrtimer_sec = ISOTP_FC_TIMEOUT;
>> -			tx_hrt = &so->txtimer;
>> -
>> -			/* no CF echo tag for isotp_rcv_echo() (FF-mode) */
>> -			WRITE_ONCE(so->cfecho, 0);
>> +			/* set FF echo tag to start the FC timeout (FF-mode) */
>> +			WRITE_ONCE(so->cfecho, csx->can_skb_uid);
>>   		}
>>   	}
> 
> [ ... ]
> 
>> @@ -1356,8 +1369,13 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
>>   			return err;
>>   		}
>>   
>> -		/* no transmission -> no timeout monitoring */
>> -		hrtimer_cancel(tx_hrt);
>> +		/* no transmission -> no timeout monitoring. A FC that has
>> +		 * been received in the meantime may have armed the other
>> +		 * tx timers as well.
>> +		 */
>> +		hrtimer_cancel(&so->txfrtimer);
>> +		hrtimer_cancel(&so->txtimer);
>> +		hrtimer_cancel(&so->echotimer);
>>   		goto err_out_drop_locked;
>>   	}
> 
> [Severity: Low]
> This isn't a bug, but two small cleanups in isotp_sendmsg() are now
> possible:
> 
> Now that the standard FF branch also sets so->cfecho to csx->can_skb_uid,
> all three frame-type branches perform the same WRITE_ONCE() and could be
> collapsed into a single assignment after the if/else block (dropping the
> stale CF echo tag comments on the SF and CF broadcast branches).
> 
> Similarly, the can_send() error path now matches err_event_drop verbatim
> and could jump directly to err_event_drop after logging pr_notice_once().
> 

Both done in v8.

v8: 
https://lore.kernel.org/linux-can/20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net/

pw-bot: cr
