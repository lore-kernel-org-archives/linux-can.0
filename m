Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759139;
	b=Bv26ges5frL5GHnekoghQsRT/eFX2T9SiD1elxBZvm+PH5cikYBiAr+ZwujKtFqKPILO
	 dwy3cdADFREThlACVEicyw/FVVlzsUefNPRdS4AH0hCR9WnHPdjjJAq7NIu83cBrJFxYm
	 zQ6GeQ9daLRbNGLKjJaC4TeCy7M4JN15X14xRQ30VIg6M0JJZmbzSEYG5+yCQS+2EZdrE
	 XvPqxYp935FCs+o+DyvmJpzfHg0UVrGCZDw+J1uPfoTIVT7FGGrtxRCF1sbIb0y+ZpMN3
	 rXIjvwdgVLN7KRtQLYVEYxCFQ0oftF7EkSrbIcFqq84vulxJodFnvye6OJQkF2+Azwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dImmmq+P54WkDAP4jqIDdb2uw+k/9Jxw0MHmNfR81bo=;
	b=QV6A/9ZQWTbufIlAZ+ZGZbPIIcS+ucPgN1l5OMqaglJ0WLlmwS4ReEkfYIhrQ2mhDdMs
	 8gnBhNQwMdDr74pjQggw8QK03fdP1I++9MJPooozlnrfR7EqlAvS7MbiE7fQw0cVUvlIy
	 +SW9U0FB70zscef56OJiQewbhx9PFebPpvikZBracOLez5j6RAnw2AFj/IpXHAoS6jJOG
	 kzjQxvBtG/EYLKhKc78tTEkhGvPxnrPjdDMYdwg8v8wh8JWN8QWXxMjTwaaJTtBShx7xe
	 MSPrsotbN7l0WhNkFdGE8o2Y3N+hRS7f4YrJG7ey5vcGXHJ3ctvxmyiL9PUJB46/nxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PToWhjxD;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06EC606A31A
	for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 09:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C06EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PToWhjxD
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso217213a91.2
        for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 01:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759138; x=1798363938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dImmmq+P54WkDAP4jqIDdb2uw+k/9Jxw0MHmNfR81bo=;
        b=PToWhjxDLDQVX+CdjyEYlL1ZxrDhwQ5CxjUhk2a+TOzPPIZnUxLfjBBj1ReXYuIWQ7
         o4455aFNrYpZ24jMGUps7LIQYmpPvkNfHGjccSu4akVaKhRejs5DiYjKWZlbAdetgXSl
         5783the7KDUX1C9/j8tjaFz75ZaXwkOkek2WdT0QuUA0JHge2fQHAjCJKY4Na1tf7MBM
         +NdodePn6lQksHXUNnwz/+fwkDi//G5G3yeXpXKVgKBW/HjfdmVG6QWqwhdl4mdvld8p
         PkU4crF8MQxa8O9TCckZRcjNWQyJ90etmIhjigkuJHUJA2bPzJgHiYZBPtLFMTZhp0Ad
         M61g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759138; x=1798363938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dImmmq+P54WkDAP4jqIDdb2uw+k/9Jxw0MHmNfR81bo=;
        b=Gl8rdD4AGNvl84vmFpqNcmZcH8NY6ZRDovWPC5PKmj2jr+CWVrEKiVfGtYA74ZbCdB
         s05POw5N4+xN++qL1EAlmjZZow1MkdX2LS6tgaVa5AGkrZMMqSfVepU4Kk9hBB2YUgDj
         LDCThsmAd1wlCsOJAZdlS3bI10rud7EtCr6gt1RHZdr31iD5yiaV7/4DT9jk3Osa1yY7
         5N7iNCO8osTSEXtpTCiuqJ/iHjFO7TFsOvo72W3npIJiGyRRrIsZp1Ccu/vmSx8sBRdT
         VSOR2UyOUceyIBNN9o5LqZSgoymy0ri5wzclTva3egh2g87VkzkV77aJNCiAXwn+NJ+c
         AfPQ==
X-Gm-Message-State: AB4q+uGKlR/oByn3BnclqLbpV6YzGU1sGa+ldjKmB9Utx1SWUUL8a9JW
	q7wk1W3ZxtnL1tYHJOOosrNgH6C84+Vw9KFKGMzy4VWuaZQhhRRcBcbQ3eLg
X-Gm-Gg: AZFdTZfzBFXAvwF0m1vd54lJELKizeYB8MRT56tr6OOaf7X3eg//BFGq0bNMMuz+Lad
	cd7dEaWIoYL9I80M2uhA+VMDtJlRgafgEhjZP7y8gd9fsU74WiCciOopKQIoefR4SP78KeXd1O+
	Qj/AdpdXn7V476ALMFaiIe0zbxZt4kq5EnJyO2zICSAd0dkiqYZ7SJdbNkOjvTFoWYovDUP8RJP
	gI+Zv629Fzhdx51oT/brbWX9WWbxW1M8A8PJrOJFv3vigEUaCGXxvaLnQuv3qGq/mmsRfD6SGhn
	hMFqAcbyonp/k0AFDlfVJigmVjLlOlws56okik/KgUZ/2ofPeYUpiT8/npHd2kFznCvZ7RxSZEV
	buVfQY7+SJCMoBYdbj8rfBQJYvf8afJpmhtUiSQzQRzdL67gWh4UD5LotzeuCJojsiahTMhK0QL
	+91j5gJadijqj9WC1u4STO0mfoJMzg5R3Q/iDbZlo6tXfNUY739PM2BGsDHACzGTW8dUG5XNfzI
	MjxxCkc0+ginazf/3GlCUoyG9DnmsOppEASc9ey425olOa8gm4dxNX8/xMmDeRI+udT6ga3YKDv
	sXQGo44ElgPNZnijJTV/Qmx7ovFUNHG9B0MJ2gUj7mDLFenKZxtWZjDZKyQqvTLG
X-Received: by 2002:a17:90b:3b87:b0:3b8:ba8a:f10b with SMTP id 98e67ed59e1d1-3b9b38665b2mr2948879a91.1.1797759137989;
        Sun, 20 Dec 2026 01:32:17 -0800 (PST)
Received: from CONGTHANH ([2405:4802:76a:ad70:4d0c:f68a:a3f4:77df])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b23d1esm6826885a91.9.2026.12.20.01.32.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:32:17 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: linux-can@vger.kernel.org
Cc: Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: Re: [PATCH can-next v8 09/24] can: isotp: add N_Ar timeout monitoring for FC
Date: Sun, 20 Dec 2026 16:32:11 +0700
Message-ID: <20261220093211.1335-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-9-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net> <20261208-getsockopt-memcg-isotp-v8-9-9048c0f3919d@hartkopp.net>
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

With no CF, the Linux receiver got ETIMEDOUT 1 s after the FC echo.

I delayed the FC transmission by 500 ms with sch_plug and let the peer
send the CF 750 ms after receiving the FC. The reception completed in
20/20 runs, also for the second FC with BS=1, with isotp.c from 09/24
and HEAD. With isotp.c from 07/24 and 08/24 on the same kernel it failed
with ETIMEDOUT after 1 s.

With an injected 2 ms TX echo delay in mcp251x, CFs arrived before the
FC echo in 100/100 receptions (BS=1, up to 4095 bytes), all completed
correctly.

Setup: as for 08/24 (net-next fe4bdabebadf, RK3566 + MCP2515 at
500 kbit/s, STM32F103 ISO-TP peer).

Tested-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
