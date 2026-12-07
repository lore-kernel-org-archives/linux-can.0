Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796645170;
	b=aHbG/GPT+O/MECGaoeKLg4bc8ZkpxZU5AaF52vPdVYYtizQ1X77rztWa4BOSDAUkUF8i
	 f/CbM7Pc8XJynJbJXh+ct3x3Kptq9FyXyejLO7Fel2Z0MFnCzJnPcbj54QgwNXBTGvTE2
	 moipk7cWJocKya0oz5oHjg83cpWd/rh1wcoUM1c7nfWl8bwt2RigYJ/ghuNGHWZ0OJiAe
	 qZSvE9jj2NB933IafThnq3FHgFu/X2uY+q6cYLuBY+EqwoIny/5cb/VKHQmBkp6z/Kq0B
	 h0hRUInrvHv0PqxR7DythaFAvyxljiuQx9Lv7/dDMVptNqsNTzDctvXO6+0alsjvjkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645170;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d/S1LzWglCYABNpgahciAIvpIUxwgoNPLWzAoc3NUts=;
	b=dBFAR3FmHUxhsPUaD0b/PHxmJmjJvJRq91iwyti94Cf8CSTHMp5YjrFWuxM/QZ7Exxqy
	 SY7GH+vJLCYQ4fbti3U4oopVtYTxodWn/b9TinNpsnanm9xvsGDe7qEtxZsXDM6gNVCAd
	 ia/0jso7H2UR1yjASGkS16OuZ2VTF03g9Yq3XYvCT3cQe3v5WiWpVA9uWep4mcWVKRCFy
	 QN/cXTZOQnFrEvGeUc+f3zRYI3STaB0zZPzm98cDNi0hKt6JIIxf0TjuIuntk4Gi/0GS/
	 Y++JM6gaCF9Q6g21SbB2WgHTXSCOSvAO2BMkaZn1is6bjliS/L/XYZrwO6/6A67aplA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=WjXwxNrV;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=wZtfT1GO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4AB606A31D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB4AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=WjXwxNrV;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=wZtfT1GO
ARC-Seal: i=1; a=rsa-sha256; t=1796645165; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=bLn1noR5rghM9VUImbhobgM7k+/4vnW13e+S64M1otIEhkH734RMVdb74W5W2lAqnr
    TMWmBcMatD093hE1iGsMUFEjV5AzRefqotImY9p0e6Jr4rkaMaAGGhxBDCwLhyy4PEkS
    oXSuhMihTBqc8W5aJh9CX+ijP8d6bKJOrWa/C3syMzwcQUMyYS6lSN1s/qJ2wq8CRKlv
    vlWbRIJ+W1qvRAoSX30SXKuEspQ7iRxinZDg1sksnSCzSwGaMMisOf6qvsPxIryrHSXo
    EZFScmxVjJO57zWd5+OpmDgR3FI8Qsc0OEd9qwosMvsV5JPRZOttmIznP2Lw7wRosIqC
    ASAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796645165;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=d/S1LzWglCYABNpgahciAIvpIUxwgoNPLWzAoc3NUts=;
    b=Vt7zyEsJ3MP2YK85ySRcgFtwSRSxuodjcs1YY+WLHqh1OqcB9HI7MLpCpTSqx9iWzP
    iBiylLiLkAU+dwCjNSdnVim7XuROyiKlx9Ts1K1wIJBWsAzNnwB/LbepLdroGxBN9AYW
    kBAwWMbMc01jDthym7QUloezG5PHOFBo9F1Pn1DR59I23pzU5G86Y9uvJWHZFSS2xnQp
    vLh/porVwpSy2WwBYNGnrdqzK63BiS0X5qlTgzZO4hqvPdBe26kLjdRfixNT8WUCOOO9
    RLtiBAZaBoVzVI+SRvyEzxUprtZ0gNs8Ul6uYlFXMpLcqmKiw5pQV8ohgU0eU8DDXwzs
    YqFQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796645165;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=d/S1LzWglCYABNpgahciAIvpIUxwgoNPLWzAoc3NUts=;
    b=WjXwxNrVfi88Cgl7WdJJSywrM7VycxKUJonuInl8T/fJTL0ETMNxbYWWVV78787Q/P
    1R3KS02hW3iC34Em3AQsExJcHAoeLZNXehAUv6pBftAtiIzeEQBdbVzC9BRJRoTnBSMZ
    x1Q1SmA4g+pX3sLZ8SRXG23dCxNF7ctaFo44KqCXO9gJ72zIdNfaS+3M/X/PfDoqCkIs
    OA9BAt8zcdoybaNB5aB6mjoG7mHS5ZfSE78Xf/hDEhR6ndSa+d5dkBC/mQxoMc80DPSB
    r8fT0V2yOJv3vJmbJXGg7hoOE18UrQgQKIS5fKqApp3HUs62qlrUpqvmACQ6X68z8mR1
    NS0Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796645165;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=d/S1LzWglCYABNpgahciAIvpIUxwgoNPLWzAoc3NUts=;
    b=wZtfT1GOH1LLsEv+l/cLICC4eBM1NXTv1jPCcEr74f5fvGiT0TH5xNe57K+SMNfCBX
    2wD7mJ6blPXqkNyUDnBw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6800::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C65oH8
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:06:05 +0100 (CET)
Message-ID: <88bcb723-cf29-4301-914f-009b2006b898@hartkopp.net>
Date: Mon, 7 Dec 2026 13:05:59 +0100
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
Subject: Re: [PATCH can-next v6 09/24] can: isotp: add N_Ar timeout monitoring
 for FC
To: netdev-bot+sashiko@kernel.org
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, sashiko-bot@kernel.org,
 zihanx@nebusec.ai, o.rempel@pengutronix.de, kuba@kernel.org
References: <20261205-getsockopt-memcg-isotp-v6-9-9d42c52a90df@hartkopp.net>
 <179661083923.3144.11893253697401756457@kernel.org>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <179661083923.3144.11893253697401756457@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 07.12.26 03:33, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] This commit quietly fixes a regression introduced by the previous
>    commit in the series, "can: isotp: add N_As timeout monitoring for…
> - [Low] can: isotp: stale fcecho tag can hijack TX echo on UID wraparound
> 
> --
> 
> can: isotp: add N_Ar timeout monitoring for FC
> 
> This commit tags the flow control frame with its own skb uid and uses its
> local echo to supervise the FC transmission (N_Ar). The CF timeout (N_Cr)
> now starts from that echo, and a CF received before the FC echo also
> confirms the FC. The documentation is updated to match.
> 
>> diff --git a/net/can/isotp.c b/net/can/isotp.c
>> index 493bad6f9a6a4..a2817cf21cf0c 100644
>> --- a/net/can/isotp.c
>> +++ b/net/can/isotp.c
> 
> [ ... ]
> 
>> @@ -315,6 +319,10 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
>>   	}
>>   
>>   	csx->can_iif = dev->ifindex;
>> +
>> +	/* set uid in tx skb to identify the FC echo frame */
>> +	can_set_skb_uid(csx);
>> +
>>   	nskb->dev = dev;
>>   	can_skb_set_owner(nskb, sk);
>>   	ncf = (struct canfd_frame *)nskb->data;
> 
> [ ... ]
> 
>> @@ -1008,6 +1022,16 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
>>   	 */
>>   	spin_lock(&so->rx_lock);
>>   
>> +	/* the FC has been sent => start the CF timeout (N_Cr) */
>> +	if (READ_ONCE(so->fcecho) == csx->can_skb_uid) {
>> +		WRITE_ONCE(so->fcecho, 0);
>> +		if (READ_ONCE(so->rx.state) == ISOTP_WAIT_DATA)
>> +			hrtimer_start(&so->rxtimer,
>> +				      ktime_set(ISOTP_TIMEOUT, 0),
>> +				      HRTIMER_MODE_REL_SOFT);
>> +		goto out_unlock;
>> +	}
>> +
>>   	/* so->cfecho may since belong to a new transfer; recheck under lock */
>>   	if (READ_ONCE(so->cfecho) != csx->can_skb_uid)
>>   		goto out_unlock;
> 
> [Severity: Low]
> This is a corner case, but can a stale so->fcecho swallow the local
> echo of a later TX frame from the same socket?
> 
> isotp_send_fc() stores the new uid in so->fcecho before can_send().
> If can_send() fails, for example with -ENETDOWN or -ENOBUFS, the skb
> is freed and no echo will ever arrive. so->fcecho still holds the dead
> uid. As far as I can see, isotp_sendmsg() clears so->cfecho when
> can_send() fails.
> 
> There are other ways for the tag to be left behind:
> 
> - isotp_rx_timer_handler() resets so->rx.state to ISOTP_IDLE on the
>    N_Ar timeout without touching so->fcecho
> - isotp_rcv_sf() aborts a running reception
> - isotp_rcv_ff() resets to ISOTP_IDLE and returns early on its
>    validation failures
> - an ISOTP_FC_OVFLW sent while so->rx.state stays ISOTP_IDLE
> 
> The new fcecho check in isotp_rcv_echo() runs before the cfecho check.
> It jumps to out_unlock whatever so->rx.state is. can_set_skb_uid()
> takes its uid from the global skbcounter, which is shared by all CAN
> devices and namespaces. Once that counter wraps and gives the stale
> uid to a later SF/FF/CF from this socket, the TX echo matches
> so->fcecho and is dropped:
> 
> - so->echotimer is not cancelled
> - so->cfecho is not cleared
> - so->tx.state is not advanced
> 
> That transfer then fails with -ECOMM after one second.
> 
> This needs about 2^32 CAN frames.

Haha. Yes.

Fixed in v7 anyway. Thanks!

pw-bot: cr

> It costs one failed transfer and
> does not corrupt memory, so it is low priority. Still, the tag should
> not outlive the FC it belongs to.
> 
> Could so->fcecho be cleared when can_send() fails in isotp_send_fc()?
> For the other cases, would you rather clear it wherever so->rx.state
> is reset to ISOTP_IDLE? The other option is to take the fcecho branch
> only when so->rx.state == ISOTP_WAIT_DATA, so that an idle receiver
> never claims a TX echo.
> 
> [Severity: Low]
> 
> The final code is fine, but does this commit also fix a regression from
> the previous patch in the series, "can: isotp: add N_As timeout monitoring
> for SF/FF/CF"?
> 
> Before this patch, isotp_send_fc() never called can_set_skb_uid(), so the
> FC skb kept the can_skb_uid of 0 that can_skb_ext_add() sets. The FC is
> sent on so->txid with skb->sk == sk, so the socket's own FC echo reaches
> isotp_rcv_echo(). There, the only filter was:
> 
> 	if (READ_ONCE(so->cfecho) != csx->can_skb_uid)
> 		goto out_unlock;
> 
> When no SF/FF/CF echo is pending (cfecho == 0), the FC echo with uid 0
> passes this check and is handled as if it were a TX path echo.
> 
> The previous patch added the ISOTP_WAIT_FIRST_FC branch. With that branch,
> this sequence re-arms the N_Bs timer:
> 
> isotp_sendmsg() sends an FF
> isotp_rcv_echo() consumes the FF echo
>      cfecho = 0, tx.state = ISOTP_WAIT_FIRST_FC, txtimer armed
> the same socket receives an FF/CF on rx_id
> isotp_send_fc() sends an FC with can_skb_uid 0 on so->txid
> isotp_rcv_echo() sees cfecho (0) == uid (0)
>      hrtimer_start(&so->txtimer, ...)
> 
> Each further FC sent by the RX side pushes the -ECOMM timeout for the
> missing FC out again.
> 
> The baseline already had a smaller form of this. In ISOTP_SENDING with
> txfrtimer pending, the FC echo restarted txfrtimer and delayed the next
> CF.
> 
> This patch closes both paths. can_set_skb_uid() gives the FC a uid that
> is never 0, and the fcecho match now runs first. However, the commit
> message only says:
> 
>    The FC is now marked with a separate skb
>    uid to identify its local echo which enables the start of the CF timeout
>    (N_Cr) at FC tx confirmation time.
> 
> If someone bisects to the previous patch, or picks it up on its own, they
> get the N_Bs re-arming. Nothing tells them that the two patches belong
> together.
> 
> Could the commit message say that the new uid also stops the socket's own
> FC echo from being treated as a TX echo? Could it also note that the
> previous patch depends on this one?
> 

