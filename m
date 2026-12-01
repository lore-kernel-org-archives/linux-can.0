Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143909;
	b=wSXzgwMyBof5YUaBbo2naLiCX9C/l+zC+hWo+owSNjx2ungx3KSSojNrbzd5HT/sLqRi
	 0uW55NBd5VYJjgQVBIr4qYVUEAFm4ACwkyHlj+4n8Xeykd+QAbIgqUHMt4L/HvhgyrHWR
	 x2P+VLa0SCCGuuYviT5Ne/AGhY9z5QFk/0xurBCuUYEJK/bxygjZEbXe8n/qYtPZNxyU7
	 3U23oFVKCLiaViXnoLWRWi7UwRpVRVRdvo9usaGuyDHP0KkEXr1rCEZFI1KtBy5m9ffie
	 HDsydRFTkH3Ra0bAve21peXpsDwtjk4YPvgh4z1Gi5sU6hIAPXh1L8pxw69tnKyozOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143909;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wTd7V5oi/fMQSm1AIl7pjimTAb0GRRI5uQJH64Qr/Rw=;
	b=QybARzSzDTyNbRh8TeEuvRQs+W9kE+FJHLRtC+Anx7vkBY6vaqVW9XQW6saARKm9YOKE
	 iKBk1ZfdCRIo2KPedUdTxisK29WYsL+KNRnr0CIuib2dIBBA/Z7IhfrV/0PLpeN92Rruj
	 JI3hY7ZkZMXRLvmRnoTI3adn1JWfCMWHweqGJfehlXsSRh3rYb++hfeWWXEzPi3NL73J9
	 JzmF4Txq98KmteGYNKumngLTHdmyIs989/UAKaY1hpIcI6gQtI8zr9xWIx6bsZjNWbMT6
	 iOdlIwRlxw/+d/2D3fL6Do/9HKaGNZSDNWTK0KjEl06o5KoJqny+xQH+XtZ3wHOUsrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=W5jX8xp9;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=bygzd26K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB65C606A31A
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB65C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=W5jX8xp9;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=bygzd26K
ARC-Seal: i=1; a=rsa-sha256; t=1796143877; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=m0KgAGF3aGcfLzpFcN4XyJP+Ci4LAX1YEjAKMXpEnRebEWJARL88CnUVIiYkBmEzkW
    I8BapyToquLZd16u2Gt1dKiBjTWvlpzDIzlA1AW9K4Kv7BA+wSOOMrtXmz31/zGgeJR2
    NUzGzL+ZPrJb6eIm+Uk9TLPZXzrhyH32E3IDFc1uhH1qN6Mw9WPJOkXnU67DKipHjFXq
    Gss+qzDJ5OV7bqecBXthHoQQTnsVXAFSogxKerdW11LOFBEVVqpgIcZ03aD5cjfUC69E
    Xe1JL0mCF1/HPqFiTSJxf1pMPEFfX1IxWuw75Z7a0RR1h6RvvP6a4uRb3JpUmFUWXdH4
    x+Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=wTd7V5oi/fMQSm1AIl7pjimTAb0GRRI5uQJH64Qr/Rw=;
    b=SS8zK1vdqr+BPqLouuzOvaN0HQfhS4JB33OWk6jtM/UPaER2E1RCqtIjFpepJUWeRC
    7cEsPgt34x4Wystfv4L6uTXSRbNlfcbApEdsyCCmz2wUk1HzYAmkNFrtCw9yDaXfmdkz
    O0pvn/sk6SALtTJ4XyDIHJsxiAeFe4I6pWFfM0Y4WgSuzFjUDm9qwtFmZSgFF00z80j4
    DYXdQSOUUWkS2x43pBSwqXk0hlsd+LWc0XdUmnNE8tqECEok0J6bZ5rSRfGM+xiazY7X
    a/it5F++SgMpktscil+eFfdIe3iEDZil3vvOYuVqYiKf4ctp9u91SSS4LZlmwn+k81ih
    2f/w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=wTd7V5oi/fMQSm1AIl7pjimTAb0GRRI5uQJH64Qr/Rw=;
    b=W5jX8xp97CUrLvxV/H+/B6F9DStlEDXc4TOKi6r0shuJyzHgmjP8cZSxvUropVcSza
    KDMYQKd8h6KoL90l01nakH3AiSjblCnbITTYvTZHsCB2OVYOcrJBlutQG2M/ybaS0BLY
    NDpo+PIvP/SQXXK9qL5gooVDr5HcGFYPjj+jbY+MxPR7UvLhvbdUx53MHK7E0TEp4Yq3
    IzUW1i1oYtNnrppHliFmuHFsl63Tj/zh8/1NFP9evoDYdS184NjcGRS0R37OCu9yPtgP
    2/pBThzDSvRgiMYOA3M3dL0EahCwiC9iIt2T/2ciz1xnnhW+LDPMMdDJe92QA1KpFbuP
    5jLg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=wTd7V5oi/fMQSm1AIl7pjimTAb0GRRI5uQJH64Qr/Rw=;
    b=bygzd26Ktptm7a00kL+Wbx/sbnTFBJTz/6vtoWKkg+MqR1Wnj0g9oQDDRS3Vz7nBp1
    aB11GganiL21NoFdvcBg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpGGgg
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:16 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Subject: [PATCH can-next v4 00/23] can: memcg accounting, CAN_ISOTP fixes
 and cleanups
Date: Tue, 01 Dec 2026 17:51:09 +0100
Message-Id: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOz27CMAwG8FdBOS9T7PQfnHgPxCE4ps0mkioJF
 Qj13RfaC5qGdvxk+/f5IRJHx0nsNg8ReXLJBV9C9bERNBjfs3S2ZIEKGwBsZM85BfoOY5YXvlA
 vXQp5lKrGSmtqjbVGlOMx8tndFvggyHjp+ZbFcZ2k6+mLKT/d5+7gUg7xvvwwwXLxX90EUsmmA
 z53tiOk7X4wMZe18dPz2jPhq9S9lbBISlcns60ZWlP9IekXSau3ki4Sgm2RoDYW7C9pnucf89s
 hhG8BAAA=
X-Change-ID: 20261126-getsockopt-memcg-isotp-052433c7adda
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, Sashiko <sashiko-bot@kernel.org>, 
 Zihan Xi <zihanx@nebusec.ai>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Wentian Ye <yewentian395@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=7282;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=4LafhK3xahc1HJik/zrcO72IpCw0ohieuXQU1Pxm0Us=;
 b=ohUPztOL6MULlb5WQZL5fQ0aOYiT/3itBCs9JyjlxyAM7FQTt9X8sn3D0hKAf03PgCfmEEqbS
 v73HqBBPO32BZbe376bQQWr6Jl1KAJxMLdYnh9VkLuhtzsfqheYTnju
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

