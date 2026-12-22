Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947676;
	b=ipie2/fNkMZt8vAmDy4bE9ch09jDxJnrxdw+jTDT1qEhC77YHoWkSeiBgWSIUXf3fmgD
	 EynwpTYSaFOLJojHOD9Ufxc1YTmYQA+TAiyWvUj09wNeyYXhX9gZi2C9DH0/qyArGXZpu
	 z9IoEDrCTfbwn0txzC2WYDKWHA4CMVKep8sJdUa3xOEmRi5bmpoukrjNRpmhbYTg2B+ak
	 eA+QstRbVu6lhnTUt5Xh+SB18ts4gRZ+2e3lbYgJnjQ/7oEtqErsuD/1C+AStpaI0LN2j
	 ol46gxqtMPb3QccJ1KB+9CdPWPX/YBfIN3NLTwA4InKjtO4BokCRdVlK0fELTFnJs+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
	b=D3q/aFf/vYA4MfNuvy2lPJMPvSYI7xgtPNW1yuM8euQXBq3a1pGMjC4y6V/ct7NfO6Tl
	 o/tvhtNKOeiFb2VzkF1EPuIeKCb5T7/SajMS8BkhxXz4RXBQlNtPnxeSOcgkTqrypqNY8
	 kYzzMiFAMn3L4X16dTZIhHVOvy8qD9WbeJ3QvAV+yg93U/hlyUDDfLzCBZxQc8oP3V76h
	 vIzHoGpxMb1HV1rrEkGRjFzX8YVw/fP1i2xoyzb1WpddgmuxZy16aP/C/8OIHcSFuXxC4
	 oQvknEB+SwJ8M1vDv/GMbNmPUnsux6XsduWz063etBKWioPhSl4R5tfYt5gcYMxz+Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOczEaGW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746A9606A337
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 13:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746A9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOczEaGW
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5a63083acso423521e87.1
        for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 05:54:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947675; cv=none;
        d=google.com; s=arc-20260327;
        b=nZ12PXH9AWFsJpb/Prt4lCXtsCxy27fu/k2+M4XAvq3z6DU1/TouXSfI7skWKDmjF8
         LtZnK/qXpkvPKIHx2HPpwEOmP92lIILJBSDQe2lYciPIn1bH5CCxxFrFkTgLxtUzHiTQ
         ErgGRD5ld3gQc8Z5tM74+uQmt+4J5Cbxgk66xv3b182toRSYGjH4fMwUDEdep1ICeWfN
         9vNr87E5amOygiardmNqC8cRO89VLOgfrnGMaYTgYvMd2GmebPfJEQgjQFFIDK0v/Roq
         1BDnhbNUa7ZsU71KuJcy3bz6Z+HGFmI0hlAtstSiwNAjPN+KYaw2PCS8RzP9oQlwA/ig
         c2jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        fh=UMNutR1wShZWIBDbROBr72PHBBxrvtjVoGYJ+Gp9Guk=;
        b=EU9+hjIjyr3E1qJesTMrhR/XnYzHzFNv/z1EBxeC6bCzi2/NKCQnx89sprBxvmKj7Q
         HFZEWByqz6aJ1QOhG81Ofyq+V0UOR6c1F1P0v7naGPWBLP7oSOO4TwohjcSbtu1nrgxS
         RN+FzPOvaZcHTYp5uv/ONZQvD5TaB/wlMePP7W1zHCzaqcTy9JMCf60L3KkVjUmahOMN
         8ogYH4VB0dIk7VXiSjlOPi5siTC+wNnu2XZIF1FWIYI+HTk98vsrYGzV3JVDpTYP0gtr
         r2vjsEPIC+9I0wi2JXjVH/sJmrTzdwFlRJkrm7FR0fLSUQMDxCutIw9aSvR29ByNNYgL
         MRmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947675; x=1798552475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        b=XOczEaGWzfElYUbRF0DNQpdvs30XVYv+f3jFlYSDkaIgDT7VKuqJ0xdD1UWldH8VKT
         J7Nn11vcRWWxAtcQxKfNoNeCnb6AUWuWpnga075Wmm/ozvLVNus3gmp/L6f9ISz6B4PM
         UbYThQMMjUAJCztcaDsnFKOWWQqpZpgMEdaqcS6/Z16FSdWHQ6xG+vei2icW6zU/6VTn
         7zQ1Ra0KS9tsWw8UBm1GSzQIC9P34hKUsIYsXEjBegE4brTvqfLf7Xe4O3rPxNjpCZax
         vA5O+ndOlBjEp4t/8kab8NUtFWJ29ldMv/7fvcUCcnxmq1viTgnpayukSRnl5JnI4/a8
         IBLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947675; x=1798552475;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        b=cGL+eOfkssoMJ5VUhPmKOnzieYa201thmrpwMKIgU9mHjElvBJv2BEl5WlyHrfJvR2
         3raknE8PQJf2mXNc+ox6cMUY+BfLZEW/DIl6lNsLQrbdDCOLKt0nkVi7PXPiF+c/sZsp
         VPF8nnBalrEZS6iGQGfSQKNXCqVq85ucv0sr99h5l7GoRb4zQVQI47Zjq5Qz16qksswM
         lSnRVZz8B8ziZbpUcBhTwX9FOTQW75XWgXS8CNutGN4NjEKPZst9X6nyDzFHgKOwSYwA
         m54aa2+AgAE+VaXYQQCBmAZRBrB5lTGGlGeINGDPS2dDuYLdaqygfjwky6luQr58uet0
         HbGQ==
X-Forwarded-Encrypted: i=1; AL+hErG2wt0L6y3hFNVx6qhsmbKTmHQfmsusITurFrVn+uSCsMB99abfnjzIGzmh9WXTiAIUcBSZSGRUfQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmJ63C5iVC5pbwbI5YBrDqr4Q7R8KpmZx1lNx8ue8UmniokSUG
	hTljKuOKMDGlWWsmrJ7sMd/6k2ksq6lZzjhl3cXfNSwON2QkacUgQq/W7XCtHEruIO3oGo4TTVz
	Mkz8M5uk5cH9Zi4hhLEP9TWbFHBDZz30=
X-Gm-Gg: AZFdTZeLm6PNOBz58tYbh4UfTjIXJv4G5H5Mkzo1lLlXoceoyp40HLRtyNfuAZNUeR9
	qL0xoLefne3f/nuYDYA2m0jD9j1iZ/fPwwva543NQifvMpw0Tn5gVf4x/tqWlac5DzYABfLjWWK
	QyR3RrK99ttoRf/ugiO9GjZETce5CQfxGXkYfrjXC0B5ikfukrkoAsrewrplu1uJwnDZeu7kpzr
	be21J5yQdIBbWngJTTc5IbitLQyo8z+n2GFD5c8SMg6Aym630OdSfyxzloceS8LXKZnbxOg8y7u
	mN1SQp91QSkYgEGlCsiqoHqADMxitLlOygEWmR4pDzaHb6F5F89ndmKBc9ZrTLI0DhQvNZe5vVv
	JWAN7Rqw/tad5ng0wiG3f0/oGkmpq/9jBYOzTob7KrM4ORW8hoQnAzF1TvwKNKC6TY+rqEuqWQU
	R1FOx4lqufrCWjtdrb
X-Received: by 2002:a05:6512:10c8:b0:5c5:51ef:2872 with SMTP id
 2adb3069b0e04-5c5a3d2c3b7mr580101e87.55.1797947674343; Tue, 22 Dec 2026
 05:54:34 -0800 (PST)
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
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
 <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
 <CAAYdFTeMwBXj0Fz23qZNv8kDfGKMGR-tZLa03og=_2WzsVe-KQ@mail.gmail.com> <CH5PR19MB997156F10BCC7DE10DF2E818CEAC58A@CH5PR19MB997156.namprd19.prod.outlook.com>
In-Reply-To: <CH5PR19MB997156F10BCC7DE10DF2E818CEAC58A@CH5PR19MB997156.namprd19.prod.outlook.com>
From: shun peng <pengshun2007@gmail.com>
Date: Tue, 22 Dec 2026 21:53:57 +0800
X-Gm-Features: Aa3M54qwfBuKAjhhk7KTdQVk8Bo_bFjgBYnv1LYePaAG7os35KY59w0M3pdfop4
Message-ID: <CAAYdFTfyueOpeY5weYVDn+EMztAr5Gio4NO3jRkQjZbcaFfSLA@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Liu Changjie <liucj1228@outlook.com>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>, 
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Changjie,

Thanks a lot for repeating the tests on a real bus!

This matches what I observed on K3 with the FlexCAN TIMER.
It's really helpful, especially since I only have remote access
to the board. I'll drop fsl,clk-source from the K3 DTS in v3.

Thanks also for clarifying the IRQ situation on K1. I'd be happy
to share my test code if you ever look into IRQ 17.

Best regards,
Peng Shun
