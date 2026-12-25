Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174130;
	b=Wm3YHribc7iOEevaSFYCU7jOG9ENWLfueYmxmo6000nk6760IHj3cvXjyXRes3Lx8w8f
	 QJj59l8Hu9y9tATNxML1rnJxKR0G2MzwQOkiWztVQmKx29EW23gWnKRZ1OSYN2HokA/4a
	 2Wgei7k84LyQIsuhHbTbMvK/XFwfg/Uj6UHlgB/AGaT/A6dnXn+xcK0OFxNjEoVcZd7JB
	 TLxQ1ZO2wS7GRFxmvayVh5vd1/DxBMgxQSFYHDDRUXrcYVYP55bRSOQu9jtwc23CSzx0B
	 pPULKG8JtCLDYbVrbb8/5cjOvs9e4/jXnYstq+4VHcnFIQqumy1Y6LHimrCJOb4cmgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yvmS3JA8fWy+D/5aHSIsAWFD2Fu6oUVdUwe6WuZPbNs=;
	b=UDsUoHeCeQzOSvISg9xKGgr2OH/Prm9rqV2LsN666i3aTAgORIVgVIMEcH0CFDmICzFF
	 orCzeA0a9pnHxvGuUkGR5l1g9kKJobr31ll7mogLDHh6w+fI7rSPtMpz8UzCgsKTtEh/6
	 /wfoS/9zNqlg8vlz92Q3aibkybuIteCShuZvPlEHrJ/UK7vy+TYLUGr46nMS43RPgfBOg
	 0SMGb+Zoj0zW/d6jGArkfD6uXwe95eYOEsfY0KHPPUj5RW9HiDyvmfzgkvKaCac6sR4yx
	 87tCQjwGrLbQkM58HDxT7Xl6a/c0yn+jKwN5asLjHEjK79U7VtnkByRTrej1YGdtqNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rt-net.jp;
	spf=pass smtp.mailfrom=rt-net.jp;
	dkim=pass header.d=rt-net.jp header.i=@rt-net.jp header.a=rsa-sha256 header.s=google header.b=N+2Mrjma;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F0B606A31A
	for <linux-can@vger.kernel.org>; Fri, 25 Dec 2026 04:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rt-net.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rt-net.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rt-net.jp header.i=@rt-net.jp header.a=rsa-sha256 header.s=google header.b=N+2Mrjma
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso5974587eec.0
        for <linux-can@vger.kernel.org>; Thu, 24 Dec 2026 20:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rt-net.jp; s=google; t=1798174129; x=1798778929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yvmS3JA8fWy+D/5aHSIsAWFD2Fu6oUVdUwe6WuZPbNs=;
        b=N+2MrjmaDThAxI6YeaUdhTNbkrgC0pIo05HO61SO1UwqosbbAye/opvRmdcjlyncPD
         MgjS8sAE2ubwy8ugtjwS5xtshEFHnXVuVg5k7nnX1CT+okNVigqakFa4X5VU+5UjAYPm
         7LqrJHuQdQ24dSpmSnfMLSz1KDMx2mBudDKvw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174129; x=1798778929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yvmS3JA8fWy+D/5aHSIsAWFD2Fu6oUVdUwe6WuZPbNs=;
        b=BdiBhVebr/QeVlHk6BQBjaCUbrV9nwiG2vHuDHNjr4FTzWVYFGCZ8h4CONPPTPq4D9
         fLsIniLWw/MgcGOpiYQPvy36dOozTSklcG1PQNlJmjqdre/kBqDacgHnTrtVLLuA+9tK
         HS/gi5hO5+RCpixVZzawPY3z785EppR/Ty2+65M/pLFoqdJ7HzEv3CoTBZfmoYJT2Epz
         2w67Br3x9w57rEXpDk/yKqpuh92HJgpjxgTssuVWY8YMCxtQ5LWh8rORiT4pGFHptgv1
         TQsAcgu5jv1HyiLMWmA89YDvi9hNrwxcoIW0QXWJrZ2plOmcgsQmG95olOR/xTWsxe7W
         F17g==
X-Forwarded-Encrypted: i=1; AL+hErE2qMzLJa4as8jawZiyJtSdkPw1tgTm5gf2i4602bBlsCSRAb+bA6W7hJfRQOFMUF9NpisHUN+4Fe4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+Ozlox+F28kBWfqHx1YUtNvohi+k/OPVfATEQn770HGg3JJ++
	WRWv3q4ULU9FKTor2ZbIGmTOS6kzU1bwB2dMD8MBwuKO80MOuOCHY4bjo4nmsJ3mVx62JtmbP+l
	tC00Q
X-Gm-Gg: AZFdTZfInvi5XYvN+xt/HbGUj6FjXXTcYIp/Q89/cU2TCb5QA97mfbKLDR5becUXs4h
	io9B4cQLlk2WhPK401QrhSdAPBiyuqGp85f7BkNRqmN6jBKUE7dCOxS6RNopajykIGA5qK4EjN5
	jt2c1uty7NRNQWZ8mcH20gxf6k/Afp4Ft1g5nE9ResjN8FWVOIPbPGFYnBVElpl6l2WSKDGGcB1
	UN8XRTJi1JBLRrjKjvjeQjqgvc9wMiXpP1Stv124b0QXXQSe4fpS4WFOYCK0NxT0/37uzj6XLLL
	sHNoxF7tmyygI/cPTByLq5NQjXXVZv7Izqi5ym6XK6EPOXLSvgsAVSawODrdic6m10Nq8ATna84
	xiuD5Tz+rrRaDrQKmWtF1Ttrj3bUwXHeW6ueQZaj1k7GDh1cK4T4L4UiIs+Jc9QP7p/Dbs7FbBd
	ZA4WsEaTwIoWOoRrHC7J8sHtTP/HcY3c27hav//sSR6REmIqIL1t/L+bBoqXI/y1M2RzQKgXW6b
	IiSWWDV8XhWt7Gbrob6CXHIpEWsVKHokRiFgMGKnQGsOE+DIXx6K4pUmc4oIECnpfyi9ai+mYKx
	YU1BoeP/hyWnAO2aInIDFfu6AsiPXPzldD4wOYCXEz2d+CwPiDSMiRplYCbix8pdi0A74PLowEQ
	NnhLS4w6L4g8AlRJVRopXeTvWzN2hH0YB8RXmPPaIFyFs0Qs=
X-Received: by 2002:a05:7301:3e1b:b0:38a:c571:98d5 with SMTP id 5a478bee46e88-38b27837de4mr14072700eec.23.1798174128635;
        Thu, 24 Dec 2026 20:48:48 -0800 (PST)
Received: from raspberrypi.flets-east.jp ([2001:f70:f61:7a00:e65f:1ff:fe91:395c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm21442428eec.23.2026.12.24.20.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:48:48 -0800 (PST)
From: Noriaki Nakagawa <n.nakagawa@rt-net.jp>
To: mkl@pengutronix.de
Cc: mailhol@kernel.org,
	linux-can@vger.kernel.org
Subject: Re: [PATCH] can: gs_usb: add VID/PID for the RT Corporation RT-candleLightFD
Date: Fri, 25 Dec 2026 13:48:36 +0900
Message-ID: <20261225044836.65403-1-n.nakagawa@rt-net.jp>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224-stereotyped-capybara-of-stamina-d06118-mkl@pengutronix.de>
References: <20261224-stereotyped-capybara-of-stamina-d06118-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 24.12.2026 15:58:16, Marc Kleine-Budde wrote:
> Interesting. Is this product available to buy? Is the firmware open
> source?

Thank you for your interest.

It is not on sale yet, but we plan to sell it through the RT Corporation
web shop.

The firmware is based on the open source candleLight firmware. We plan
to publish our source code, along with the schematics, on RT
Corporation's GitHub.

The board is designed for communicating with QDD (quasi-direct-drive)
actuators. In addition to the USB to CAN FD interface, it has a USB PD
sink input that can negotiate 20 V, so it can also power the actuator.

I will post the links here once they are available.

> Applied to linux-can.

Thank you for applying the patch so quickly!

Best regards,
Noriaki Nakagawa
