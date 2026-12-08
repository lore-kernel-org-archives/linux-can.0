Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737869;
	b=s2oGbVKQ3veWojvGBptSf5tIu5+nf53UbtgOXNG9E9jUHgOotJdfQPm3sbKIG3V+0irC
	 NGzGx+kWoSBhWL8e6JJUlCVR8hzaorIDjBSfzkPChzFs+3gnOXXf0hpZEnmgw5R6D+5ly
	 C6lPl725kozP1l1MrczxSwI2617DR0NB1FDGJV3IUqZKEDv5rBOcTb/a4Miw+iHJnpZvP
	 2sOwQzvdG0184Uww704s5FXdMEJ2m7NlDHa8xIRwzyCxGSBpDRgOC5aDvbLG4vkcXLFD5
	 17YGEiTJX6dw37/DIGiR/cBRXx4wGvXBVfzZvUBIljCDSGvYIGiijF10NWnsnQPSksg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737869;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=66s6ndpGcp7jaTXUOZ1EicaWFEZVpD3RkoVN7Xio++c=;
	b=wuEaBmpN1hnxZUdZvhed2z2+dX+NC2YPHS4axyj9c3NW1ON7Y5mfMqu/AnXkPfA8uhd9
	 eQ9HgQmwTmUtcu2MaSkJsHcrs8b7OXmzT0mq6IJBZkfnT79lGS+SFwk7vYeiG5jvBohwD
	 uZWzSZ5YEb2c5ELG+NkabtZ7qcrU1U5sH0VGS5JM4qm26FqfzsCp8g1NiuQoFzqWE1dTX
	 CFHxc097Of57I56zonW34ra/hhO7xYXUMh16y13e2x6MbyTjl+OtRoPexpZGSmiLNPNZN
	 FRnkOFkkgYXOBU/YcjkeHft2lMo4bRU+XzPHr6fvaAo1A4zAQFu6Werb/MVxmgz2M1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=RzcXkQBQ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=7F7BdaNO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30811606A33A
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30811606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=RzcXkQBQ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=7F7BdaNO
ARC-Seal: i=1; a=rsa-sha256; t=1796737866; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=ZydaghA8CX4v3JAyeRBMcmQiryaKIy11RwrELSnGMXlwvjYzx/bgDYrAXG49pJ8Wfq
    9xMW6iiYAB9nGskpu8APC033eXoBM4nnzuLNsL+/WKnlWzglcbbzds9tiO2haLE/jCjo
    Zk0Wg4sr3jXM+TpsjN2CmxgWWvf6CanNP7hqdggeWRG/+eUeH+Wa9FbXZLmkFsUuaYF2
    IWqI++Bc2toSgkLPQUalzZDK68KKlNExDwVH2NtIGkykz80I0OQtku/IKdzZQp9ELuk6
    A3+RQnoCXiV5X/INoBPmEDV9ST0qPAiixhaJ5rb5i0uxdJEpvbZC+kZSqMWqumsjnQlh
    CWOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737866;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=66s6ndpGcp7jaTXUOZ1EicaWFEZVpD3RkoVN7Xio++c=;
    b=YUweK2FxSE/zkU1mxA7qkMcPMdJrkOxEBEhoO9XALbeyxxoqA8sU+PKBJhRR8u0B9d
    cZhBxnh1uwlb/vFHLa3X6P7EEJVEuY+beVrbNGOXQ2Z6Q4VzDn4DjYvMJRYpg2/T0393
    9RjcjxkdxS00Ltw6qgIaCBfSMQeSrlWKWhz5VzC+p8xy9ZAUIBf7P71i0OcLWHciW3aS
    1l8fqWBCoZN06PYH+7kNe1ntewWzScOqSmJUZYFecoIBUmr+muzCeWH1Bp29YhWlK5lB
    SrWY28AgmX7Scwl+COm8F3aLuhYZFE4g6UF0dpPjSiaC4OjzG2XscjdkJbkv21zTnq9Q
    FRig==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737866;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=66s6ndpGcp7jaTXUOZ1EicaWFEZVpD3RkoVN7Xio++c=;
    b=RzcXkQBQc98ObZEQ1W/rnnGCSytRumOF38Lfc3iHqauTZOvLB2UwuLVXX/W514gcwE
    9NUPNjLsJy+nnz7e6E16hsXJq77jAjhXIcQw/3J9HLyc7RM0+KihdTrX1iqFBDa6KOVk
    EywILErpnKtT4vqPm3f/QTNXKuaEZaz5myeQwvJr/3y3b/oCQF6DGu4i1ArVQ3QCsskm
    E9VD032CELqb0mMwaGCalW+/dpogDqmM3dJrsnZ6Bj1/HkCPBECq9LYKe7bD7khmKL5S
    pYKtaGqb+3DjMX4VTv5dI3+WC5rydZlFU5byWuHXJiooGi1V0qJ2eU6i+KsxPo5RUy6Z
    r9VA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737866;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=66s6ndpGcp7jaTXUOZ1EicaWFEZVpD3RkoVN7Xio++c=;
    b=7F7BdaNO9Pr+yAwVst4pREKR2KbI3NUROnD3h3O6bp0aFFmIpnDYjTTwmbSr5uJu2O
    LSPwybUb1u4be817e4DA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8Dp6wkY
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:51:06 +0100 (CET)
Message-ID: <0d378ca4-327c-4c7c-b9ec-8a1e09192578@hartkopp.net>
Date: Tue, 8 Dec 2026 14:51:06 +0100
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
Subject: Re: [PATCH can-next v7 19/24] can: isotp: introduce
 isotp_invalid_canid() to verify proper CAN-IDs
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
 <20261207-getsockopt-memcg-isotp-v7-19-7f0eff3b5354@hartkopp.net>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-19-7f0eff3b5354@hartkopp.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

 > This patch didn't introduce this, but since this code is being touched:
 > can the rx_id check here be skipped by a concurrent setsockopt()?
 >
 > isotp_register_rxid(so) reads so->opt.flags before so->conf_lock is
 > taken. The lock is only acquired a few lines further down in
 > isotp_bind():

[...]

 > Would it make sense to move the tx/rx CAN-ID validation into the
 > conf_lock section, after the so->bound check?

Yes. The rx CAN-ID check depends on the broadcast flags, which a
concurrent setsockopt() can change on the unbound socket until
so->conf_lock is taken in isotp_bind().

v8 moves the rx CAN-ID check into the so->conf_lock section after the
so->bound check and combines it with the check for different tx and rx
CAN-IDs. The tx CAN-ID check does not depend on the socket options and
stays in front of the lock.

v8: 
https://lore.kernel.org/linux-can/20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net/

pw-bot: cr

On 07.12.26 13:02, Oliver Hartkopp wrote:
> Move duplicated code into a separate function as preparation for the
> CAN XL support which will need this functionality too.
> 
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> ---
>   net/can/isotp.c | 41 ++++++++++++++++++++++-------------------
>   1 file changed, 22 insertions(+), 19 deletions(-)
> 
> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index 2b269db5cb3a..3be0c478e797 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c
> @@ -1607,10 +1607,27 @@ static int isotp_release(struct socket *sock)
>   	sock_put(sk);
>   
>   	return 0;
>   }
>   
> +static bool isotp_invalid_canid(canid_t canid)
> +{
> +	canid_t sanitized_id = canid;
> +
> +	/* sanitize CAN identifier */
> +	if (sanitized_id & CAN_EFF_FLAG)
> +		sanitized_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
> +	else
> +		sanitized_id &= CAN_SFF_MASK;
> +
> +	/* give feedback on wrong CAN-ID value */
> +	if (sanitized_id != canid)
> +		return true;
> +
> +	return false;
> +}
> +
>   static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int len)
>   {
>   	struct sockaddr_can *addr = (struct sockaddr_can *)uaddr;
>   	struct sock *sk = sock->sk;
>   	struct isotp_sock *so = isotp_sk(sk);
> @@ -1625,31 +1642,17 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
>   		return -EINVAL;
>   
>   	if (addr->can_family != AF_CAN)
>   		return -EINVAL;
>   
> -	/* sanitize tx CAN identifier */
> -	if (tx_id & CAN_EFF_FLAG)
> -		tx_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
> -	else
> -		tx_id &= CAN_SFF_MASK;
> -
> -	/* give feedback on wrong CAN-ID value */
> -	if (tx_id != addr->can_addr.tp.tx_id)
> +	/* check for correct tx CAN identifier */
> +	if (isotp_invalid_canid(tx_id))
>   		return -EINVAL;
>   
> -	/* sanitize rx CAN identifier (if needed) */
> -	if (isotp_register_rxid(so)) {
> -		if (rx_id & CAN_EFF_FLAG)
> -			rx_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
> -		else
> -			rx_id &= CAN_SFF_MASK;
> -
> -		/* give feedback on wrong CAN-ID value */
> -		if (rx_id != addr->can_addr.tp.rx_id)
> -			return -EINVAL;
> -	}
> +	/* check for correct rx CAN identifier (if needed) */
> +	if (isotp_register_rxid(so) && isotp_invalid_canid(rx_id))
> +		return -EINVAL;
>   
>   	if (!addr->can_ifindex)
>   		return -ENODEV;
>   
>   	/* so->conf_lock serializes the binding with isotp_notify() */
> 

