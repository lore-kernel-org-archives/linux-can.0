Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589243;
	b=Y252w3IzmgJ0r99jT+0DOSGI10nvyhA/fnc4/wknaCM7S0r0mBsvwqMuJ5U9N6MTF1vv
	 Fh427Z2yAT1nuhYd26NIfLTMd7uozTBzdMTZHxS+ZgzmXLJUMFbIKVxDqi7q66j7HKuCv
	 CDnP9LQNUM4XT7/eOwKnM3dNkH0K3c1H0L+i9oj25AM3TfNjB/gCpZpZpGG0tvsSCZZ4U
	 lEJxQ8FPAR7k+ttotZn3Pwv0ktauhCKqes9vXFMp1cNbCH12rYKO1vhGG+YGPTMMKdvnQ
	 eUs9v8WZzawtMih8eIx0jwVUv3U7qhVVNB6JcMvJsFkKTbJk23dGPgIAtaQVi0O17RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589243;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jXHYN/KeUXmOXCM1yhjWn9Vfb7nv/+Vr/oOG4yqNCTE=;
	b=WbJki34Zwr6YuK9yTY2kTa3h1PUEm2F2as0dWLnKN8CaDBq/vRxm1UZWdlhVHtWzT9IY
	 lH+hc1dcrxaTHaqEg1gaQowTXOfZhA3xZJj8rlVkNbwFyQiPc20qVJvIROajc+z53exgq
	 qeZepDfm7TNX5PPsd0u9sPEecak38Xn4bGG+nQcmaFicTBl3ZK3InWKoHoj5lLDvOxTie
	 y0qJLZahr+Z0/m2fIQJpozT1xrxPrCFmCPKwgN54Gp+B/rd0Vc01elcHheJbJcN9w+vNT
	 l5NbctmFJyzjOMXhINwI/8+rfc9tr4YwHfkdx+yq+zV/6BnzCaFdzcD948j0xCrv2og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Wo4+18Mr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2085606A332;
	Fri, 18 Dec 2026 10:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2085606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Wo4+18Mr
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 80705201B44;
	Fri, 18 Dec 2026 11:20:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589238;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jXHYN/KeUXmOXCM1yhjWn9Vfb7nv/+Vr/oOG4yqNCTE=;
	b=Wo4+18MrBWB4ib4ylCzuQsoq1XypyM0PvzHZ782aF/ttRiIqbBbJJUY/D4q4UjKDIuZJK4
	ZOH8qGyP1x8AOr8WbVMjyT5ECDjwICdIo+7jD0qFomtSS7v0VjRqnvOMq5mZnuTkUwMYjn
	KU1/QeBtmfktvLIoPUgH1Au7/GG/eknFGDKvJvYC16Zp81+tAhcCupFZDz2xU5nf+FbTkl
	p/6G+xPmKTQ31cuaQg4loYp+DcStIAyu+tYoNywgdDn6W2zBIVyWHwZcHEvsinuwKvV/2l
	Qkf+W4QRvrEixSlHv59nuYzZ0PonZUJCSnwLRZODf9am5gVAM/+yV8tmUZDKkg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589238; a=rsa-sha256;
	cv=none;
	b=YZ8YLN2N9zBlxCkunS3NxNj65rq1Wq2r3M7p0Hi0Rgou4D70xcTLBgR4ISQIcpPA9xX2Wt
	Gt/8nZTgqfxZweEAbB188aeJm4efkuZoABD+v1/WjU40k0By1YfPtjundDsV0Z5v50Oysy
	GuY8lbsMRu3y3IVtsJjMatre2/CNcKghm+RO65V2caJ+GTvOGuYidg4P0ztdl8/7y0VqeA
	XHGVl6ozSkCUPKnQWi6zczuj/kdZC3ETjiyTGX3crr8qH8cSJ5a2Qr1RzAHs1lBs0Uqfom
	9/dHwiYMxqSG79+nAxGwYB9b22uWPLyHtUpTIpS37gx3/qM5S21jsng/C0ppag==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589238;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jXHYN/KeUXmOXCM1yhjWn9Vfb7nv/+Vr/oOG4yqNCTE=;
	b=I0SfOR1ojEloCFKxIMtDPI8+NWEFw051Bpm+Y4yFsyqAZM5Nx1VSZgOyb4h4lAyuvvmNwS
	OEaZCcprddspatat1g3qREs87o+JKX4fqzZxe4sryoHLPlKdQa5zgbQqfC2pR5bFb71v3U
	PcKREY7M2sziyTRnIC1BGdZxWHPE6snRv2zbPFM0FpwRaTodmB3xHztw3m9QjKUEpYJiM5
	vDKPdEHx6dXNWldxrj/jpc4qiodFTizG3edw7GPxzHtduCqt57EIkwwITQzrHq1xloSezZ
	FGlIifz4BCRgSoDBZAk/d06M8Wlb04QTPMApojRloOMAv1ilM1IVsl+50SW/vg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 01/16] can: replace GPLv2 license headers with SPDX-License-Identifier
Date: Fri, 18 Dec 2026 11:02:13 +0100
Message-ID: <20261218102036.781628-2-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102036.781628-1-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Several files in drivers/net/can contain GPLv2 boilerplate text in their
header comments. Replace this text with SPDX-License-Identifier
comments.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Link: https://patch.msgid.link/20261207031506.12262-1-enelsonmoore@gmail.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/c_can/c_can.h          | 5 +----
 drivers/net/can/c_can/c_can_main.c     | 5 +----
 drivers/net/can/c_can/c_can_pci.c      | 5 +----
 drivers/net/can/c_can/c_can_platform.c | 5 +----
 drivers/net/can/ifi_canfd/ifi_canfd.c  | 5 +----
 5 files changed, 5 insertions(+), 20 deletions(-)

diff --git a/drivers/net/can/c_can/c_can.h b/drivers/net/can/c_can/c_can.h
index 029cd8194ed5..cc251629ff34 100644
--- a/drivers/net/can/c_can/c_can.h
+++ b/drivers/net/can/c_can/c_can.h
@@ -1,3 +1,4 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * CAN bus driver for Bosch C_CAN controller
  *
@@ -13,10 +14,6 @@
  * Bosch C_CAN user manual can be obtained from:
  * http://www.semiconductors.bosch.de/media/en/pdf/ipmodules_1/c_can/
  * users_manual_c_can.pdf
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef C_CAN_H
diff --git a/drivers/net/can/c_can/c_can_main.c b/drivers/net/can/c_can/c_can_main.c
index b3b321d9ce68..129b45a8c92f 100644
--- a/drivers/net/can/c_can/c_can_main.c
+++ b/drivers/net/can/c_can/c_can_main.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * CAN bus driver for Bosch C_CAN controller
  *
@@ -19,10 +20,6 @@
  * Bosch C_CAN user manual can be obtained from:
  * http://www.semiconductors.bosch.de/media/en/pdf/ipmodules_1/c_can/
  * users_manual_c_can.pdf
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/kernel.h>
diff --git a/drivers/net/can/c_can/c_can_pci.c b/drivers/net/can/c_can/c_can_pci.c
index 093bea597f4e..91934af733f8 100644
--- a/drivers/net/can/c_can/c_can_pci.c
+++ b/drivers/net/can/c_can/c_can_pci.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * PCI bus driver for Bosch C_CAN/D_CAN controller
  *
  * Copyright (C) 2012 Federico Vaga <federico.vaga@gmail.com>
  *
  * Borrowed from c_can_platform.c
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/kernel.h>
diff --git a/drivers/net/can/c_can/c_can_platform.c b/drivers/net/can/c_can/c_can_platform.c
index 75607b1afd2e..04559a0ba003 100644
--- a/drivers/net/can/c_can/c_can_platform.c
+++ b/drivers/net/can/c_can/c_can_platform.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Platform CAN bus driver for Bosch C_CAN controller
  *
@@ -13,10 +14,6 @@
  * Bosch C_CAN user manual can be obtained from:
  * http://www.semiconductors.bosch.de/media/en/pdf/ipmodules_1/c_can/
  * users_manual_c_can.pdf
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/kernel.h>
diff --git a/drivers/net/can/ifi_canfd/ifi_canfd.c b/drivers/net/can/ifi_canfd/ifi_canfd.c
index e0f5abd934fa..8da341f6719b 100644
--- a/drivers/net/can/ifi_canfd/ifi_canfd.c
+++ b/drivers/net/can/ifi_canfd/ifi_canfd.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * CAN bus driver for IFI CANFD controller
  *
@@ -5,10 +6,6 @@
  *
  * Details about this controller can be found at
  * http://www.ifi-pld.de/IP/CANFD/canfd.html
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/clk.h>

base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.0

