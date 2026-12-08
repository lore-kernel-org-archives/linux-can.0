Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712340;
	b=lHhZmncub1YGKmF8WjyTNNuHUB4F/dGgEPWb39C4X2M+OXysATscjGd7/0TXJ56FDQct
	 3tXaZ64Xs9MlPQCeGNG0BvujRJmXXLCxXfwnsU9HqqBem62UmrMGMyuI11GYh7lnIHyC/
	 3SWrchrcbHNI6P1mxdffRQ1nNcT/i8GSQvKd8SFZNlmZcBOobwxQ38V6wTlF8ztkveZBI
	 KXB5HLFDD54PtQS09TxwZD6kNSHad8NlQM8LCYlBvYIe1ufHQciilain2M7pRSHV8LvfP
	 jZk3pq2M8K9P3l3/Q8Ijp/mHEtBZNGMyBV59uIIjC0I75w2/O7Tw0zTq5K/VvJotJRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712340;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=um3AY/vz+omwxLnbe2cNexms+o9xUZamz2z3BfssP7U=;
	b=zpgTgOWueb5q6fLaY1T9DhCD3Yv4lgTXQuntS6Z5NIkBxVoM+0A1oW72itI7ozpXVNz6
	 l0CAv1oKVbWRCsA/8K9pQOHnvmiLOHjhfNfJ2xDusO1cEjWW+2CXK0no0nivxnlzQeNOZ
	 05BSWGCOspY8Czr4KvBjIPG66yP8Aodw5uZXr/spY1AgtpVHfTH2cs/FJ8JXmifxXwxHT
	 2mUmr1xvKnBigFzMkkZ+9Y140DjI8yRPkXwjyXLyrJ5nPiK/7bMw/yk4a9d1zEi1Iuprz
	 VgJ/UCGpEnye2tBALvY7QzHvYVKag9Rjec/RPxy6HEpBS5g9fXJHCGINe7ppX11TAxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC78D606A335;
	Tue,  8 Dec 2026 06:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC78D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from rd03-sz.software.amlogic (10.28.11.121) by mailsc.amlogic.com
 (10.8.11.35) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 22:45:36 -0800
From: zelong dong <zelong.dong@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman
	<khilman@baylibre.com>, Rob Herring <robh@kernel.org>, Martin Blumenstingl
	<martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-amlogic@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-can@vger.kernel.org>, Zelong Dong <zelong.dong@amlogic.com>
Subject: [PATCH v1 1/3] dt-bindings: net: can: flexcan: add amlogic a9 support
Date: Tue, 8 Dec 2026 14:45:11 +0800
Message-ID: <20261208064513.857997-2-zelong.dong@amlogic.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261208064513.857997-1-zelong.dong@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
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
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

From: Zelong Dong <zelong.dong@amlogic.com>

Document the amlogic,a9-flexcan compatible. Besides the regular
controller registers, the Amlogic A9 controller has a second register
region for the top-level registers, and it needs a dedicated "core"
clock in addition to the "ipg" and "per" clocks.

Signed-off-by: Zelong Dong <zelong.dong@amlogic.com>
---
 .../bindings/net/can/fsl,flexcan.yaml         | 55 +++++++++++++++++--
 1 file changed, 50 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
index f81d56f7c12a..7149d6d1b2b6 100644
--- a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
+++ b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
@@ -14,6 +14,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - amlogic,a9-flexcan
           - fsl,imx95-flexcan
           - fsl,imx93-flexcan
           - fsl,imx8qm-flexcan
@@ -51,7 +52,8 @@ properties:
           - const: fsl,imx95-flexcan
 
   reg:
-    maxItems: 1
+    minItems: 1
+    maxItems: 2
 
   interrupts:
     minItems: 1
@@ -62,12 +64,12 @@ properties:
     maxItems: 4
 
   clocks:
-    maxItems: 2
+    minItems: 2
+    maxItems: 3
 
   clock-names:
-    items:
-      - const: ipg
-      - const: per
+    minItems: 2
+    maxItems: 3
 
   clock-frequency:
     description: |
@@ -152,6 +154,39 @@ required:
 
 allOf:
   - $ref: can-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,a9-flexcan
+    then:
+      properties:
+        reg:
+          items:
+            - description: FlexCAN controller registers
+            - description:
+                Amlogic top-level registers (version, timestamp, DMA and
+                glitch filter control)
+        clocks:
+          minItems: 3
+        clock-names:
+          items:
+            - const: core
+            - const: ipg
+            - const: per
+      required:
+        - clocks
+        - clock-names
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        clocks:
+          maxItems: 2
+        clock-names:
+          items:
+            - const: ipg
+            - const: per
   - if:
       properties:
         compatible:
@@ -223,3 +258,13 @@ examples:
         termination-gpios = <&gpio1 0 GPIO_ACTIVE_LOW>;
         termination-ohms = <120>;
     };
+  - |
+    can@3a8000 {
+        compatible = "amlogic,a9-flexcan";
+        reg = <0x3a8000 0x3200>,
+              <0x3ab800 0x3c>;
+        interrupts = <0 82 1>;
+        clocks = <&clkc_periphs 1>, <&clkc_periphs 2>, <&clkc_periphs 3>;
+        clock-names = "core", "ipg", "per";
+        fsl,clk-source = /bits/ 8 <0>;
+    };
-- 
2.47.1

