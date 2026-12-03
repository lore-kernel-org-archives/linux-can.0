Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298965;
	b=sOhz2Btt68mMYrO+TiHC2dgLrCLWBjERlSO3FcDuML5ZKv1TUL986kWBSWCSPcR+391N
	 h8cSuI/riJfzC4zawNdfymAbKKMP1aGk9zHrT9DLU5B+aZzW/4BOnvdQ/Wnafoa04gTde
	 heMJc7L+VXzQHFB9ZLJDUUXRGar+s1hR44cTayuXHDvnfMtQCorJy0YL0ALA41xGpxug3
	 s/fvnmOHlsLCKVBNiQjtLzWJvU2F5dONZsuWUk90b86TtzeLPkNRMJ7+95SacLFlwOGdZ
	 PB0YEswarEt9ayu1fhuXCaFGRKqnVaG2pyLWZg/CxjAzS80b7Wr5G2iD9A9S9IASqFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298965;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fZGiRUqVWYrtw1y3b10KhQ5uZfT9VTo+b7+05zJC8rk=;
	b=MWE8Mqb2rOBjE1ULzPTji9/YAmdoXUuyUcyIMYaQabc8lSCAa02KUFSKfAELgDyeU8In
	 qUdb3B4KC0ghNVMgPODYdV04QBkRkvLM3Vz6NTFAstu8rUEJmEKc3H8TxDXAcKclsj6Kc
	 vDTd3MQzh42J8unMxcydNyMzVyS6J7yl/gGm91qaod5uY8Rawp6MDg04bIy3OB0x4RfA7
	 y668ctFmntNAY74a7OBpiTLZa0QzjyHttamVKKBC08N4VOBEbhiI+KB9P/kuu497lxuvd
	 um4UFfR/RJIyYZog4QLX5N+SJFwx+ItpLJdFOmCBSfZ5S+xWKf/1aBFmJOF7C0t+IGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="dusN/wfF";
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=G8R+D87q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.24
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [85.215.255.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DC7606A322
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DC7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=dusN/wfF;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=G8R+D87q
ARC-Seal: i=1; a=rsa-sha256; t=1796298957; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=BYlee29H0fAvaBCXz2XKaanRCoE1UokcmC013/8aHEqNg3nQzeuwSG+mF/4ujRFfk8
    vWk1wowI6oNq5uRAJNhCrc8ZaRb3ww/3veUd2D5+xT5cxIxsC33u+WUtukdLgSeX5F/b
    VuijNQ3tGyTNsIBKxqxG65sjU778/MqZ2l+gD5GkRc30NI/QWBoqE/70/ZvyV78fGFtv
    /wolYHUbNsTsi/BrkJ3nEH6DZJ2pjBBPoWiqFTkJbVMfCZdNlm5QOBbRQ/MrItfFNKYh
    fwtYcISf8T1c4+xtFP1p3ZCDwKojTSGfBO0S0M85ySNbBh+7bK7Q9fH4s0kxgctCvpJA
    XLeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298957;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=fZGiRUqVWYrtw1y3b10KhQ5uZfT9VTo+b7+05zJC8rk=;
    b=oGURy2T2eN90dpTrmdI/2Uf/JDYPzdIqk7vlxmz3Vab/V95m4fM6lVTrriP/XluApG
    ulUxi4ZZ07fkTNk3tN6op3IlSUkVi+0Z1KQKYz9qm+T4R6YjGf5j0QlQnRvUxzFPck0K
    haHk09szeKLB+BIR07fqSIRY24G3yB+qpkqRzKET8XDegKdCy2u7x/YPSx8mbBzc8UWw
    b+yWrlNEQIQUCsokTmxXOHCSrwtfd/tBY0xqvRmhgd6nn7T45ESUYRHiy3H47gdlgHo6
    t2MLs7ldKDWeciL/vJ+A1Fid78WE7W4qDlKSj211jEN9m5WBnvKjKA00LLbqXF5/ksaV
    k5RQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298957;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=fZGiRUqVWYrtw1y3b10KhQ5uZfT9VTo+b7+05zJC8rk=;
    b=dusN/wfFp73Wraj7TJ/qyNHERnfCnZUkFx1YAP175SbrrbU4v1qwgvKDzaef6PjV9p
    yfm9tVRFAaJX9FnGAkqCWLD7kVc09qE+4vYuav4ryG7zY0RQlc10MZdsTXgactEDD8+5
    Q3AVm/uo9Cd6X1kyBqyexZQcw5ceIr5I2LdqoSec6x0idrWEqI2kRjkaC2LXEXI1wbs7
    /JUlvPiexQJJQtccUoeyp+YDvrEwYROVvKiDR6YNYVzTi4k7AtexfzhprzUYnIArpCkc
    Rl1YU2PHTCJAUVwWv7Otr4sx6A/JtWCJoBQZShePqo6CaLz6d3a5R4+buyMOf67J4ao4
    vJ7w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298957;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=fZGiRUqVWYrtw1y3b10KhQ5uZfT9VTo+b7+05zJC8rk=;
    b=G8R+D87qTi5oM+yvq+8ycwIJ2DEcKpWeWNohPyNa/kSNejiBk1sjWwAHPzSlrZJgm0
    nWNB33d7WvohFcTX6cCA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtvSQp
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:57 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Subject: [PATCH can-next v5 00/24] can: memcg accounting, CAN_ISOTP fixes
 and cleanups
Date: Thu, 03 Dec 2026 12:55:50 +0100
Message-Id: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOwW7DIAwG4FepOI8JG5KQnfYe0w4E3IRNhQhY1
 KnKu4+mh1VTox0t//9nX1im5Cmzl8OFJVp89jHUoXk6MDuZMBL3rs4MBbYA2PKRSo72M86Fn+h
 kR+5zLDMXDSopbWecM6yW50RHf97gN2ZN4IHOhb3fNvlr+CBbru41O/lcYvreflhga/x3bgEue
 KuBjtppi7Z/nUwqNTY/B7rdWfBe0rsSVklINZi+IeiMeiDJO0mKXUlWCcF1aKExDtwDSf1KKGB
 XUlXquxoaSJPU9Eda1/UHlRkmv7kBAAA=
X-Change-ID: 20261126-getsockopt-memcg-isotp-052433c7adda
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, Sashiko <sashiko-bot@kernel.org>, 
 Zihan Xi <zihanx@nebusec.ai>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Wentian Ye <yewentian395@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=8148;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=eqHBydkJbevDyriCDcCNZ0Vs5oDuh6AE4JYQTpnQmyk=;
 b=sAoCuVgfv78k6s1zCptgS+XKLQmkdnfalAGV4U6I2S+VQL7moWgwooT6Dnl5t5oGfNNi6+D0d
 zxRuy0KRrBFChyQqu4x0qRi/1VfHZKw3KLSDxa8OsU0VEy2nKKvj5w8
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

Patches 5-16 only affect invalid configurations and frames, tighten the
uAPI or implement the ISO 15765-2 timeouts and therefore do not carry
Fixes tags.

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

 Documentation/networking/iso15765-2.rst |  35 ++-
 include/uapi/linux/can/isotp.h          |  16 +-
 net/can/af_can.c                        |  12 +-
 net/can/bcm.c                           |  10 +-
 net/can/isotp.c                         | 418 +++++++++++++++++++-------------
 net/can/j1939/main.c                    |   2 +-
 net/can/j1939/socket.c                  |  12 +-
 net/can/raw.c                           |  78 +++---
 8 files changed, 348 insertions(+), 235 deletions(-)
---
base-commit: e1055cbfd6eb578417f3ce983cf44462e8465267
change-id: 20261126-getsockopt-memcg-isotp-052433c7adda

Best regards,
--  
Oliver Hartkopp <socketcan@hartkopp.net>

