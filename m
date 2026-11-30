Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.220
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044937;
	b=sGhUtV1FejO0mqwP4JE39QZQ1zoBXXfcDcNGRSQ3iDPlnCUok+N2mt4aEVJaSDGjuOIt
	 6CjaPrGcYVNXPooO0h67Vcr/I+wV898U+7MAC0bh1L8Z0+v28BQkbY5J/o9sXaa0yOKV/
	 4JUpQWaB4qLECoGxhDxcHiSbo8V9bKm47yA7n7hsfxXXeYHcc8MiAd7wSVKIcBBF2zQUa
	 qziK2UA6xIBDh/xXZBOVmQbrXcZp/NqbXCvDy80993S0gp3Mn6JvtqGVeo69qmZyJqFiZ
	 GOB3Hfs5b/96JIOH0wAd1yJlFZGnQ9xQH3FHvdhQjX9ijmIIM2KGapvi2C5vZsONG5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044937;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LQQjjOCETeW8+vr/vVnqvAu1ZC37mn/pIHStIr2zEG4=;
	b=Lp1rp6AMDM4najNF6jpXo1CHFWfpjAWBXG1W2x+XG2PB7xN4D1kCQqvja2igrKqW00On
	 WsYzZ6R5+5PcjIHSA8M5BhKkNipcUxua8IcwaQBMJ7p/ox/jfQXMwP07GgXkPIBYKPaY5
	 E4s7CU2iCLWb6RNrutvTb1IqY18I7tWY7yp4+sW4hH+KivYTa8FkUAvPGjR6qdmfwRdk1
	 qirU6ksKn5g0r7UP7pEusb2pSYhv7RdAuuDq9DiWNe7oYykYi0hTeBLD1UTrOjSf4RF6W
	 Xa2hczw7rKEVclYHfmNfv+3GnwqhUmjfTR5L880j5L29jsPCGjA8g/N/fb37P0kjwdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=JppxrAvD;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Ru++nbBG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.220
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F0A606A696
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F0A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=JppxrAvD;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Ru++nbBG
ARC-Seal: i=1; a=rsa-sha256; t=1796044928; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=o4JYw8Mw6dqueujyVSRL1jbn9reg7dNteLYq6gozpOM736bkOHWfNM97VUFuzn7A9P
    mL7iYOJxOY8RJXKKZf8bZE3BfFDwxjV0CRN7eKJKNzCwuLFOYoEO0LyXXZSDRp6PWEo8
    GTMEqp1VkAhkWM2K5QeYhg0SA1MgEF62Kvv3fjf4HGHz4KKpqqBYylHpzo9gxZX2rwr4
    MNe4ndfLF+68YmyDkJHwKa3hGMpjrHZduJCTF6DYrXL40jgvIPngc2pmKqcgFEvp+CIK
    sX//gcr5s7dlXMzzU51Wof+fOFGA3/yYc9xVUNybkCr+QHt/nJe87uXlWJCyJYokyO3U
    aRmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044928;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=LQQjjOCETeW8+vr/vVnqvAu1ZC37mn/pIHStIr2zEG4=;
    b=jTfqKw+3alWZRKBP+ciKQohyE9NYfRcNcnfDnepweAQm0JWnidI933wyZZn5evWENn
    +JkoKJyrDtA4W3HLFb77d0d8tLwJFzAhBwFVW6FsFN4KspoV8ZU2S/PXm6/3OMX35s9E
    sA02EkrQbxp5bXoupL2mrtNTVpJvGw+gEtMAf9GeVl1/DcnId69TI+MOyXldZRdAAvh+
    jid2pQjq0M1UneUCM3YCXpfv+T1vHHqZDwLU28fYcAth4gDLAMjOFmt8gV6suNLvEizj
    KRmUWCKfj6CX4WFDI4Ri6kttu00bQzF3qetjv8cw/9y2LbivR5Bo1oisFdgELgF6Pfnh
    vS0g==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044928;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=LQQjjOCETeW8+vr/vVnqvAu1ZC37mn/pIHStIr2zEG4=;
    b=JppxrAvDghUjdRGiOv074AUzrgHIvcyf7Vcg6ZVoGyKJkqvTGwAGvNZvjcM1hcLk2M
    ULVqhdwVcFYeRamTZfDDvdCZvHH+Ta8zpLWwypvWZfap6CPqwE7weVU/xtVXRbLjDyex
    XpovuzmQ9PSsGiheLu+fYmaVEr0N2C/db+KXqxICbfPHHe/OttxpMb7Yb2GPmr5zXdt0
    N2AKebcT2zRum66G206mpAHP0m8mPE/8M1a6gRy9b7hc59vGXqE2H9X4f5HXbdYYhMaS
    xFnZxEXxxuoWlT3yDaowCeLIelwphvVtb0ICC7/jB+W16kHXo5aCL8LMfyI3KJp3ZHyh
    1Fig==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044928;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=LQQjjOCETeW8+vr/vVnqvAu1ZC37mn/pIHStIr2zEG4=;
    b=Ru++nbBGgZ+FR+uUcBbIKZ/MxALxGCEkHG4yOmRHaSdD8aa6vML1t354IgRYuUJoL/
    M1X6bnl2dHOiuxdNjhDA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDM87Ud
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:08 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Subject: [PATCH can-next v3 00/23] can: memcg accounting, CAN_ISOTP fixes
 and cleanups
Date: Mon, 30 Nov 2026 14:22:03 +0100
Message-Id: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOTQ6CMBSEr0K69pm2/BVX3sO4KOUB1diSthIM4
 e4W2BgT43IyM9/MTDw6jZ6ckpk4HLXX1kSRHhKiemk6BN1ETTjlBWO8gA6Dt+puhwAPfKgOtLd
 hAJrzLE1VKZtGklgeHLZ62sAXoqQBg1Mg193xz/qGKqzcNdtrH6x7bR9GtjX+zY0MKBSCYSsao
 biqzr10IcaGo8F9Z+SfJPGTxCOJplktqxxZKbMv0rIsb5bWv8UlAQAA
X-Change-ID: 20261126-getsockopt-memcg-isotp-052433c7adda
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, Sashiko <sashiko-bot@kernel.org>, 
 Zihan Xi <zihanx@nebusec.ai>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Wentian Ye <yewentian395@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=6783;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=cqkrY9SauZXHhdqR8nbzhLjcww9Jwe/S3gqg9wgYS1A=;
 b=5Ycl//F4uruSHECyBX4Uzd+SRbxNCuXxybWN9+styhXtSKr2ZJAqelzGpS5zDUfOeG5nvvsma
 1X6SCcXvaRaBvCGzhv30jA9JoVIrm5tdVOLtaR1MRK4N6yFuJFih+/V
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Patches 1-3 are the remaining CAN patches of the former lock_sock() and
memcg series, whose first patches have been applied via the net tree.
They are followed by CAN_ISOTP fixes and cleanups that have been found
while preparing the CAN XL support for CAN_ISOTP.

Patches 1-2 read the CAN_RAW and CAN_ISOTP socket options under
conf_lock, so that a concurrent setsockopt() can not lead to a mix of
old and new values in getsockopt().

Patch 3 enables the memcg accounting for the CAN allocations that can
be triggered by unprivileged users (socket structures, receivers,
CAN_BCM ops and frames, CAN_RAW/J1939 filters, the CAN_ISOTP TX buffer
for large PDUs and the J1939 per device data).

Patch 4 fixes a CAN_ISOTP socket in listen mode that sent a FC.OVFLW on
the bus. It carries a Fixes tag and applies to net as well.

Patches 5-11 improve the CAN_ISOTP socket options and timing:
- check the CAN_ISOTP_OPTS values before applying them
- add the frame transmission time (N_As/N_Ar) to the CF broadcast gap
  and to the timeouts that are started with the transmission of a CAN
  frame and limit it to the N_As/N_Ar timeout
- use the N_As timeout of 1 s for the local echo
- reject undefined CAN FD tx_flags and reserved STmin values
- ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING as
  documented

Patches 12-15 fix the CAN_ISOTP reception against ISO 15765-2:
- drop frames without N_PCI and FFs with an invalid length extension
- check FF_DLmin and the data length of the last CF

Patches 16-23 are cleanups in preparation of the CAN XL support for
CAN_ISOTP.

Patches 5-15 only affect invalid configurations and frames, tighten the
uAPI or adjust the timeouts and therefore do not carry Fixes tags.

Changes in v3:
- can: isotp: add the frame transmission time to the CF broadcast gap:
  explain the missing Fixes tag for the unit fix in iso15765-2.rst
- can: isotp: add the frame transmission time to the protocol timeouts:
  add frame_txtime to the CF echo timeouts as well
- new patch: can: isotp: use the N_As timeout for the local echo
  (1 s instead of 2 s, document ECOMM for the local echo timeout)
- can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC:
  state the intentional uAPI tightening, update the remark in isotp.h,
  document the rejected values and fix the struct name in iso15765-2.rst
- can: isotp: drop frames without N_PCI: reworded commit message
- can: isotp: drop FF frames with invalid length extension: describe the
  impact and the reason for the missing Fixes tag
- can: isotp: rename rx_lock as it has become state machine lock:
  precise the locking comment for isotp_release()
- Link to v2: https://lore.kernel.org/linux-can/20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net/

Changes in v2:
- can: enable memcg accounting for user triggered allocations:
  added Acked-by from Oleksij Rempel
- can: isotp: do not send FC.OVFLW in listen mode:
  moved to patch 4, describe the impact on a correct listen mode
  configuration, add Fixes tag and Cc stable
- new patch: can: isotp: add the frame transmission time to the CF
  broadcast gap (also fixes the unit of the forced stmin values in
  iso15765-2.rst)
- can: isotp: add the frame transmission time to the protocol timeouts:
  limit frame_txtime to the N_As/N_Ar timeout of 1 s from ISO 15765-2
  instead of 100 ms, document the limit in isotp.h and iso15765-2.rst
- can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS:
  state the intentional uAPI tightening, always set CANFD_FDF for
  CAN FD, document the accepted tx_flags
- can: isotp: reject CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
  replaced by "can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without
  CAN_ISOTP_RX_PADDING" which fixes check_pad() as documented instead
  of rejecting the option
- can: isotp: drop frames without N_PCI, check the minimum FF_DL, check
  the data length of the last CF: describe the impact and the reason
  for the missing Fixes tag in the commit messages
- dropped: can: isotp: ignore invalid SF and FF frames during a reception
- can: isotp: rename rx_lock as it has become state machine lock:
  fixed typo in the subject, updated the locking comment in isotp_rcv()
- can: isotp: change return type of functions to void:
  removed the trailing return statements
- can: isotp: introduce CAN_ISOTP_MIN_TX_DL:
  use it only for TX_DL checks, separate block in isotp.h
- Link to v1: https://patch.msgid.link/20261126-getsockopt-memcg-isotp-v1-0-681ef8d8c2c9@hartkopp.net

---
Oliver Hartkopp (23):
      can: raw: read socket options under conf_lock in raw_getsockopt()
      can: isotp: read socket options under conf_lock in isotp_getsockopt()
      can: enable memcg accounting for user triggered allocations
      can: isotp: do not send FC.OVFLW in listen mode
      can: isotp: check the CAN_ISOTP_OPTS values before applying them
      can: isotp: add the frame transmission time to the CF broadcast gap
      can: isotp: add the frame transmission time to the protocol timeouts
      can: isotp: use the N_As timeout for the local echo
      can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS
      can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC
      can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
      can: isotp: drop frames without N_PCI
      can: isotp: drop FF frames with invalid length extension
      can: isotp: check the minimum FF_DL
      can: isotp: check the data length of the last CF
      can: isotp: drop inline keyword, let the compiler decide
      can: isotp: rename rx_lock as it has become state machine lock
      can: isotp: introduce isotp_invalid_canid() to verify proper CAN-IDs
      can: isotp: rename variable for the required content length
      can: isotp: rename checkpad functions returning bool values
      can: isotp: change return type of functions to void
      can: isotp: rename pointer in isotp_rcv() prototype
      can: isotp: introduce CAN_ISOTP_MIN_TX_DL

 Documentation/networking/iso15765-2.rst |  34 ++-
 include/uapi/linux/can/isotp.h          |  16 +-
 net/can/af_can.c                        |  12 +-
 net/can/bcm.c                           |  10 +-
 net/can/isotp.c                         | 372 ++++++++++++++++++--------------
 net/can/j1939/main.c                    |   2 +-
 net/can/j1939/socket.c                  |  12 +-
 net/can/raw.c                           |  78 ++++---
 8 files changed, 311 insertions(+), 225 deletions(-)
---
base-commit: e1055cbfd6eb578417f3ce983cf44462e8465267
change-id: 20261126-getsockopt-memcg-isotp-052433c7adda

Best regards,
--  
Oliver Hartkopp <socketcan@hartkopp.net>

