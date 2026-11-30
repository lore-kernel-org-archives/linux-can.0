Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029089;
	b=hq10PpC1NbhQF53m1ozsilSDfzD0OEMMRcE76x2JIfnXam0n/dvfg17JqwiWtL6Z7DK/
	 y/mV1i+z4nFW/85nJK2CYCHtwRD4TRImNRCrIbiknYm0fYvYI52zSw9yYASb1vnP9DrRh
	 CIVX9yocw6FQl4dGde4qlEWb543AgEugYx3JN/iq9xdv84stLhmw5MKWTPhcoV0an7dAw
	 iPuoq4/vSMKHDdcZPZf3Y4zF0wyRchem5NEXnEPMwQml3iAtjU+SJXO2Bjycwr86udbk4
	 l5YecskBFcwz3OY+jNHb8hMjbxLWCkIMDRMHYDxN9bbPfz3g5CSBW5Gpnej4eR5AYbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029089;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kUwhXmxtflLL8ftLFE3IJPqn+5GXG8/dHlFevLSsDhQ=;
	b=hcujZl4JbT6N6w6Px8FGFSqFEiWuXenTMmzunDDjtWnIj7Qr5enry2muVxISFejgOoF3
	 3YVFqzxgTl6eKIWREkJ9bdRY/9UND4FkeQ9yEUVamyrIcy2lz5c+pH9xX29zThz9cWpp3
	 hDmqyyncmVtfOsJJjzmmeyOAzdknt6uDIBMNLL5JD6GzG8iWXUvaSggc3rKJ43Z4nO5aL
	 m4yh3QMyQIvQA19FlZevYVPuF9FYJS7936RbZ4gKVx0e98SSjO7M1p5h3MsQvRMMSke8n
	 /gz/wz+GhH8sP+wWGbcTJCuNOwu6fH1biT0TrZQ5QjHDpXERMnzZH9+c0Pfa3et2vRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=QRvY4G5J;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=pTlWwClM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.21
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [85.215.255.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A155D606A330
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 08:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A155D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=QRvY4G5J;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=pTlWwClM
ARC-Seal: i=1; a=rsa-sha256; t=1796029060; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=OedPsSWVQRVuuohM/AUVvbPmQovWjHILTMjXYS+37eVd1IPjkNm28a7gSFhu5QK+Aw
    c8LhxdspNjhaiYD1dnTRnbeXSk172Bf5fzpPadDRa5GcmQgK495LnoD1ANaH7l9Nxl5t
    GsauNSjBd5zTEGEwp4W8fAJLJlmaiYQJOmUrQG8ZBWYSWncVno4vk9YA0UaE+K1JJagg
    kEnfnHFlRVZSYQpSscD62DGAij3+4WS3PtZ6IuwOAgPzBmQLPubOsCq7vK68+ibrO7YK
    DI7l914KKUfoheTcmobC1S8XKcN1MNQhVlO1FL1wSPmRZTUSWuYNi2yJx2+HDfJs1Et6
    uurA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796029060;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=kUwhXmxtflLL8ftLFE3IJPqn+5GXG8/dHlFevLSsDhQ=;
    b=UgY1nQ7BlBdqqF7+9npUP0976KB8jCFdgdUO46uS42ITCAiswJRiB0gtI01e4r3Wp1
    HYvvd+QfwFPQjuhoBYSZwq3hy97PV7CLZLPtAJORXl0XgfBtBHgkM4E7is2So3Zkutxn
    3FDqKjaIFIwWhWjoffhusXLtOicLD6gDkujEx4chU0r725p1HOrXuD+2HnnBU1BHeoMg
    1FBxFaefxJkpooMr6XB+XCT1U90/kEpR24fSgdkmDFjpw+qedQNR2OxYACJoSSZm8mMZ
    NsblGP6VNnOpND7rLYTfw/k+liZbPZszFYuTn8jN8RaEPyyU1j3N/FOPvL7xrl8Jp9Fh
    FHtA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796029060;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=kUwhXmxtflLL8ftLFE3IJPqn+5GXG8/dHlFevLSsDhQ=;
    b=QRvY4G5JEuHj/QRwrCuGsWK5vCxsanZH4/+OxaxeO/drjevVwLKxeHwWpJLt9dAZ7z
    sTKlTdxWnjTUYQsIHfAl8WHHu5BaVyyYSePAoQMpam2nKvFjWvdBNkO8nHYhwImUgia1
    buCDDAUv8cZUYdYKpQr6GtVG9ZJ5XE5ZuG3wtJRrJlsF922ojgFFyoxPjOxsnIeIfCIo
    FVAIad3a0oalpnlus4ByxHDCQVuS9x/7VG/O4yGVBefuZmrVa0Ippij+bZctz6DPCHaF
    o2fU96Vtg4ky6/46b9/hkg+YH8RpdrPQczWFn6OdMvfNNjCjCoCC0MKG9PRp974mtxgk
    3WmA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796029060;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=kUwhXmxtflLL8ftLFE3IJPqn+5GXG8/dHlFevLSsDhQ=;
    b=pTlWwClMevK4SesNa4s6ze6PHFj90gqc/LSUKLtT2H+xgnwn+tEV2nAwIlDgBT9rrk
    8xOcny3DsopIDDz3AzCA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AU8ve5WX
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 09:57:40 +0100 (CET)
Message-ID: <0627739f-e18a-4808-9b84-48aa7697d3df@hartkopp.net>
Date: Mon, 30 Nov 2026 09:57:34 +0100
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
Subject: Re: [PATCH can-next v2 00/22] can: memcg accounting, CAN_ISOTP fixes
 and cleanups
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 Zihan Xi <zihanx@nebusec.ai>, Oleksij Rempel <o.rempel@pengutronix.de>,
 Wentian Ye <yewentian395@gmail.com>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Marc,

I really don't get behind the sending process delay of Sashiko review 
mails after he has finalized the review:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4%40hartkopp.net

Anyway there are some wording and documentation nitpicks that are worth 
to change for a "fixes and cleanups" patchset. So I'll send a v3 with 
some updated documentation (no code changes).

Best regards,
Oliver

pw-bot: cr

On 28.11.26 18:48, Oliver Hartkopp wrote:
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
> Patch 4 fixes a CAN_ISOTP socket in listen mode that sent a FC.OVFLW on
> the bus. It carries a Fixes tag and applies to net as well.
> 
> Patches 5-10 improve the CAN_ISOTP socket options and timing:
> - check the CAN_ISOTP_OPTS values before applying them
> - add the frame transmission time (N_As/N_Ar) to the CF broadcast gap
>    and to the protocol timeouts and limit it to the N_As/N_Ar timeout
> - reject undefined CAN FD tx_flags and reserved STmin values
> - ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING as
>    documented
> 
> Patches 11-14 fix the CAN_ISOTP reception against ISO 15765-2:
> - drop frames without N_PCI and FFs with an invalid length extension
> - check FF_DLmin and the data length of the last CF
> 
> Patches 15-22 are cleanups in preparation of the CAN XL support for
> CAN_ISOTP.
> 
> Patches 5-14 only affect invalid configurations and frames or tighten
> the uAPI and therefore do not carry Fixes tags.
> 
> Changes in v2:
> - can: enable memcg accounting for user triggered allocations:
>    added Acked-by from Oleksij Rempel
> - can: isotp: do not send FC.OVFLW in listen mode:
>    moved to patch 4, describe the impact on a correct listen mode
>    configuration, add Fixes tag and Cc stable
> - new patch: can: isotp: add the frame transmission time to the CF
>    broadcast gap (also fixes the unit of the forced stmin values in
>    iso15765-2.rst)
> - can: isotp: add the frame transmission time to the protocol timeouts:
>    limit frame_txtime to the N_As/N_Ar timeout of 1 s from ISO 15765-2
>    instead of 100 ms, document the limit in isotp.h and iso15765-2.rst
> - can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS:
>    state the intentional uAPI tightening, always set CANFD_FDF for
>    CAN FD, document the accepted tx_flags
> - can: isotp: reject CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
>    replaced by "can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without
>    CAN_ISOTP_RX_PADDING" which fixes check_pad() as documented instead
>    of rejecting the option
> - can: isotp: drop frames without N_PCI, check the minimum FF_DL, check
>    the data length of the last CF: describe the impact and the reason
>    for the missing Fixes tag in the commit messages
> - dropped: can: isotp: ignore invalid SF and FF frames during a reception
> - can: isotp: rename rx_lock as it has become state machine lock:
>    fixed typo in the subject, updated the locking comment in isotp_rcv()
> - can: isotp: change return type of functions to void:
>    removed the trailing return statements
> - can: isotp: introduce CAN_ISOTP_MIN_TX_DL:
>    use it only for TX_DL checks, separate block in isotp.h
> - Link to v1: https://patch.msgid.link/20261126-getsockopt-memcg-isotp-v1-0-681ef8d8c2c9@hartkopp.net
> 
> ---
> Oliver Hartkopp (22):
>        can: raw: read socket options under conf_lock in raw_getsockopt()
>        can: isotp: read socket options under conf_lock in isotp_getsockopt()
>        can: enable memcg accounting for user triggered allocations
>        can: isotp: do not send FC.OVFLW in listen mode
>        can: isotp: check the CAN_ISOTP_OPTS values before applying them
>        can: isotp: add the frame transmission time to the CF broadcast gap
>        can: isotp: add the frame transmission time to the protocol timeouts
>        can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS
>        can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC
>        can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
>        can: isotp: drop frames without N_PCI
>        can: isotp: drop FF frames with invalid length extension
>        can: isotp: check the minimum FF_DL
>        can: isotp: check the data length of the last CF
>        can: isotp: drop inline keyword, let the compiler decide
>        can: isotp: rename rx_lock as it has become state machine lock
>        can: isotp: introduce isotp_invalid_canid() to verify proper CAN-IDs
>        can: isotp: rename variable for the required content length
>        can: isotp: rename checkpad functions returning bool values
>        can: isotp: change return type of functions to void
>        can: isotp: rename pointer in isotp_rcv() prototype
>        can: isotp: introduce CAN_ISOTP_MIN_TX_DL
> 
>   Documentation/networking/iso15765-2.rst |  27 ++-
>   include/uapi/linux/can/isotp.h          |   9 +-
>   net/can/af_can.c                        |  12 +-
>   net/can/bcm.c                           |  10 +-
>   net/can/isotp.c                         | 346 ++++++++++++++++++--------------
>   net/can/j1939/main.c                    |   2 +-
>   net/can/j1939/socket.c                  |  12 +-
>   net/can/raw.c                           |  78 +++----
>   8 files changed, 291 insertions(+), 205 deletions(-)
> ---
> base-commit: e1055cbfd6eb578417f3ce983cf44462e8465267
> change-id: 20261126-getsockopt-memcg-isotp-052433c7adda
> 
> Best regards,
> --
> Oliver Hartkopp <socketcan@hartkopp.net>
> 

