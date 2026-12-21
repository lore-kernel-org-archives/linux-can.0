Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861169;
	b=atRO5Tw0dCFfLMEWsdXybDEsIcGdsKboI8ZhgzI3FvaS4oCvdDhpJh0HiDC1pet8lVki
	 1YGVEt7Oh7ALySKXbVFnpbyQJIqli94aI6Tdyo7eTaYzseirl1xh2t6GfIe/9o0GeGdsf
	 uPQxgXnI9698iSwgKpHdf0A4TuUVxSZ+UyqHAbstj9LGaYb616FjF4Pe8qlTZj2Aga9Rr
	 X6hmet9AuAmIcFQl+NPQFZ+VXqGyjhAWMJIFkkITUnPBsp7UbLk3rpZ8L6f+EuU5rBQgl
	 B2A/n/VqcQV7prLmUTBtob4V2bZwEAWE5zWycR2U3DwPfGW+9/gYsiSXdsWJCYmxIyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861169;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yviZbBKtQl20kv/b+s5/HlJLwM2G4M9FYryHILhnn8U=;
	b=JJk9kiXpEc8NHGGBIR4GMJgED16dOIw79oGPDQCQFyZv4x6+eTQV01QxsAcnkBEDD/MZ
	 SM6zO/043LWTOX1N2Z3XMCnaZBRK83EPBpWN3RY6HrMyHrfiGRdoRwZewCnk+CIq03Sg6
	 Asg+Fj3hPmYBvJLmpzcoCLC4dqOO9qDqejZgTpwzeQIKNiOotxsuPkvqCcGYOEXwVX3wC
	 VrFnOVBVpHmweVXAi8Pffn7LBwgRV8byE+1ufdX6SKJlU6x3e1PJgNrhkFVm9waHDqMKX
	 AH5iHEbCdtJJMN2hsIFD2EQkRaoeuDR00zXuptt2L/0cKPdE1Hi/CF0RCmSSyMRpx7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ePeITKbr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21A1606A337;
	Mon, 21 Dec 2026 13:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21A1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ePeITKbr
Received: from pengutronix.de (2a02-8206-24d8-ea00-f13f-a77c-c1eb-09b6.dynamic.ewe-ip-backbone.de [IPv6:2a02:8206:24d8:ea00:f13f:a77c:c1eb:9b6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 168B3205A8A;
	Mon, 21 Dec 2026 14:52:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861167;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yviZbBKtQl20kv/b+s5/HlJLwM2G4M9FYryHILhnn8U=;
	b=ePeITKbrNLY8vEjLtQj1/hhkpHp5sTfavaqPPA+/ddYDIN+K0kAw8ija3YmXJ793x+xccP
	yt2IpsPSCCo6cy9jOaUuuztnpfH2Ve2VsksXe6EE8p+/sLIia9e5AZOZsGwEoJTDlCbsvx
	T/djhoOjM6cRd+pziLCaZY02CxhQ7mAlNbxKBSeamUE269DirfMoOt1YNHq7okH8x2EPIA
	0WyAUbq0v6GRK7Q6PkvmEPC6K86ge/PACNM5FXLkD13XfMSW84Zsbl7TkRvu0V04INTYnj
	haKJIq9pHDWRmrpBNrNJiT222KyCxu+R9sTm/sHaTAsiiYADFoPU5dELIDAGeA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797861167; a=rsa-sha256;
	cv=none;
	b=aWwUop/pEbGoEN2z9wqLSxggYtB4JHTwqwRRudEemBE8/YnFFXdUuKqIeloN49VMzA50Gw
	cvBKXHZoDg00mfMv2dQtpxH1CNgys9ElqzemqkbVJe5mJgnuvFz5wXCCs6AmHHno/7IyVC
	Gu1OzVM6GRyWpcFx1IL8wahPvMMUHnHkXgXsI2Py0OKFfQM9jDWOJk5ZBRyQDwrDv+K3Pp
	wd09qiytuXbbP1T2Wct0n5mtbUPtfZKM0zRhORY6rsaqhiwgUCLH0Zftc4LNu2otxIPuNZ
	h0KTzcGVONsqHPncQ9XWrfykz53h2CBi+3MD/Z5W2TNjc2THcnphs2lV3h+rBA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861167;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yviZbBKtQl20kv/b+s5/HlJLwM2G4M9FYryHILhnn8U=;
	b=OKfL9fQq3f4OPtMbShJa21yVPQj8P+bZ5Yewt7Jqo+q6GNq/uFP5l5clSKZaGvUCL88+08
	HzCVIipZGWebtrt+1FQZXA1WVNQO1BOvVs5EPkSsJIA1qSCodKIPDSJI46DbOJvVZD8yf5
	5ary3I7wRcZ1jGuu+DCypOZWZHwPz0YYkzHq5H60/DrL3uIBdlLQm8Zt/I+7epwtW3SHjT
	bqV/pX+QU5Bwa6/AR6/mGt64uYOi+Xta7zdmgFQYfZ5ao+AqA5xRQuL+nUrQSXfDDb97mN
	FmqcFIzL1rU8brTE2adxWWRVyZTeo5u2q64bGj3vtY4eEuUihK9qCFSTNNGaHw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 21 Dec 2026 14:52:33 +0100
Subject: [PATCH v8 4/6] dt-bindings: can: fsl,flexcan: add NXP S32N79 SoC
 support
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
Message-Id: <20261221-flexcan-s32-v8-4-8c9c843df9ea@pengutronix.de>
References: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de>
In-Reply-To: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, Peng Shun <pengshun2007@gmail.com>, 
 Angelo Dureghello <angelo@kernel-space.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>, 
 Andra-Teodora Ilie <andra.ilie@nxp.com>, 
 Larisa Grigore <larisa.grigore@nxp.com>, 
 Conor Dooley <conor.dooley@microchip.com>, Haibo Chen <haibo.chen@nxp.com>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2358; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=u/ZCciS7QPeAQHn7Yuqapl6Le5uaSh0UeGUzhAxkms0=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjW1Nfgjly/cNeVxPDWAse8/YpxO9PbeG6l31cX6TGZ8
 8zGxPtsRykLgxgXg6yYIsvSHycUBQIdSntfJkyCmcPKBDKEgYtTACZSXM7IcC+Xf86Gl7funFvV
 Pu+f5yWGX5aFb9hm7Tl1fN++JzL8a+QZGQ7dOy9/Qe5UfGHezuA7twzcDKR1tR28GarMzT+sLs0
 T4AEA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

Add NXP S32N79 SoC compatible string and interrupt properties.

On S32N79, FlexCAN IP is integrated with two interrupt lines:
one for the mailbox interrupts (0-127) and one for signaling
bus errors and device state changes.

Co-developed-by: Andra-Teodora Ilie <andra.ilie@nxp.com>
Signed-off-by: Andra-Teodora Ilie <andra.ilie@nxp.com>
Co-developed-by: Larisa Grigore <larisa.grigore@nxp.com>
Signed-off-by: Larisa Grigore <larisa.grigore@nxp.com>
Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-and-tested-by: Haibo Chen <haibo.chen@nxp.com>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 .../devicetree/bindings/net/can/fsl,flexcan.yaml   | 30 +++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
index eeb5272b4000..aea6d4bfdd28 100644
--- a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
+++ b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
@@ -26,6 +26,7 @@ properties:
           - fsl,ls1021ar2-flexcan
           - fsl,lx2160ar1-flexcan
           - nxp,s32g2-flexcan
+          - nxp,s32n79-flexcan
           - spacemit,k1-flexcan
       - items:
           - enum:
@@ -192,11 +193,38 @@ allOf:
             - const: mb-1
       required:
         - interrupt-names
-    else:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: nxp,s32n79-flexcan
+    then:
+      properties:
+        interrupts:
+          items:
+            - description: Message Buffer interrupt for mailboxes 0-127
+            - description: Bus Error and Device state change interrupt
+        interrupt-names:
+          items:
+            - const: mb-0
+            - const: berr
+      required:
+        - interrupt-names
+
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - nxp,s32g2-flexcan
+                - nxp,s32n79-flexcan
+    then:
       properties:
         interrupts:
           maxItems: 1
         interrupt-names: false
+
   - if:
       required:
         - xceiver-supply

-- 
2.53.0

