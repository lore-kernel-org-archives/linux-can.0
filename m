Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.218
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797099794;
	b=lW8HnhLLsMcnt3iHghmQTP6gUGSU0T5ARIMiOKZLCX9kPwfjtiRhuwiyUNnHMv+o4tQU
	 qU8Ob08ePPomHxR872lTM8ZFNeIGqOgXSVF1Ae6SSD0XNOWl5wHrVODB3zHvTdqtWWyXg
	 wJ/HY/UjxT6/zvjN96zkW1/yOJgxEW/k+AZzfpZ6Svfs1xeQCMD6E+4JsA7fGtbc/06SA
	 o1/vdFGBV69x4RqxYs/jXoWc9W06h36z6kjApCgscxIPvxamR/AA4c1auX2SMmZuWyPbR
	 /tIDaMeIr7vz8wR1sR+b2/EAiMsfm+RB5vXiHyPAL1/g7oB3FllGR4nrih2vDscH01A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099794;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H/2Q/Qwlhf3oHqyWZscTI84uywKoAMXyV3Ch8YLaBI4=;
	b=ngMhEzyPcOsQNNhH4NjAZvcQfeuCfg1+TLCWlK4i4cGRmsfAqqemY9mS8K4qkwmSMJRr
	 qqFBphA+rr/K3/dqxaQB8sCmE6bwI5XXB5VqZ46kQeqDnnLnMf/pOlCg3PxzI6+D6wcmv
	 aAk4UPq/uzhh/fwn/jaUcBk8Xn0Fm0TQGkw9TqUiVVnS6xCApCmEYoH876O3XyfpXdwH6
	 PGM/KBBkaLThHTAo/7Hh5v+qbf5oQ0utgBh8Cu0DjSZEaulb29MISdiZ+EyiK7Xj8LRtJ
	 Rc1+ngsSODHebY5PR5Hj4p8I1ZJBM3JDyvPmFaZL3jvbj5yIe8lUaYet0ABI7gsmlPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=MXZHLfL6;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=A8eLRIcB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.218
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5812606A32C
	for <linux-can@vger.kernel.org>; Sat, 12 Dec 2026 18:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5812606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=MXZHLfL6;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=A8eLRIcB
ARC-Seal: i=1; a=rsa-sha256; t=1797099779; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=rtCjuY5yILYlWFihr20so7C4OqLbXSlUF6pLXMPPqnWgfY+6RH9u0Gboo5LvXqtwun
    qRhMDUsOIgSP+AQUGDXSJ18MOMIZbs+uJBF1eBy9xMwwVeg5KO7+L39fV5Zl0cXyqQvz
    p9HHCmHmdR4m/M+uLPJ6Ba9TIfLAQ4mkM3ik4Cq6FKtuYPbKt91YnPNDdCJDOrmFD5px
    KUnbHW1k97G/402y8l56Bg3Csyd1/3E51npKaV1Ts3BmkCdOMkVFjvzWhpbUNPRI5zrg
    H168VlnWM/WxzlYdTxD4Q4rvDamobguQk3Jtfs9hG8kLm2+okL/nHP89XmGlTtcqJJj7
    lnjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797099779;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=H/2Q/Qwlhf3oHqyWZscTI84uywKoAMXyV3Ch8YLaBI4=;
    b=tasEZCimEMjDhBCo3bKf0jlaGLMmUBcsyAa2/fvqqr6CUenkDt3O15aSSHLb3E9BpV
    YpYQR0WqyWIk/tg3MKIGB/5Hdg0hJ5Di57ofF1wIYR5EdCcELNS7dBb1s4fn8XvxMzou
    uS8IthcT2Jo2NoPQmTuSk2hbltOuCo/TUWU5sZ0ni0NlxFsg8w3NJmE1oI9hMH2p2g6e
    8zEkLH+hUv02Q2C3vYWAnIo9RKwS3O3L77xL51gLkKsht9iuCQN2rvEVC+1p1x0xZAls
    HCeIPbMM39hkeoaSfWGJ3/zp/VqO1Ecr2uSf1noD34Wi0QYqJGuXxM3byZ0WrB1B+XZ9
    wTvg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797099779;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=H/2Q/Qwlhf3oHqyWZscTI84uywKoAMXyV3Ch8YLaBI4=;
    b=MXZHLfL6QXBro2TImXdkHEKzosFGwUsRl8ZojG3v+HQjP0rJVIDKwwDf1K56NsMCGR
    iJ4pBb8VfwpSu1icOv67Ls7lo2IICtY1Jw5APffA8pORMeBk4Q8Ij6W9P4E1+XY0XT/7
    2VW0tTjWAJ4+IVVX3HFM1CYhwR4RxbTONFXIIQGvDZec9KaWC0bIYHQnm/wWgz5GISi0
    KtqAPUb5+gwIVkjMm+H+wDEf88wOceyznMZSBF6U91jJ2WkSz452roXOD1pJJzPHyW5F
    +XgJQFnIsNTRoYXJ3Z5dUELd7qm8n0HkCsu8/mYoWnoNkV7J10+hWeVQG1PpZuh4aNMx
    sS7A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797099779;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=H/2Q/Qwlhf3oHqyWZscTI84uywKoAMXyV3Ch8YLaBI4=;
    b=A8eLRIcBrZ9SN8+DNb7MHAzCHvEZsacijEazMo1r5NyiDAiV302Z96tYPr5KCnTiIe
    dXVySrVQ8PiFTGtfRVDQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2BCIMxOMZ
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 12 Dec 2026 19:22:59 +0100 (CET)
Message-ID: <b8ffb656-ac7a-4fa3-bc5b-433d01100b24@hartkopp.net>
Date: Sat, 12 Dec 2026 19:22:58 +0100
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
Subject: Re: [can-next v2] can: bcm: add TX_TIMER_FORWARD for phase stable
 cyclic transmissions
To: sashiko-reviews@lists.linux.dev, linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>
References: <20261212165633.74382-1-socketcan@hartkopp.net>
 <sashiko-outbox-265816@kernel.org>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <sashiko-outbox-265816@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12.12.26 18:10, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] can: bcm: unmarked op->flags |= TX_ANNOUNCE races with
>    bcm_proc_show()
> --
> 
> commit c432567e1357b3bef661b9c650728c29efaeda00
> Author: Oliver Hartkopp <socketcan@hartkopp.net>
> 
> can: bcm: add TX_TIMER_FORWARD for phase stable cyclic transmissions
> 
> This commit adds the TX_TIMER_FORWARD flag for BCM TX_SETUP operations so
> cyclic transmission timers advance from the previous expiry with
> hrtimer_forward_now() instead of the current time, and marks those
> operations with "fwd" in /proc/net/can-bcm/.
> 
>> diff --git a/net/can/bcm.c b/net/can/bcm.c
>> index f3d93a203071d..39a767839d51d 100644
>> --- a/net/can/bcm.c
>> +++ b/net/can/bcm.c
> 
> [ ... ]
> 
>> @@ -1141,7 +1166,8 @@ static int bcm_tx_setup(struct bcm_msg_head *msg_head, struct msghdr *msg,
>>   		/* update CAN frames content */
>>   		memcpy(op->frames, new_frames, msg_head->nframes * op->cfsiz);
>>   
>> -		op->flags = msg_head->flags;
>> +		/* lockless reader in bcm_proc_show() */
>> +		WRITE_ONCE(op->flags, msg_head->flags);
>>   
>>   		if (op->nframes != msg_head->nframes ||
>>   		    op->flags & TX_RESET_MULTI_IDX) {
> 
> [Severity: Low]
> Does the later op->flags |= TX_ANNOUNCE in bcm_tx_setup() also need
> WRITE_ONCE()?
> 
> When updating an already-published tx_op with STARTTIMER set,
> bcm_tx_setup() modifies op->flags again outside bcm_tx_lock:
> 
> net/can/bcm.c:bcm_tx_setup() {
>      ...
> 	if (op->flags & STARTTIMER) {
> 		hrtimer_cancel(&op->timer);
> 		/* spec: send CAN frame when starting timer */
> 		op->flags |= TX_ANNOUNCE;
> 	}
>      ...
> }
> 
> Because hrtimer_cancel() does not exclude concurrent procfs readers, this
> plain compound write races with READ_ONCE(op->flags) in bcm_proc_show()
> and can trigger a KCSAN data race warning.  Using WRITE_ONCE(op->flags,
> op->flags | TX_ANNOUNCE) there would avoid the race.
> 

I removed the "fwd" eye-candy output in /proc/net/can-bcm/ in v3 as the 
annotation topic will explode otherwise.

Just added the real feature and its documentation.

https://lore.kernel.org/linux-can/20261212181840.89864-1-socketcan@hartkopp.net/

pw-bot: cr

Best regards,
Oliver
