Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797615533;
	b=ZDK0KRqnpqREuANroUkosW6VbfbiFffhHiCZjV83UbJBDR2Zebt8OAzgIU2IYOpegq6z
	 WjHGYZPRFv3gh7jR7XTaO8GVd6HnDl0c+OJm0MkwJf9Z+7ONzshGrP0SGAJ7XqTSbfnQz
	 hDBt5JzBVnL80Sjj10synG10GYuRAR6Rg06vrbul0UwrNQLK0KRqFUWdai1rFAi2YlSVa
	 4fgRUtfavKqlK9qr/n6kemObqrT7Per0L6jGyz3AEE8yKAi8GiaVZTD3GOlOwvJoIXqsL
	 opDuQwkn9KwDKf6DwbBSg5C3TsYs7vOqypXVYjI+mmG8qVnqTuOmrLEuNGUv0pIFbKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615533;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=10jxh2+pvaHvB3em8tYAEplUH0WqYvhuxvGjivMregA=;
	b=FSq0dJAu3AJ77/O+NIX+5LIeVWYA/eGbn5VFGM0mWfAm/dPa1re7Or0kySC6u3Lf77ca
	 iLPUbWm5HSyR11NLS19kR4vdVyHAAJs/JB5hrqRsT438rD8HpfJZReUgcINLPKtrbkzxv
	 06smh77pbHdRbfJ/sNN9K+EfYxbPaT363QchZzFgGm8W1Jd/YJQsZrDpuOSM1ZVVc1w6P
	 EPDIDvheoszN2b4CNeDzIJD15heWGcX3HQFRbpkFGzoaUi0uSdczwcMldyBvmkl8BH11z
	 EGdv+Mk1ViGQiUwmQr24RhuFNGe/4ltTghkUmJX4oQ/KS8tc4Buj9heHK0RCjFe0jNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbRlJ79f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E225606A33B;
	Fri, 18 Dec 2026 17:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbRlJ79f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797615533;
	b=2xYhVB3kqtl6B8tZVQ5dC/phbl3CeMZH2yWSIbZ9p2xGlWHK5fetwd1yswfEcpsa/uqE
	 btZbaH2dZpWfNdpJsp8dnQXZWbQssAUCnRG231zN7sGz1xXmT/y3NTfZ2DSO8UOGHYdla
	 tpVZ4q0rRg9LHvdwbqKo8oeZlkY/2+x+gJdRZ3IHZTJx2dsXmLV6d1xBSj6Vc0wgcwgDf
	 v+IdfZXSTA1rp0m9AxUoipbFsg1h2Raaskw+tt3VCTRFFdW4xHSXYUHlrLHISI0t2UB5t
	 6gKSP9Wtp+LFlTYHzlP2so+RdXTSTnWFh+eLgBuTRVId+kwDIP2etCirpTvM1z6WQ+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797615533;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=10jxh2+pvaHvB3em8tYAEplUH0WqYvhuxvGjivMregA=;
	b=Ibz6q39bv/D1JE8gT4rHeyQ/nkmUN3VBlPk5OsspjdiURn0p7p/QeEpk7HknKgqNFkCC
	 DpFvgSG6LD/zVDnguH7NiY8lwRqzQll9gIH/99kbnMIpxosHZH+Ue2aeZnvxuU8OYGuov
	 5jRqjZkGvDUQljhTEF8DmRvN8W5i6zO7K/bX1wQjR6o3KyMpO76vZu0CWenroHZhXQGPX
	 nSWu95q9mTxaMZXDODjg6KbU8qBf/VEAsReUGjccabF3t2nEQUWIcfJkf7XNB0W1XFgMn
	 PVQ3YULZQL5pq8N6IHqcxBH9b+y2H6H1P6ngHHUXXIJNqJ5UpZOAloqqGDlcNHOGmaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6A1BE1F000DB;
	Fri, 18 Dec 2026 17:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615533;
	bh=10jxh2+pvaHvB3em8tYAEplUH0WqYvhuxvGjivMregA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XbRlJ79fCST53XRNyrf881un/y9syE6mBhEpDic3REBWx4/LroJeKegda4Pje10OF
	 /yfOsI+boE5Zh+/ZA1x9N8MYGTyYuHzL37tcFGXpAkHJh5xNPbqvGczRprivWayKy7
	 NOaPoilA+kb3VTyZGz7xoliNShf8/4YlWf8xonRUEvOgAbXrP3dm7FUkCQqvS3G5F4
	 2KPWBVR44ylF1m+oeI5mDsK38LKk0B0DMpfjLzOZPab1grsVHtjH9fiRgJAf3K46zD
	 JVHjc2zwIiTnbzDyzdKwTUOK++kcXnMZRvuE+/MTuIcscDuNQIUTbKO7uEvVpVnoiq
	 BV29Hlw9+4sUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6BC155422;
	Fri, 18 Dec 2026 17:38:51 +0000 (UTC)
From: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 01:38:48 +0800
Subject: [PATCH 2/2] riscv: dts: spacemit: k3: Describe the five AP CAN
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
Message-Id: <20261219-k3-flexcan-v1-2-420f5025a676@gmail.com>
References: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
In-Reply-To: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797615530; l=3138;
 i=pengshun2007@gmail.com; h=from:subject:message-id;
 bh=t4sALEel/F1oqchxRLjiud+TrN7SmmNBJo0Man4ePYw=;
 b=UddNPN44A9YSHwQ+8gzOFDPht+8t3e0Lilpfqw8y1YO7AgaNlHtQYbRKziFTmGDASXzW3PN7r
 oeHOj7jTmvgDQeZr/HpJxU6gTQRYqCjRQw0KX/ylMhxlQ7r9wm1s7VJ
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
index e89d2cc..716c751 100644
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


