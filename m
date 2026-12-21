Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861168;
	b=AB1EODOJhg0oFhn4NDP0MhdDOeCyrEGsgepHejmL2wiS17ECMA7EbFEBsmaxVtKqypoU
	 M+jp4Y0vUGEiobNJuZ1CW3/8nbLZehd1Rv40aVTheaUvdtxknSo/uRsq0gDMg/4uqz4o1
	 3r3gBqTONYxc+cNqYoBo3YCfyts273NOsojx+do/RJ6wvwlSWANvAAfETIY33LHxjzkhI
	 hxnCiLEG3ilJtq4H2MHkeF17cJYpH2TlnG141y0eO5aA1IaW4A8eDFMAL2FQX5pnX6IKm
	 GeZ+bWZwUnQT2fEcmG52kVT8GUdTVkmHGDPvTFJy1cJZ3/OSSe/XPnfi49/SX0CcmIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861168;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IBPad3NHU9d+n7mjb2jpLZnGqPpvJ+lAc5aR5gXDzkw=;
	b=VxapUQWeplewt/v3IR0FL9uVBxz1CtgCF5WxHjiHGylP+SSE92seigCW8bJuU7rN1GHQ
	 u0xdJFWfmNAm0gMlES1n6qY3daCInM2I38SrUGRZWDHqjPfMDuzFq4tHSV7a+zo6hmH29
	 dR1B63EAbAWyFbKbmTMseD27QrbCv+R0QPo6NUbWuAsBB0sLVa/FhxBINms0hJJ4YWzzt
	 fYgNzqwRvcmJuv8/7/qbPi+7MpOADdys65A0eKRs4m4qoM6p3J5JDM8YIWFBmLyoTPoMJ
	 ORGcpFaFtgQLyODdwudwd2kcVnOSjY36KPCpN999IzakS59cqv+YVxlk6ew306/sTTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EfPJ3h1T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97621606A31A;
	Mon, 21 Dec 2026 13:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97621606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EfPJ3h1T
Received: from pengutronix.de (2a02-8206-24d8-ea00-f13f-a77c-c1eb-09b6.dynamic.ewe-ip-backbone.de [IPv6:2a02:8206:24d8:ea00:f13f:a77c:c1eb:9b6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0F6F72021DB;
	Mon, 21 Dec 2026 14:52:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861165;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IBPad3NHU9d+n7mjb2jpLZnGqPpvJ+lAc5aR5gXDzkw=;
	b=EfPJ3h1Tfm6meCjAJBxB5peWmQxyf80G5SXdVOh4IHPmxbed1P7K1mDgrkvMTjvYz/T6DB
	MnX+ZGJVwIfd3KjTJHl/LeBNfH4lYOFZnoNy0Jhq8o8aHb4ywuBR6k5n1lgW3+k3bf2Irs
	MFThQgcPRkrdflnBfTYR4dyRX9FAQs1VBun23BcDpSFEhj2hb/DUl8ChBEufaJINshayVV
	7WAiDrNCUsBNTTXc+LNkzMV/HFaAG+d1c8BVFrN7OrJDXAQORs7zRaYnf7bI4z99XkkErK
	Bkn5dSBs7lNcMIqOtDZ+dAmaXl/0pvE/Kih3Ps3wpHmAUCNe7qOP3iKraTtbDQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797861165; a=rsa-sha256;
	cv=none;
	b=U9HyE5B4PeZghEDvBauli2AnxhIFYEcnPK71bmquJ5VHqszkK+uL4E+FEewzRP+TPHI0d7
	Wgd3jFHBRbmKRjgLpPi7KYKlm/9lz3+TBWG5PgSaK5DP9+hlHvEw/QmGlJRaUEdMJhm1Rt
	FOoAgMXfFwr/goDaCY/UEC5d2aP3so/qgWLrRg96Y5ChDznbcyz3Pl74zfamvGoZxwc/2J
	lc1HzqBZV0y8jYABHgXtbxnA8EHUDsziqV8P17ud85ySGgUo4reGBOJqiaoVOC21GlqDTl
	cPEHKliAP0Vb3sYYq8nDboFKwgyehWklbNeogR+75lUpCKjCSUeymc5bpX9eWg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861165;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IBPad3NHU9d+n7mjb2jpLZnGqPpvJ+lAc5aR5gXDzkw=;
	b=gnPze0/QOtMcHr1iUmVaklJyrAAxAGY71s34YvH6zcx8/Qy/Biz90Pbd9QxD9aTB3EeG1/
	jmmAqW82+QlTfZvwMq4S7PPRlAwtW+xV0SRCbMhAl2bteg35b5ksSaESYi8hlQfvVHSsT5
	rOCO4BIWrys9b33XxkmkvMdy12RBs0TNkaya6rpM2+DF1oJaX9arR4sx6UqAueHprIC9u3
	DbOoyGsOiJfcTKoqIaOsMYnZVdLN3PLkH4D9T+/s7VHFQSG3Qxn4XwgKFt9LguuHvvNxwq
	N16NsJ0r7bqlGIAM56mAr1CUoDB/TrBVwpBWXoNKVA/Xf97hobqiPoyyLKN//w==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH v8 0/6] can: flexcan: Add NXP S32N79 SoC support
Date: Mon, 21 Dec 2026 14:52:29 +0100
Message-Id: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z3MwQrCMAzG8VcZOdvRZHVUT76HeKg1cxXXjmbKY
 Ozd7RS8BH6Q77+AcA4scKwWyPwOElIssLsKfO/inVW4FQNpapEIVffk2buopCHlDO7ZoG5Jt1A
 WY+YuzN/a+fKzvK4P9tOW2D66nAY19Zndv6ptg2gaYw41kiWrUPkw5uDi4LZb+yQTu1MSqeM8F
 g6wrh/dihm6uQAAAA==
X-Change-ID: 20261221-flexcan-s32-a415e4106206
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, Peng Shun <pengshun2007@gmail.com>, 
 Angelo Dureghello <angelo@kernel-space.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>, 
 Haibo Chen <haibo.chen@nxp.com>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Andra-Teodora Ilie <andra.ilie@nxp.com>, 
 Larisa Grigore <larisa.grigore@nxp.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=3327; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=OUbcoKEIWEgdAkvi0W1eJwx24Bos0UHQLqQL8HL6Wc8=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjW1FdO7WLfI2e4ZmHhZSGexkW/D5qalq8+163StauPj
 Xv2geuvOkpZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjARqVJGhsbDDzfvtXnXFrFh
 a0nuj4odH9s9ROJUnTRMGlabTGq5zMbI0Dp51Skru51/fcTTFujubua1lz7yQGpP+MlUtjNJ73M
 vcQMA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

This patch series adds FlexCAN support for the NXP S32N79 SoC.

The S32N79 is an automotive-grade processor from NXP with multiple FlexCAN
instances. The FlexCAN IP integration on S32N79 differs from other SoCs in
the interrupt routing - it uses two separate interrupt lines:
- one interrupt for mailboxes 0-127
- one interrupt for bus error detection and device state changes

The CAN controllers are connected through an irqsteer interrupt controller
in the RCU (Resource Control Unit) domain.

This series:
1. Splits flexcan_irq() into dedicated handlers for multi-IRQ platforms
2. Adds dt-bindings documentation for S32N79 FlexCAN
3. Introduces FLEXCAN_QUIRK_IRQ_BERR to handle the two-interrupt
   configuration
4. Adds S32N79 device data and compatible string to the driver
5. Adds FlexCAN device tree nodes for S32N79 SoC
6. Enables FlexCAN devices on the S32N79-RDB board

Tested on S32N79-RDB board with CAN and CAN FD communication.

---
Changes in v8:
- picked up Ciprian Marian Costea's v7
- rebased to current net-next/main

Changes in v7:
- Fixed an issue reported by 'sashiko-bot'regarding the
  'FLEXCAN_QUIRK_BROKEN_PERR_STATE' quirk, caused by irq handlers refactor
  in this patchset

Changes in v6:
- Addressed a couple of cosmetic issues on patches 3 and 5 .
- Removed dts related changes as they should be sent on different review
  list

Changes in v5:
- Simplified splitting rx/tx masks per mailbox IRQ line

Changes in v4:
- flexcan_chip_interrupts_enable(): disable/enable all IRQ lines
  (not just dev->irq) during IMASK register writes
- Split rx/tx masks per mailbox IRQ line (struct flexcan_mb_irq) so
  each handler on S32G2 only processes its own MB range
- Added received Acked-by tag on DT bindings patch

Changes in v3:
- Split flexcan_irq() into dedicated handlers (flexcan_irq_mb,
  flexcan_irq_boff, flexcan_irq_berr) to fix duplicate event
  processing when multiple IRQ lines run concurrently (new patch).
- Added flexcan_irq_esr() handler composing state + berr for S32N79
- Ordered quirks used by s32n devtype data by value.

Changes in v2:
- Renamed FLEXCAN_QUIRK_NR_IRQ_2 to FLEXCAN_QUIRK_IRQ_BERR to better
  describe the actual hardware feature
- Appended new quirk at the end
- Switched from platform_get_irq to platform_get_irq_byname usage
- Updated interrupt description in dt-bindings

---
Ciprian Marian Costea (6):
      can: flexcan: use dedicated IRQ handlers for multi-IRQ platforms
      can: flexcan: disable all IRQ lines in flexcan_chip_interrupts_enable()
      can: flexcan: split rx/tx masks per mailbox IRQ line
      dt-bindings: can: fsl,flexcan: add NXP S32N79 SoC support
      can: flexcan: add FLEXCAN_QUIRK_IRQ_BERR quirk
      can: flexcan: add NXP S32N79 SoC support

 .../devicetree/bindings/net/can/fsl,flexcan.yaml   |  30 ++-
 drivers/net/can/flexcan/flexcan-core.c             | 229 ++++++++++++++++++---
 drivers/net/can/flexcan/flexcan.h                  |   2 +
 3 files changed, 232 insertions(+), 29 deletions(-)
---
base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git master
change-id: 20261221-flexcan-s32-a415e4106206

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

