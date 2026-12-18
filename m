Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589247;
	b=V7sYXnp+SNeepGRuZbxoprZ+ZUHVKJI2C/aAauZqDUElWSjM16LRwXXWNFSdqaC/1HHv
	 rO+Jw2nhaHsGoTDHtTr9ffMoNTip9JGiM1tVS0TWN3bFn1er+hvkM3irceMkp6vb8DrDg
	 TeYTQkWlsxLuxoI3c6RKf3qsql01XTi+E5nAwmusXAo/7fLclt4z9l+LYySl8UYenMIC9
	 8OygZK7dpzjawG++qhivYu2jSIsriCS3942ke0MNX0LczbgOv9lUSTo3T0KFNJ/aSYBYG
	 UmXr112ywEdKOT/yQbt/5mTy3jS4Hlfbzjus3PUenSC7OvmobhoueXRtrjuVZ84nlLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589247;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=coqr5ZAjyPToUQXvBv9EeL6gXOwiapBAls6fJVTPKZg=;
	b=n5up/1hktkx3BoEOYfHsJEWra6SPH3ljEVij127NzUZsYTVZvPrYwfOh2UXv2zEs/5MH
	 JzITkVi/ykZUXAj1kdHsU057HjI6qRU5uh0X02P8jDk6QKQ8t/dXbGYX2yDEM2FlazCEZ
	 kutToiiNzL5t+bH+VlY/IImXQKxo3MhMEn/JeYe8HNtjeIzN6VrBhaF6jRwcCidYXXnAg
	 53a8piyou9kc2LYVokHYZBzlZG0rS/INslNMgfn9owzCydjmSS2beRiNEMmY8ksV/w7yl
	 14DmBvMmqUr9idjpA2rYdI8opB0AqSFr0d/yn20EDECVw6jqVqLp9xxWd5p7Hrl7mGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FsEelE1u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A2C606A33F;
	Fri, 18 Dec 2026 10:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A2C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FsEelE1u
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EFBB8205BCF;
	Fri, 18 Dec 2026 11:20:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=coqr5ZAjyPToUQXvBv9EeL6gXOwiapBAls6fJVTPKZg=;
	b=FsEelE1u+RCmryNsRt4U2eUU/AgAaqmfvarV/Bgyt5AVPsWEhAkn80tw1wcBhnRvvar5Je
	+Qx8nKF2LR8Ydsj7gsl4s578lzJHdX0MPpHDBb8V7oGl+7Z7q7Vd0SRvlbeXE0DwXEFvIk
	crYxTbVz7j9+lpxEoaf3JKnHggrCtJj9HjwZl2zkbYuuzZLus24IjM+DidyXatwQ7gKOhX
	8oobdmMY1pG6C6EuwLZehtEeTnpETRV/0Z3ArTqig1OcAznP7l6mloGl4LdQt5L0VK9v9x
	bB7MXprqOqgKyRXCtcnQzlbi/jjfVgLfRBGVy2swUNlYDld73lQPk1JdsV/j7Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589240; a=rsa-sha256;
	cv=none;
	b=BhZZJRpHLjWnCJ1RWLgr+6EYuLFi2PeBBJ715FNk99w4Yj2m2R0yPn7U0lDfQazl1uyzt9
	d1vGze9UQH3pZ2LJN3+7hNCGKg/rfDyOAbvEeeVDbSSLQYKYBJBFVQ/LP9YvSdYbV2ITKF
	RRaqMQAJrmhOQ7PF4jNbMyziglbsTz1mn6YGlIqGFVt4nRLunVvRIdnX2TBxhauyqFemO4
	J9MZW8Qgjc1e6cbcq4DkNaL0iJeINJmyF+ndXV7AlM5LhJM4JUuxZbedBxnvRMLHPISxx9
	10bb3psMbMSkF4mjMjjKdPVWlIJrsb6JiRmVAKlZSU8vcJNgH2nC/7h/xtnDcA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=coqr5ZAjyPToUQXvBv9EeL6gXOwiapBAls6fJVTPKZg=;
	b=gp8FWRvdPNTbIMz5di9rkgSxF+8l32awkQyck5Vj55O+dD8kltulYW7Z00yjNZwejHbJS7
	tWu96wRmz2RLenHmsEji8JItlHQCDeuaXUoJUljc1/guViFjbakDsYzd0rpij0pW3SkSH8
	a76LdLMHoqKgfdULUv0VYLuqw7N9f/wBFKell6O9De12tbU9pzeXB7z76uahmnfpek9awS
	Hq9qWHj/GWDo1GWzkZjsvRicsQL1kVo3wTxkBjgccqAHjtT2kl+NgELyVpG84BQBq/0CNv
	ZWjbW8BEW4F0w2f0QKH8HFzhD1kMEXOc8GlaRsS5xaypz+yjNU/0PowZryl2Rg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Liu Changjie <liucj1228@outlook.com>,
	"Rob Herring (Arm)" <robh@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 06/16] dt-bindings: can: flexcan: document the SpacemiT K1 controller
Date: Fri, 18 Dec 2026 11:02:18 +0100
Message-ID: <20261218102036.781628-7-mkl@pengutronix.de>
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

From: Liu Changjie <liucj1228@outlook.com>

The APB clock controller on K1 gates the CAN0 register and protocol clocks
independently. A nonzero clock-frequency makes flexcan_probe() skip both
clock lookups, leaving the driver unable to enable either clock.

Require both clocks and the reset line for the K1 controller.

Signed-off-by: Liu Changjie <liucj1228@outlook.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Link: https://patch.msgid.link/CH5PR19MB9971564E2459E076181DE69D95AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 .../bindings/net/can/fsl,flexcan.yaml         | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
index f81d56f7c12a..eeb5272b4000 100644
--- a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
+++ b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
@@ -5,7 +5,7 @@ $id: http://devicetree.org/schemas/net/can/fsl,flexcan.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title:
-  Flexcan CAN controller on Freescale's ARM and PowerPC system-on-a-chip (SOC).
+  FlexCAN CAN controller
 
 maintainers:
   - Marc Kleine-Budde <mkl@pengutronix.de>
@@ -26,6 +26,7 @@ properties:
           - fsl,ls1021ar2-flexcan
           - fsl,lx2160ar1-flexcan
           - nxp,s32g2-flexcan
+          - spacemit,k1-flexcan
       - items:
           - enum:
               - fsl,imx53-flexcan
@@ -75,6 +76,9 @@ properties:
       boot loader. This property should only be used the used operating system
       doesn't support the clocks and clock-names property.
 
+  resets:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
@@ -152,6 +156,21 @@ required:
 
 allOf:
   - $ref: can-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: spacemit,k1-flexcan
+    then:
+      properties:
+        clock-frequency: false
+      required:
+        - clocks
+        - clock-names
+        - resets
+    else:
+      properties:
+        resets: false
   - if:
       properties:
         compatible:
-- 
2.53.0

