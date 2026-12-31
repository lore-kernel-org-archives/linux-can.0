Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733041;
	b=dUrDfF76v9YLHkuMXWTcFBVOr82KwIJWxv89EBg8Y3RaBr8E5W8DRBjo8+oVrvgqQ+ml
	 VDexnmyz5yEsOSxPGkRYtNOu3Qbg2Y0Wm5zwSHjh7Up0n0LnKyI3/c+P0EgKSKSSyg6rP
	 jYiTz0armRGAzh2Sw6x/frgQEMvOerBUv/3NYYpFkvRdnGXjLnyVkUpDJHgkk4PkpRoo4
	 jP6nuHsoe24ypb8Xr8OkMHFPH0u4dbbKCCTgNZK3yPth4wunynGT+SD/OtuNAYggFBRHZ
	 VTG/r+iuKyLbflzclpTwgkzQuiYQOPXRghSa2NMn5qXz7lW0ijxrhptuNJgyIecjBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733041;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=O22K9RQpHWy+D0sWH0DjwRPdeWrboBixdP+61JrFlLE=;
	b=Y3HioWGmSNEmXMyp6HpnFlB+0vrVf8c6wENH5paYsABdHyXYvKw1eGlkH13EllWV4uJc
	 dT3bsi1sPMvhmaoSMQUuYx+fLAKomxCXxB6YamomQA2DylWaIuJNtBoLKW65O3vUHD6gr
	 G/Dgxll9DDckYPwLtsXJG6kN349GMc0TUlK05onaGYPWYwVudHBO2rc+6KkIxJZ6Glseg
	 7ieNerwQqj0cu2G3GUHGZIX36yeKQ05SgU+oAIE4wBDp/q6U0riDT/bTjXUrK3yqI2KxK
	 xXQoDdjg0eETXXiZaAoZXDcKb9NlkNqafgfKZ4VDt/ZMBP2hdqAfQYn/bYpm1ngrVuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNrcyZHh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5459C606A31F;
	Thu, 31 Dec 2026 16:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNrcyZHh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3D61F000CA;
	Thu, 31 Dec 2026 16:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798733041;
	bh=O22K9RQpHWy+D0sWH0DjwRPdeWrboBixdP+61JrFlLE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fNrcyZHhFYjlJuj+5iQocqeUSIASPeZW5qP7F/qDzzD457mnRE25Eidb8BQScS+QO
	 jrnS2ucJRk/LiTs4sKxfvSRep2Sg97O0jJRe1KPXOLXX3IKS4LYVh+z4jzbg62l8Cx
	 Rj56mq4IJ3Tzl17ImP84rQkOlf+WuO7CQNsmslOkxOIgJ/H0abEgjLs0l7XHBhCXot
	 idZqlKtnSd0EO680iEF8BIBoONTw0Yc8h2tHnB78tFYZqPdedWp1pI6ZaU4HxoaaSp
	 vKtJehgvPGXfbk524/tMhSudjdOto0jurREPyjdGGDlt0kWU+Uv+nuA7BPWj5siQzL
	 z0GGs14Y+pcCQ==
Subject: Re: [PATCH v1 2/3] dt-bindings: can: Add Fraunhofer IPMS CAN-CTRL
From: netdev-bot+sashiko@kernel.org
To: changhuang.liang@starfivetech.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 mkl@pengutronix.de, mailhol@kernel.org, neil.armstrong@linaro.org,
 andersson@kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-can@vger.kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 16:03:59 +0000
Message-ID: <179873303982.3130.5905551641214419592@kernel.org>
In-Reply-To: <20261230021014.449129-3-changhuang.liang@starfivetech.com>
References: <20261230021014.449129-3-changhuang.liang@starfivetech.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] dt-bindings: can: ipms,can.yaml omits JHB100 CAN timer clock

--

> diff --git a/Documentation/devicetree/bindings/net/can/ipms,can.yaml b/Documentation/devicetree/bindings/net/can/ipms,can.yaml
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/can/ipms,can.yaml
> @@ -0,0 +1,84 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/can/ipms,can.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: IPMS CAN controller
> +
> +maintainers:
> +  - Changhuang Liang <changhuang.liang@starfivetech.com>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - starfive,jhb100-can
> +      - ipms,can
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: CAN protocol clock
> +      - description: host interface clock
> +
> +  clock-names:
> +    items:
> +      - const: can
> +      - const: host
> +
> +  resets:
> +    maxItems: 1
> +
> +  starfive,syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: phandle to the system controller
> +          - description: offset of the control register of this CAN controller
> +    description:
> +      Phandle to the system controller and the offset of the register which
> +      drives the can_fd_enable input of the CAN controller. While this input
> +      is set, the controller supports CAN FD in addition to classical CAN,
> +      otherwise it only supports classical CAN.
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +  - resets
> +
> +allOf:
> +  - $ref: can-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: starfive,jhb100-can
> +    then:
> +      required:
> +        - starfive,syscon
> +    else:
> +      properties:
> +        starfive,syscon: false
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    can@11bc4000 {
> +        compatible = "starfive,jhb100-can";
> +        reg = <0x11bc4000 0x2000>;
> +        interrupts = <143>;
> +        clocks = <&per2crg 4>, <&per2crg 62>;
> +        clock-names = "can", "host";
> +        resets = <&per2crg 3>;
> +        starfive,syscon = <&per2_syscon 0x50>;
> +    };
> +...

[Severity: Low]
Is the CAN timer clock missing from this list?

include/dt-bindings/clock/starfive,jhb100-crg.h defines three PER2CRG
clocks for each CAN instance on JHB100. For CAN0 these are
JHB100_PER2CLK_CAN0_CORE_DIV (4), JHB100_PER2CLK_CAN0_TIMER (6) and
JHB100_PER2CLK_MAIN_ICG_EN_CAN0 (62), with 5, 7 and 63 being the
equivalents for CAN1. The binding only describes can and host, and the
example only references clocks 4 and 62, so the timer clock does not
appear anywhere.

Since clocks and clock-names are fixed two-entry lists, a JHB100 device
tree that describes the timer clock would fail schema validation. The
binding should describe the hardware rather than only the clocks the
initial driver requests. Adding the clock later, for example for
hardware timestamping, would mean extending an established ABI while
device trees without it are already in use.

Is JHB100_PER2CLK_CAN0_TIMER / JHB100_PER2CLK_CAN1_TIMER wired to this
controller? If so, can it be added to clocks and clock-names now, with
per-compatible constraints if the generic ipms,can does not have it? If
it is not connected to the controller, could you say so in the commit
message or in the binding?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230021014.449129-1-changhuang.liang%40starfivetech.com
