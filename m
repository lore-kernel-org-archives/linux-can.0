Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701968;
	b=RBAAP1G6ReTTjq3EAq7KUi2YMcjZObBNiH/CUCY9aVrrK3rkwUM20p6FcViTI1U7kt6S
	 Kf4scXD1YzDsuP3PEj8q6Y1zY0ZX+84MFMs/BbBQRx+GAudPKVqWfIG/9TR0l/7it8f7I
	 btVqJzJH9WwiQQ3h9nP89F8EqzyPSzCjsfSUO8m71ZuC3hCWoJCC0sHlBTSbLTz0OFP9p
	 8V5g+qde7lIDrTMjfqLt5QHepgQ5dsl3Y/hulFHIb1U+UMFRHp7MX+E78PtrdO5vqnMYE
	 FNuLrLAx6rgD3DD+nlJMvEIPZ39QF/qU1nHXmZq+BYuqpO14s9o22dmgNN5mq48m81g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oY/ieVe6rllMtB/GQ3VGIpTJmiYDGGyazYf3Hrxc7Mc=;
	b=vCIbQEQyJ7rRXzoK15/pz6h6zP71iZ9d93I1WgoZFv2BtDTG2Oulbj7VwT3btXwlSBZE
	 Vq6cKByEWjmY/l1Hm7zfYLeHsm/qOcDHggRH/6A8zsW0UBp6/Ic/ZN3MYcJ3mYkaljAHq
	 7JZ+lqBRSppb/bOShm0csx05dslj1j6Zo7XXS/zjpQXqWP81cqYA9tlx0VKXJ8u/QXjd1
	 NegCBrrittAx42pUxO5RPCWjJbZuzN9u7mDg2LrxAHIfiXU4ol3QcJYYzUF1lDX4LbLf1
	 yqS3ALz8DeIyFB0Z7swSM36HuDxj613J9dqYwJYFtmZA+g6BrE0Oy3h5HPX/BXgAXCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxBi8b45;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816EC606A332
	for <linux-can@vger.kernel.org>; Sat, 19 Dec 2026 17:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816EC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxBi8b45
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so27364515e9.1
        for <linux-can@vger.kernel.org>; Sat, 19 Dec 2026 09:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797701967; x=1798306767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oY/ieVe6rllMtB/GQ3VGIpTJmiYDGGyazYf3Hrxc7Mc=;
        b=mxBi8b45K8dL3gBU7B99N49OD82h32Pt/YZrvW8BDuJNfYSAnbwXlljw2E4gQIJdQL
         7MS5zaMcP4eXSBz1fh3pXMxqO95S5WdpwbAFX6JtEJ7xwqB5umSAoknHmULp8/ZFTdfY
         z3t/zPfAorHyc5bhmzYSqZO0QXHNX5I2szQXe+StNiDNRTcsSa8c47tvWcZ6bfeLZPOU
         tlwqNG5tohxTHBj9YyVOsEs8988p+hK/+vYfl3pdf+OayYOXjBj0sLL3TL3QR4kpIE5u
         Zlcos4mZswGEvpsFhbzGP0F5t3Dtnmsowwab6nEuzYj4G1c+byE/seqdswjp6acc6tT4
         04Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797701967; x=1798306767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oY/ieVe6rllMtB/GQ3VGIpTJmiYDGGyazYf3Hrxc7Mc=;
        b=ER1ao4mV5MRwiTOfarcfr7tqp3OgmTLNRrTTwJhDIPbjd7PlYsvNikVIPhILbzojj0
         iiG5x5vasVSyZdnl157VHN1QTjNkLw9ClcyVfUIEig1MjXkRaWhRRl7SJLhHm9JWKHwF
         MMBeVz6QjWnKapkrEW064d7zJJsfNASPE5n6iBkWVWyKnOyN3ishz4IC2+9hlUP15MgQ
         cmbcwMTUFzerr7RnIxhRsaeMCMVBZISXo0FYxcI3+IGn2vjuJZ2rNXx6hfyIpZjKN5oD
         T2YikKE4jhJLQAsIvFjCq6DPP29IkCPB/utpD3YG50T19OpogpOAmVNcHnXI7JUuv6mK
         IfBw==
X-Forwarded-Encrypted: i=1; AL+hErGUG47H+wTkVkOmTjwPL+ZFmsxis7Iwygrx+j8gKx5yDggMMiiLnriYlOyfY9AgpQbV+iYuEOfMY0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOwcYRcBi76HuofKjKm6HrAzUDiT8F6T7klRuHeAv5WMTKkqzP
	Z+PofBoS4uVqq1kULUmQvWBVN2ramPRVa86wIZnaCCrt5UpGvyQUjbPY
X-Gm-Gg: AZFdTZfypCHXjQGOen84J0FH/GTQTYKjhmWXBg72iZ56N7v62m4RBySA3HZakOhIf1R
	e3axLyx5/12ODHU4GcUJc7vyPYeZ46zF9ZG14i/HL8CXMFgF3INSaIhf5U2rzYOAYycf64y9Q06
	Eb6W3duxUpOIOHjp9xiv4+7HC38GZe1tB22hi8p0O6rKT+vKyhgclgyhp3teRum71PyoRDz2Cym
	dJZEjWRGGZsLuMzMj31iuW6yF8c05i1fxJ7V4bfngfDjMjM8Ay9suoXSFUgB3MtAUE8TZP9qJEM
	B0wYbUS+ezlN6ayhOJ+aB9ofKg3e1AfThqoklEY0jc6fReAUo4YxM5b8utVV2GWpV+v7vrq7Cbg
	3AATcKF4ID4SOIDlI+u+82gwZ0q59UjQ+TeSczp+iIVq4uBkgqT78269bOL9fIKKB6HPBLAvaLN
	uI8M7filwGXGeuGGFdBlP5f84k7z3yoPF8J4IE/HOZ+6lwRa56bueO7zjoUuwGALyaUgm83Jw9H
	Wl/oufvJ9qBYJc2/6okxQwKqeUuF9jD5I9/tJj3ez61ptFgTv2whsP26XbSchW8KlI4933w12dR
	0oG+Zb9pjqb2TWZ23zGZFWAUiLZ/No/mrAsnIvo2kq9q/sJcqSSXLuuDEH2HXFaNeRHchEN3XON
	cpPyBXKmsWVVXt91j6g==
X-Received: by 2002:a05:600c:4f12:b0:4bd:8110:259f with SMTP id 5b1f17b1804b1-4bdb25746d1mr42467485e9.31.1797701966824;
        Sat, 19 Dec 2026 09:39:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm98656735e9.1.2026.12.19.09.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:39:26 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Vincent Mailhol <mailhol@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH can-next] can: sun4i_can: add system suspend and resume
Date: Sat, 19 Dec 2026 18:39:24 +0100
Message-ID: <20261219173924.1383605-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219-satisfied-wolf-of-popularity-9b3b94-mkl@pengutronix.de>
References: <20261219171547.1341911-1-angelo.compagnucci@gmail.com> <20261219-satisfied-wolf-of-popularity-9b3b94-mkl@pengutronix.de>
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

On 19.12.2026 18:23, Marc Kleine-Budde wrote:
> Can you tell us, how you've tested the patch?

On an Allwinner T113-S3 board, with a USBtin (MCP2515) on a PC as the
other node, at 500 kbit/s. The kernel is v7.4-rc7 with this patch. The
board only has s2idle, and the SoC RTC alarm wakes it after 8 s.

- Frames in both directions before and after resume. After resume the
  controller is ERROR-ACTIVE with both error counters at 0.
- I wrote 0 to the interrupt enable register before suspend. After
  resume it reads 0x7f, so resume ran sun4i_can_start().
- A frame sent by the PC while the board sleeps is received after
  resume: the PC retransmits it until the controller ACKs it again.
- With the interface down, suspend and resume leave it down, and it
  comes up and works afterwards.
- Suspend and resume also work with a flooded bus (about 1900 frames/s
  and 120 errors/s, from a missing termination).

I didn't test suspend with a frame waiting in the TX buffer.

>> +	/* A frame still in the TX buffer is lost */
>> +	can_free_echo_skb(dev, 0, NULL);
>
> Can you use can_flush_echo_skb()?

Yes, it fits better: it also counts the frame as dropped. It isn't
exported, though: only the CAN core uses it. Is it OK to export it in
a first patch, and use it here?

The Sashiko review also points at races with the IRQ handler,
restart_work and a running xmit. I'd cover them the way close does:
disable the IRQ, cancel restart_work and use netif_tx_disable(). Is
that the right approach?
