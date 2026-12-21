Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850399;
	b=zvY4O0qhfSVxipepSq/5Z+6/BLCObWGDXm9bMTE+yYKN1ufaysIny1CoyQlZ0DKglCzT
	 w8EZlyIl9QF+faH+aPrU7q1t1CbxkWCSxhu5ZODHrzrF46coqSxxaGEW2fKOBT1iGbZAc
	 ryzYQFGadmBXCU0RusSxDcorki4DZIcuFcEPhJiVxHr4PvHJeBw4vQ1hP6oZZ6d6uognC
	 NAU+ZvrcS0vyqiMhH3nDiO7Z7KnzIrLGbVtABw4Qo6f6bn8LT726DZmYcoalMYeHNDOc4
	 uzBa4sbkjxqBSSbmoATWmsZQumHU0YDhjGRO6q9bBFFG3W1UxxyTkfnEcT/IT3B1X4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850399;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FfCTqdksIeAGCS6BCulenOq3XLyN72Cu+5juniDONSQ=;
	b=kEHGFPzhsOAiN9Z97bMRyFo2FgzNsuka0TnPcBL9DWBMp2mAYPb7HEyGXOcn+2HxP/od
	 525Dtl6T4hEYE8NOMyEyDnDij8gYOgKogYQJ6x9+1AJ8bO0HQCmcyYi7IBPhH+AFvZxH5
	 q5xa9i1vuaSRzUrXH8k8XfUOij8IY4TQoG0/qOpoA0hrzaAvgYPm2/G4LJlimI08QFDvo
	 Diem1cAi2gEGIu/KrSk0nS/I4s6qkxPZtsusdYu5Geg6GgzEriYEoPeO03kXAUzGL2c+W
	 3FT/BRLq5Ya1PNKgBICkfGBdd7lKUGtD4TCNVvIYuC2yR2rfA+r+zo1/hU91hx9pV9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxRikdW5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F69B606A31A;
	Mon, 21 Dec 2026 10:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxRikdW5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8951F000D9;
	Mon, 21 Dec 2026 10:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850399;
	bh=FfCTqdksIeAGCS6BCulenOq3XLyN72Cu+5juniDONSQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LxRikdW5ZJxzeD1GKHR0Dg2Xc0CnxNmjHrGi5ntuv8WqWxxg7dsNp4GeTyh1ndtjO
	 aOErsIobOWAlJGN8snUvTboshvFwCiJpfJ63DnuQketFjqNNuJX77zNC2jZo+EFm0E
	 XxsJeTzoSIO49ftH2OoIbMkl1kC5B6VBoqy2NCkdcsWjVYX5bUEDdC46N1aYH9ZSHJ
	 Mo9cltgvjs3LuaqK9tSIyZBBHc7QGV+4c5EhORfnUAmTE8vzgBZoX3keQtWGX2hkLV
	 xrfpKiG03StPVtyUywujiSw4EQdWW4uoG4hnItMGUY5mpOcX4ADk6OZIjNO52B/HQH
	 DzV1ldyldDnaA==
Date: Mon, 21 Dec 2026 10:53:15 +0000
From: Yixun Lan <dlan@kernel.org>
To: pengshun2007@gmail.com
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-can@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP
 CAN controllers
Message-ID: <20261221105315-GKA342804@kernel.org>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com>

Hi Peng,

On 16:35 Mon 21 Dec     , Peng Shun via B4 Relay wrote:
> From: Peng Shun <pengshun2007@gmail.com>
> 
> Add the five FlexCAN controllers in the application processor
> domain. Each has a 16 KiB register window, an APB bus clock, a
> functional clock and an APBC reset.
> 
..
> Select protocol clock source 0 as in the vendor device tree. The
> driver defaults to source 1 if the property is absent. Leave the
> functional clock rate unchanged and use the INT0 interrupt for
> each controller, matching the vendor configuration.
> 
Could you clarify the actual reason behind to choose clock source 0,
or what the register bit FLEXCAN_CTRL_CLK_SRC means for SpacemiT IP?
Not we do like this but copy from vendor.

> Keep the nodes disabled so boards can enable the controllers they
> route to a transceiver.
> 
No need to repeat above, I think it's a default policy that to have
device status set as disabled, then enable at board DT level.

> Signed-off-by: Peng Shun <pengshun2007@gmail.com>
> ---
>  arch/riscv/boot/dts/spacemit/k3.dtsi | 60 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 60 insertions(+)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> index e89d2cc5ca8c..716c7515d777 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> @@ -1276,6 +1276,66 @@
>  			status = "disabled";
>  		};
>  
> +		can0: can@d4028000 {
> +			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
> +			reg = <0x0 0xd4028000 0x0 0x4000>;
> +			clocks = <&syscon_apbc CLK_APBC_CAN0_BUS>,
> +				 <&syscon_apbc CLK_APBC_CAN0>;
> +			clock-names = "ipg", "per";
> +			resets = <&syscon_apbc RESET_APBC_CAN0>;
> +			interrupts = <161 IRQ_TYPE_LEVEL_HIGH>;
> +			fsl,clk-source = /bits/ 8 <0>;
> +			status = "disabled";
> +		};
> +
> +		can1: can@d402c000 {
> +			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
> +			reg = <0x0 0xd402c000 0x0 0x4000>;
> +			clocks = <&syscon_apbc CLK_APBC_CAN1_BUS>,
> +				 <&syscon_apbc CLK_APBC_CAN1>;
> +			clock-names = "ipg", "per";
> +			resets = <&syscon_apbc RESET_APBC_CAN1>;
> +			interrupts = <163 IRQ_TYPE_LEVEL_HIGH>;
> +			fsl,clk-source = /bits/ 8 <0>;
> +			status = "disabled";
> +		};
> +
> +		can2: can@d4034000 {
> +			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
> +			reg = <0x0 0xd4034000 0x0 0x4000>;
> +			clocks = <&syscon_apbc CLK_APBC_CAN2_BUS>,
> +				 <&syscon_apbc CLK_APBC_CAN2>;
> +			clock-names = "ipg", "per";
> +			resets = <&syscon_apbc RESET_APBC_CAN2>;
> +			interrupts = <165 IRQ_TYPE_LEVEL_HIGH>;
> +			fsl,clk-source = /bits/ 8 <0>;
> +			status = "disabled";
> +		};
> +
> +		can3: can@d4038000 {
> +			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
> +			reg = <0x0 0xd4038000 0x0 0x4000>;
> +			clocks = <&syscon_apbc CLK_APBC_CAN3_BUS>,
> +				 <&syscon_apbc CLK_APBC_CAN3>;
> +			clock-names = "ipg", "per";
> +			resets = <&syscon_apbc RESET_APBC_CAN3>;
> +			interrupts = <167 IRQ_TYPE_LEVEL_HIGH>;
> +			fsl,clk-source = /bits/ 8 <0>;
> +			status = "disabled";
> +		};
> +
> +		can4: can@d403c000 {
> +			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
> +			reg = <0x0 0xd403c000 0x0 0x4000>;
> +			clocks = <&syscon_apbc CLK_APBC_CAN4_BUS>,
> +				 <&syscon_apbc CLK_APBC_CAN4>;
> +			clock-names = "ipg", "per";
> +			resets = <&syscon_apbc RESET_APBC_CAN4>;
> +			interrupts = <169 IRQ_TYPE_LEVEL_HIGH>;
> +			fsl,clk-source = /bits/ 8 <0>;
> +			status = "disabled";
> +		};
> +
>  		spi0: spi@d4040000 {
>  			compatible = "spacemit,k3-spi", "spacemit,k1-spi";
>  			reg = <0x0 0xd4040000 0x0 0x30>;
> 
> -- 
> 2.56.1
> 
> 

-- 
Yixun Lan (dlan)
