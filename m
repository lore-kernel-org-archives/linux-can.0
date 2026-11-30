Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009696;
	b=ymqFq4h0MxX/o6IiIHBkd2DhiY5NtlzVWRn6Y4849ARJPN/i6XJw5tVPTf+2keb9lm9Y
	 AJdzG80FuYhPTd15TzqF+0nujMn7nhPZRRPv30F9yeOquVy9dA7Sd/t5AUj1oaKBUFfEy
	 Ta2xedSSj72EE9sTFR6ZV7XndQ20clD1P38GKfMBaJpshAUSiZUi04lnALrfqxb2m8ddC
	 3vdIm7WeFQRHwpdBX69k2k70hSV2VGcF+nuioCCTV7NnHWTmh3ZhBOUTwDO4lsHHGKfLu
	 h0SrlI5NqNbkONkz5yYlcDABXVvzDriCKPeHjw5EMg0GmPsOJZTcBYsAyjB7fLLp8/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/fcdf0ppOktnAYVM8ko6FCIw+wImmSIYvggQtL2ywAE=;
	b=nK6os5+n4+DLoRYTh0DJ++sWki2d+acSDlSYt3P4bUWNjXK/pWuQOGsT4f76dRVoSwor
	 iGto8jE7gKiFLjGFQHJnyfKJZ9py/unL3lyZZLHIo8nc1sNG/lBDbhmpTgcLPhBwZj7Fe
	 o7V3FVIIRWJfh2TYM1SrNTuLrdNJz75bJWv4naemIfYIYQq9RCJfK6ChLf+a5KWy9IR2C
	 6GJc3SLdels5Bq3Nn4G+M9t9Yj44c0c9mf1wR7pXVLHFIw9SJJIH+RgXuRonVhIZ/OJTe
	 l0cN6ZhxLSSjN8TWWDsRwhWgp8BuuZWzJSVyIdN2a4MPWpsw8Mo6aLgl84W8KOQj8LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=OSmJoHEH;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80EB606A32C
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 03:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E80EB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=OSmJoHEH
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso5141428a91.3
        for <linux-can@vger.kernel.org>; Sun, 29 Nov 2026 19:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796009695; x=1796614495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fcdf0ppOktnAYVM8ko6FCIw+wImmSIYvggQtL2ywAE=;
        b=OSmJoHEHDsr2UJkeA9mIJqiJtqCaNd1GO1iaijuWiH5ZDkRVpwW2o2FzBRXpQxp8n8
         toK1kgtq3nidJcN1pvqI9sLhqh8ZgP5RIDZh7oe9Ubq3sZu4L7GnIBCTGbd41OejCkPu
         MFEcGsOYXqK2+0g5fGHTAwEBRWEQBGP71betI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009695; x=1796614495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fcdf0ppOktnAYVM8ko6FCIw+wImmSIYvggQtL2ywAE=;
        b=FoBbuzWL0TsAbVMC/HgSgKjTv8nQWFJBDDyWwR1LVPxo6XyjhcBmC/npaBsSnMwjXR
         wxK1Tm96yvc6diUA6cQK0ztcmzfq3L/S4YMmXNUu6i6pImTRaSmUqA57x31C/KcA0Be5
         01pPdqS/ew0E05g05e3BWGPx4USYSsyd9SE9LMgjHP6yVU/J4wjVVLwzDZ3c+WiZKRdf
         +C3OBMXGONqQN3LqkkgBImOh0bPYsK0Ek9AvU7Q3Y8YM8c4miCcm35DURgeVMsvamVRl
         dg30VYQvLMFLLFHyATd6ELcHsHOnNc2TJzOcUPU3BeScSjSayXhs7iiIkNlmFoULN59G
         UzpA==
X-Forwarded-Encrypted: i=1; AL+hErFT+KPBDUG2VuKDdyUejRM7wmiQ8GXbKkZrUedcj7ZLNLIMZ0NEf9vds0uoN+xcTrmUxb5bjVbbqA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bgZ6Xd3HIBgLGTnW3OMBD+Yia02FdXoAfpH5pRyGuSa9RS79j
	wfuxj6+9mE2HqoK1VHuYM+JTx16TwVw4kPabuBbpT20iqCPc4E6yvPCqHPAJJpcjds4=
X-Gm-Gg: AZFdTZcbPy26eIjOfQWEUgslSIQegE4gEYZ1EA6wsXfu/DYKnxzA1c9WYOEM/8svkBe
	36odURCddQRrLBWJWVrz36GHxkEULub522CKLNJs8I4dFu0RMtM4m+J1vRkYw7Gx+4+B4/WDgkh
	BdQK1REEGxMhzQ1k4iUUdHX/PMXuMmXayRSPeWZYzacDgonu7WnMtPHYfJ84RoAbKwFhqGln/G7
	b0+EFuvY/cffKlfF3UWcUal/VgLFDKpC6Sr5R3cYYr4Cck+0tKxJ+RsS/zD7Zu1QvcAuxNDSm1j
	Zt1ZxEq6Hg4j203fdHPGWGAiGFxNlAffldKCDFDtXSbAO3xWcMFpEn22gxCOrkdtClod4/qbE3k
	k6bAgQIhCjfL2gQFNJTox0LbzXwTxCfKDyBwSNNeD2GlTUCNOQv1j2M/nqa1cNccrNzV3NFUF6V
	yFD7QDalTM3Zl3uysRXYWWpSUbqJuhxjrdYOv6rIKgIXknsdGrnZIFUPWjTErpcHhYU32mqEI2c
	ZOMPg5Q0mPcpKfstYVZH6sYS0KFue/8Voq+Ngd5yVo1sxxh+wX25zOkoUzxqWv1EgL6XdwOYEfa
	0PPAJ+c3m07j8U8xAUpVF2YZ+Pokfi7n4g4gC8VGRRTfOkDLjuZ41ZxcoA5P4Ya4940G0VDmioN
	Xe+3PbGXMlxdiOIAeuB8AwElEne6HjitfsjNiEWV8edgftEza2Xb6njOB5rl066Gz
X-Received: by 2002:a17:90a:e705:b0:3a7:f4d:b23d with SMTP id 98e67ed59e1d1-3b41c97ca8fmr29509733a91.52.1796009695245;
        Sun, 29 Nov 2026 19:34:55 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4efb59622sm13182666a91.4.2026.11.29.19.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:34:54 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Oleksij Rempel <o.rempel@pengutronix.de>,
	Robin van der Gracht <robin@protonic.nl>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org
Cc: kernel@pengutronix.de,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH net v2] can: j1939: reject an out-of-range data packet offset
Date: Mon, 30 Nov 2026 09:04:49 +0530
Message-Id: <20261130033449.2143866-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <awxMr_bAtgqEwbrf@pengutronix.de>
References: <20261124181757.638280-1-piyus@iiitd.ac.in> <awxMr_bAtgqEwbrf@pengutronix.de>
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

Hi Oleksij,

Thanks - splitting it that way is right, and 1/2 is your hunk, with only
the netdev_warn() rewrapped to fit.

  the series: https://lore.kernel.org/all/20261130033422.2143435-1-piyus@iiitd.ac.in/
  1/2 the NULL check, the one for stable:
    https://lore.kernel.org/all/20261130033422.2143435-2-piyus@iiitd.ac.in/
  2/2 the DPO range check:
    https://lore.kernel.org/all/20261130033422.2143435-3-piyus@iiitd.ac.in/

I posted them as a series rather than as two independent patches because 2/2
does not apply without 1/2 - sent separately, the second one fails to apply
for you and for the bots. Stable still takes only 1/2, which carries the one
Cc: stable. If you would rather have 1/2 on its own first and 2/2 after it
lands, say so and I will resend that way.

I checked the two things in your version that I could have got wrong by
copying it, and both hold: EPROTO as a positive value is right, because
socket.c assigns serr->ee.ee_errno = session->err and
j1939_session_destroy() turns a non-zero err on a receive session into
J1939_ERRQUEUE_RX_ABORT; and net_ratelimit() needs no new include in
transport.c. No locking added around session->err, as you said.

Testing, on net.git main 9437ee8b6cf6 with KASAN and kasan_multi_shot=1,
one vcan pair, the same reproducer each time:

  unpatched    BUG: KASAN: null-ptr-deref in j1939_sk_recv+0xd4/0x3c0, then
               "Kernel panic - not syncing: Fatal exception in interrupt".
               The deref is in softirq context, so the machine dies rather
               than surviving the report - which is also why only one report
               prints despite kasan_multi_shot.
  1/2 only     0 KASAN reports, no panic, and the new warning four times,
               once per round of the reproducer - so the path is still being
               reached and is now handled rather than not triggered.
  1/2 + 2/2    0 KASAN reports, no panic, and the offset is refused when it
               arrives - "data packet offset 16777215 is not below the 1171
               packet(s) of this session".  1/2's warning then never fires at
               all, which is the layering you asked for: 2/2 stops the
               NULL skb existing and 1/2 is the backstop.  The EOMA
               guard below fired twice in that run, so it is not
               speculative.

You were right that the range check needs more in the session code. Two
things 2/2 had to add:

 - an EOMA can still arrive for a session already waiting for its abort to
   go out. Completing it then hands its data to the receiving sockets and
   queues a second RX_ABORT, so j1939_xtp_rx_eoma_one() now leaves a
   cancelled session to the abort path.
 - j1939_session_cancel() is a no-op once the state is WAITING_ABORT, so on
   a second out-of-range DPO it would not restart the timeout the range
   check had just cancelled. I deactivate the session instead, the way
   j1939_xtp_rx_rts_session_active() does; otherwise it stays on the active
   list with no timers and keeps its skb and netdev references.

Recipients are now scripts/get_maintainer.pl for net/can/j1939/transport.c -
linux-can and the CAN maintainers, no netdev. I also dropped
stable@vger.kernel.org from the recipient list; the Cc: stable tag on 1/2 is
what the stable rules ask for.

> Several other people have sent fixes for the same crash.

If one of those is further along, say so and we will drop ours rather than
add noise.

Thanks and regards,
Piyus Kedia
Kapil Vaswani
