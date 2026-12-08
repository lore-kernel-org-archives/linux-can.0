Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712349;
	b=YHzthjv8rKZkOR5yuixDCVhGsUMHLQ/08+a3Z2zhJioVSeernt80Lz6g5vRpazy9NFc/
	 2Tn9mvfB5KBidSWnTli4WXvHzbcPLfPoqcH89D6dXGyLJSnKGCiqSUOjXxucnp9bYJjtm
	 pzvblSuRZDRgWQwPXsrnW4sG0JsLQyBqN/ML48p1onulvj0X4NtausQcxPO+ZD4YFgnva
	 Z5wHoA2Df84PeqUITay37YGAsAPz3St1nLdKlRJ5Pzzw0SvIss4LvNF4NsLRF5XD9gRBR
	 7pU3Fvuk1jS+82ZO6DbPvMXt1x+z12cbZuhdi/bBTkG/K3NO8iaQg+UEao620LBiW8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712349;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=Sg9kZ0veJBfjcwuX2IwS1+eoXbRNwZABTFbAKZxTiW4=;
	b=1C7ccKfMybTiwFyNolXARVXDrNZi5eBJjbquvo8NqvV4/2svIgid9X0pxLa0GLNNJhyU
	 wuvCuO4eGnu5WtDDm8Wyk6KeSjUcioKGHJavjilj17VylkyYiiHK+31Eoiect+qI2ZlOq
	 R0d0MQnKWnhvSMnpYNorEt811caP8pUZtPhIdleiLIFsCCgvm2ITZQGhMbVWW2kda1IjK
	 yzI+xJSGius3bNCDCz0lFUJ/fKaFqkuBMeVDqfpTJSMyDks8zl+aO91Xn3DxARU3FbXFL
	 Hjtu/eJ0bWF16zn1HDYKhJc1akQZGXHbsbtMNGzUYS3NRRHYqzrEjt+MQ5owbp8QdqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B18D606A32D;
	Tue,  8 Dec 2026 06:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B18D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from rd03-sz.software.amlogic (10.28.11.121) by mailsc.amlogic.com
 (10.8.11.35) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 22:45:45 -0800
From: zelong dong <zelong.dong@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman
	<khilman@baylibre.com>, Rob Herring <robh@kernel.org>, Martin Blumenstingl
	<martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-amlogic@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-can@vger.kernel.org>, Zelong Dong <zelong.dong@amlogic.com>
Subject: [PATCH v1 3/3] arm64: dts: amlogic: a9: add CAN controller
Date: Tue, 8 Dec 2026 14:45:13 +0800
Message-ID: <20261208064513.857997-4-zelong.dong@amlogic.com>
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

Add the FlexCAN controller node for the Amlogic A9 SoC, together with
the pinctrl groups for the CAN pins, and enable the controller on the
BY401 board.

Signed-off-by: Zelong Dong <zelong.dong@amlogic.com>
---
 .../dts/amlogic/amlogic-a9-a311y3-by401.dts   |  7 +++++
 arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi   | 31 +++++++++++++++++++
 2 files changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts b/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
index a6b380ca47a5..58154f56e1e6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
@@ -38,3 +38,10 @@ secmon_reserved: secmon@5000000 {
 &uart_b {
 	status = "okay";
 };
+
+&flexcan0 {
+	pinctrl-0 = <&can0_pins>;
+	pinctrl-1 = <&can0_pins_sleep>;
+	pinctrl-names = "default", "sleep";
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
index 91f4cf319b0d..7f25f6c8c6a6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
@@ -174,6 +174,20 @@ gpiocc: gpio@300 {
 					#gpio-cells = <2>;
 					gpio-ranges = <&periphs_pinctrl 0 (AMLOGIC_GPIO_CC<<8) 2>;
 				};
+
+				func-can0 {
+					can0_pins: group-can0-pins {
+						pinmux = <AML_PINMUX(AMLOGIC_GPIO_A, 18, 3)>,
+							 <AML_PINMUX(AMLOGIC_GPIO_A, 19, 3)>;
+						bias-disable;
+					};
+
+					can0_pins_sleep: group-can0-pins-sleep {
+						pinmux = <AML_PINMUX(AMLOGIC_GPIO_A, 18, 0)>,
+							 <AML_PINMUX(AMLOGIC_GPIO_A, 19, 0)>;
+						input-enable;
+					};
+				};
 			};
 
 			gpio_intc: interrupt-controller@4080 {
@@ -190,6 +204,23 @@ clk_msr: clock-measure@48000 {
 				compatible = "amlogic,a9-clk-measure";
 				reg = <0x0 0x48000 0x0 0x1c>;
 			};
+
+			flexcan0: can@3a8000 {
+				compatible = "amlogic,a9-flexcan";
+				reg = <0x0 0x3a8000 0x0 0x3200>,
+				      <0x0 0x3ab800 0x0 0x3c>;
+				interrupts = <GIC_SPI 82 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clkc_periphs CLKID_SYS_CAN0>,
+					 <&clkc_periphs CLKID_CAN0_PE>,
+					 <&clkc_periphs CLKID_CAN0_FILTER>;
+				clock-names = "core", "ipg", "per";
+				assigned-clocks = <&clkc_periphs CLKID_CAN0_PE>,
+						  <&clkc_periphs CLKID_CAN0_FILTER>;
+				assigned-clock-rates = <80000000> , <80000000>;
+				fsl,clk-source = /bits/ 8 <0>;
+				power-domains = <&pwrc PWRC_A9_CAN0_ID>;
+				status = "disabled";
+			};
 		};
 
 		gic: interrupt-controller@ff800000 {
-- 
2.47.1

