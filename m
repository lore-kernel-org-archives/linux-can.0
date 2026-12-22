Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797916322;
	b=ktbw4eaStbWyoPdl5rCt2PlE+l4qPz1U4rr6uy9tGxW3CaiuY1LEHgKhZe3CUrQEsrpu
	 wXDcJ2Ut2gRuGVIHmybRuwvsDSn7ZMIjTZLuNDI3UjXQQLjGrW6Jh+MuBSCwpubCqj+aF
	 lNNIJVGgZ3zYicwLCpiwbns6pamABu6ZjtXX2G+kS6GCp1mBN+hrPxeEe46NsDlzLoMcw
	 YZM2HWBBcmuz7aik9N+FVJcOTv4oDGP4yXQa/cBK2eXF2YipyoDD5YvWW7J7j1lIR99aR
	 85ux2L6dbxV7MeoEtWG8rMxE+2DKCCkcToUqE13grlYF2zzf6OtpyiLIX4Q7xF5/INQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
	b=izM24lCkhW8V5Bn55zLvToBUy09kSNZlKLv8Xi1PHTwAEoMIy9vbbfvIbVkmrVFFSfw1
	 /7mbjbgoqahCWWR6JHGPdof4E/BREZmbnfRj9xu3kQE/+qu6Q8bryEordBccl8dPTUZ2p
	 G920bN/Sl5t03znbDMreytRqmxGuiikWrWC5vYTuiwqbCHiU/NskoLJuFxF0l80uNsMC8
	 Qf0tsU3mZ5ALgHJpcPufwFKGt4SI3iXtjMh1ndyhUGQIcZzUlvEYaveZ3u+8keRQGciCW
	 HNn/03JNToaHYsVQ5sYDvuuMF7RefFpQTmNvaFq5Rc0TR2anINVguOLBfJnsh3lNPCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BywkZl4x;
	arc=fail smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97D2606A333
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 05:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97D2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BywkZl4x
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3bd18f1513fso4162491fa.1
        for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 21:12:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797916320; cv=none;
        d=google.com; s=arc-20260327;
        b=OKvNqMdMjW2G2wbAM9uSMbvLV4jYt5GNDAQnLOgRnDkPfwQHNoZSym9+/LyZukZQuO
         FRL3z6t3GqdwH6IPM29+t3bOSFWOmSZhr4Ws5vZl+WfYUcxP9K8spyv65FyYFAg5MKLq
         V6fMSpVuNMZIT8RbHUQ/+y4/6YPrgnnCD+m+otcL2g8hK3dsaTAvLKnPqgWZAeszRX+G
         /gBiiqnlY2xK1XhVXigrYwBLerNYIuYTmUUTuJ0RsvWeJ1owTY6HeCJYJlhoxytHqTS7
         31IOMQAlxz8Kp4T36MGuc5na/9OGqbSSlsVqWeYFtYrdux+9TlNFAJF9LnXWDwFqRygJ
         TyeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        fh=e4mSLpYJ3lzMqJ28lrrTin6wcccnGnoyLitcTt4Y1f8=;
        b=rAEyNs2EZ9jayFEnwwlOpRnvyD3xFyJBDsaguUblpXKeFv6bC8qPhMM7eZ64c/rBwu
         /5ztEKg+59v/7+p9lHZlPqgAU5G6oRboaf5RFUxPnYmOuUojmtytPolrAhamYPEr1PJ3
         /dm1/pVhtKAIG5rbAXsSovcA2WNuQZBRpqT6fFFutYKzVrlgsdDutxq3hCt/DzOV7S5X
         kJoxwYN2ms4ahmtgohuaTiJMwBiW6hPujeICplx0VsJjMWcIFKB+xJOJtwgycHUGVaZM
         MaZxHLO1ISB/6deZE4D3/WQ/WI4rThp8iAoGiwGcoUJjvLlmZDzYOsSvnrXkKdLQWSQk
         1XNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916320; x=1798521120; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        b=BywkZl4x8+GVUKDqVXwpkEbfJnSxqijA9RGC/RjxzD0qaA3+gevjU17UyDmfb6NTGh
         kb4AqzFMCmXMO+mYqMt37adARXzza2l4PS2cTDXlqpE3nipWv76GtzdJTi+MApcZx9AR
         ArX3ZoKbC5m/CqeFglXuP9n8PYnsn69DJX88qHtftgNIbvv0FuZ8RHC+6r4m7tTnjvaD
         bYdpSk9TY/x9UBn9TzL5vYWPYimNUMsS3/O1zjWkF2I22sj3IGy8T9nW7x5YesRMmCy2
         S5WxPmQNlc+SaEco5277zBX+T3cHMUKLTDZ5hkyS8vxTw4eYFbGdOtatCKfNKxHE3eZ0
         YC3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916320; x=1798521120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        b=f3jMcXYgtmwKPL2jXMtbwSKabududabbzmXrtHBsoUXZkwf9QcvP9+X1B6BEM2TcyN
         H9zGfin0bQrCvlmAUe/8IMmX72RCPusdYcXYetvFP50FMtBJS7gxJUgh/m1uz3TJOLjy
         GqWKdhB1llcLRfPnV3bq7jMAGbsyV7MWHS1bko71aE+3nxDd11mK/j5pJB6md+u379xn
         o50wjU8SXQoTKbbgZHz6mqysuEdiRYdDzLt5fP7vZV7yJ0Zm3j3aqnl4wyyI9iRC/jxy
         9SMX5rP8LTKgi1/DXMuhjyw3hgaicn3E4GOGiHg1szjPPrinra6IxeUoLGKdgPWe/q8f
         P0Og==
X-Forwarded-Encrypted: i=1; AL+hErEHpd25mI8pm5gS1IK89Sqva1aIdyrB6QEQJonRI07k4KFgnTqJi8JjRFGT5F87qpw0CTWCIId4FiM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT/VTX3Mfjdim4eywYiZ+Z2vg8KchoAxH422mabVbeceIzVrqL
	utJ5KbEaPgXEuNjXHN+Ux/uw0FYOtOEJJShR7B/kRlsWLDL0JniB4WI0sMNqpONFvEqv9o7WxC6
	R/0gxOVD04SKPN5cnRHQVZaLZmZyK4oE=
X-Gm-Gg: AZFdTZeeGQPSazaOnbnF0iQEMmaRDNkIV101V3cUdXcnUt8VZTI8n4Ik2fVjR3Bz6ZO
	czUCwXyQYpQ6tNjV+SKALcnrrH4PdXj8fgV+oHV/woeyFzIG588oXfE3hqQlO1wgYmxdxbEa8TY
	7pJN5kZK82EEVr5LsHYQJWSSrreBcaLYsomd0zyZYmZKUGA2sU30Es1fIXRs94uMzGSd8KKpGaz
	P1zfZeB3b3orcZyNMHXpPCc7kCyDy9HM80ymanOfy16U289sEe+ZMuKZTyZZbgxrTINHZhHrvhv
	bENhvNnelxr8C0NOxFQuHKSjtqNFHlUycsV3HPOi5cqL90QX37YG9BPcH1BVa7/IHW7U8Y1zvCq
	csSMpZRzkLKncUaeazMBai6JDgpiVx3rA0jqeK4K8IGnU7JOWSBf1MsJ2jjac4roY1fFWDyxo/a
	4cm7Piuuxd49FA0HAJ
X-Received: by 2002:a05:6512:252c:b0:5c4:fead:5f31 with SMTP id
 2adb3069b0e04-5c5a3cff5a6mr179791e87.28.1797916319606; Mon, 21 Dec 2026
 21:11:59 -0800 (PST)
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com> <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
In-Reply-To: <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
From: shun peng <pengshun2007@gmail.com>
Date: Tue, 22 Dec 2026 13:11:20 +0800
X-Gm-Features: Aa3M54r7z4gWA3am8F3TQHOiE9JOBihvwYgmkH3RfRKalNTEYYboG7sO3SA5gMM
Message-ID: <CAAYdFTeMwBXj0Fz23qZNv8kDfGKMGR-tZLa03og=_2WzsVe-KQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Content-Type: text/plain; charset="UTF-8"

Hi Marc, hi Changjie,

> Please discuss with Liu Changjie why they chose the fsl,clk-source
> setting.

Changjie, your K1 DTS patch sets fsl,clk-source to 0, while the driver
defaults to 1. Was there a particular reason for choosing 0?

I saw that you tested K1 against a USBCANFD-200U on a real bus. Was
that with fsl,clk-source = 0, and did you also try 1?

> Note: with loopback only testing you'll not find most of the clocking
> problems, as you don't have an external reference to check if your clock
> is correct.

Good point. I also measured the FlexCAN TIMER against ktime on K3
and got essentially the same rates with either CLKSRC setting.
I only have remote access to the K3 board, so I haven't been able
to verify the actual bitrate on an external bus yet.

One more question about K1. I noticed that the K1 manual lists
two CAN interrupts for the AP:

    sys_int_ap[16]    CAN_0_INT
    sys_int_ap[17]    CAN_1_INT

But the address map shows only one AP CAN controller, and your DTS
patch uses only IRQ 16. The RCPU interrupt table has can0_int0 and
can0_int1, so I wonder if IRQ 17 is actually wired to CAN0_INT1.

On K3, each controller has two interrupts. In my tests on CAN0,
normal traffic goes to INT0, while TX warning, bus errors and
bus-off go to INT1. With only INT0 in the DT, the controller went
bus-off while Linux still reported ERROR-ACTIVE.

Do you know what IRQ 17 is used for, or have you had a chance to
test error handling on K1?

Thanks,
Peng Shun
