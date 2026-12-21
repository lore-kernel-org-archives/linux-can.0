Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848834;
	b=r4vAUxRO2zM4TMHKi6kzFjH+oWSkSERxjv1zuPZ8nbc3OH0OgaCRWxYJ+W+wyPITGWna
	 fRVwKIHhHNZ0SM4tknNhvuQvOy77BsJa2JSO00Gp1kX3CnNw/BFf+i3T+jEcokDVhTIm/
	 V7Xk5d+dMiLVDJ5yWyCDBxEPC1Le/VlULDhXLiV7zxYZytbhHi/1puhSbJxc8ffSvWY0p
	 Wryiyk6MAEasia4ZYb6V0USD5w4wU0YV5WFuBQrSllETJmXzWRMYRTRPhi3nVtVv3Cg6e
	 jxD09HERLGz35xDj/sLr1cstVvnih2fnY9YLjxcC4w/Sg6HG9Say4y5FCrYQ7YbYdDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848834;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JIVjaD/XoU/C6ANsoypUcanqcFyJFO/5DXNo3LYXRNk=;
	b=mhXPPpsRVL+Zna5nXKRWaKZ12xstc1aQuQkTNvpRLnu0ZsuE3TGw1E6LYZhlCSjl7svM
	 JTOjzccDuVztoiw6v3QJ/gJoKxicYYmVYBlX1dU+Y7ktpcKnX+IoKzKWN5vJnfeCnguor
	 pzyp1azx2ZHlVqZkqVXcJIFbIBdzvjI6TBpKH9Yo3yi2WGhYwlqAPv9d+x0RmBJEFeyKC
	 PvFsojs+AyfdOMjJqouKRIBSBFGeZ1/d+/mvxwuH0qnrtYYnu6o24YYMkt20za2LwS020
	 Q4SdQ6NfA1KLLkauycT4C+XPi9GtcuzpkntQZ5qG4wZOianOYn2ZCNbsaIHvS/q8VQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAtb3XMw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038B1606A31A;
	Mon, 21 Dec 2026 10:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAtb3XMw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31DFA1F000D9;
	Mon, 21 Dec 2026 10:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848833;
	bh=JIVjaD/XoU/C6ANsoypUcanqcFyJFO/5DXNo3LYXRNk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KAtb3XMwp2A42u+XMyfFLGwkHZlltMekfPFLDPl9RQefkQnpzdTvP4nszNhAc6pNG
	 kIqU65znhH3GoxaQtOPsladogfdlNiw7yBIoeYItCOtEgwyixs+QxMx7x2BGrI6VDp
	 bgVyii8hbpFzkJEKGGH+lbzV5dcSgstC5ZeYj5mj+B+pf/r2+gwxybRhhwWUTgCiXu
	 v/pKyhabsi+tR6i4/Y06wkey83DMA7mI7EXTchjpobJ67tkm4XMa+KZadw0g3WbmNP
	 C75FATGOq/r3PK5yu+EQiBce41GtpCBVJP4yaeGvt6mhAOseMPyODHPki7uYFkdsZe
	 DeGClOnT+Ls0w==
Date: Mon, 21 Dec 2026 11:27:11 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: zelong dong <zelong.dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 1/3] dt-bindings: net: can: flexcan: add amlogic a9
 support
Message-ID: <20261221-lurking-sticky-tortoise-aeaa7e@quoll>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-2-zelong.dong@amlogic.com>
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
In-Reply-To: <20261208064513.857997-2-zelong.dong@amlogic.com>

On Tue, Dec 08, 2026 at 02:45:11PM +0800, zelong dong wrote:
> From: Zelong Dong <zelong.dong@amlogic.com>
> 
> Document the amlogic,a9-flexcan compatible. Besides the regular

Why in FSL file? Your have entire commit msg to explain an oddities...


> controller registers, the Amlogic A9 controller has a second register
> region for the top-level registers, and it needs a dedicated "core"
> clock in addition to the "ipg" and "per" clocks.
> 
> Signed-off-by: Zelong Dong <zelong.dong@amlogic.com>

...

> +      properties:
> +        reg:
> +          maxItems: 1
> +        clocks:
> +          maxItems: 2
> +        clock-names:
> +          items:
> +            - const: ipg
> +            - const: per
>    - if:
>        properties:
>          compatible:
> @@ -223,3 +258,13 @@ examples:
>          termination-gpios = <&gpio1 0 GPIO_ACTIVE_LOW>;
>          termination-ohms = <120>;
>      };
> +  - |
> +    can@3a8000 {
> +        compatible = "amlogic,a9-flexcan";

There are already three (!!!) examples. No need for more.

Best regards,
Krzysztof

