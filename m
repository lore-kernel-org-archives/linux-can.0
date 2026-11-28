Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888152;
	b=2IV4GFSY3llYVp4UT748XIWsZ4Z5Os78RJkUcElS9bAgi3PP48NuEfnzQuzi+YHyKW6B
	 TzMgCniiPfj23/BORE5rC4vu2oj37vTh2XjXzaXN/8YtL8N9vgQnUNdusB4DZECr7rVzH
	 jGXcvpP5lZIJFLKlzsYF/3fpwL3XBidlq4ifU3OMaUGQf8zrc+50a4Q8ScN6xWI/W3eBb
	 UMecyDsS+rE6iMVFkQwX+ASqTjerPg2NntBvS1ygQJkZYwBsi8HozHGYvy9skxR+OZjsV
	 jqgUO3olzCbd1aKh3OcEVsQOc/WrgrAmOXaVGAiVJXESJXOKSSDFT/urY90dJLMxJ0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888152;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3jBLdrY6SlSF2wwEoUvR5/EYEzJ2eNJ8m2WeNE4LFqg=;
	b=IKNz1UMbMACdoN3td3rzxx//BZiJtO36LGnwS4NhVq4lnHQeSxrI2bb3F9SWRsKpO2jH
	 hJdD6lT5MIqbPLvnWYOuYodsxGtYkN+AD3laT/PNWQrjDyH839Fz7EgSxobGNvlJ/ELIy
	 rs5rXCO9n/UYBYbms43GDpsXUcGMg8Le8/6ygl6AMtodlWVgX/CU+Q9nG2G3rNH9w8tKr
	 mD/1vpwDWqGTwH62E4VrQQ6KLN/If+I6n1C96ggulNW7kte8zGJz5LDPQmO+tjjushRlh
	 TN1J8BZnnfVpc7pQm0lE7S4yeq/Dd6/+szN6puLpR6PUQm1RgYtP+GhheVmQ/sMROjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=p2sFjsPt;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="9mjS/OIa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.22
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [85.215.255.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74E2606A324
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C74E2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=p2sFjsPt;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=9mjS/OIa
ARC-Seal: i=1; a=rsa-sha256; t=1795888142; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=rCB5u+06spL2txgEXHy8kiFgkdS+85CjzSFPJCNO/34gbGuLljHPDnGXUJpMfUTw5F
    KCf1z3HIz8I8xufVtvlTUxFVm9sNmHTfLSnti8aJr23N4M/UO6J9k9i3riJwA1MoHtqw
    Uqzu0p1ZXcOM6uUzi3FRG1eNX/19dkyqvKTSNCKUTjdoqb97luGwXfcw3JGOlf5XsvMM
    Y7fAvDF4opsfGfpd3AQHK5ghB/Z5cgMnSESkjiqWRWSy+LS3UDZAPMOZjFnuIFmDCQb3
    k3pGc5rqRBY9eXg/uItBnzVPg4gY+yMO1uH8v26UDQkZoIQXlKPuZ7SOvZK4m7ymfWFa
    DL4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888142;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=3jBLdrY6SlSF2wwEoUvR5/EYEzJ2eNJ8m2WeNE4LFqg=;
    b=FQmlosZO+Wcm32w2NmE0aBrV/L25g28WhK5MPzReIlHuANTgXyU6zH2C8MDrRTjXCj
    CGgHf6wxSfrOxdBxueH/J36W9GNd4lgm4LDGrKxHtX0dZbqEpJ+BSyGHivZbOyiqmd3B
    93Jqu9vIixmr1Vbuwk7SaSDl72DnPnmBXoqsBfRYOr5ezBl0a7KatLqp9+ZCNhWgf4mg
    X7p5PSexhzpnx5eVysZYRhHxCLw7IEc8Ehxqg6h65MSVBqTkRE3L1d4eeDnNqPa4X2Id
    waWWbt7bQm9X5kHKFcjGsk8TuplymKjnqFdGAQPWFwaSr+BBWCDasTmHfT0IYxQfOV0f
    GGLA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888142;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=3jBLdrY6SlSF2wwEoUvR5/EYEzJ2eNJ8m2WeNE4LFqg=;
    b=p2sFjsPtUK0AA1n8aayjNH8+zVEHjG43a60ePyHRwTWhcSPlcyqRqtM5tbF7/3gVns
    XiI5vUZHzjOEdadBCQAD4CzpQU+crbHmtCsdM766vOPKFC2dcO9/GhN67H+IYwr6nUd0
    bKbH1rL/0F7KAOtSOcOtfbw7ES+whqmJVHQ5ZNZndGaGY/dCulhokXV3pOkbX4rxAssg
    /BDt3vd8vgOxYlm9jO9DSFLslmRZG8PeP29TXqzzSJQ9MSNgK6RFCsuVOXt7hrK7tmjO
    SyaKy+NCiLDRKFBEQm9q0ic8xVxBLZdjVzJL4dM01vT4mGaB0mdqhW1XdzzifaGND+IG
    WKVw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888142;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:Message-Id:Date:Subject:From:Cc:Date:From:Subject:Sender;
    bh=3jBLdrY6SlSF2wwEoUvR5/EYEzJ2eNJ8m2WeNE4LFqg=;
    b=9mjS/OIaVCECIFXPZ2O1D3Kr1iyxrwPumW8wg+VtyWmbRX1b+qb2coSo5/W3A0ssSN
    6WgKApqz0Fyqn/Z+tNDA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn21V5
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:02 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Subject: [PATCH can-next v2 00/22] can: memcg accounting, CAN_ISOTP fixes
 and cleanups
Date: Sat, 28 Nov 2026 18:48:52 +0100
Message-Id: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOQQ6CMBREr0L+2m9oUURX3sO4qL8fqIa2aSvBE
 O5uwQO4nMy8mZkhcjAc4VLMEHg00TibhdwVQL2yHaPRWYMsZS2ErLHjFB29nE848EAdmuiSx/I
 oD1VFJ6W1ggz7wK2ZtuIbkLJoeUpw/znx/XgypbV3zfYmJhc+24dRbMS/uVFgiXUjuG10Q5LO1
 16FlGN+bznvLMvyBcCLrxjbAAAA
X-Change-ID: 20261126-getsockopt-memcg-isotp-052433c7adda
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, Sashiko <sashiko-bot@kernel.org>, 
 Zihan Xi <zihanx@nebusec.ai>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Wentian Ye <yewentian395@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888141; l=5555;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=/DxtRhcsKtCSHaeMVbBLsOTLZ5lUsGroVzJJLYlellA=;
 b=NzOwPMuhFkwLNzM+1soV43GpE7gNJhdZYy9q56IdxbKFQXC56Z+3jtpVanPcjIAF8y0tpAnCw
 MuY7LQqHGlxCTmKyJQvwtcoWmmfrlfa6rX/a1IRI30CXNBmFgfxylkH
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

Patches 5-10 improve the CAN_ISOTP socket options and timing:
- check the CAN_ISOTP_OPTS values before applying them
- add the frame transmission time (N_As/N_Ar) to the CF broadcast gap
  and to the protocol timeouts and limit it to the N_As/N_Ar timeout
- reject undefined CAN FD tx_flags and reserved STmin values
- ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING as
  documented

Patches 11-14 fix the CAN_ISOTP reception against ISO 15765-2:
- drop frames without N_PCI and FFs with an invalid length extension
- check FF_DLmin and the data length of the last CF

Patches 15-22 are cleanups in preparation of the CAN XL support for
CAN_ISOTP.

Patches 5-14 only affect invalid configurations and frames or tighten
the uAPI and therefore do not carry Fixes tags.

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
Oliver Hartkopp (22):
      can: raw: read socket options under conf_lock in raw_getsockopt()
      can: isotp: read socket options under conf_lock in isotp_getsockopt()
      can: enable memcg accounting for user triggered allocations
      can: isotp: do not send FC.OVFLW in listen mode
      can: isotp: check the CAN_ISOTP_OPTS values before applying them
      can: isotp: add the frame transmission time to the CF broadcast gap
      can: isotp: add the frame transmission time to the protocol timeouts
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

 Documentation/networking/iso15765-2.rst |  27 ++-
 include/uapi/linux/can/isotp.h          |   9 +-
 net/can/af_can.c                        |  12 +-
 net/can/bcm.c                           |  10 +-
 net/can/isotp.c                         | 346 ++++++++++++++++++--------------
 net/can/j1939/main.c                    |   2 +-
 net/can/j1939/socket.c                  |  12 +-
 net/can/raw.c                           |  78 +++----
 8 files changed, 291 insertions(+), 205 deletions(-)
---
base-commit: e1055cbfd6eb578417f3ce983cf44462e8465267
change-id: 20261126-getsockopt-memcg-isotp-052433c7adda

Best regards,
--  
Oliver Hartkopp <socketcan@hartkopp.net>

