Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796645802;
	b=xuNVkw/VDIe6BLn5PvXm705kLoE+WgGKGbCuEO3Y0MCKtCaoqWZhPakdOWKblxoQ9Gap
	 0vuE/djacCjHJA8i6Fu3mJreFRAhnNnx8C3MUh6QcBPytaI9zQyv0hgWQ1ZSCphfFjnx4
	 Hp4EEYcfFkIb1m5v9CQwOkmFoaTwOwOpiMZtygkkwJzTp3lgKfqLMo2cKO+KvVv4pDUD2
	 PE00Md1MpZZLIv4+G2NS9tlh5LhLk0/lksYANts6uWyVG0/h6UxRBPkX4xHYW/HE+fwTo
	 zWfHc+quwA2oZB25Ii0ZdgQthzvHroZHb25L2DeQG9p8qfhR9fk0gJXzVm1vZamvNyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645802;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qxzY8qIDvrLSfuL1ilhl6WYMFSnPbWb1oqhhcGpMWug=;
	b=HHwdcvp7tVKrdEZJRg4YIFe2icBhqEWFoMtudcxIWx+vKj7/ah73EXXARq+Kbgm4mnrD
	 MyjXr8sQ8zjMnIzKpuDV6NDutOJxv2WDw2mUjhHrVz+e/zRLQQbPustcAsZkwOMegRQW4
	 30VGj5OFtIFlVW6uMvIOgErmIhewlDXKWM/ap2UTh69uQN78YmGf2GXd3JsI2ZevquByY
	 arGhUlHrjnLtcbPhwv7vEMmbYbBiDuax6fm3ov/lz+iAgOtQxazUhWQc3izSqjmjMyiFG
	 rTqW+8pUZVPPfXrEgjNCzyTdxbPUlfnP08KcY9fNg+OVIG7PLDOvaZ6hk9t3SUx12ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=MG8JwvZG;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=HPls7tNm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE905606A31D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE905606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=MG8JwvZG;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=HPls7tNm
ARC-Seal: i=1; a=rsa-sha256; t=1796645790; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=siEkYJ7KGCnFl1UUOeVDd9AFn/iFb/T3q4C9Nvuq8RcKE5ZpIXy/H/+j1FNtEgpb07
    J6t55C/8B2XZC/uITEzdUEJHRP3vPvMCFE3L3bY9N1atYx2k0lHvYZtCgNTxffwlhhJT
    U6KPYS4bfaW0+0SwQEE2ZG6y8ErBwW25cbsrUHXvAZh7XtvGt4bdcx7xUOVdI8KGziPm
    MISSbsqtoV4goCoshBMZivH+6pJFP4QgFaOkHLdgFtNMBMcIvhkNatHkfnlshwSPe4/q
    8LtDVAXG5V9IhpZjYo7u8uYp+yWjc168Ttkfquu8WZFAJZVEHCoijHoqmKnUsqa+eSXA
    UJ8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796645790;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=qxzY8qIDvrLSfuL1ilhl6WYMFSnPbWb1oqhhcGpMWug=;
    b=KDZiTCFHH5GWPjqKr0I1YfU02NLhnGFagqqM4lgcatYCIpXSoW6GHsJm885d6vKUS7
    CQpzs4AHV0bpR9BZ4VKGsgZBDx9piBm1KU88npKGWnbEg/1ifQbu06u+PWaYIBx65wEZ
    RcH790r90YhJxH5KXNjV/oIxyIqFow2IqPETCw//VieOnmDSbsih0xTNBfxcBZN57eXV
    qv/2W2fnMvrmqB/9NPuzo+YHyCnGMCm8Why7KZjBxwWf0e7PUNeDB4/dW4U5hQBO4VKp
    0WmMGL6MFcBjRCAgWRoD//saNPQwraQtJ751/XrUq+ej8y5mLrf/p1AADmuzEF49jU5o
    JnEQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796645790;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=qxzY8qIDvrLSfuL1ilhl6WYMFSnPbWb1oqhhcGpMWug=;
    b=MG8JwvZGoIfCIorI9cAjgwDfzq0NCgnu8MWm0GPiPM9FpyKBnjkXmFF0OnL6YXBxEe
    ckNQ8h1TkqytOwXG63wTaje3b/4qreRNeXNELz2c7gBjRsf0jm6winAsBGA6KFqACCXN
    L4Xg/AOH4M9xH8gk8c+4T8+WdVlCNinIqMahpB/cEBLuIZgtcuhxH6N8LiuEJHUMmd8w
    wjCYUKlcgmRugBacZs7Fkq9JfGkxHbwhcsehwrPqhBthzMNe3ZZQNjaYRla9x6m3OW+0
    dRTvFL8XZ1/By4mYnon30z3K0SRVKJ3mv4HV1kHu/Wuyeb99vHenimlTQzpKvWGQfCQC
    sngg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796645790;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=qxzY8qIDvrLSfuL1ilhl6WYMFSnPbWb1oqhhcGpMWug=;
    b=HPls7tNmj3jI6ltG79UkwlfygM3+yb5EZWVm3ySCs+Y4sayaousspdvdPjW3NtouXo
    lu5f5JXVxwnjGY1RfBBw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6800::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7CGUoLP
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:16:30 +0100 (CET)
Message-ID: <3bfeea5d-da8a-4bb6-8852-2e910adcd918@hartkopp.net>
Date: Mon, 7 Dec 2026 13:16:29 +0100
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
Subject: Re: [PATCH can-next v6 11/24] can: isotp: reject reserved STmin
 values in CAN_ISOTP_RECV_FC
To: sashiko-reviews@lists.linux.dev, linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
 <20261205-getsockopt-memcg-isotp-v6-11-9d42c52a90df@hartkopp.net>
 <sashiko-outbox-251585@kernel.org>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <sashiko-outbox-251585@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 05.12.26 14:36, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] can: isotp: isotp_setsockopt_locked() breaks documented STmin
>    UAPI contract
> --
> 
> commit e411f95ace9edaf2da83a5a7f6bcf6411de8b25e
> Author: Oliver Hartkopp <socketcan@hartkopp.net>
> 
> can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC
> 
> This commit rejects ISO 15765-2 reserved STmin values (0x80 - 0xF0 and
> 0xFA - 0xFF) with -EINVAL in the CAN_ISOTP_RECV_FC socket option, and
> updates the uAPI header comment and documentation accordingly.
> 
> [ ... ]
> 
>> diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
>> index 7f9fb59bad71c..8b1cf7cc68ca0 100644
>> --- a/include/uapi/linux/can/isotp.h
>> +++ b/include/uapi/linux/can/isotp.h
>> @@ -154,10 +154,9 @@ struct can_isotp_ll_options {
>>    *
>>    * We can strongly assume, that the Linux Kernel implementation of
>>    * CAN_ISOTP is capable to run with BS=0, STmin=0 and WFTmax=0.
>> - * But as we like to be able to behave as a commonly available ECU,
>> - * these default settings can be changed via sockopts.
>> - * For that reason the STmin value is intentionally _not_ checked for
>> - * consistency and copied directly into the flow control (FC) frame.
>> + * These default settings can be changed with the CAN_ISOTP_RECV_FC
>> + * sockopt to behave like other ECUs. The reserved STmin values are
>> + * rejected with -EINVAL.
>>    */
>>   
>>   /* link layer default values => make use of Classical CAN frames */
>> diff --git a/net/can/isotp.c b/net/can/isotp.c
>> index cea50bd78632d..01079ce4fa458 100644
>> --- a/net/can/isotp.c
>> +++ b/net/can/isotp.c
>> @@ -1808,9 +1808,17 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
>>   		break;
>>   	}
>>   
>> -	case CAN_ISOTP_RECV_FC:
>> -		memcpy(&so->rxfc, val, sizeof(so->rxfc));
>> +	case CAN_ISOTP_RECV_FC: {
>> +		const struct can_isotp_fc_options *fc = val;
>> +
>> +		/* reject the reserved STmin values 0x80 - 0xF0, 0xFA - 0xFF */
>> +		if (fc->stmin > 0x7F &&
>> +		    (fc->stmin < 0xF1 || fc->stmin > 0xF9))
>> +			return -EINVAL;
>> +
>> +		memcpy(&so->rxfc, fc, sizeof(*fc));
>>   		break;
>> +	}
>>   
>>   	case CAN_ISOTP_TX_STMIN:
>>   		so->force_tx_stmin = *(const u32 *)val;
> 
> [Severity: High]
> Does rejecting reserved STmin values in CAN_ISOTP_RECV_FC introduce a
> uAPI regression for existing userspace?
> 
> Since commit e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol"),
> isotp.h has documented that stmin is intentionally unchecked and copied
> into flow control frames.

Yes. That was a bad design in my initial implementation.
This patch makes the implementation more ISO 15765-2 compliant (as many 
patches in this set do) and points out that test programs can do such 
tests with CAN_RAW sockets.

uAPI regression is not really a point here. Severity High also.
Just rewording the commit message.

pw-bot: cr

Best regards,
Oliver

>  Existing conformance tests and tools like
> isotprecv that configure reserved STmin values will now fail with -EINVAL.
> 
> In the kernel, so->rxfc.stmin is only copied verbatim into the outgoing
> frame payload in isotp_send_fc() and read back via getsockopt.  Accepting
> reserved values introduces no kernel timer, driver, or state-machine issue.
> 
> CAN_RAW is also not a drop-in replacement for testing peer handling of
> reserved STmin values (such as clamping to 0x7F in isotp_rcv_fc()), since
> it lacks the ISO-TP RX state machine for flow control replies, blocksize
> counting, and consecutive frame reassembly.
> 

