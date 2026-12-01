Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157570;
	b=fvTSXF2zCpOqqe5WJvqDhxP7IP1wPA6H5wbrTY0GIWfUNjMIZoRP61EQnqjWKX8qE4EA
	 cC0gbbdcwfuf42JslXw8pd7k2jV4xegl0Ss6oWwITiFMul2GFaaLuApgD6x+6LlGSKRti
	 W8hD5idADNY+p7trxF41uHoLryBBfu7ELOZ1cnOXWpQOdTki/WOET9gMobgUuUN5z9aB1
	 3FtJ0T9VLpjizUDLxvn55saCpxpC8RenfwSIwLB5PdzMqpWYy7IwqRfIaYMi9N93BzS32
	 A4DD1aYcn3QzWUGWy+pdUd5SqGHBbSes/puVgqBGgoZteTixLfXM2FAo9aXTJyxkvPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157570;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eYl5d2Kn1SUYF1xr9uijrku4tu23zEJu91WmGnmtB4o=;
	b=xeb1K3MZk5WYcExFAHKiQ605gTc8Rry9udE25pocx4Mez6a0V6gmUOAXlVRY1ZqUh2Ko
	 FMNy0+ZllQhxTY7i4TPT3ObCGRBPWmUIgA5088/jtkH4JvQpZW/G9f9Oh7eL16OKSUAD6
	 qFaQmsRbxy8JVmPVtR8vR8742FNsG7MCBuFQTQ7kngnmXLLOOedZOqFbbqQP3su6L8fc/
	 ZmCUQzUNp1K2fsfuOAAMI1mg2ZUrVnfF/nBsWwNru0aA5C5cEpO/sBc/BX7VRHdpgyitp
	 5VLSP4UNOvi0hF1LR1Xzux0fsVlfgbCBEKp8VJvuVW1kS78KFUtkg4cP+A6ktHENiJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cbu4AUF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5425F606A32F;
	Tue,  1 Dec 2026 20:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cbu4AUF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC0E31F000C1;
	Tue,  1 Dec 2026 20:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157570;
	bh=eYl5d2Kn1SUYF1xr9uijrku4tu23zEJu91WmGnmtB4o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cbu4AUF3orVOAhhqWXLT/DH/M5WsanOpS7+c4he4QdsFlt0UU6CRF57XDWnJxE/FU
	 pSyLXyPDtoH4O1P6s5qCbU4okPTc42ECojjZPLlXavQBjS26iYHGMIIcOjOy8f8odK
	 HsRXuvpfheIx4xJEnC1zABziUtgktnqfwxOMxECxroRYGxILR2I5pvzZ4MI5xGhJYj
	 iA7V3vykUQIhD6SFc+fDigazHsj0BVPyVJ46zvqCRQOjXaXUg+mpExjn5fd5QbOvlw
	 o5HzMMe2JloIs1L1tzyOfv9lFbOVzFdwKPHTIPSGGtUIZ6Gk3KfFCSyo4ojwHlUrU/
	 PiTVQplWEzKGw==
Date: Tue, 1 Dec 2026 14:39:24 -0600
From: Rob Herring <robh@kernel.org>
To: zelong dong <zelong.dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>, linux-kernel@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-can@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: net: can: add Amlogic A9 CAN controller
Message-ID: <20261201203924.GA3845315-robh@kernel.org>
References: <20261120080820.3340646-1-zelong.dong@amlogic.com>
 <20261120080820.3340646-2-zelong.dong@amlogic.com>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120080820.3340646-2-zelong.dong@amlogic.com>

On Fri, Nov 20, 2026 at 04:08:18PM +0800, zelong dong wrote:
> From: Zelong Dong <zelong.dong@amlogic.com>
> 
> Add device tree bindings for the CAN-FD controller found on the
> Amlogic A9 SoC family.
> 
> Signed-off-by: Zelong Dong <zelong.dong@amlogic.com>
> ---
>  .../bindings/net/can/amlogic,a9-can.yaml      | 65 +++++++++++++++++++
>  1 file changed, 65 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/can/amlogic,a9-can.yaml
> 
> diff --git a/Documentation/devicetree/bindings/net/can/amlogic,a9-can.yaml b/Documentation/devicetree/bindings/net/can/amlogic,a9-can.yaml
> new file mode 100644
> index 000000000000..dd4ad6147f2e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/can/amlogic,a9-can.yaml
> @@ -0,0 +1,65 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +# # Copyright (C) 2026 Amlogic, Inc. All rights reserved
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/can/amlogic,a9-can.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Amlogic A9 SoC CANBus Controller
> +
> +maintainers:
> +  - Zelong Dong <zelong.dong@amlogic.com>
> +
> +properties:
> +  compatible:
> +    const: amlogic,a9-can
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: CAN protocol engine clock
> +      - description: CAN filter clock
> +
> +  clock-names:
> +    items:
> +      - const: can_pe
> +      - const: can_filter

Drop 'can_'. It's redundant.

> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +
> +allOf:
> +  - $ref: can-controller.yaml#
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    bus {
> +        #address-cells = <2>;
> +        #size-cells = <2>;
> +
> +        can@3a8000 {
> +            compatible = "amlogic,a9-can";
> +            reg = <0x0 0x3a8000 0x0 0x383c>;
> +            interrupts = <GIC_SPI 82 IRQ_TYPE_EDGE_RISING>;
> +            clocks = <&clkc_periphs 0>,
> +                     <&clkc_periphs 1>;
> +            clock-names = "can_pe", "can_filter";
> +            power-domains = <&pwrc 2>;
> +        };
> +    };
> -- 
> 2.47.1
> 
