Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797094921;
	b=FZI3oNH1WgrNGQQGd9AFCsoiTeR5JrHTr2O1y3+6fN0WkzYTCrtF5X4j+2wEfN5Dyy4w
	 RwziBpcM692h4CJsTwK5q9SnVQsV5Q4zlwFemTNSOpMUbnCrdhzaGfGxxr4LzX9Aa8FcP
	 55vAi416EKjlWxDkOuiKnrOm5VDdwK22ZElS+aK+nNoYBntV2NFXVHKBVjNbKxt+KexGO
	 kYgGYxDUxknn4fJ57v1iGD9skdNqMa++8lKx6W8XIEwyQ+VSTBCxwqOnmQ/knV5CLKEmX
	 YHHnW5NqxAuG2fuO3gUnCcUdHdkq53tHuLZ1U/Dwabbj3oJPzZ4OQ0QD0tRgKab6N4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094921;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=M3bjJFXcKVYSEapSN99Vl3RX2LtBSUA/jGQ6VYNvY4I=;
	b=Nsygg33Vpo1ij9kVJhXLtFpuStd7Js3SGtkn9UC+BRIfU4YeJFfEIsmZHHbTBzw2vvUG
	 ueZ7liNClQUz7BjSoknAinZxv9rtdCn8RfjQPKGR1fT2HyGy0/N7yzf3EGBjd7yBOI1En
	 PVs3cRiKnbej7BVj3cJ23GRoH2AEQrY9Nqb8cKY4jMM+kFXcw1GW332BmuyjG70OZrTsr
	 dz5J3e9As28lIhNGdV6Q/cR+xqC5lB805FW+BsiCZOeiwB3/owVtkVdVYQXXBnZulJ/Gl
	 oqEkylgVz0E1tbZoF4+Oz+DZxSsrBRItgf2IcIqL1w7OYK6rS0Oaz1pf1WFhffvjiKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=BZtoDQyG;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="2scls/p3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16082606A31A
	for <linux-can@vger.kernel.org>; Sat, 12 Dec 2026 17:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16082606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=BZtoDQyG;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=2scls/p3
ARC-Seal: i=1; a=rsa-sha256; t=1797094900; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=m7j6M8u3zkAt2yEuDgUj05A5tw1AwJhyGnlsLTuN65KfQkc3g7JlU/5doR7O5ywYG4
    3P9ABrC2hK/wBdBkm8MGv8RvqnU57g6Ffi7aQIp0+pQ4zZUGT2qvhQULdtTtxOc0o8Dh
    XcQYJGhYebXm9wDlnhGkj75kQ/11FH0k2N/8Q4pBQahRD6WiE8ufzdgSAewh1p9zkBfm
    X/BVCj3tTrT1fbjAe+6ngdmOeRBGbsUrwlzEAhJcSDr06p7JWSFXelIGYsqyukhSDJEs
    9LjrZtv69kKHnmvdpjoU3hQ9VU6ZVtfyEdTnsfjM+sbvpN0Wmvpcw2U3XDPlfmjvClvj
    bdNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797094900;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=M3bjJFXcKVYSEapSN99Vl3RX2LtBSUA/jGQ6VYNvY4I=;
    b=erVCFEffbX7W0eUIfSV/OUzXDiBfHlTdVuJKPkCJhGyTRtuO2Q5po+NQK2wbBHhoYu
    3nnGcRlw94JN45mvuqrnj7UHKDx9L+whVPenDYHpXaYh2To8OdiopRIXQ5sPAUDtt260
    +uYx15cN81iZby/LH7U+m54YZc6YoxnWz8HAzPknxVi0sg+Zh9OQnJDUKmdBn50C9Tju
    C46cUCduEd+Wf4vA/7OPDEepEN/a8YLPEPiGesC7i9JIR5Nr4+pv2UQlHSdlNnOd+LGs
    hTz+A9nlyDlhAffhcWeEdTZ6VESEsEhtV4ukDB8KZptP/HfXY9TxUIpYRxaOK4q+Vnjo
    PmZg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797094900;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=M3bjJFXcKVYSEapSN99Vl3RX2LtBSUA/jGQ6VYNvY4I=;
    b=BZtoDQyGlGV3R8Wi1yVIrOZA13bhkwe5sadGe61ze/ib5dirRgyQxtGh48SGcowWGb
    rFAPMKDfQzxnRFwd5RyjpfFtdLMcurBi+tp7TYQIEDDEnM4ppsOjLDwm8Vs6gNadagyy
    7qbCzxD69YHaBTsmzF4dzXINyRX+1nPCI4U97fiXUtrniQjROD8VGCOOjievrk8CqrT4
    WUNwXWI8UMfXiSoIHSg2lycyJDiLKYeyezbZxKLgIGRRi6QdI4/hsCZt8RRVVYzjYtG+
    EnUz1QenRAy35OndQ/qePvdyQEJ2qx8k3J5YPC3Lm14JtgebEAwLruBP+tnGqNIS9yYf
    BJDQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797094900;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=M3bjJFXcKVYSEapSN99Vl3RX2LtBSUA/jGQ6VYNvY4I=;
    b=2scls/p341QaMZRfsBuieO/Lqbm8vbhjam7S+SBz35nlqnCWMEpwh0Cg8cXq/XSmJS
    rEvfDDp6Nt7Rvs1dq5DQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2BCH1dO84
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 12 Dec 2026 18:01:39 +0100 (CET)
Message-ID: <a0c50ecf-0b0d-49f8-9e0d-715f32f72a67@hartkopp.net>
Date: Sat, 12 Dec 2026 18:01:33 +0100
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
Subject: Re: [can-next] can: bcm: add TX_TIMER_FORWARD for phase stable cyclic
 transmissions
To: sashiko-reviews@lists.linux.dev, linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>
References: <20261212162836.115647-1-socketcan@hartkopp.net>
 <sashiko-outbox-265787@kernel.org>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <sashiko-outbox-265787@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12.12.26 17:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] can: bcm: split-lock TOCTOU on TX_TIMER_FORWARD in
>    bcm_tx_timeout_handler()
> - [Low] can: bcm: unlocked plain read of op->flags in bcm_proc_show()
> --
> 
> commit 0a85ae9ae92f638920ffd4dd9619da9ad6e70caf
> Author: Oliver Hartkopp <socketcan@hartkopp.net>
> 
> can: bcm: add TX_TIMER_FORWARD for phase stable cyclic transmissions
> 
> This commit adds the TX_TIMER_FORWARD flag for BCM TX_SETUP to advance
> the cyclic transmission timer with hrtimer_forward_now() from the
> previous expiry instead of the current time, and marks such operations
> with "fwd" in /proc/net/can-bcm/.
> 
>> diff --git a/net/can/bcm.c b/net/can/bcm.c
>> index f3d93a203071d..b0a9ad891961d 100644
>> --- a/net/can/bcm.c
>> +++ b/net/can/bcm.c
>> @@ -290,6 +290,9 @@ static int bcm_proc_show(struct seq_file *m, void *v)
>>   			seq_printf(m, "t2=%lld ",
>>   				   (long long)ktime_to_us(op->kt_ival2));
>>   
>> +		if (op->flags & TX_TIMER_FORWARD)
>> +			seq_puts(m, "fwd ");
>> +
>>   		seq_printf(m, "# sent %ld\n",
>>   			   atomic_long_read(&op->frames_abs));
>>   	}
> 
> [Severity: Low]
> Is this unlocked plain read of op->flags a data race with bcm_tx_setup()?
> 
> bcm_proc_show() walks bo->tx_ops under rcu_read_lock() without holding
> bo->conf_lock or op->bcm_tx_lock, while a concurrent runtime TX_SETUP
> writes op->flags directly in bcm_tx_setup().  Because TX_TIMER_FORWARD can
> be toggled on an active tx_op, a concurrent procfs read triggers a KCSAN
> data race warning.  Using READ_ONCE()/WRITE_ONCE() on op->flags would
> prevent it.
> 

Correct. Added READ_ONCE()/WRITE_ONCE() on op->flags in v2.

> [ ... ]
> 
>> @@ -507,7 +513,8 @@ static enum hrtimer_restart bcm_tx_timeout_handler(struct hrtimer *hrtimer)
>>   {
>>   	struct bcm_op *op = container_of(hrtimer, struct bcm_op, timer);
>>   	struct bcm_msg_head msg_head;
>> -	bool tx_ival1, tx_ival2;
>> +	bool tx_ival1, tx_ival2, forward;
>> +	ktime_t ival;
>>   
>>   	/* snapshot kt_ival1/kt_ival2/count under lock to avoid torn
>>   	 * ktime_t reads racing with concurrent bcm_tx_setup() updates
>> @@ -515,6 +522,7 @@ static enum hrtimer_restart bcm_tx_timeout_handler(struct hrtimer *hrtimer)
>>   	spin_lock_bh(&op->bcm_tx_lock);
>>   	tx_ival1 = op->kt_ival1 && (op->count > 0);
>>   	tx_ival2 = !!op->kt_ival2;
>> +	forward = op->flags & TX_TIMER_FORWARD;
>>   	spin_unlock_bh(&op->bcm_tx_lock);
>>   
>>   	if (tx_ival1) {
>> @@ -551,8 +559,19 @@ static enum hrtimer_restart bcm_tx_timeout_handler(struct hrtimer *hrtimer)
>>   		bcm_can_tx(op, NULL);
>>   	}
>>   
>> -	return bcm_tx_set_expiry(op, &op->timer) ?
>> -		HRTIMER_RESTART : HRTIMER_NORESTART;
>> +	if (!bcm_tx_get_ival(op, &ival))
>> +		return HRTIMER_NORESTART;
>> +
>> +	/* TX_TIMER_FORWARD: next expiry from the previous expiry (no drift by
>> +	 * callback latency), missed periods are skipped, not sent as a burst.
>> +	 * Default: next expiry relative to the current time.
>> +	 */
>> +	if (forward)
>> +		hrtimer_forward_now(hrtimer, ival);
>> +	else
>> +		hrtimer_set_expires(hrtimer, ktime_add(ktime_get(), ival));
>> +
>> +	return HRTIMER_RESTART;
>>   }
> 
> [Severity: Low]
> Can forward go stale between the first lock acquisition and
> bcm_tx_get_ival()?
> 
> A runtime TX_SETUP with SETTIMER and a non-zero interval (without
> STARTTIMER) updates op->flags and the intervals without cancelling
> op->timer, so it can interleave while bcm_can_tx() runs:
> 
> CPU0 (<softirq>)                    CPU1
> bcm_tx_timeout_handler()
>    spin_lock_bh(&op->bcm_tx_lock)
>    forward = op->flags & ...
>    spin_unlock_bh(&op->bcm_tx_lock)
>    bcm_can_tx(op, NULL)
>                                      bcm_tx_setup()
>                                        spin_lock_bh(&op->bcm_tx_lock)
>                                        op->flags = msg_head->flags
>                                        spin_unlock_bh(&op->bcm_tx_lock)
>                                        ...
>                                        spin_lock_bh(&op->bcm_tx_lock)
>                                        op->kt_ival2 = ...
>                                        spin_unlock_bh(&op->bcm_tx_lock)
>    bcm_tx_get_ival(op, &ival)
>    if (forward)                      <-- uses stale TX_TIMER_FORWARD
> 
> This pairs the new interval with the old TX_TIMER_FORWARD setting for one
> period, either violating the default one-interval gap after transmission
> when clearing the flag or introducing a one-time phase shift when enabling
> it.  Reading forward under the same op->bcm_tx_lock acquisition in
> bcm_tx_get_ival() would avoid the mismatch.
> 

Right. v2 follows exactly this suggestion.

https://lore.kernel.org/linux-can/20261212165633.74382-1-socketcan@hartkopp.net/

pw-bot: cr

Best regards,
Oliver

