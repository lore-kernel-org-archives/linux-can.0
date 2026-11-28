Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888477;
	b=B21sLC5KFBhj0PmLlwzyQ0Tf8DAbVVf4+SEb9ymY1O8Re08nTMYGulmkQmHoseUgGXgZ
	 MnE9W+Qrv4+g26k7AfrdFnInxUxIdbxT5Qo+UNHdtMJ7/B8XJOlhbprvDifyFDnN41D2X
	 Mm3YAYRo8Rd0/rJiNy8n9FB7oIETQ4Lhs0tiM2095ELwsmnJ7YJ4cDbXQc6YjaC7g+clR
	 UnDgIUKj1v1b3YhpCM0WGJOqWPKxKURhvgOhHfSJWhguXSbUeLLJlqZAYRf1zhe+9LlOB
	 VmlAt26fCDhUEOyRX+Jop7vSH+P1Ods5VXzKhgTEx8KjK7sjBOcT+XajgWKEXukKAog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888477;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gCCFcBhtANbKJubFHhgdfFhMQCHfYzjoW5trVgtxfAc=;
	b=2aTSKbPREyTCC+sxku4tI3UOaqf58SduIcO1SszaiQ4+kJdb1wE1MmqPO0kmBWoL3+zz
	 htAzjc12HnuJVfdELIc3ghmI8RXNprda9ImD19jvcU+d7qAYRkhUETDWEvEjeLTRPTH5U
	 2uoVuW+wwJjXcM/pd/RD8ru/uOuxzHj8YeA67inqGDcA5StsCCooA8lx4KS7jYJxnHa0f
	 0Z5+RiTiSXgaPpVyXZqC3P1ziIwzPYDLhQLT5DqIFAhZJ8AjRP4zkIfKTy1532vNmWBhY
	 cPC44dq/4HlFlqujzX58t/svQ/1DuhT10fXZV4js1doVSgbbolAG/TjUTeDFte63ctQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UMRPfMZS;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=I9RKR1DH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46CC606A31C
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46CC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UMRPfMZS;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=I9RKR1DH
ARC-Seal: i=1; a=rsa-sha256; t=1795888456; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=s++nWaxtYN9h6vZVWxMo/3Jr3qJyN4H03yJUxQAQwmxNxRXtVrnIaacXeV5RcuOV+V
    P4Ol2q+DGCVVtqvywe0QhYqBGdKxfD06tiO03SnHgm72JUhYO8yvIUSbfUXM/OI3LmhN
    wWeS+EuD+6DGQvZlcGep+M5nLKT/FuLXePs3m4jzZTFNHEEyItoy45No2/isSKUSw2w6
    kRulQBEv63zsDwZbk2h1MmHgquDsVxBxIHclO7jk9Bi4LbXrp7FQSsOLmhbd3Rm7OdOf
    HhSMvXhpQZgV5ZMK2FoQLob1oZ9izEAUJmNG0A2fu6KI0L9M4uMQp9+qkFpIhH9XqaC4
    cmpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888456;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=gCCFcBhtANbKJubFHhgdfFhMQCHfYzjoW5trVgtxfAc=;
    b=q6Fj2l93JZKzb0oG352UJjDoE5oKz8eiS5QLBZDDUAAyMgW17KDoyMIQUp5Brtezq3
    FDLQSn6EdCebB9UUt6OBVXJSkDFHD3EIWfviG3nWljI791G8FhW+SYowMqvBXwwbhGOK
    59mzNX/UZjBqk0C5izSSvXtUjY1Cc9m/rOSRHqn/STRhOiONkTiaOKxPtvEbhpp24sXJ
    4xNGo836uyeD9j4zpxabVvqgVr+mhfVerOJA5AmtDSwl7dVP/k28CrljRv00WQOkGoLZ
    nMdXMSEjCn7zhksMJ+NzeZ/mxPlT2c4qKtgsoNFoW0QU+918zDHf3wLeyRmWEwDm1xXk
    Ix9w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888456;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=gCCFcBhtANbKJubFHhgdfFhMQCHfYzjoW5trVgtxfAc=;
    b=UMRPfMZS4u0K60dB849FWDG0ykzYtTQqIqxQUdoWL6c7JEK2ZFS37Oj/fBw2Qa5Pi3
    H8mKqTIzE3IYbjZ6UOCFKA92HwfGR8aaPO//Q0QEXH8/LjNX9VlPh1c3mt1UGplh/AiJ
    iMoQUqkWBoc4T69mnC6wrggDG5nz0TOVvK9x4JF0/IbQ3fo1IEf65rVADMQt3r/JxW/m
    DuGYUQzQIFekczbA5spnAeePGFzgTbgBx0sPfiwH0y658vue8Cw4JipIAMHtGtP8csm1
    UBAziWGCCFhQwwv9AgZCFaImjrMOJvqFrvxboetRH9xS8/QLaE5+wk9GuiWfZer25yVf
    1JEQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888456;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=gCCFcBhtANbKJubFHhgdfFhMQCHfYzjoW5trVgtxfAc=;
    b=I9RKR1DHVBN6TJcmESi1q2UOB78EeJJnrdSdGQNbm5ex0OuUrXrJx5CR97nN9vlovK
    L6ynOBdbc8vXh6tFXxCw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHsG1WP
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:54:16 +0100 (CET)
Message-ID: <0ef5e5b1-a3e0-46e8-b4ea-ad99705780d4@hartkopp.net>
Date: Sat, 28 Nov 2026 18:54:10 +0100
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
Subject: Re: [PATCH can-next 00/22] can: memcg accounting, CAN_ISOTP fixes and
 cleanups
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>,
 Zihan Xi <zihanx@nebusec.ai>, Oleksij Rempel <o.rempel@pengutronix.de>,
 Wentian Ye <yewentian395@gmail.com>
References: <20261126-getsockopt-memcg-isotp-v1-0-681ef8d8c2c9@hartkopp.net>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261126-getsockopt-memcg-isotp-v1-0-681ef8d8c2c9@hartkopp.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello all,

thanks to Sashiko for the review of this series.

I've addressed the findings for the patches 5, 6, 8, 9, 11, 12, 13, 14,
16, 20 and 22 in v2. The changes are listed in the v2 cover letter.

The high severity finding for "can: isotp: reject CAN_ISOTP_CHK_PAD_DATA
without CAN_ISOTP_RX_PADDING" was correct: rejecting the option also
broke the working CAN_ISOTP_CHK_PAD_LEN | CAN_ISOTP_CHK_PAD_DATA
combination without CAN_ISOTP_RX_PADDING. In v2 this patch is replaced
by "can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without
CAN_ISOTP_RX_PADDING", which fixes check_pad() as documented.

v2: 
https://lore.kernel.org/linux-can/20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net/

pw-bot: cr

Best regards,
Oliver

On 26.11.26 22:05, Oliver Hartkopp wrote:
> Patches 1-3 are the remaining CAN patches of the former lock_sock() and
> memcg series, whose first patches have been applied via the net tree.
> They are followed by CAN_ISOTP fixes and cleanups that have been found
> while preparing the CAN XL support for CAN_ISOTP.
> 
> Patches 1-2 read the CAN_RAW and CAN_ISOTP socket options under
> conf_lock, so that a concurrent setsockopt() can not lead to a mix of
> old and new values in getsockopt().
> 
> Patch 3 enables the memcg accounting for the CAN allocations that can
> be triggered by unprivileged users (socket structures, receivers,
> CAN_BCM ops and frames, CAN_RAW/J1939 filters, the CAN_ISOTP TX buffer
> for large PDUs and the J1939 per device data).
> 
> Patches 4-8 improve the CAN_ISOTP socket options:
> - check the CAN_ISOTP_OPTS values before applying them
> - add the documented frame transmission time (N_As/N_Ar) to the
>    protocol timeouts
> - reject undefined CAN FD tx_flags, reserved STmin values and
>    CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
> 
> Patches 9-14 fix the CAN_ISOTP reception against ISO 15765-2:
> - drop frames without N_PCI and FFs with an invalid length extension
> - check FF_DLmin and the data length of the last CF
> - do not send FC.OVFLW in listen mode
> - ignore invalid SF/FF frames without terminating an ongoing reception
> 
> Patches 15-22 are cleanups in preparation of the CAN XL support for
> CAN_ISOTP.
> 
> As patches 4-14 reject socket option values and frames that have been
> accepted before, they are intended for can-next and do not carry Fixes
> tags.
> 
> ---
> Oliver Hartkopp (22):
>        can: raw: read socket options under conf_lock in raw_getsockopt()
>        can: isotp: read socket options under conf_lock in isotp_getsockopt()
>        can: enable memcg accounting for user triggered allocations
>        can: isotp: check the CAN_ISOTP_OPTS values before applying them
>        can: isotp: add the frame transmission time to the protocol timeouts
>        can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS
>        can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC
>        can: isotp: reject CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
>        can: isotp: drop frames without N_PCI
>        can: isotp: drop FF frames with invalid length extension
>        can: isotp: check the minimum FF_DL
>        can: isotp: check the data length of the last CF
>        can: isotp: do not send FC.OVFLW in listen mode
>        can: isotp: ignore invalid SF and FF frames during a reception
>        can: isotp: drop inline keyword, let the compiler decide
>        can: isotp: rename rx_lock as it has become state machine lock
>        can: isotp: introduce isotp_invalid_canid() to verify proper CAN-IDs
>        can: isotp: rename variable for the required content length
>        can: isotp: rename checkpad functions returning bool values
>        can: isotp: change return type of functions to void
>        can: isotp: rename pointer in isotp_rcv() prototype
>        can: isotp: introduce CAN_ISOTP_MIN_TX_DL
> 
>   include/uapi/linux/can/isotp.h |   3 +-
>   net/can/af_can.c               |  12 +-
>   net/can/bcm.c                  |  10 +-
>   net/can/isotp.c                | 380 ++++++++++++++++++++++++-----------------
>   net/can/j1939/main.c           |   2 +-
>   net/can/j1939/socket.c         |  12 +-
>   net/can/raw.c                  |  78 +++++----
>   7 files changed, 291 insertions(+), 206 deletions(-)
> ---
> base-commit: e1055cbfd6eb578417f3ce983cf44462e8465267
> change-id: 20261126-getsockopt-memcg-isotp-052433c7adda
> 
> Best regards,
> --
> Oliver Hartkopp <socketcan@hartkopp.net>
> 

