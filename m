Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705976;
	b=rXENEgVriBHAvSBlNnpqmxMPDbd2Kpgj/+YsCN3XPvMMHd65BF7EJtPp546VjQyRAMaq
	 0wxI2MAk8JfBCSOUqm8xVuCDAK4CG6XFhSdg4q0Ln3Ucahjzos68uG1PoINdFdt/JYf96
	 onxRRm+jZG5D79hSxOgcB8wHFHbc/cL+X5KlYz7vE7UkHoOCx1JV2BaJnoKU7dqrkvuIG
	 5YBdpQ8E4w8mmT94/MZheT6GDfbME/z+8r9V8m4s/0ExPhNIOLXryoijHY9dxRCZoveTR
	 zOUtCjm9A3LhcixCOyyDjSjm7o4jf0uYFct1qSqli8wASeERP7TVSDQjzYOhZ2apGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705976;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OpW8EKXTpLIXWEXMuArZYY1q/8zcVt6/dbECtlJBbCY=;
	b=21Kpv7VzAhKf/4l5micII8upHh9PSqxx7Ia92puF0k8vYwoZatRvT85VWeUESmpzj9zB
	 7qeRQd3MzGG+lNpLTmVpbO0EOaFpe+vSaSdkSwCxcjNfWNC4HRNhZivTjESoLEK9c1UuW
	 XDwRb3gjGrXZlApbjSAoyA/OKFmu1tnMS91ETkId/udw6HhJ+WuKO8Pj8Do5jP2LGZujU
	 pzsoNMo4dIeD3CQswwwJh4vNuWYecydlPv7MEE0B94S9cWzJii1k6UE0qpdp4Kvp3ZQDE
	 JCFo0Y0LiZcgpyMHifFMl191pwOwrIyOXQLQ7c/k+APoV9ybVk1TLpF2DY9uzvZl7Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBTYBNMt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822A6606A31F;
	Thu, 31 Dec 2026 08:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBTYBNMt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 516B41F000DA;
	Thu, 31 Dec 2026 08:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705976;
	bh=OpW8EKXTpLIXWEXMuArZYY1q/8zcVt6/dbECtlJBbCY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oBTYBNMtyDgUXVN8+c8fAIvNYjjt13IAEFVsf51NmR6xFw9wAQ/Qo1v0MmIvDI2yv
	 iRbk1y9vOKPNLBrhDUYb2+VQ9pTECc/cfhJuPgNfzKlbuYuF6bfKyiNQIVPmsui86M
	 WqeUl3cr/QcAvvk989PmZrgoahe8HZhc5ZhDUivrMjy0fAsMoI9BAHI3g1pNXcJoPA
	 Few41s8KRQT9lJ480hTAL+iqm5vOYJhHEiq0Ee53HrlSxxPsM5BNtxHWIPJfLaTrKe
	 zHeGLoEGD30ronYj1h6hdwwn18bsEMMDHIXf0VAPFhxWC/07q7YGCqcQwy2bBe+Cb3
	 vmyIdqwRWYk+g==
Date: Thu, 31 Dec 2026 09:32:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Changhuang Liang <changhuang.liang@starfivetech.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Bjorn Andersson <andersson@kernel.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 2/3] dt-bindings: can: Add Fraunhofer IPMS CAN-CTRL
Message-ID: <20261231-romantic-merry-alligator-b8f19b@quoll>
References: <20261230021014.449129-1-changhuang.liang@starfivetech.com>
 <20261230021014.449129-3-changhuang.liang@starfivetech.com>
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
In-Reply-To: <20261230021014.449129-3-changhuang.liang@starfivetech.com>

On Tue, Dec 29, 2026 at 06:10:13PM -0800, Changhuang Liang wrote:
> Add the device tree binding for the CAN-CTRL IP core of Fraunhofer
> IPMS, a CAN controller for classical CAN, CAN FD and CAN XL.
> 
> The IP core is used by the StarFive JHB100 SoC, which gets a compatible
> of its own without a fallback to the generic one, as its integration
> differs from the plain IP core:
> 
> - CAN XL is not enabled, so the controller only supports classical CAN
>   and CAN FD.
> 
> - A register of a system controller selects whether the controller
>   accepts CAN FD frames, which is described by the starfive,syscon
>   property.
> 
> - The RAM size of the receive buffer is smaller than the IP core expects.
> 
> Signed-off-by: Changhuang Liang <changhuang.liang@starfivetech.com>
> ---
>  .../devicetree/bindings/net/can/ipms,can.yaml | 84 +++++++++++++++++++
>  1 file changed, 84 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/can/ipms,can.yaml
> 
> diff --git a/Documentation/devicetree/bindings/net/can/ipms,can.yaml b/Documentation/devicetree/bindings/net/can/ipms,can.yaml
> new file mode 100644
> index 000000000000..b06f187e3efa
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

IP blocks cannot be used alone, so if starfive,jhb100-can is not
compatible with ipms one, then you need:

oneOf:
  - enum
      - starfive,jhb100-can
  - items:
      - {}
      - const: fraunhoffer,can

Also, "can" is way too generic, which would be fine if you guarantee
that IPMS will not ever make any revision of existing can or even a
different can block.

Best regards,
Krzysztof

