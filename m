Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613946;
	b=DPoO6ZITuoZ+KBB5BGsWgUE801J00Swr71TG0Gs5hVUrVCx3dYMKyn4bLVnLV5zrRQel
	 VWhNZOIhhzs77c1KDzdiGE7g5ghyKp02m6cbQSOfxWKr7bK08+L76BSHCB7xW0+QYWHmZ
	 G6kFg5mdsCeBa6z3Mqr/fDypc+DuHKYqdvPufGwL7AoGSMOL8bRvcNB/wP0sE1XkPfSNd
	 HVqfqtdnYgjU2qYIB5Ww/qReFDFCDa6oVDz1EOfg+gL9f42fOIYEV063ZxkWIsXB8mAU8
	 rto1epfrvIowOSiIrxWv4vhu+Ha7z+ihOLcnBUOHpGzjyV/ox37ZDjFXA3zM+W45Taw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
	b=KbnejvSOZ++sW5L6t5Ptu6bLoQVxgzRgU+LOshkcdZ7LFQrEUpp4bRoVU0pILQsn5dJV
	 LDwG2YrmWz5PzH8lMWFRvXvjyO8Ptgy9hAYT7OWwYumeItF2rEQqMKzckq2CFGcV4tvo6
	 UTUESTBafUB89L4bvx+3qu4jV1KlyQCZfV407wOHNSEVX+ez+6UY5Xtymc117IXEySp4/
	 Pgq2SvgBzBC+UDYG81zv8T50RL5yGVeDYhf/W59J8xlyHZg4FUM+IIRae3tzGkSduK5Zh
	 f+TvylLVNrSfiswLzz2v4RIMTA9av/z6yQTcuhoccylIhjb9m3FuKg6mznwjLfWJ3Lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMzwGd2E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831A1606A32F
	for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 17:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831A1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMzwGd2E
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so1487893e87.2
        for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 09:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613945; cv=none;
        d=google.com; s=arc-20260327;
        b=Of5HAT+sO5DPM+JshYClTyz/RBM2OoTC2OjF0mk4zHBokgzJCZh6avuQlq/s3O3C4P
         Toj8qGExNQdHa0BOo9RqCllGwbBNcT+brGxl/Uj7H1/w/Hny6kMBxGxqo/CRzjsebLSj
         6lZ/hn3Pl8cWCnuJEMfDhLOeiQYZZBXf2DOOaYAg0xTfkNaVHn75x1GjPBoZbeV1bdWm
         RVdZY5qi1K8hVl0Occ3SZPjTO2lRRNb5xdKq9coki46vEkMfaUyfaWFbFdYdOQ0Xyi4o
         vZI6srDmxfAGTKyK3C6OclHbEcMd+PQ28f2Sm5PNgui9WRX3to4IK27WlIuiO3oeJhUv
         S3cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        fh=83zCULazdvbMXYAqwgvO0IVm6yWR0ZvQSXitkBKZTKo=;
        b=G3ECel/SbZBOZVvTDs4e7dbqtI1lvMIoPuFzOFbyPCtX3XiR75+y59DEjLxzQkowIj
         vOed0agLe/5wK0hDHwUsXX55/vDgwOV56VHn7FXxJtkgdRyfq27VYh1+BVsVTg6QseWH
         qls8BIlwZJtXVrj7Nq1cM0pHGwwQ+VkrF432tU+iJ1EQELPkXsy2LafcgjQNNbXDCNzn
         tODi2VES9pl+y3w2A05wivT02vfuSkiWKEi6tidbr1f32OyFqDn4Dhtd91DAilFqbcOk
         ry9F4K2upj2+tFdzjcouM8tusP0XNzTkq/HaRoQACixbbwE4Me6BqfkDUFapYmCZXviK
         q8LQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613945; x=1798218745; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        b=PMzwGd2ExOYr1MWNX778AektmJu/rFLyZKETOHSk+57oCr6I1k/y98wSVTIG+Dwomg
         s8B6HIp4HPwE0Ay/moNMH6hMYWNledyq38O3ZkAb1Dim0bbTnQr6jg+1cXnc4ZHx7Z/S
         oGi5QtUohhIwfAFrfmU9nIyWgAiuFLGfbx1+2m3wxFynilavoQSLkNPAOi+1TW0mTrRX
         z6BFjgSw6DDWLvXytItfcqic39jHirjKFqIjojE7prAxM6/8ZoNi7UnsUNLESfFbNAzF
         q0E1PUYHwwWs1NmPzRNpWIE1hx3/o7Ed2Ja2Z5eVjL7/3m6+QW+nnkAg3KheHV7K/UJ5
         AOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613945; x=1798218745;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        b=zCYo+SmU/JlEcaJJ5KZKf7bxXNIxd3bQDUS/EcMOVUdRR2cn/cNwKSy3zczJECG+Pd
         4dEg+JhA/pei0ovMnrs+pxsAZ6fbAJ4cu6ZbVXnl22eo7RjJQiqYLyKX1QkRNy2/sO1o
         uREKldjvdChvFvbE6uxS1ZcAQhaHc0wyb4GbwU7LQ/f3uuQa5Jx5AXlEMRG5kJ65ckDc
         cfXq7ZScmFA4hTTV/A35XyaZPgBfloDlQ9ItCVvcFO9XyBM3zGVM3eHGkrdGJc3o+XYV
         qWyNihth8gTxqSAUkaWbEBjRMX7PmHDuFwLzrFG8ZOJGb7Lho11ttqJUIIwyZfxW6jVt
         8kFA==
X-Forwarded-Encrypted: i=1; AL+hErG1/LdRx3g8VQkuSkszZWE0uOUNlyJ3kUb0VSHJT/pk+YN+wFdeWYKzAG5sQf7U+/Xlzuz69iNvVm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFviBNQurlpG8kl+89twIKxD252l1lz9+AhUzmrz4ohHH/WyWUI
	Oh0Z9Ec3NQvC7Xug97z3/nUKZgYaiVTJWEjGwSAw/HJMlOEFEoK96q4tmFT1zKf7Xsp0RLRl6Np
	mHT0ACJbR7/zC/5wJwvmOzEm91teR95s=
X-Gm-Gg: AZFdTZe0TNRt+o3lvwDEKofHzKtlUX5YC/sd+E/uiU8S/VGjZV6lltxcnvtLA3REpJO
	AnQ4gvGG2OiFcD1uGDQv1foAmUYD2+HAf5ZeM4692k7AfD/IhaD9O2oT8sUEglCQb9ySQbqzarb
	rySb2loqx+w1HUULlD2QA3M6cx0YmOY1lujA2p2pH18KFLnDDqX9CPwtAdT5WyaxOwSR4CdHfbr
	QH8ZCw4qyDXEBpMdoKUYe/jK5IcSR1OQLQsgKXebbyWbaoXtnbfGE7X0jE5ND/77Cr/Y2aRWnxp
	Q8GVFc+Dw2w03pf3pPNFN6RnJ4NJgxkIJyzRlJXCweNEa/6qYEC7ZoGd81DR896jfKyCd6bfThK
	4IdBLUQ4jSmwhlPKIfO25E2+beZP++b3o6zUpZoZp9q99+DWZmBxrotoGhBz+imEjVdxQUXmfg8
	t9Kut8V9qbUfvakuRxtoCWgKymXletg5Up
X-Received: by 2002:a05:6512:ba1:b0:5c3:8fd0:4b08 with SMTP id
 2adb3069b0e04-5c55ad8cfb2mr1523714e87.53.1797613944456; Fri, 18 Dec 2026
 09:12:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 09:12:23 -0800
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: pengshun2007@gmail.com
Date: Fri, 18 Dec 2026 09:12:23 -0800
X-Gm-Features: Aa3M54ryvfS2ZUvmydNns-r_6YbSAOKuxxcFAhszYWt_g1Bm1TDg6Fdq-_7nhxc
Message-ID: <CAAYdFTec8kG5MPD_MsJbkQECGLb8Pc8HqJXptNT3g1jHCMxi_g@mail.gmail.com>
Subject: Re: [PATCH can-next v2 0/4] Add support for the SpacemiT K1 CAN0 controller
To: Liu Changjie <liucj1228@outlook.com>
Cc: mkl@pengutronix.de, mailhol@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	spacemit@lists.linux.dev, linux-riscv@lists.infradead.org, dlan@kernel.org, 
	frederic.mahe@cirad.fr
Content-Type: text/plain; charset="UTF-8"

Hi Changjie,

Thanks for the K1 series! I tried the FlexCAN driver from Marc's
flexcan-spacemit branch (3e4f6134a287) on a K3 BS01DCMA. It built
unchanged against the vendor 6.18.3 kernel. All five AP controllers
passed internal loopback tests with Classical CAN and CAN FD, with
and without BRS. I don't have access to an external bus.

I've drafted the K3 binding and DTS patches using spacemit,k1-flexcan
as a fallback. Is anyone else working on this? I'd like to send the
patches once I finish testing.

One thing I couldn't find in the K3 manual is what INT1 does. It lists
both INT0 and INT1 for each controller, but the BSP only uses INT0.
Do you know which events go to INT1, or where that's documented?

Thanks,
Peng Shun

I used Codex to help with testing and patch preparation.

K1 series:
https://lore.kernel.org/r/CH5PR19MB997156F41FAD95AC9CE2D38588AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com
