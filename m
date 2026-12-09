Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787165;
	b=ukClHZ2fLrfWhEMH3GOokz92hV6Ncswq7VkFllOxfodRRmz4zi/6/6MqzMFuQ70xlOnw
	 HlZUwL3ohCTR91CiDOS/P5WlBXCdkHmn6eDDu29TSkoE9q6/cEfwDf7gQ8kn8/RR4f0E6
	 AYKPG+RofDgk7jra0e9Cd6VWU9ON5/l/Qir3C9W4A2QQEKh2xXVvB3vYMA4bEk61mYb8y
	 zJxmJ79MwCXVbzPRU8h0aa7j2H2adQycRTlySbtf+EL3P54af0zw8DNbmwttYhqbADmTm
	 hI41CmLZw3ss1R9rDQU8GZf0MzgAMJMVPX8VLVDP9pGR6MbncidH56gFpiNPV22RIuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787165;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CSPjmjJyBflDDmePixZ7EbSZoWEzakLl+bVvzGMGxnw=;
	b=IWIYW3mNgoIjoEV6m/YnF/dGp7HzX+VWL+At6Jiu1eBdUWBMVQmKdwI4zLaAc1AAm2e4
	 JPgnESr39LEfJwU4eHRHB5youAF6LuZIqfOutYCny0ocRYit1r9KWDv6Gvpm7CgKEf0rl
	 sv9M5hFpo83QYqCoFiwVNgpUoemhIBXoGxnJF2ic2fMLINnRAZGujzZVL3Ug9ohrQB5rj
	 8qMvsNY4rPT8tDq0AlHzpNMe6QUM6u6chfJuuIQkAz1Ow1qXxlygVWVym+sfWP2LrBcpt
	 pgt1K8AJW/qZDwVomaxPQhqQ6Mlv5J6BZ+Ke1w9TM3unPuOttqHWEOtJV+5oL3duOBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UX9yGmGJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03433606A31D
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 03:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UX9yGmGJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30E31F0092B;
	Wed,  9 Dec 2026 03:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787164;
	bh=CSPjmjJyBflDDmePixZ7EbSZoWEzakLl+bVvzGMGxnw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UX9yGmGJC57L2/X4E5jMEkzqs0K7F3H5aC0/mu+tes5nwR2Pcm4D7Jv4Jk0PLGNfn
	 C7hMKIg2NHXJ83+Fc1FHmceQ3nrBwU1WEk5GOD9aeWdMP0Jlm4vht0QRbDowHHhVQN
	 Yk3CCsUpe82jGezJG2FwY/uzgeumwzlWU+6S91jnHA1zFojB0wYS7mP9fGMFf+w1OF
	 yOGzMieCnNG9zNCxUtVf0sxL67ph+9WymWo4TdIRR9inU6cuFqiHl6xCRl9suIqIO9
	 4FguDE1dtgghbDky9Op2TGPW7gToofwZNJVf2Pu1hRqbhjb58pqhVXXWTjk4MpLPLV
	 e0oNC54DWWHww==
Subject:
 Re: [PATCH can-next v7 09/24] can: isotp: add N_Ar timeout monitoring for FC
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, kuba@kernel.org
Date: Wed, 09 Dec 2026 03:32:44 +0000
Message-ID: <179678716423.3144.9830334714981075573@kernel.org>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-9-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-9-7f0eff3b5354@hartkopp.net>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch adds documentation
  (Documentation/networking/iso15765-2.rst, lines 217-219) saying the…

--

can: isotp: add N_Ar timeout monitoring for FC

This patch makes the receiver supervise the transmission of the flow
control frame using the local echo. The skb uid of the FC is stored as
an FC echo tag. The CF timeout (N_Cr) now starts when that echo is
received in isotp_rcv_echo(), not when the FC is requested.

> diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
> index 3f768ae1cde5d..1ab84754880cf 100644
> --- a/Documentation/networking/iso15765-2.rst
> +++ b/Documentation/networking/iso15765-2.rst
> @@ -214,7 +214,9 @@ where the ``can_isotp_options`` structure has the following contents:
>    ``CAN_ISOTP_FRAME_TXTIME_ZERO`` macro (equal to 0xFFFFFFFF) shall be used.
>    The frame transmission time is limited to the N_As/N_Ar timeout of 1 s
>    (1000000000 ns) defined in the ISO standard. It is added to the gap between
> -  the consecutive frames.
> +  the consecutive frames. The timeouts for the flow control (N_Bs) and the
> +  consecutive frames (N_Cr) are started with the local echo of the sent CAN
> +  frame, which confirms its transmission (N_As/N_Ar).

[Severity: Low]
Is this statement accurate for every CAN interface? It only holds when
the driver sets IFF_ECHO and returns the echo on hardware TX completion.

Without IFF_ECHO, can_send() in net/can/af_can.c makes the echo itself
as soon as the frame is queued:

net/can/af_can.c:can_send() {
    ...
		if (!(skb->dev->flags & IFF_ECHO)) {
			/* If the interface is not capable to do loopback
			 * itself, we do it here.
			 */
			newskb = skb_clone(skb, GFP_ATOMIC);
    ...
	err = dev_queue_xmit(skb);
    ...
	if (newskb)
		netif_rx(newskb);
    ...
}

On such interfaces, the FC echo that isotp_rcv_echo() matches against
so->fcecho only shows that dev_queue_xmit() accepted the FC. It does
not show that the frame was arbitrated or ACKed on the bus. Examples
are slcan, can327, vxcan, and vcan with its default echo=0.

On these devices the new N_Ar ETIMEDOUT path never fires for an FC
that the adapter accepts but fails to send. N_Cr also starts at queue
time, as it did before this patch. So this is not a functional
regression, but the new text overstates what the echo guarantees.

Could the documentation say that the N_As/N_Ar confirmation relies on
an IFF_ECHO capable driver? Documentation/networking/can.rst already
calls the af_can loopback a fallback solution.

[ ... ]

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index 37fc3d9fddc44..ea572b58be500 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c

[ ... ]

> @@ -1012,6 +1022,18 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
>  	 */
>  	spin_lock(&so->rx_lock);
>  
> +	/* the FC has been sent => start the CF timeout (N_Cr) */
> +	if (READ_ONCE(so->fcecho) == csx->can_skb_uid) {
> +		WRITE_ONCE(so->fcecho, 0);
> +		if (READ_ONCE(so->rx.state) == ISOTP_WAIT_DATA) {
> +			hrtimer_start(&so->rxtimer,
> +				      ktime_set(ISOTP_TIMEOUT, 0),
> +				      HRTIMER_MODE_REL_SOFT);
> +			goto out_unlock;
> +		}

The comment "the FC has been sent" makes the same assumption. With the
af_can fallback echo above, this branch runs as soon as the FC has been
queued for transmission.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354%40hartkopp.net
