Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.221
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796283278;
	b=m8Wq4WFM7Tm26HiaBZexnPXBKtqhtuVf5eZydNhnlW4lIUfTX1m3Fr5IQTvQoqprE7/u
	 RWhePH0g3gdS0gNFyI1a5br0vK7idr0uTVOsTNel2WRbzZ6Pvci55sH8i2mCsraygTCkO
	 AbqOysjpmuDbP+mlFBe5TUHxHSVUjNlmcDThKLMd1qk02E4IULSg9223Qt8hZCyE8XrDP
	 70r/1FdAx9fkuX9O1ylbdVHpH4tKeVxEi+8as8j782iKcLdVQTYcb1lh85hG6pa+hooYU
	 NxwyMlrJAoXvFcw6w+kUzR1lFgohvwO84j5RCVU0sboGYc1nRUBMTyQ5ytjUqs5BbhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283278;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ART5yDOYb2Ssaid5l2hsbPemVlFgpcPNTyR3NaCMrDY=;
	b=3lusqqP7D5CA8DVhyNvsy/I0sbn1Q1GtMMOTkkqKRMHUbm6qk/B/U/M2amf1/X3KwtVO
	 cByQVAn+tsml4DbNwGSa71qf9s6YdHU1YZHVqiuixu2TvzI5ViZP5lBmX8Gv3xPNCKooI
	 ZwL3ksU0dxk8khZFQIAzjkZtOUioVPLXW6TFZ2J0u2RLjy41acHC4uUEAFrT5HuMqXn8P
	 kguUTkc8BvN/gWMuJruNRZGUPizX5dintUpkHS6acVzfqg4u990JMJ+XQPeoH5OpbGCuo
	 FHV8H1vDK1d+s4WFwZjCN28CKgh+CQUgf/Y0FPVR4/ZDNEsoCOTX/Ld3t+NCadsZqHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=gqUQIr4e;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ogSbidQD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.221
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A74606A322;
	Thu,  3 Dec 2026 07:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A74606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=gqUQIr4e;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ogSbidQD
ARC-Seal: i=1; a=rsa-sha256; t=1796283268; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=su6o+TYNAfw5DnsahIdVYfOElgjVA9K3nSecLEYJftjZ1ekFtK3bkymGsFc4ZnbCSz
    Dv+oSUq3vobgt26IchoSyeMFN/dx8H7kFadQGXEFcIE9IHSO7oQBlmldGFK1vbZasDEs
    o0O5ap6nwRl5UmFQ5Zrxb9se5cw5IqwJVLbN1NFPneH0TNAC6HDeOll68sWP/phw8dJt
    f/agRi/HfcapJPZOY2NPhkNKvaGvooXqZqO8DxGt6QS0Vtks5hfbteJYhQ67yfRUVhXu
    dVY9uu094KIERXjeullwSxSN2f55zlcDXAU87dcLXB7yiBxw7LDEdXuar8HajAjXfVsj
    QDiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796283268;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=ART5yDOYb2Ssaid5l2hsbPemVlFgpcPNTyR3NaCMrDY=;
    b=TrkupDdUZxbUPqu/stNB+KiguZLRANU4dzFwHCpcj4VzgEoQCnbcpLAsZuNxAAKUJL
    W1OMSlt3i5EWIbf8o5s2/1IAVR5OdQazPNa0/vdKjc02+5NE/JnkLRQ2ILHRQak9M/YU
    81mIwulPeZL3V2w+N2mSMPlUNovREPhiNC80Ijun4E/iJeRKLSVF4uYn0fB3Lzw4HnDP
    Q0L/hfcMmB7HoZQ84ZjqBCd2U1X9gmoh1tudsUTKXg6r/vm2JSdnOp+Xk0r711kbtMDb
    2GBGkUEiJr4ghD9GPx1tLfQ7tz2mYJg2O0hd31a4Hfh9hBn2gjyqAZ3ip+nDav+s2bhB
    lg0A==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796283268;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=ART5yDOYb2Ssaid5l2hsbPemVlFgpcPNTyR3NaCMrDY=;
    b=gqUQIr4e4HwZfNyXE1Gb8mUmVJyel6RI6AUqtTdnASIwJby2irDQPoSNxR/wOSLDaV
    EEd+qqeaydGiDLlvVO7K7QECLEIFp5fsOP6xC6EZjVZ+5a1Mrok4U/sH7FT3xFQlGcn3
    OubKpbS7OHL6FJ5aQ+c0rPJPL6Z/3RbtCPuGzniXNPtAtO9K6ysjZbd/Er5wZlcayVYk
    5MjE2AFxS4YlZrG0Drf3o6Mk4QUYsMPp7lvdLQm6Zx/XU8ev52nf7b57Bu7wUk0IbhAw
    nzgyPQv4gduH0OHUiaJGp/iWWxZKGc1t6LJbJndTrgE2sQ4c6qxkEAH6wQM2JEqRIitK
    VySA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796283268;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=ART5yDOYb2Ssaid5l2hsbPemVlFgpcPNTyR3NaCMrDY=;
    b=ogSbidQDLm8dWiEOhRqAEM2ZyW2nwuj5Snds3HekAWBW9BY4E3D5Rw2qRfghIB60Z+
    IrYtiTPmmYE940dilWBw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tRkI16oOSW1Ti/f4Kp38="
Received: from [192.168.20.231]
    by smtp.strato.de (RZmta 55.6.3 SBL|AUTH)
    with ESMTPSA id Kfdf2a2B37YSQeA
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 08:34:28 +0100 (CET)
Message-ID: <eae74620-1481-497e-bb38-92345c17887b@hartkopp.net>
Date: Thu, 3 Dec 2026 08:34:23 +0100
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
Subject: Re: [PATCH net-next] can: gw: reject frame format changes in UID
 updates
To: Hungyu Lin <dennylin0707@gmail.com>, mkl@pengutronix.de
Cc: linux-can@vger.kernel.org, netdev@vger.kernel.org
References: <20261203023019.109-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261203023019.109-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Hungyu,

thanks for the excellent finding!

On 03.12.26 03:30, Hungyu Lin wrote:
> An existing gateway job keeps its original flags when its modifications
> are replaced by a UID update. cgw_parse_attr() selects modification
> functions using the flags from the update request. Changing
> CGW_FLAGS_CAN_FD therefore installs CAN FD data operations on a
> Classical CAN job. A CAN FD data modification can then touch 64 data
> bytes on a frame that only carries 8.
> 
> Reject UID updates that change the CAN FD frame-format flag while leaving
> updates to the other flags as before.
> 
> Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>   net/can/gw.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/net/can/gw.c b/net/can/gw.c
> index 8a5327d8a00e8..ff2542f388b66 100644
> --- a/net/can/gw.c
> +++ b/net/can/gw.c
> @@ -1122,8 +1122,9 @@ static int cgw_create_job(struct sk_buff *skb,  struct nlmsghdr *nlh,
>   			if (old_cf->uid != mod->uid)
>   				continue;
>   
> -			/* interfaces & filters must be identical */
> -			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
> +			/* interfaces, filters and frame format must be identical */

IMO the entire flags field needs to be identical.

#define CGW_FLAGS_CAN_ECHO 0x01
#define CGW_FLAGS_CAN_SRC_TSTAMP 0x02
#define CGW_FLAGS_CAN_IIF_TX_OK 0x04
#define CGW_FLAGS_CAN_FD 0x08

All these settings belong to the "interfaces and filters" category of 
information that are not intended to be changed inside a uid update.

Best regards,
Oliver

> +			if (((gwj->flags ^ r->flags) & CGW_FLAGS_CAN_FD) ||
> +			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
>   				err = -EINVAL;
>   				goto out_free_cf;
>   			}

