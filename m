Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765510;
	b=T/gStYM+PmbSXazsY2gzDFh6KuNJ/qIUsgmFxPDoZv/zVGHnZvqvZUz+JAhjvplXSAGN
	 nOJtG2Q2+PcPvstyAPJFZ7PN8b+3cBGiH77rLpORzaL+jEal6m+W1/+bn/2zaPiHCb6AH
	 pCJnbXQ+1RP5NLo0Cu4PSqBFT/FvJutZxTTOI19EiTB0wcwggWgDKDBsLEg9Jpl8RbYjy
	 q7apFGqEEr0sSOGDI/y+ACxV7wWTcldUNOfREsDyGbkXd8P5+XPRVYpaXOuzR7AapUGb+
	 2eWtDy54ltafaej+tUeH50yq0tYbkK21m5vG3291/ImT8cUJ7VyuVp0ehqrIDKFUYhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765510;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SsNoreSMz8zuJ4WMM9SHKuhRRZEz4wJgQs3OQ7+5TeM=;
	b=RKSglZbAInxHPHAEDvjQ0p/DlmcHn+3sfr6VUhMynqTA8swvp3gMFKSNpTL3WoE6oVPs
	 L46qg/p4f1e3chBUly7QEaZuWHxRoUxmvuxER2DPtmKm7Qh/euAV6zCZ30JzSC57ZhsV6
	 gWtzVbfiyH0UITRXr1wfcL7AhPKl8SV+aHB0SgmmVPBaJO9dK/nAxSq62K/6QXL3U+BYA
	 7kh0OYrFjLQanXAf4Oh+V8WYbh2cNcdquliiN3TR6ec3Kz1gM+o3olLfua9UsYl1VPXYA
	 Nh07hOKtqvWp6xPOeUB0N4nTANRla3MLyBo21UoenqXdocwSy8u6B0gj7mvoz9xgZuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=R+iCOjjo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8019B606A335;
	Tue,  8 Dec 2026 21:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8019B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=R+iCOjjo
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8EE19200207;
	Tue, 08 Dec 2026 22:31:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765503;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=SsNoreSMz8zuJ4WMM9SHKuhRRZEz4wJgQs3OQ7+5TeM=;
	b=R+iCOjjoyF34HTpRTPIPL0wKfWPswefTYW0Vy38q1gAnVjycrirKIX//sz+i3M45Jq/zwm
	QxuEh8/2801enKAi1wm+H5CaKNiGfMM0bWyED7yIkjgXTRGyObBvejyEPwWLM4T5rTxjDe
	qeD102lQSJjRgFC5BlKZ/s4QyetRAqLu9s7NPRD4Rg9t28SYkCd2Xch+S50jBsjzt9UIhL
	BOCSYrYB7YnBmyQPqBdlRKntdMYuk8y1aca3PVrVkqVA3UlCDa+pGqBNL+laJTrtCO1lyG
	vcS539zYmRGks3HviDRI+PzihWNvgxc/eR84xrO28cK/8Ebpny0RD1Z26F64Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765503;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=SsNoreSMz8zuJ4WMM9SHKuhRRZEz4wJgQs3OQ7+5TeM=;
	b=C/5xyCQBUYuY6u1/kJE3f4yUa9dK23gCeKCMVSWRIikErj5DOpNi6ii0wN6eRtPTYumpOc
	unm5PzRsJrPwgfMT2E/1Nt9VFznin+klmrf2bXscfh+OXis8avwxOUlrXeZQoKF0g8Cc3L
	7Xx0yWwxX1dOLmIbjaDfJXWfz0+iLoSpk1suVzDtbXIsFmkrOtCulVmAedmF4Q9BdEWmgB
	VB5XxsoPT+brDdZEMCUsYruJXzMBztvzA0BFEmE6BrseCQSaoMDEz3VGV7bsooSHAlGYLt
	5VUZI0OTue94Ug/FSSem2pZLqZKjt0MA+nnqNaU0ThoZCfBL+3DYpDkB8SOLow==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796765503; a=rsa-sha256;
	cv=none;
	b=ESiBLBy5lprHrEDR0QXjCBL6Pd/TGhPYvadr+u89IGdUOtVBgXIo1XU/BiicFsLd+6+GON
	khGSM2gkrqPl/Xiq3qKTxNeoB9MFtRdFKbUN/AmbKiUo7kWnNe36jNGaNVkKOZ72qSLaoY
	MfnjYwOexeJIaAe3HNprXmqupXKCcuL4qtGKrQVmPl7AEDVCmNB5lWCSmeridLWZPoqfxw
	TJB2soecr78atloZHmNtOCh76brzlmujDdpsxjXiXcgnu7TR8dsl09d/ycVrPzsGWpA4KN
	uCMyZV/d/pnOmPgQScdU1r69utRui1yQ9nBMqwvesYYl+vOWkL8Hlr0OHlVnpw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v2 0/7] can: gs_usb: implement new features
 recently added to candleLight firmware
Date: Tue, 08 Dec 2026 22:31:30 +0100
Message-Id: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/21QS26DMBC9CvK6bj02gcCq96hQZZuBuAqG+kOpI
 u5eA4nURZZP875zIx6dQU/q7EYczsab0SbAXzKiL9L2SE2bMOGMF6yEM+39Z/SKWvyhHcoQHXo
 qUUMrVFlWkJOknBx2ZtldP4iWNrGXQJrj4qP6Qh020417MT6M7ncvMMOuOLI4e5o1A2U056U8M
 xBanNn7hLaPwY3WLK8tkmY9chx+xzQn3Gso6ZHqcRhMqDOLYe/0Nkhjyf+taXpKBxCMqvxRYB9
 DJ+kCpyfWdvmpEhXTUM/8mZgx8VDqK0obp/Qi295tlC5BdhXooig2g2Zd/wBOmYGjhgEAAA==
X-Change-ID: 20260718-gs_usb-new-features-aec1d3b77914
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3523; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=eC5KCche3uV+a3z4eXGABUixVKtsFLIqGKmZ8x9K5hc=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWKDez27H1K/fWUIvK9AMLir7WbLym2PL24yOP5xPVe
 H89VC/g7ihlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBE6r8zMsw21uK012bKfri/
 evLx0kmadVnmeZNPp3x8bLRi5oPdx1sY/ocedimVe1N/yjHEnze6osX91u1lK78/FYp71xUmue+
 0CzsA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

The candleLight firmware was updated to include support for Transceiver
Delay Compensation (TDC) configuration and CAN Bus Off recovery. This
series adds supports for this.

Link: https://github.com/candle-usb/candleLight_fw/pull/317
Link: https://github.com/candle-usb/candleLight_fw/pull/318
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
Changes in v2:
- rebase ontop of https://patch.msgid.link/20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de
- v1 patch #1, #2, #5...#7: moved to change-id: 20261003-gs_usb-cleanups-and-fixes-bc71af91c666
- v1 patch #3, #4: dropped
- patch #1: new
- patch #2: gs_update_state(): don't skip state update in case of OOM (sashiko)
- patch #2: gs_update_state(): fix CAN_ERR_RESTARTED detection (sashiko)
- Link to v1: https://patch.msgid.link/20260720-gs_usb-new-features-v1-0-427a8013c380@pengutronix.de

---
Marc Kleine-Budde (7):
      can: gs_usb: gs_can_open(): unconditionally start TX queue, even if in listen only mode
      can: gs_usb: gs_update_state(): convert CAN state handling to can_change_state()
      can: gs_usb: gs_update_state(): set CAN_ERR_CNT if device sends CAN error counters
      can: gs_usb: gs_usb_state_get_by_hf(): optionally print recived CAN error frames
      can: gs_usb: implement CAN_CTRLMODE_BERR_REPORTING for devices without native support
      can: gs_usb: implement Transceiver Delay Compensation
      can: gs_usb: implement CAN bus off recovery

 drivers/net/can/usb/gs_usb.c | 335 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 303 insertions(+), 32 deletions(-)
---
base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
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

