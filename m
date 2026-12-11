Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997967;
	b=PNhZmSWFLbO+H7nw6i6/lQt6gUrcgoq/n93Anhuxc6DcZCYVX0+wT4FZnSg94JOVMnkF
	 SI8JDjgf3Au6QrG716vUJmaxq8Cd+CFoMYXxO3bAWHufl7YkVuyH3EUguBXSWxS7D3/gQ
	 aiCfn9McQxhtL/HHxa2OQMo029ZsMKYo+UOGcmptNdRvIlBSnMoRH5tSIEXktbd016ojR
	 zPu+5RO+ZTawbZgQBnZ3a9UY+odADAcArlBin7S39Udpav0TsN/9f/i+gVlL8WS3iEMYe
	 j/zlbpgahX1hwYyiowBxd86TnH5lIbGCzNaGR/BGUWGGnEuQ3jUB+RuUPUfteBs6sWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997967;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ob2Nz5n2Z1eNyk9q++nZ0IoU2J81SwbYohyNJEn9beI=;
	b=2hldw/2ITFh79yxQTCyHTZdFe3B6ory0r2cVCWZZtzltL+dzs6LlXXCPzTwDC6H76qTA
	 eWFvSdkrt6TaXGcbCEI5lYqOGW9HfvWWVf69Df4Dspx9XP2KV99qv6G5J90BJ85K2S/uW
	 h/VOQMbWsjuj7DYSfwyT6eb8u1PDJ8nUHIrJHnPG0bUFRKSAVu8VrA1YP4y7QkJbOdj4P
	 0JCzB0sqS/HNN2I7h8Bh/rB1BDdqkfJqQlUcsu4USy2MKKHvrztiPMOCWu0hfOMAtFi7r
	 bjkXuLUlrWNeKdMM7AhNfe2nnJOFsxQiImJdf310FR8ZGNgNuq1Ml4o+aJ0FlB50BYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Nj15Qo9u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0175606A6B1;
	Fri, 11 Dec 2026 14:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0175606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Nj15Qo9u
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F2195202B03;
	Fri, 11 Dec 2026 15:06:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ob2Nz5n2Z1eNyk9q++nZ0IoU2J81SwbYohyNJEn9beI=;
	b=Nj15Qo9urJIGvf3atOux8p0/rEdMLyC4/rW6vtBBOulCJBPwM7aOe7o914/KQ7iwFQMnpF
	fKji65htc3v9sjQ1ybN6iVqJ1XhqMT8s0FOwj1ipYfMuH5VX+ZIl9uXkrBOQPe7gY8uZPf
	VQ/0LX2VLCugqDjs29yGiFFKAhXgpGiIcDPmp8sSx/RxXYsF9QDt/0NFuaj8III85R7dVp
	9iNXRLEXK2DxgV4y/4PX55Be5WaoB9NLQzVqR0SwAhGb/6f1DdAM0nQayuYim39QkKWqg1
	XqyJR+93r9x07eyY5FVlkUicCHdSs9AOhzpQX6OTSeS9gr/hPp6Uh2dSV6hxvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ob2Nz5n2Z1eNyk9q++nZ0IoU2J81SwbYohyNJEn9beI=;
	b=AfRGtYdbJ3E7VdopJlP7KB97pFeYP1aLO8FUBcRGzel03WC48H9rKG6ZFq60BHIA7OvZnQ
	lmma6zDvCcTFqZvqDdHXbLJ/x4MFhZ8ZwPCUicucsvregkKC4R2R3OpllK3X6Im88CR7E8
	ZemTY9F4TBFvnad5cDE9nKNx1MlRjXuWh9huW68yRHR9bhHtV0gRelolXymO6mLwCIAJug
	MHW+LbvfTUNC45GwQL0CNkOqFMxqWhkLjKxbNCZR4XviVBTu5QIqrQ6agV9M5HefTS3RcD
	aMXu1AtQ3A45qATmX69Ly5pCN7+cavU7Di23rhQG9gIPdbtCIflCCDCtetUadA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796997961; a=rsa-sha256;
	cv=none;
	b=c7zgECs/c7muWTRDse1FU/JqXM1Iak1jhoRG5a5wi5sfoLV0MKANjloWIM3EnRfwtZ/j/c
	1C64r59slff5VgBF+rC52fbFjY+UAvm+CJEkCcDpwBpNU5e7+hDpCJxRCkH2Q4n0+V+Yc8
	vzDM5JZJbrJskc2iUoEgkHvyDxMbmogAfJvYeaGS+YIRyhLyXZPugXXMdxpzVxsvws2rqu
	HEqfe4vcgPbhwqLEP9cWefCGYwq66YQO/PjTt62E9BR/49+Z4YzIA5/EjCmyXvFsp0XtOe
	j5+kvY+J9oB5bXbC1wn2F9pBg+/ZBnSvSzXBIDJDRR1OWX+A8STk6Pu+dTLJwg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v3 0/8] can: gs_usb: implement new features
 recently added to candleLight firmware
Date: Fri, 11 Dec 2026 15:05:46 +0100
Message-Id: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22QzW6DMBCEXwX5XLdem/B36ntUUWXMQlwFQ21Dq
 SLevcYkVaVyXO3ON7NzIw6tRkeq5EYsztrpwYRBPCVEXaTpkOomzIQznrEcCtq598nV1OAXbVH
 6yaKjEhU0os7zElISlKPFVi+R+kaUNOF68eS8b9xUf6DyG3S7vWjnB/sdA8wQFbsXZ4deM1BGU
 57LgoFQomCvI5pu8nYwenluMNrM/BcEnB2HnnkAAchUgsp4o+AfaN0DW/ycQi/+/k8tHVI19L3
 2VWLQx+deeqkN+VtalUR3EIzW6SNAbIWO0npOT6xp01MpSqagCoEPxIyJh1JdUZppDF2b5o6pV
 Q6yLUP6LNsA53X9Af3MVYrPAQAA
X-Change-ID: 20260718-gs_usb-new-features-aec1d3b77914
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3816; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=xidasoFk/cKlp4ucqdhJUEOxzNMpl4aaK76yl0ZDETA=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWYbbzcKus47w5f1NYR+GGexcZrZKnmBu/Dyt1nBx2t
 Xne2T03OkpZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjCR9RMY/pdLN1+U/vbSWTjx
 UO5abh3XgpbGhor4pcwXXmnPTmevPsLI8NxCZInZFdf+0AinncpFP+WcZN8WZ3lcEbN8rbacN3E
 LNwA=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

The candleLight firmware was updated to include support for Transceiver
Delay Compensation (TDC) configuration and CAN Bus Off recovery. This
series adds supports for this.

Link: https://github.com/candle-usb/candleLight_fw/pull/317
Link: https://github.com/candle-usb/candleLight_fw/pull/318
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
Changes in v3:
- patch #2: new
- patch #3: also consider CAN_ERR_RESTARTED (sashiko)
- Link to v2: https://patch.msgid.link/20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de

Changes in v2:
- rebase ontop of https://patch.msgid.link/20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de
- v1 patch #1, #2, #5...#7: moved to change-id: 20261003-gs_usb-cleanups-and-fixes-bc71af91c666
- v1 patch #3, #4: dropped
- patch #1: new
- patch #2: gs_update_state(): don't skip state update in case of OOM (sashiko)
- patch #2: gs_update_state(): fix CAN_ERR_RESTARTED detection (sashiko)
- Link to v1: https://patch.msgid.link/20260720-gs_usb-new-features-v1-0-427a8013c380@pengutronix.de

---
Marc Kleine-Budde (8):
      can: gs_usb: gs_can_open(): unconditionally start TX queue, even if in listen only mode
      can: gs_usb: gs_usb_get_gs_can(): consider network interface not setup until GS_USB_BREQ_MODE
      can: gs_usb: gs_update_state(): convert CAN state handling to can_change_state()
      can: gs_usb: gs_update_state(): set CAN_ERR_CNT if device sends CAN error counters
      can: gs_usb: gs_usb_state_get_by_hf(): optionally print recived CAN error frames
      can: gs_usb: implement CAN_CTRLMODE_BERR_REPORTING for devices without native support
      can: gs_usb: implement Transceiver Delay Compensation
      can: gs_usb: implement CAN bus off recovery

 drivers/net/can/usb/gs_usb.c | 344 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 309 insertions(+), 35 deletions(-)
---
base-commit: f1c42c4dd54f1c80f9f0398af73185b2c08fb691
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20260718-gs_usb-new-features-aec1d3b77914
prerequisite-change-id: 20261130-b4-gs_usb-fixes-part2-50df459390c1:v2
prerequisite-patch-id: 3572d58d64be2e580332c265df33305ba5435e52
prerequisite-patch-id: 7daf6bf6a08fdd529cc48da5d882dc401ee915c6
prerequisite-patch-id: 7396234d50f514e5546889b97c50ab785044d24a
prerequisite-patch-id: 03942470970ba60e8457b38a2469ec218cfba7e6
prerequisite-patch-id: 09bc169dcfc013c3639889ec401e1686b99594ac
prerequisite-patch-id: 208706372bb797d663be095174e4eaa62946c264
prerequisite-patch-id: f84a1b41041666d8f3ff84a09a44e203454667c3
prerequisite-patch-id: 297e0f0b225e42571ae03468040c82e1c815972a
prerequisite-change-id: 20261003-gs_usb-cleanups-and-fixes-bc71af91c666:v2
prerequisite-patch-id: 3572d58d64be2e580332c265df33305ba5435e52
prerequisite-patch-id: 7daf6bf6a08fdd529cc48da5d882dc401ee915c6
prerequisite-patch-id: 7396234d50f514e5546889b97c50ab785044d24a
prerequisite-patch-id: 03942470970ba60e8457b38a2469ec218cfba7e6
prerequisite-patch-id: 09bc169dcfc013c3639889ec401e1686b99594ac
prerequisite-patch-id: 208706372bb797d663be095174e4eaa62946c264
prerequisite-patch-id: f84a1b41041666d8f3ff84a09a44e203454667c3
prerequisite-patch-id: 297e0f0b225e42571ae03468040c82e1c815972a
prerequisite-patch-id: 3f1983b8e9b2acbc7c15604cd68b113d3899a128
prerequisite-patch-id: 563845afa465bd12720b239e4253bfe637f372ab
prerequisite-patch-id: 9e836d487fc6d9a9445433f6ff1a93420291ffab
prerequisite-patch-id: e84ba00ef240767e468c93a58f2213e392147dfb
prerequisite-patch-id: 1e36236ca10019f35d9a447992e2a669f0137296
prerequisite-patch-id: d9fdc2acb219473702c12dbed280de724852b04b
prerequisite-patch-id: 5fc39f51b41db799f7c6afcbfa6a7723cd634b3b

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

