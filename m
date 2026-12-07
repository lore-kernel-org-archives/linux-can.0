Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.216
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644953;
	b=vFeYX1pm4UMCK3siqRKFasBFRIVSeAKm49t7jUgCB8jnYt/GGLKZdyLtnoBYVcrQh6mg
	 iIt9tRWBd536SY6PeUc48QlbweTNRG56yrhQ8yEmTHDfxAPcW2AOkLWq2Fev+938sSqwf
	 cFyDXT9aNu4ZzEuZMNSIvIoaVpA59G+v1YmwAQ6u/wHKr48UCNoLtM91Y0JL/Av14D/Xk
	 SALnGcROI2Uo2U5FpmcLR2+Kt7BIKUI3vIQtBcaLm4SFiXCtTjlqS+clhbBl61QP1Q0fj
	 hlLpunCpRg4JtDEhN/cKLIEAV3ctgCj2I+AUUfPtXE1aaZpEjQLWfdu7ZiYD81bYTPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644953;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xFgof0KBG+/Odhuky5f/4Lt8tH4RmYvy1/XXCMWTJ18=;
	b=E/I75hGWiKNDNPLNK8vyofc2RRChc/Asb0znFI1Qm6lrSdZAIgeV26GVTgSMfr9Or87Y
	 pL9/ZsdRiDRK4mTPS15ONulSfxwRJAQjXcZHJi74clbrqUCFT/6hwpLirGNW0+T3plxJB
	 KMSg4pDtZfi4q71uaJwIqvh2qdhBVDRAFeLkJOpY2RgFc46Po9ZQkJT+/9fCq+0Jufecw
	 RypfYgpM/015VBvjPPWrmdtXIFP614zXYt8Hr6ybacThLASfgEsDwE1C2nrDvDiJ1PSFw
	 exrxrb3nBEX/oLo9imIDfcbH8ECplgARjH2hi0JPMWurRri/13SqF2NyTKQ+3qDzsBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=JsSDlBEW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=EHkTli0R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.216
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6AD606A33A
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D6AD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=JsSDlBEW;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=EHkTli0R
ARC-Seal: i=1; a=rsa-sha256; t=1796644941; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=NUh5thRP3LyDfUrj6WcF+Ac0+mQW4CNYT939KMPzjQ+nWsexsICeQYgubGsxO/dJRK
    M7DRKDo+be+OrBMjGmtJrddYILA+z5+epcEFBEoBp0pwi9psBSv8pyGORvMyVDc174Y2
    oPt0YWGneSAsqNZgXlZ31MqGj6qKJHINqlrtBJiJsUg/H3VQlWi69RAjqzB0E2vFians
    9oQ0tJkhINRJ19b3nDlhQ3RbEx3sq1mDUnGFpd5QY9kQi5zP5+lWpLZkFxKYhhL34oWQ
    xc0sxqEKwGa3iH+zaZD5K+WfHr3+ANqTv7LcIQIkqR7eFb/QEkKLxHOWvlNSeC9S//OS
    yYBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644941;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=xFgof0KBG+/Odhuky5f/4Lt8tH4RmYvy1/XXCMWTJ18=;
    b=Gl9W+F64ku8PdK5xVuN5H9iq9Q9+l/xIWGfqrWAppGf2ufS94tNU/bmMdvMJH9CKxT
    Ir3Qila678OsWnFT35d3SclS/Snx1gOkKcmYM1KliciMQwrVqTIxFyu/VWnJc4gemFUe
    k6vBT5QWzB1PUyFxIr9Fd8qiID1EVvN0+JU75tWwYRphvRznFN2bMKD79hgfvNi2r8Sc
    PCRmKs+cVqFgkZ5AjuMAER6PunYlccVT+28HBWNACrko82IzvgokWa+mRIa5J9DfypKQ
    Qt26u35UUEVnue+51F9+sZfhrMTrNm9BB3vR5MF4I+hTwabNHAkWhn9aTTHbvAh2aSe7
    qo7Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644941;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=xFgof0KBG+/Odhuky5f/4Lt8tH4RmYvy1/XXCMWTJ18=;
    b=JsSDlBEWEMLuJTI7ehZZQhJIOxnsU3jkSyzaqoca/axZ42RugcINzhTl0rZ7Fla6PK
    /znAI6pY8kdcgVaR1qEOi5J5aIkySW20CNn/zxR00TBNvJJ3p/UXeySITHtc87lRk90w
    SaudSYDxN/jiYu2yn5szCARzvsIHPtmTQHz+r5RhhMwUHFpeyNk47r5VK+ei84OCA8yd
    8CnxkvyO2ZHyYC+jGaEb6kIaRW3e6XKaWKbDS0vbqebqCpVLk2DiTzYtIWE6bV2hqCHr
    yVL4LQUwN/aWye8MlqcVicKuCgj1CgufGBqJa4FkZ4VZBK1qDW0XN+eapvjJ9HYjuZ+m
    JI3g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644941;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=xFgof0KBG+/Odhuky5f/4Lt8tH4RmYvy1/XXCMWTJ18=;
    b=EHkTli0ReRg8Ff+riMSBP48SSjR3BzFd0SaD0EX9ulKFRGH/rq0HInXCvEhWdJ8Cbh
    irsgkEIDXZJilZbkKxBA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2LoFK
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:21 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Subject: [PATCH can-next v7 00/24] can: memcg accounting, CAN_ISOTP fixes
 and cleanups
Date: Mon, 07 Dec 2026 13:02:16 +0100
Message-Id: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOz06EMBAG8FfZ9GxNO21p8eR7GA/9M0A1C4RWs
 mbDu1vYg8RAPE7m+34zd5JwipjIy+VOJpxjikNfBv10Ib6zfYs0hjITYFBxDhVtMafBfw5jple
 8+pbGNOSRMgVSCK9tCJaU8jhhE28b/Ea87WmPt0zeH5v05T7Q59Vds11MeZi+tx9mvjX+Ozdzy
 mhlODYmGA++fu3slEtsfO7xcWeGvWROJSgSE9LZWiHXVh5IYicJdiqJIgEPGjxXNvBwIMlfCRg
 /lWSRal1CDg0KgweS2kviVFJFckWpnQjCaX4gVXtJnUrV+lOQ4BXYmoXmj7Qsyw9eoCMnTQIAA
 A==
X-Change-ID: 20261126-getsockopt-memcg-isotp-052433c7adda
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, Sashiko <sashiko-bot@kernel.org>, 
 Zihan Xi <zihanx@nebusec.ai>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Wentian Ye <yewentian395@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=11428;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=AShAXXyDvIIHJWdH4y+/DrvNt4vSjrulD8Ewg9qm3ZQ=;
 b=EB4jdchppsMRc8zqIZdqQ+IX4I1OqAc/QXcBV3vGV+DTAv0tZBlBFXVqFAniqgOuKkn8StkLC
 TSFfFrss9mTBarVc6TVT2+7/NY8dlUNy1RuOcybq8R46On4pYIKBSmt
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

Patches 5-12 improve the CAN_ISOTP socket options and timing:
- check the CAN_ISOTP_OPTS values before applying them
- add the frame transmission time to the CF broadcast gap and limit it
  to the N_As/N_Ar timeout
- add the N_As/N_Ar timeout monitoring with the local echo and start
  the N_Bs/N_Cr timeouts with the transmission confirmation
- reject undefined CAN FD tx_flags and reserved STmin values
- ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING as
  documented

Patches 13-16 fix the CAN_ISOTP reception against ISO 15765-2:
- drop frames without N_PCI and FFs with an invalid length extension
- check FF_DLmin and the data length of the last CF

Patches 17-24 are cleanups in preparation of the CAN XL support for
CAN_ISOTP.

Patches 5-16 implement the ISO 15765-2 timeouts, tighten the uAPI for
ISO 15765-2 compliance or only affect invalid configurations and frames
and therefore do not carry Fixes tags.

Changes in v7:
- can: isotp: check the CAN_ISOTP_OPTS values before applying them:
  reference commit 43c973a0887d which introduced the local copy of the
  options, mention the removed prioritization of invalid flag
  combinations and the reason for the missing Fixes tag
- can: isotp: add the frame transmission time to the CF broadcast gap:
  state that the alignment with ISO 15765-2 is no bug fix
- can: isotp: limit the frame transmission time to the N_As/N_Ar timeout:
  reworded the uAPI tightening paragraph
- can: isotp: add N_As timeout monitoring for SF/FF/CF:
  set the skb uid for the FC (moved from the N_Ar patch), so that the FC
  echo can not restart the N_Bs timeout, state that this is no bug fix
- can: isotp: add N_Ar timeout monitoring for FC:
  process the FC echo tag only in ISOTP_WAIT_DATA, so that a stale tag
  can not take the local echo of a SF/FF/CF, state that this is no bug
  fix
- can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC:
  reworked the reasoning in the commit message
- can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING:
  reworded the reason for the missing Fixes tag
- can: isotp: drop frames without N_PCI: reason with ISO 15765-2 and
  removed the example of a CAN frame with CAN_DL 0
- can: isotp: drop FF frames with invalid length extension, check the
  minimum FF_DL, check the data length of the last CF: reason the missing
  Fixes tags with ISO 15765-2
- can: isotp: rename rx_lock as it has become state machine lock:
  mention the txfrtimer handler that sends the next CF without sm_lock
- Link to v6: https://lore.kernel.org/linux-can/20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net/

Changes in v6:
- can: raw: read socket options under conf_lock in raw_getsockopt():
  reference the private mutex commit with its hash
- can: isotp: read socket options under conf_lock in isotp_getsockopt():
  zero the local variable, so that no uninitialized padding bytes are
  copied to user space, reference the private mutex commit with its hash
- can: enable memcg accounting for user triggered allocations:
  removed the outdated paragraph about dedicated slab caches
- can: isotp: check the CAN_ISOTP_OPTS values before applying them:
  reference the private mutex commit with its hash
- can: isotp: add N_As timeout monitoring for SF/FF/CF:
  stop all tx timers when can_send() fails for the first frame, mention
  the later ECOMM error for a missing FC after a delayed FF, name the
  SF/FF/CF in the comments of the echo timer and the echo tag
- can: isotp: add N_Ar timeout monitoring for FC:
  clear the FC echo tag when a new FC is created, when a CF is received
  before the local echo of the FC and in isotp_bind(), document the
  ETIMEDOUT error for the N_Ar timeout
- can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS:
  reworked the tx_flags comments in isotp.h and isotp.c, explain the
  CANFD_FDF compatibility handling in the commit message
- can: isotp: rename rx_lock as it has become state machine lock:
  describe what sm_lock serializes in the commit message
- Link to v5: https://lore.kernel.org/linux-can/20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net/

Changes in v5:
- can: isotp: add the frame transmission time to the protocol timeouts:
  replaced by "can: isotp: limit the frame transmission time to the
  N_As/N_Ar timeout", which only limits and documents frame_txtime
- can: isotp: use the N_As timeout for the local echo: replaced by
  "can: isotp: add N_As timeout monitoring for SF/FF/CF", which
  supervises the transmission of all SF/FF/CF with the local echo and
  starts the FC timeout (N_Bs) with the local echo of the FF
- new patch: can: isotp: add N_Ar timeout monitoring for FC, which
  supervises the transmission of the FC with the local echo and starts
  the CF timeout (N_Cr) with the local echo of the FC
- Link to v4: https://lore.kernel.org/linux-can/20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net/

Changes in v4:
- can: enable memcg accounting for user triggered allocations:
  reworded the reason for the unaccounted j1939 RX sessions
- can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING:
  reworded "misconfiguration" to "flag combination"
- can: isotp: check the minimum FF_DL: describe the two kinds of
  accepted FFs separately in the commit message
- Link to v3: https://lore.kernel.org/linux-can/20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net/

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
Oliver Hartkopp (24):
      can: raw: read socket options under conf_lock in raw_getsockopt()
      can: isotp: read socket options under conf_lock in isotp_getsockopt()
      can: enable memcg accounting for user triggered allocations
      can: isotp: do not send FC.OVFLW in listen mode
      can: isotp: check the CAN_ISOTP_OPTS values before applying them
      can: isotp: add the frame transmission time to the CF broadcast gap
      can: isotp: limit the frame transmission time to the N_As/N_Ar timeout
      can: isotp: add N_As timeout monitoring for SF/FF/CF
      can: isotp: add N_Ar timeout monitoring for FC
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

 Documentation/networking/iso15765-2.rst |  37 ++-
 include/uapi/linux/can/isotp.h          |  23 +-
 net/can/af_can.c                        |  12 +-
 net/can/bcm.c                           |  10 +-
 net/can/isotp.c                         | 447 +++++++++++++++++++-------------
 net/can/j1939/main.c                    |   2 +-
 net/can/j1939/socket.c                  |  12 +-
 net/can/raw.c                           |  78 +++---
 8 files changed, 374 insertions(+), 247 deletions(-)
---
base-commit: e1055cbfd6eb578417f3ce983cf44462e8465267
change-id: 20261126-getsockopt-memcg-isotp-052433c7adda

Best regards,
--  
Oliver Hartkopp <socketcan@hartkopp.net>

