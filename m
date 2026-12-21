Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797858614;
	b=foTG9isWPo1BODG/lO59S5LxFdiyYsjdn6hIajMlz81LGPv/2dm7wb1wmjnjTiC3ouGy
	 IIvLZLAlOiAbaCl1K3dSX3bP6hDjGe1ofC2n87lkXH6dE37Ma/ZMAAP3Sp5amoNrkUMqn
	 GH2OelDQhTTq1UsWXNBW1s5TsU5go/2u5EnqQCb4IBbDCelngm+b8yxWwIT6IWGVdACxv
	 v4993wH6XhZY1fW9uOdAtmNXy16s3ZbwLkdMM+ifCowp6AuRrXbwPbbvTkkksmfMODaYA
	 f6Uuf703x0kSfHcZzHKEJGPUYPmswlTHLPYUXcGDmSo/zyFSfrIqtrEaZowPJIx6lhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
	b=KuT4x96mmSsIPkEaFwGLQnKntmh9w85EG2A+YlI037jW3FJjbJCsDEGzHBmKM/twwbIW
	 88wdo9fzHrZyxjXXLlphunH+rI92K6C4R3r6y5RP+tDQlbaYfm9ruB3gZiKREEdpBtdTg
	 9CYDF6ag6Ye/RJTaP71tOQIPqvxuIVSq0Hwv5Dt9PtyF78Jd6ZnTNyRSRBd9z/D5Ju/3R
	 slF+asnMVxbldZg1u7hT02cNXHxzRNEheRjsD1nkYjnTOyN4dh0//coeSoTfheq2jsQPQ
	 wBpGRjjeEws3MGyDn3YgYj5Q4XZ5VjzOBo7vczb7c5VcLBJN67L8VSnO2l2H7JNqnAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FA061+Vc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EA4606A686
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 13:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EA4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FA061+Vc
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b049886bb1so32244891fa.2
        for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 05:10:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797858612; cv=none;
        d=google.com; s=arc-20260327;
        b=k108XltlZ20ELik+BpGaKkV93y6q5jwV59O4/o5bKd80UQmMg5UcouZHH//4etdHMt
         nafDpGiffCyTug5iwFI/hP8fb/lMsW1DY1kdJLEiCDsNHniJwPwuHX7B6hq9KXH55KLT
         KzlX8zmoOgqXYgcTAuVi7/YAV93nabsNlzv4qaZerGrlM/UFQbs+oAZ+vqUA/Peh8Ie0
         AdzGkoEA51Sz3ea68qGPllAjvf3zdVUwmH8HJjkXw/bkv9dxfmge0iHpid0y0Y6gG4Ui
         IZPYYqSVR4gzzyM/EuUzTIFTA4ZKiLjToLYeSiv+49u+Ytps9YAbiFB33r/PAy5tVq3R
         7XZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        fh=X3zMKoR3FrRuYgvT3mBCITs/RFlmutdyg7aBmeBKOS4=;
        b=rKYsPo6FlLhAetqNpYb9tXO+JkF/SL4pJFJQMTDPrXCUHwxv+FxT2WvB6M9YLqHQ6d
         Gd+TKz+vqCR10FlCE4lRY0Ifnvp+ktNPqcDgTD/m6PQJjOuxt6dKXGzPm5vJv0//UbPv
         1PfuXaAQVKybIScKwjdIxmPWKuqEPequH1/nyrhwRekMv9qqlcpxrDgkSJfaa8nlHzo/
         G99z+cfnkqXhl3E7kDB8dyqEFwFXSQZS64dXCRB3utLkrRqCl0GbVUnD1nhyxtL5kLXn
         vV/DPaD1dvL0dJ+Daq67CH40hiIvepv6HpyKVGxhunS8gGDl1F1iOETNv/vIaJRqQuVV
         8lLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797858612; x=1798463412; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        b=FA061+Vc3LXxHbQjIa1LpSm8kmsD9J8LTdtfNvEwt/tBexKIqIDwYR+2Iy0YYAY0kQ
         tdFSaVuw4qpUVSDyFnYBpNOAMioHDhwIMQhC30UMjOm67roqp1kmbv3bBgqTHkI0Lh6h
         QePqJ/lYNhOwjUtS3bMFXxNFywe6CoIBZNT7DlLzFRgUxQRarPdB7mDx8BJ453+Ytza2
         SG1s7W0fVUs3pICTUiE3GBCjGzZSHhtrGDFYUQ5SxqzRHDdheZ3k+5Whc2wggZQfBdrE
         Znxsg0NyKmN9iLQ/3KCzzRhJyFtf/t7YOQR/umerIgM+Xiy7Wg4uXSwfSLZzrqcXLBtK
         JaqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858612; x=1798463412;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        b=NPhDN5GH2k4/eeV5zN6/+9ilaHIId8z32s84cEXSbBhUW5cAx3y6T9n5/5oiZ+plBX
         IPXsGx54q9ymrFCDgwBaD2XJVcJZSUcLYeF1bMnz9Y1jnU1pg9OgKIazGW9YM+iiFmVW
         S64QOlxoyymX4SgwrNwDUij0NwsxBKMj0NJrF71j58SAOs0fwCGLb0vFRP8NT3DqiP/l
         bf7DJk8EQjhAocupvcKlYgco9OFZvTzl7R9TQYp+7Y7AzGm9pPZtx/+mXZEiI2d9Exol
         p5jYfNrasjgC7O4zxYzJdjL3XvnJ/wdcOL1fvLTeYq8HSUXkCY8HkouvPXR+BDGPqidr
         7K1A==
X-Forwarded-Encrypted: i=1; AL+hErGBdT9VoVCAQGt3V9uwgeA613iAjIyA2z5v4JCh79H7CtVW1Vgiv95KCOC5uyL6rqbK91snLnXoEvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEh1QpUqPne9n4GzUCi9r+oPrwjzttLISCdCqWp+7O5V6RIRvR
	Xj7QbpTCpfVujBrEJF63OGSpGAwckHUpah6XwMvtM1MjxoBAwlCghiXGWMJPUEgntK01dy1IB4n
	+Ey+e0mmlGL9fjpE8t6nzusTUxjy6rHk=
X-Gm-Gg: AZFdTZdYMb0rDll2QEkMX8TfibxQgIt7EXkKYJbeLzYmaxXwiR4ZU7GN1wH7beQ0k5d
	nGRJ97Rh4jgyL1Vg60a5Ilhr/QGGriEB1ySeU4IahEIxxHQous4qjSLMMxbzLEhiZoVs7mN4Gu5
	2DSyWm7yaA7wQVCKLmwGTcey2oOgMOmBauEVrIslcS08lbRp763c+3pg/N8H4EcdjYy0m2SG6Ph
	l57iclV3ixX2U67QrYe7x1NJJCbd0OD6E71xtlXgB/UJYupUMvwID9+6cn+JxBO7TcGDXDQpCLa
	3MtKaNmXmY9JbucNtmbIgnwdu9hdkTriT0hII6X/vBeA6ZuLi8k4gdeRJ7WnM89jjqruPxDjYzE
	+hJnp9Bn8/NSzcJIc1GHvjzBkAurh5UYrtjQ8IGg6/xOeTMX4DWVGve+JWfJ94nv1s6nxMGLWnW
	PDY2AQCbBQWVq6O/8t
X-Received: by 2002:a05:6512:1092:b0:5c3:9b39:cb4e with SMTP id
 2adb3069b0e04-5c580a3b490mr1467797e87.24.1797858611640; Mon, 21 Dec 2026
 05:10:11 -0800 (PST)
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com> <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
In-Reply-To: <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
From: shun peng <pengshun2007@gmail.com>
Date: Mon, 21 Dec 2026 21:09:34 +0800
X-Gm-Features: Aa3M54ppuikHO6ofLafagLzQLx9SbJ_25ckVsZYNXOu2-q3VXj4np9rwJuxi9r4
Message-ID: <CAAYdFTd-u3nDQ6nTn7qD8T=NctZcJ0uSD7zHgDQYCWwua4XoDQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] Add CAN support for SpacemiT K3
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
	Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"

Hi Marc,

> When the CAN controller is not in loopback mode and connected to a bus,
> you should get first an error warning and then a error passive IRQ. What
> show the error counters when you start sending CAN frames?

Both error counters stayed at zero, and INT1 never triggered in my
previous test. However, I noticed that I hadn't configured pinctrl
to mux the CAN pins to the controller, so I muxed GPIO45 to
CAN0_RXD while leaving CAN0_TXD unmuxed and tried again.

Without an external CAN bus, I was able to trigger bit errors.
The TX error counter increased and INT1 fired.

> Maybe the busoff and error interrupts are wired to INT1.

You're right! I tested BOFF_MSK, ERR_MSK and TWRN_MSK individually.
Each triggered INT1, while INT0 remained quiet.

I then registered flexcan_irq() for INT1 as well. At 50 kbit/s,
I saw the TEC reach 96 and then 128, followed by bus-off. The
driver correctly reported all three state transitions. I also
reproduced them at 500 kbit/s.

I'm planning to add support for this two-IRQ layout in v3. Would
a new quirk similar to FLEXCAN_QUIRK_NR_IRQ_3 make sense here,
or would you prefer a different approach?

Thanks,
Peng Shun
