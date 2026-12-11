Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003395;
	b=NQocy/FE6zb9yOUUbzuZJas6/ngmC33SBRKBUyElQS/KAYUsB0xmfLnwWPfcsiR/43O0
	 Fw/n8Bpu5VPaHdeAI00UvNDwvbIHQ3Tm7uiKR51ijFAm/4vRh4xQCcGnFtoQKlVjHkHRE
	 GP6/d5DcgUZ6nxBTaJOjdvUahUpK3NxRFaxvBPGRMzMLLLAK2rSLbNpZtu3lv6x3n/iGy
	 0H3h7xI1rV4T+/37DsRV2XeUs1gDYm0vgDM+I6eNSssTs28FcIdjjo7sudb/Jx0KmH50x
	 f7kiUgVg+RlxuDboIg8699lp+lZEb7QNjMroxoNin4gi0iHha7h5pn/b0Tc+zrFlE2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003395;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3wcVlbtIEhHq2cbgOZbP2fzUfyNWfQui0SbL/6K/424=;
	b=AJ164XcRXuMPBbuUcDaYTJhVc15/UAy/Nqz0ubaTXpRtr7ymu/jIP1fZOaUhTExEYUmi
	 RLlNK6vHIFhLqqzSbKbjOg+mibIr1WyVwu9jKpoPSQIq5lk6EkSzuQkgFR/d99YdplM5u
	 L//nlhtZheg2Xz0qv8XIN9JHoDMlieg0GT3B8Xxb6YZD/dYojEOD9ioQO92Pebhr0JCcU
	 y2a0qLq7O4EgUHlwrzodaBjz+MXY/pyA9NZIhrcZTJaollZQen8w1/1iQjLolHE8LsNkD
	 AXJUaj1kSu5zY2TEF8Tv3MUbv5ehNtrNeT971sCGrgt7AdvybQ5cRa7UntaIHYlY0FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=VkqJNJUV;
	arc=none smtp.remote-ip=212.27.42.4
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0574606A31A;
	Fri, 11 Dec 2026 15:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0574606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=VkqJNJUV
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:5381:8308:68f8:4012])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp4-g21.free.fr (Postfix) with ESMTPSA id 2C3E119F574;
	Fri, 11 Dec 2026 16:36:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797003392;
	bh=vl5GN8YZb/HJmTze9cTyDEel0WONjEhl99kAEKt3vs4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VkqJNJUV4ePDloQi/odNg0mzKFyWTG7LIYQyeMbRriplu28Q4mEotLwb8I8cy9E4A
	 0MYOBHfNuSClCysAdiI2l4fZ4yM4g805knH/FIzRcXczkpgVFmbbnSjDiEj9wKDLCX
	 B8nyhk2/b6Bs0MDrbEO/aTWnwKi5b0q6Cj5tUohm4q3XYc8030pcMiyXa9T3lif7+C
	 z2NgB4Ap92tKAgLpEkbHPUekN2D3jdiMpArvE7xTvCtSAuFc3/z1xs583044N15lPG
	 Kwrz8AGpEd1C2916yi999x7/H/tjgddtJtImPNtHqGDKZgV4pS0e1xtCFhmxKJcVdb
	 xtg0McTZQe9Aw==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Vincent Mailhol <mailhol@kernel.org>,
	PEAK-System Linux support <socketcan@peak-system.fr>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Andri Yngvason <andri.yngvason@marel.com>,
	Wolfgang Grandegger <wg@grandegger.com>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	s.grosjean@peak-system.fr
Subject: Re: [PATCH] can: peak_usb: ignore the records of a channel that is not started
Date: Fri, 11 Dec 2026 16:36:09 +0100
Message-ID: <20261211153614.102422-1-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207-curious-laughing-grasshopper-9834ab-mkl@pengutronix.de>
References: <20261207-peak_usb_not_started-v1-1-ba95ea384ee9@peak-system.fr> <20261207-innocent-tuatara-of-fury-873439-mkl@pengutronix.de> <20261207-curious-laughing-grasshopper-9834ab-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Marc,

On 07/12/2026 18:11, Marc Kleine-Budde wrote:
> On 07.12.2026 18:01:19, Marc Kleine-Budde wrote:
>> can you prepare, just in case a v10 of your series, where you squash
>> this fix into the problematic patch?
>>
>> Note, I've updated the patch description of: "can: peak_usb: reject
>> records for unset channels in PCAN-USB Pro", see:
[...]
>> Please also include this fix in your series.
[...]
> Seems this patch needs rework. I think I'll postpone your peak_usb fixes
> until sashiko is happy.

Done in v10:

https://lore.kernel.org/r/20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr

- patch 1 is Tristan's "fix use-after-free on PCAN-USB disconnect",
  unchanged;
- patch 7 takes your updated description;
- this fix is squashed into patch 8 ("register the netdevs only once
  all channels are set up"), reworked after the Sashiko review of this
  v1. I'll answer that review in this thread.

This patch is therefore superseded by v10.

Thanks,

Stéphane
