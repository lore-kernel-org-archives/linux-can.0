Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=85.215.255.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796476808;
	b=WM3mUfPf3tZXjker9w8OseY+YrzQtsJiT9gIu0myG8IpmPsLNK2zFUg65o4JvbV7NE8l
	 xhi3BevHQLKzBff/6OgWQTKOys/nzu9anMnqAopzw/u+9Il64TTxh+1caE2l7Oc810yWA
	 Wz1AM0L3vSuSx5vHbJtLgIA8YhkqPbjzdLO7cNtQvdF9NIJK+CRhhn9bm2CeGVsuxHD7S
	 HIhcuJpPAd4ZgY/kW+sqZOOgdAavN7746IzWN/OjOI3HH2c5sCxMbXfrBr6AzNdPMnLqO
	 HAw2VmpLe9AWj03BSlMYrF+C98qsJA3pLT/yBdAMQXFA4zrThS3lVtM4WYZdFxJNHOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476808;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8Jiuq1KQ6BYeQRI2tU76/EPeidkrLteAVn+68Ta5OoE=;
	b=G+119TqLnXcIzW6XRtpf2dhtX989fhN3iPrYdwfkeNeYkETiC3E6l4C1ZMMpWM23C92v
	 LcioNU13hlilpoSHUw84OWy7b93aD1SaAMQiARKsbL14nGA/kSXRFo2wOVY6cYs/hdiq1
	 qIWlZ/OjtuW1zDsGT7qGoxSY+1PVxP9Tulk3vlq7XB3gpaEVnO34xHhMbEGXtMpJZD2Ri
	 8unlwQvH+qjosGLsrUIggzhP9sugCjoghQrpDtbP/YOVgRw8OzVWFBREiDeAwzsCvzF6l
	 mnaqOfiEmGyNz6WV8nC79mZLkk/ytWB2205c76aSYpLi5SeTnk4t/5CAuJeP8qgHslQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ny9h82V8;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=nVkdeBu+;
	arc=fail smtp.remote-ip=85.215.255.22
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [85.215.255.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB09606A336
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB09606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ny9h82V8;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=nVkdeBu+
ARC-Seal: i=1; a=rsa-sha256; t=1796476798; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=lZ9U0hIKYIBWDtXYEkYJNOZvFob3o39uYmK5GDU+tG8CCYjQ5ObUg0A5XtaDPW8Jx2
    JMkJ1Wq2zSTHf0daMaRfeTRFVKQ7plJjx2FvWWdai0eZMZBbFuR97UV4gs5iTAIfxucz
    lTQPvE4/2B1GK/RIV844DRFDBqk89n2QL4dJN/Xetdf63v/NyGzCSd25KMlZHF9w6oX9
    J99eqGME1yTnEOA16p0zMoV3+3oa9exQdn2DSDs1m+xJ42YChUdepJCKDeooADVSOap8
    lTr1PJbqEDnLoCLcmTyF5U+9sF/O/PpcYYjpmQbpM06PNzOKpH/EIb1efQgqn5ukZ/rD
    pGIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476798;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=8Jiuq1KQ6BYeQRI2tU76/EPeidkrLteAVn+68Ta5OoE=;
    b=H/fGb57MvmGblX3jv7aSz89nLBHyRZXcOruvFaP00lXLqLnfKh6e6iBGEzvfi9ml/h
    m1r5dM259NrAxe3vIpolDdiRNjXAwyAI2ey/H3cKSJx20ur7KtoeZevrRWslq4498zjt
    Q2jUwg0Me8isJLDs8SjsitLzAqRvuxeAs2fH2v61HvrwfTqlRRhap2A3tJ12uXTVUBec
    6o//n3Xarj38I+a4pFhRs0K9U0rwLWiqJ8gmd+MoGxFIGetmRpal/HWdOlRTFwqnqZ+L
    HnM8yJPdtFTZA2gWeOOgUjnVx9wT8eC+oFJp1wN8EKRnt/5A+e+VPF7euDurLX8rBYiH
    D3vA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476798;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=8Jiuq1KQ6BYeQRI2tU76/EPeidkrLteAVn+68Ta5OoE=;
    b=ny9h82V8Yi9Qnoelb3HfwQ2nsphef2Eh9Wfp6ABy7Yi6L+ycL4Dc4s3keu34gmEsfK
    qhxstRCscg7K3hHcD+gPrZAxqOvO7mdeuK1ARzC8/bKNXRIj5sXaSfIx1Ia8A5/P1am+
    6Kma+jP8bSqGhl339CEsupup6pE2io2TmbWyc+LRZNylYv+LtNsHA6ROb/aRbaixIGas
    1qrnMEQIH9K/TRVT+Ho/K+1LmgAJoq5U5PROS1iDqex42RzHbVF3PV+ntbPEY2MsGTj2
    MPKqpIEOM+n1x1W2wRt19gEP+uR3cA5IZAelDcbu624uq+iPeQ2Ud6kJkIi7tU4OVgKK
    pRVw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476798;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=8Jiuq1KQ6BYeQRI2tU76/EPeidkrLteAVn+68Ta5OoE=;
    b=nVkdeBu+paAQ6tfm3GJEkzak/cHNwZlae6KIiAy3j055KgEIuOv0hRq/pl0lrRMPi5
    TICI0vwiCjUlsmxBjnBw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DJwbo6
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:19:58 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Subject: [PATCH can-next v6 00/24] can: memcg accounting, CAN_ISOTP fixes
 and cleanups
Date: Sat, 05 Dec 2026 14:19:52 +0100
Message-Id: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOy07EMAwF0F8ZZU1Q7PSRsuI/EIs8PG1Ak1RNq
 AaN+u9kOgsq1Iql5XuPfWOJJk+JvZxubKLZJx9DGZqnE7ODDj1x78rMUGADgA3vKadoP+OY+YU
 utuc+xTxyUWMlpW21c5qV8jjR2V9X+I1ZHXiga2bvj036Mh9k8929Zwefcpy+1x9mWBv/nZuBC
 94ooLNyyqLtXgc95RIbnwM97sy4ldShhEUSsjK6qwlaXe1IciNJcSjJIiG4Fi3U2oHbkapfCQU
 cSlWRuraEDCmSinakeivJQ6kukilKZ6STpoU/0rIsP2z4KXwDAgAA
X-Change-ID: 20261126-getsockopt-memcg-isotp-052433c7adda
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, Sashiko <sashiko-bot@kernel.org>, 
 Zihan Xi <zihanx@nebusec.ai>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Wentian Ye <yewentian395@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=9680;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=baJ8nZo/cpKAQEqEAZVHCmoSBYn/nZkYkevqflXjXTU=;
 b=1HGAdvtbh4Oz5TIYCLRnWE1Cg7epQ0CFy71W4E+AmOt45vhCINLm1yfPBrWnX3zf4cOsdB8FA
 zuzXI4zEvRNBHwzRj18VhBC9GoJpHH8LRagj3yIXmI6WjouZooVH5jD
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
 net/can/isotp.c                         | 445 +++++++++++++++++++-------------
 net/can/j1939/main.c                    |   2 +-
 net/can/j1939/socket.c                  |  12 +-
 net/can/raw.c                           |  78 +++---
 8 files changed, 372 insertions(+), 247 deletions(-)
---
base-commit: e1055cbfd6eb578417f3ce983cf44462e8465267
change-id: 20261126-getsockopt-memcg-isotp-052433c7adda

Best regards,
--  
Oliver Hartkopp <socketcan@hartkopp.net>

