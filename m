Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842111;
	b=YkKiKwRuKk/tn4WihsXqd58XXm6GdqN3vt1E5kLNDb/OyG6v9E3oLWU1I+GPJlmtXkth
	 CTofm9uTmF8gEeEVmlbw3OzIojYXE6LQV2aHb3CQ97orrZ2GSAkXp7miZg77Ht2wNVZ7i
	 jmFb6xH6oe9OMn4rTKyzAlHw9WR+I0jnPkbz2zAVC7PHXKjOw9v+74Eixgp1IwHTd8YMV
	 3lPOSWdB8cqAgo6przYwU08g2RlltuR/5dwdPFf1SL7V+VVn3iDMKhGUf86Vf2U9hLW1u
	 tsRuyxk/T0ZRCvXuPt02goo4igHvOqy3nzZoJVlUukwAaDzQJDxDxONtTtkvjxeNp9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842111;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/wrNu7QYIYE6rCvIi/tvGsLJtGnh227nTP07NhIZnCg=;
	b=Dfn+Jis2cWo+xhG1CbNtzMY+9rn9OgITkbbhT3Z5yLOYEC2c7P2ylaUma21Jurl0/8RG
	 rTlFWVcwe06SyXYKDBTl4EFntxZl+HqZfRIGHzdBBlKQSWLI6vq2N9lLpJwrUV33sIVlg
	 DCxafQPQJ3Q5ti2BwynEl2damYHIhF1QCn+lGnHytaW8ktUhzzJECZs3r2BGgJb4OYPuj
	 /y/M8nBKILUdCAPPi1rhfBAWMAeN0NcXEjd9RAYIq3UGD8nLaV6Vc52CE7OBPjD/oA01V
	 93bwKF6E1jvAPi9OBPUBKhpKy0JRYvuKCMHiFuvILwOBUSAbd1NsXTaNwwhFJ/TEHSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5xT0tnx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC20606A681;
	Mon, 21 Dec 2026 08:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5xT0tnx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842111;
	b=zvxvfsqhmElCpH7sYnjUObiXCLzI4S3VXFQKPCUd64ERSSRB/yLIoRtK/1lUCgzcN9DZ
	 hbb0H1tXuPyB4D8Y2z3DpalavmedgEX4fNJtuoMG1gfI+CxusHVzRp1++yzOi8lB2tGEv
	 YE9gIHXdoD5Y2daeXZEk9bJe0X7UOPEm9BbGv4JxWHH8Q+UVwOjl2+kMgRdTCu3UjbW9f
	 9YFgjGsCz8aNIwLgKr6lBg06JKorxtaeGSZrgL5Dl4ICfpwtXcOygBpiv6VVkLHlbhx7F
	 qKHmeCcXHb3YRxyXfl6sYzATJqAk268t7K0URfbHP/YM+rBIVdUGnwA0FlrbWdIpmrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842111;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/wrNu7QYIYE6rCvIi/tvGsLJtGnh227nTP07NhIZnCg=;
	b=ECAxtuvt0QNZ76fJQGUghJIpy8xC/OkM9bcKesemax9kzxwoUVGoRj9g9lYrpiaTFWMy
	 9mw1krVyFNFMxyEonrC628O6ErRL3ADfX5FQ0t4n7VfvQOFvKHusvs1VHIizcW1Zpt2My
	 kqz95ZVjoVTND2PdjALdbvYz3If6bb+svwZFV8yNH0ycRoAU19W4QGJ44ebwSdMcSY0IV
	 72Gg1GPKllbnS3Q5rMpWfnV7SJ2YV3ubSIv0EILp+Jg2p3AmbO51NjcRY+g4E7yHoLG+H
	 UzbZLe/zkAyWgFn5Nn9jyLJlbfgYPRv5jfanOJmLB65jrwpfVUYolyTeuY9DyadYEBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7B1F61F000DE;
	Mon, 21 Dec 2026 08:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842111;
	bh=/wrNu7QYIYE6rCvIi/tvGsLJtGnh227nTP07NhIZnCg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N5xT0tnxL3i/OPK3/0vI23NEE/aDP2027Od9nxKBPibTfwgtpERSOX8RAuNqFz0UA
	 XXPwc8rifqXR2P05I4ZUIs243Oex2RecjVpWjo+JN/5GF40ncCGbTKS/3DzLD2/l82
	 pEeAkcoxU7lzz5WwAcxz50S8kzm8PFdqRSDdlMVkBff1WB4RzUqtMRV+vrEENXCTTv
	 xiE/pq2lXxvo6U+q1W4eHOPklhEGDE/zthR0ZD2d3Er/uAj8szcISg5QeUn/u0kPqY
	 Q99kMFN605BLv4poCO6gNACeC9hbUxUqALTMwUB206PAWaBs/jqoNYpLn5rgOf7Wlb
	 CBLOYn5BnbtNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0BB7556101;
	Mon, 21 Dec 2026 08:35:10 +0000 (UTC)
From: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:02 +0800
Subject: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN
 controllers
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
Message-Id: <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
In-Reply-To: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
 Peng Shun <pengshun2007@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797842107; l=3148;
 i=pengshun2007@gmail.com; h=from:subject:message-id;
 bh=sAQOVIGzVygmlwKBmV153Kw4qJvXlVj86SjDJ7xzjxI=;
 b=dettYO7NOc3gsX3wvTowE1ZJVwTj9Jlr8GYzQHTob5DJRQpZSuqzr7Ez6phdIbAFGfniumJ5E
 gp1+pJdtfamBzNebtjEpkmg7o5caF090VwUG5xV1s1v+WQ278enQpHy
X-Developer-Key: i=pengshun2007@gmail.com; a=ed25519;
 pk=PcxB1P611n3ND8UiPiuKGNas9VBq2nchxephyca3YYk=
X-Endpoint-Received: by B4 Relay for pengshun2007@gmail.com/default with
 auth_id=1927
X-Original-From: Peng Shun <pengshun2007@gmail.com>
Reply-To: pengshun2007@gmail.com
Content-Transfer-Encoding: 7bit

From: Peng Shun <pengshun2007@gmail.com>

Add the five FlexCAN controllers in the application processor
domain. Each has a 16 KiB register window, an APB bus clock, a
functional clock and an APBC reset.

Select protocol clock source 0 as in the vendor device tree. The
driver defaults to source 1 if the property is absent. Leave the
functional clock rate unchanged and use the INT0 interrupt for
each controller, matching the vendor configuration.

Keep the nodes disabled so boards can enable the controllers they
route to a transceiver.

Signed-off-by: Peng Shun <pengshun2007@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 60 ++++++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..716c7515d777 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -1276,6 +1276,66 @@
 			status = "disabled";
 		};
 
+		can0: can@d4028000 {
+			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
+			reg = <0x0 0xd4028000 0x0 0x4000>;
+			clocks = <&syscon_apbc CLK_APBC_CAN0_BUS>,
+				 <&syscon_apbc CLK_APBC_CAN0>;
+			clock-names = "ipg", "per";
+			resets = <&syscon_apbc RESET_APBC_CAN0>;
+			interrupts = <161 IRQ_TYPE_LEVEL_HIGH>;
+			fsl,clk-source = /bits/ 8 <0>;
+			status = "disabled";
+		};
+
+		can1: can@d402c000 {
+			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
+			reg = <0x0 0xd402c000 0x0 0x4000>;
+			clocks = <&syscon_apbc CLK_APBC_CAN1_BUS>,
+				 <&syscon_apbc CLK_APBC_CAN1>;
+			clock-names = "ipg", "per";
+			resets = <&syscon_apbc RESET_APBC_CAN1>;
+			interrupts = <163 IRQ_TYPE_LEVEL_HIGH>;
+			fsl,clk-source = /bits/ 8 <0>;
+			status = "disabled";
+		};
+
+		can2: can@d4034000 {
+			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
+			reg = <0x0 0xd4034000 0x0 0x4000>;
+			clocks = <&syscon_apbc CLK_APBC_CAN2_BUS>,
+				 <&syscon_apbc CLK_APBC_CAN2>;
+			clock-names = "ipg", "per";
+			resets = <&syscon_apbc RESET_APBC_CAN2>;
+			interrupts = <165 IRQ_TYPE_LEVEL_HIGH>;
+			fsl,clk-source = /bits/ 8 <0>;
+			status = "disabled";
+		};
+
+		can3: can@d4038000 {
+			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
+			reg = <0x0 0xd4038000 0x0 0x4000>;
+			clocks = <&syscon_apbc CLK_APBC_CAN3_BUS>,
+				 <&syscon_apbc CLK_APBC_CAN3>;
+			clock-names = "ipg", "per";
+			resets = <&syscon_apbc RESET_APBC_CAN3>;
+			interrupts = <167 IRQ_TYPE_LEVEL_HIGH>;
+			fsl,clk-source = /bits/ 8 <0>;
+			status = "disabled";
+		};
+
+		can4: can@d403c000 {
+			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
+			reg = <0x0 0xd403c000 0x0 0x4000>;
+			clocks = <&syscon_apbc CLK_APBC_CAN4_BUS>,
+				 <&syscon_apbc CLK_APBC_CAN4>;
+			clock-names = "ipg", "per";
+			resets = <&syscon_apbc RESET_APBC_CAN4>;
+			interrupts = <169 IRQ_TYPE_LEVEL_HIGH>;
+			fsl,clk-source = /bits/ 8 <0>;
+			status = "disabled";
+		};
+
 		spi0: spi@d4040000 {
 			compatible = "spacemit,k3-spi", "spacemit,k1-spi";
 			reg = <0x0 0xd4040000 0x0 0x30>;

-- 
2.56.1


