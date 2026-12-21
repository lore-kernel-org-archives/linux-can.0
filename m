Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848925;
	b=ENFzP1xZKXxnGh0nuvWzNs5u0fJgmGLe2qk2WnAixkEc9rxyrM0wIuZmZbXgasB7SWFQ
	 afvRDkOG1T7NHa4Q6wRcdmxDc4xDIKPHVmmmOMYUvooxbhJXdMlFmJxb7rMjyK2mwxqff
	 mSnD34Nxj7n3C7ygu97gl6uEJzKDdi+FwNP67IZwoiC6kDnd/DGWiXtP2l5eZNsu83pBC
	 zQcwiZ2n8Pnr6/Rpdy+T8TH4gn8uVEhUHchLUfQ/6MI9vj055uuYJIRnPzqOIgLC+UKYQ
	 sE2PBX0+RdBnqVj7U2OxXKZCG4956/vkb3KvdrPVZ77ouLNLbXd70beEwmIxl+FtrDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848925;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=G3kye5v27WLvdjZ8eAVSC50SO/DXZAxepfxYXIiuSb0=;
	b=1w7XB8rBlj50BE5ykomcY827khNxIkiYPA2ev8Ird5OmmUVf7HS1lAq3Q7ymOLozUkiE
	 q7qICHZHGFg+2xJp0HsOl1QY4gNo3WLZWuqVbvSl9hqRSWRFa6+vXjPqjR1fQsk3q3nsQ
	 UO6yJfzgoOAVZ2d25Zig0cy0YFFhyOWbmJ8eQ3V19Y3gIbI3oqQ934f/N7n5s5W6nwIKk
	 p8t4ELjsysNk+rQaPivs22qc2XfWBri9PfhE39Ay6ClIINKRJAe9r32Aa4+HgBFe94yHA
	 jIUiMjboZt/aA7Ew4+/R6doW66Y8AP7SucRA0b/NXQPPgpjo+I9i7Ml8CaKB+/zDjew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OnXwoQ5/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAB4606A31A;
	Mon, 21 Dec 2026 10:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnXwoQ5/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A771F000D9;
	Mon, 21 Dec 2026 10:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848925;
	bh=G3kye5v27WLvdjZ8eAVSC50SO/DXZAxepfxYXIiuSb0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OnXwoQ5/ypjPhAOgG1d7CjYclR0ozeXfcFLUSKsIRhBUslcWqqLz2KVNvkGYrCRV/
	 4aPTEMQEivasCxn7jrQa4Jt68SBX0Y/cDOnNxNp1XdudUW6s95YfnUrRTypfNGLDnU
	 9SrlVuY+uoDeqmRFcM+c9roP6SqBmOLCKYk52St24pIMWLaMjagzYNKDX4xQG67TXp
	 2ZB97QKDpG1j/h717BfCF3fpVxaJDweG2rwquFYgzeePSj81I/cLHtXelQ4FAQoX8S
	 5Bmp6WM649Zf3m5o9Lt8l5jBHqSZVh3M3PQNb3CyEYGOmyIK7iN80SKgfYgUn0ZzN5
	 vYN7dPYkEktjA==
Date: Mon, 21 Dec 2026 11:28:42 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: zelong dong <zelong.dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 3/3] arm64: dts: amlogic: a9: add CAN controller
Message-ID: <20261221-invincible-penguin-of-success-dfc6b3@quoll>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-4-zelong.dong@amlogic.com>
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
In-Reply-To: <20261208064513.857997-4-zelong.dong@amlogic.com>

On Tue, Dec 08, 2026 at 02:45:13PM +0800, zelong dong wrote:
> From: Zelong Dong <zelong.dong@amlogic.com>
> 
> Add the FlexCAN controller node for the Amlogic A9 SoC, together with
> the pinctrl groups for the CAN pins, and enable the controller on the
> BY401 board.
> 
> Signed-off-by: Zelong Dong <zelong.dong@amlogic.com>
> ---
>  .../dts/amlogic/amlogic-a9-a311y3-by401.dts   |  7 +++++
>  arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi   | 31 +++++++++++++++++++
>  2 files changed, 38 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts b/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
> index a6b380ca47a5..58154f56e1e6 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
> @@ -38,3 +38,10 @@ secmon_reserved: secmon@5000000 {
>  &uart_b {
>  	status = "okay";
>  };
> +
> +&flexcan0 {

Are you sure you follow DTS coding style and dt-check-style?

Best regards,
Krzysztof

