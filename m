Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.220
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737363;
	b=HwlPn8c0MAb/oXKHoEaEPV2tjsMaqO78Jce+58C6Mnrev3mG56p5ppxVCnKMxKKX/ZUD
	 71GH+5wl/exp/QGM8uYjfa4dB60WElF3niss4c9Hgyzgo5aQv4Gl4n3lEmp3heoJA+D8w
	 bZH7w3QJv/bnih8QUMHnNaYVIgkNeh2mdtYChnlMwn/cCRPC3lqojBNlwEA7XaE++xEXT
	 ifSGetO59i+1PHe1DvtM2pw9zO1wX3Ws2z+aIw9Y8KFXAxuXdpl0kjnK8Y6av/+rN5djT
	 ejcG0JRIBwNOMs1SJZXzORqt4+0hBQ58uD4vmCgm/5H3P4oc2dhqa2HlA4ZUJEPdOtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737363;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VfIbupqMReYqWrgPRD4sIYrGgYFV4Nddwmc3q0Wvuls=;
	b=dA2l1fn0rJXWJ3nPHO1ZBku+pWJa8IwjkOP9YpTJs5JIit2SVQ8sG/gAfjxJO3imbXoe
	 3KIuWoRDGVl1ZkiggWEfws9JXnNfMZkT4A8/5jyvprlEAHzEWheHM3ajgEh3aJkFkW8eO
	 u9Hb/SXrXzSjbIx1TX5UgQyKEm+KN1EFIbRHf6o/YeQsTVCUJIe6MQcQXRWLmkGMBOu+C
	 oB7lr/sSjRh9mY29yl1RfPwxtQuYidSw1SPWLKfyElcgm24xmRAFNX5zyLv2zag0zfJG5
	 7uL7dKKN9R6o9xcL/fH4mEd61Ww1On4EtzEPInEXWRQ9qvtSBgBIH8+kOlswn0PqBsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=AakK1+zA;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Xhy9a91g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.220
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CBE606A32D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CBE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=AakK1+zA;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Xhy9a91g
ARC-Seal: i=1; a=rsa-sha256; t=1796737341; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=J+hZVZSFXNwvjQV2GYai7U7m3befJTPgJnbTP+ulmeWWxZjM3tN590MpWnDiZYqxly
    a8HgbBaLhcgsf/epicTifjV8PzN6dYnSc7MBVuUV5Ibr9Ms7F9ra05kDeVhIgQ2KZ529
    gABFUaMczK/xb5f8aN3Tg1xG4tBrbZ8k4BGZS/ZJxj5YrP6Ek4skiJ8cJ91fLJ9G4o6P
    /vrzPuAahxzTlxVTDnv5MiVNyJjBiq9/RkmvqsCFYUApH508pPO7HfcC5U+U5Nz9t0k7
    6ikP/cK2tDPB3NUc0RydDntga6WJXHAT7TmDYVMIh15Ts1CqQ9MptsvX0aezcV79vmmy
    y8jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737341;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=VfIbupqMReYqWrgPRD4sIYrGgYFV4Nddwmc3q0Wvuls=;
    b=KVE/mMU8ZUC79h0o+YneC01H1SqWgnOdm7UN/SrUeyCdRLxRnS/govXC5otoQG+HNE
    N085Pd4J6XC3yaDc1GEKgliTq+QgIGgZ2jfRtnzyMic01Zn3ulpOKkLP/bpQzJ0dZynh
    KhVpw3V/pSzEXumcYix78S0lTXjukl9lKaoMgC+2ZbwUFQenwNhW5EZbEo8e+CTWm8D0
    Cvtysy0ai5jP7Gt81xHpnGosdjp4nB9oHeglbW2+wtd3h5fSTdSsBummyA573TJ0XVaU
    sEHYUXgnhilaoPGIteDl4nI/QFhTCwtApLo41JMHFrL6it47VRBPc3JUpp+Epx7Fffmd
    nNDg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796737341;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=VfIbupqMReYqWrgPRD4sIYrGgYFV4Nddwmc3q0Wvuls=;
    b=AakK1+zAP4ZcORiocGWz52oGd/bbjBrFhWXx7/+fLO2NK+392Ovbb6XTqd04LNoFn5
    IqHu3MrDPAbrxFoLr47shLbVQJsIF7zlBKsnxLw1qmokPWGb2IOOhZlZjfUssC7jm04a
    KHwax9MuAMugpyKLdXvUDTBmp2jst+DEK+Q1fZrBlVoKNZ2hfFZtGbP9WUHlp6vIbyRS
    K1KhNEt+Lv1BZc6KtbKW9JIbzHC0CFwncvR7yuJNGuNzUFSVCJJUYg2nqEHlDLndmkwb
    F9SRHs4k6Oto2TUx2L6QSb7GlG9khQN0BvsTe28QhBTohWyOB+bYtQeMKtgy7fn/LFO2
    8v2g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796737341;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=VfIbupqMReYqWrgPRD4sIYrGgYFV4Nddwmc3q0Wvuls=;
    b=Xhy9a91giOdQySfXhtuvs/7v3ayT6svVoLzOV4IB8UZtekrG4wdnpd3jz9jM95sSZ2
    uEdbvOpa1ltd+FcoBYAw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B8DgLwdI
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 14:42:21 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Subject: [PATCH can-next v8 00/24] can: memcg accounting, CAN_ISOTP fixes
 and cleanups
Date: Tue, 08 Dec 2026 14:42:03 +0100
Message-Id: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XQS07EMAwG4KuMsiYozyZlxT0QizycNqBpqyZUg
 0a9O2lnQYUasbT8+7PlO0owR0jo5XJHMywxxXEohX66INeboQMcfakRI6yhlDW4g5xG9zlOGV/
 h6joc05gnTCQTnDtlvDeoDE8zhHjb4TfkzIAHuGX0/uikL/sBLm/ulu1jyuP8vd+w0H3iv3ULx
 QQ3mkLQXjvm2tfezLnEpucBHnsWdpR0VWJFIlxY00qgyogTiR8kTqoSLxKjXjFHpfHUn0jiV2K
 EViVRpFaVkAUNXMOJJI8Sr0qySLYoreWeW0VPpOYoyarUbDd5wZxkpiU+nEjqKKmqpIqkAoEQu
 JVc/v34uq4/PC8YoJcCAAA=
X-Change-ID: 20261126-getsockopt-memcg-isotp-052433c7adda
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, Sashiko <sashiko-bot@kernel.org>, 
 Zihan Xi <zihanx@nebusec.ai>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Wentian Ye <yewentian395@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737341; l=12884;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=HWUUHaej/GBpH2N62gmIZzu/puTTHWtWO+MOVCdvSIo=;
 b=1gE3gj9x5Zapl1IFXy95lkZ7jlYGGnR3vqqBOwOV/irR8ppRW4qZF5m10R863uIqK7Aq/uTwg
 WPDXwlyTPeyCDFkdusziF+U0aoIpHfsD3TFInCsyq7pbLmyV2OZYV1h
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
CAN_ISOTP. Patch 19 additionally moves the rx CAN-ID check in
isotp_bind() under conf_lock.

Patches 5-16 implement the ISO 15765-2 timeouts, tighten the uAPI for
ISO 15765-2 compliance or only affect invalid configurations and frames
and therefore do not carry Fixes tags.

The remaining findings of the automated reviews of v7 have been
discussed for former versions or are not addressed by this series: the
uAPI tightening for frame_txtime and the reserved STmin values
(patches 7, 11), CANFD_FDF in the getsockopt() output (patch 10), the
missing Fixes tags (patches 12, 13) and the N_Cr start in patch 8,
which is changed in patch 9.

Changes in v8:
- can: isotp: add N_As timeout monitoring for SF/FF/CF:
  moved the skb uid of the FC back to the N_Ar patch. The move in v7
  followed the Sashiko review of v6, which assumed that a FC echo with
  uid 0 could restart the N_Bs timeout. The Sashiko review of v7 found
  this reason to be wrong, as af_can assigns a non-zero uid to every
  received frame including the local echo. Set the SF/FF/CF echo tag in
  one place, use the err_event_drop path for a failed can_send() and
  updated comments
- can: isotp: add N_Ar timeout monitoring for FC:
  set the skb uid for the FC (moved back from the N_As patch)
- can: isotp: rename rx_lock as it has become state machine lock:
  describe the lock-free timer callbacks more precisely
- can: isotp: introduce isotp_invalid_canid() to verify proper CAN-IDs:
  additionally move the rx CAN-ID check under conf_lock
- Link to v7: https://lore.kernel.org/linux-can/20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net/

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
 net/can/isotp.c                         | 486 +++++++++++++++++++-------------
 net/can/j1939/main.c                    |   2 +-
 net/can/j1939/socket.c                  |  12 +-
 net/can/raw.c                           |  78 ++---
 8 files changed, 389 insertions(+), 271 deletions(-)
---
base-commit: e1055cbfd6eb578417f3ce983cf44462e8465267
change-id: 20261126-getsockopt-memcg-isotp-052433c7adda

Best regards,
--  
Oliver Hartkopp <socketcan@hartkopp.net>

