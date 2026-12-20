Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756272;
	b=nWY4izL7l0g+aNk/G7Oy1lCvCxcmSSwkZFKcFWH46PXkKyHsZOy/TtRHa1WVUYbwknOP
	 TW4OAtIZ2fRGhAmagtedstRk8KvF4pDdV9pmaQ9oR2QGNEeJz8FABaAMAToPObKgZzDTj
	 xEaHGz70e6q4m3hQ+1G+v4H05CKd/uDVQM9NGSFD6AwHRmrSPFYmZ/iHEC0t90+pBPtlC
	 ReZ3nHt0oUxjBTkeT2ZpqtPJpy2riTPldIIDGDC4mrX16uYvgx76IfOgAyLjZPhw/h3dA
	 tAZ3TZtrZ5RdPn2i0zpQRr0gIYvHA6wpjpJgoYEE1hcgRhCv/4NNAGDwYSymdyhUGZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3JArR7TLhI9+dCP4VANBWiBiMLISYYyGrXC6rdGYZBU=;
	b=rKX7Dsbzi3hPqO5BspSsSG/D/iYypEqCLTTlJ9qLrgXvA3op5SyE/AZEoVAAC8jYur2s
	 wqL71fKriDrQxysj4sohdWc/STPtG/XKurBFJ4VAfIbFyNoftiDEh0ZpTHQ3tF0pa1l4o
	 9F3HoYGjgGQSbk/txgsDh5Xl2WSweT0d+C6+50VmLTGJ1gGrzAFTXXgIyGRvV9kIJ3C/Q
	 aFqa6sAMuMI3t1KsbQqlQU+rAEKozQfnA41jO3OXYcv3J93hSOXyrhSMnAtuERmmbHsQw
	 v7wM7/weZ9Fz0F/91N8FA4xvDBTK1uISaLaNPH4UToEfrR43B4R1wwOSQVZmkoF68iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnacYIEV;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFED606A325
	for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 08:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BFED606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnacYIEV
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso534655f8f.0
        for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 00:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756270; x=1798361070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3JArR7TLhI9+dCP4VANBWiBiMLISYYyGrXC6rdGYZBU=;
        b=VnacYIEV9lfDKLYjfzGJaYliyqQSm1d+HCcu9d38LqIFyHxMyDTALz83axcmO0JZvJ
         4TiZTqui7QSiHW+0ZsL1uAtE9b7wT5D+CaB4Xw1mNrlN8mkDqVAQpEPOzos0ZNSEDIQ9
         FKSulBIsOqxt3AqTbnEqxtM3lkaNDDm56Wxd7tdycPlUlUbjlY7IxkxA92fMS8Y+eeLG
         PvunQFr0RRm43go6gsj8BVWiGhJ/zATDSNj21xzGx0lSO9gPRSSmlTUO/qxQU+AI/KAm
         BBBB9txg+NsTp+srp2fEvw3r1WSgVJbGUrE6yRpwLBQ9rfrGPR0gfKh7K/eW3JiPRZ2Z
         8axA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756270; x=1798361070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3JArR7TLhI9+dCP4VANBWiBiMLISYYyGrXC6rdGYZBU=;
        b=zij7ZfTBwM8vTpskvP5860aKjBJpYo7EGNe1pkRvgP3a8PY0FKv4L9UUIOQ/Rn/2DQ
         HZZD9cNSNJCpfC++fAFoIZPtoasvqxTeMhySr3nndKrwKA/LVNlV/3PnqapzjGXOgcUp
         7O+LH1lcPqhkCNQHLo/80klzeYk8IYtFzecmtOlJc04LzR6uHBPNZlfszvrt887ksavl
         duuhukulecQhrTwwbBUoz0NF+VWhUdgW1GOM7zNvTkV/dlU9+AvKR/07x5jNO0u2W97N
         bQYJ/r8gvUvrvNw0iEQ6tJ3xRMCN2z5j5zphoLWVQjUUpO6yIAoCPl5Q5E62Teo7uaep
         /k4w==
X-Forwarded-Encrypted: i=1; AL+hErFA002MaaGfp53A5Rp28TkGnXnZmZNKc21UXdYG2tfA5wxbHsFlMbNLovIWIYtZQHcPUOtU4zgVHZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFVcPDyKpr7I4J0l/Q0CHUIYwODd3kNwuF1IBDaxDrNOHtu7FX
	nZ2khR9XzhjLDCsywFHDoZilSEZDdtp6FC7louFCudhbnvRydDdT9Y2y
X-Gm-Gg: AZFdTZdk3GC1r/vwUQnisdtjXqzhtym8hIKQJKG7Ts9+O3/3mOhRAsZUuJ1cRAPIoya
	zyFKheOZOUv5GHF6yKmBPqI4IQ/d+oT6xZh5p8S1H6LAwBOI9X9iTNACzV03oFNvmP6EvNnnhfz
	B4rzEJGMdrVpPktAM3YavlEQvt8T88gMXdsUrjnog9Ok8G8NXkHcRTIlke/fTNMAS+v24GuD17X
	2Zcb3QAwqI7RBh488tIxkTfTbCFEv1ZuufsghzuEJt3oWhpnniOyGldx8slWs0BAF1mPDqhBCnd
	mfQOXcvXOxVMpO9iODRS59Y6hLh19tivb5keexhPyH4R4EOqCCLRn+gHFYpQxp0oD2aT6H2G7yK
	Wp8ay1cK9ehnYWrdk3+DkGg/elXjV0+ZV0GbBWiv9lnoV4TxiYv8nWVrY0d9x2wM6qOwNCGoszv
	TQsBHPBtpLzycFmiVNVfAU/jFPzf8IkvLoTwQuRvFR6lKqJm5WHx3WVc0fUuwocAvo6PbANEI8i
	m8vY/T59bugIHnbwcbCBMIg/MVybWVQAtZmtAI2dPsBfc8jwha3ukjt0glXVomkajZFTuwHz6bA
	3amA9xGmpLueP+gTSPPBEjz5EVmh6rt5BpGFvr/NqGRkAej+sQPAB7HWfhz2jGJsGra/DuVh
X-Received: by 2002:a05:6000:4304:b0:4ef:6d76:b6a with SMTP id ffacd0b85a97d-4ef6d76156fmr4904826f8f.27.1797756269948;
        Sun, 20 Dec 2026 00:44:29 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm4703466f8f.28.2026.12.20.00.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:44:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH can-next v2 1/2] can: dev: export can_flush_echo_skb()
Date: Sun, 20 Dec 2026 09:44:25 +0100
Message-ID: <20261220084426.3333841-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
References: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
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

can_flush_echo_skb() frees all the echo skbs and counts them as
dropped. Only the CAN core uses it now.

Export it, so a driver can use it too. The next user is the sun4i_can
driver: on suspend, it drops the frame still waiting in its TX buffer.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- new patch [Marc Kleine-Budde]

 drivers/net/can/dev/skb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
index 738d5968dfa68..382ca332b51b1 100644
--- a/drivers/net/can/dev/skb.c
+++ b/drivers/net/can/dev/skb.c
@@ -39,6 +39,7 @@ void can_flush_echo_skb(struct net_device *dev)
 		}
 	}
 }
+EXPORT_SYMBOL_GPL(can_flush_echo_skb);
 
 /* Put the skb on the stack to be looped backed locally lateron
  *
-- 
2.53.0

