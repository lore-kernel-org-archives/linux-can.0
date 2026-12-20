Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759128;
	b=evT34yb2QiSK2mkIwPKB6qIP97VPiAAhgR/hF6jQc6X7vhZP6e8hOB9Gzx1THriNT2bZ
	 syZycLrDWP3Iyb37KG6fauo2Q4Hnv0hGZAKo1+v2q+x27iM8ra+r4w1m+SBxRndoaZ2Et
	 yHxkI5+y943TQLAv9lRVyNChAaNiOf2vF0jJm17gNefnFod7E9RofCAo9GDZHVU+eru87
	 +u4ihgNkA6LsuVa43eYvRU9Hv/G80F9TUBSgA3Jb/rro6y6Sdf/BI3dQKSxPhuyCcmLdI
	 RXBGVWvNsxkBDqaFzpYa7bybpAayGa28drp3qHi6vGoWNh31O44ThnQUKu8Dir4DShQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dwBo51b0VdfJgRCpjPe9GjBsyt5Sg1CLOeQ0HNYgCPg=;
	b=dxBTGJ/ULHdfSmrfkqHxpnsiE1jXum0nLPnR2u3KmhybSX2eSHEDfBTwDv7uO+AIGKlc
	 1Y+RcDSbfiWKlv5ztRVhpW3lQfRYpNdnobvvpd9Pib3011tmA1y2lmtm8tEQQUEpeF5Mh
	 oBVD2Z+/y/Jt/HsaD4hy+zl88Ltva/BYqS3AKxtdQzJrwsG2PyijMCNnRCIZTFcTLMw89
	 TvW/2XLBCjdc/z1RliuNrT++LzXVrAKXMudA8TVmR9FV6BarRh2dnu5gvqUEJ+AZ3P4cl
	 ST3aDKyOYFHIzO46d3c6x5kzJK5RYHpWk1QmkmA7S2WAyf5fHwsz9Fd+OeSY+E5QXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1VYorAC;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D9F606A31A
	for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 09:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1VYorAC
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so1848562a12.1
        for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 01:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759127; x=1798363927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwBo51b0VdfJgRCpjPe9GjBsyt5Sg1CLOeQ0HNYgCPg=;
        b=f1VYorACkOvBoDQwODHTPoVxkAqgkkuYuV6+Od1xYD76UIuirAo1096h9fQlfccExU
         B991VNAeTmn27Mov4QTRwmOKwKMIt6McfhLXfQS6Nf0XLKqmdP5ybqcKcLkzS/tAR2rw
         rPE5ZqkblHxUZ4TXKGJHAdu2Gml38VLIpp9/+lI18cfpxMbNpJIKs4NuCmpfsvpXpcQb
         OQlltdkWyyr3OATaZ0CkgyA9TAaFaieMD2owpcRafRpWLt1GqDyM4LaUNB1fnS9Qe/ur
         BW4WZkbmwETK7hC3QUZy+Mzb7Btoj/P6/RrYwkt23NqKpjQBtBol5mHOoCNC5AqeGEbt
         buIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759127; x=1798363927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwBo51b0VdfJgRCpjPe9GjBsyt5Sg1CLOeQ0HNYgCPg=;
        b=lK4k0CumVoVQkxppCdzGruk0YMXbwwRpXRtE9zIBCiA9HAY3B07lWQEqMEE7D6qX94
         XS1gMCOF3wJGknQmCzlzeT0IXe3TIwvCSzCO1MC38xFbovspUqkrgWjMrSlhO2uSFwbe
         8lmvQIHh0emjOPGQMdyx9c8dLBP9am7863X2bvzlvBMV+xrajwiqjkT5VJNfEHQhBOTG
         CeZ8+Rcy2qkmUepDeIPAngaYEFVX/O2aEiomtWyTm2jluQ1Co60umk+abDNb42rT/wPO
         N1ujxv+FXGmQdiqdXaZe+S2nTuINI6BhIWCHywzBg7LTgw3S7/MmzkC5IML2x5G7Tg4K
         cn3Q==
X-Gm-Message-State: AB4q+uGTYOrcIgYUmfuU/UYi9rUCwrQw8FSNLtYpZOBC6+xtA1R+iu2H
	2GwbirrUuzaiJG+Ys4jOpMNMnQQsIktM6qGThC9CMPs2rqPObokMGd3rqyZE
X-Gm-Gg: AZFdTZd4PJyMhsjjKL0SrXVwjiuTJWzoP7y0sGY1bxjpsHw9gdbLvQVQ8VUiPrnkEss
	i4XqmVndp29+JKhnZ/jN4imd0hl6yCwC2c3tIz/esCa214zbfUoHjDdYlVzZE293V4odqdW8svb
	LcOWv/XGo0P3UIgeWCyTEjPrwnJruqhHCzoxRvNndhkLtB6jbggiWMvys9J+od6PBzpJwT12bXL
	qQlGdL1+BcZ7elaEryfVp5F9jHDRrHP6dLVVmX5L3bDsJe4j+isp7fCsPvd9pZxWQopl0QiWm6r
	no+RcJ2EyGHYlzSoF073++j+50FTuqvA6jlkZVtkgPlASKp3R1m2kz+betfRGPo/80FLHUp3Av6
	37Bv7QGzZaO1Vd8U4dB+mi1laSVhaJGcu4Gms+owCcxto/stdMh/69TmGZH/jYfiVjlVoDBYxio
	HRx3HBugsne6re35QZ1aecyzgyXQt3HSMidMDsZNv3e7NKRLj91lrrCbHhjDY/HTZjMgnQn+Zwn
	PdDZciuBHpWoiJxBQxjGKuxRPCOz6hRLeysyoi27gsJ0irNlEvilyi9hrxMQY/LBw6NpMhTIkVE
	nVY8nbncwpcNMA1L2szqDJRinpGoU0sE8nlkViAKFVLbpe+TeeYdZuxkDTHI+0c=
X-Received: by 2002:a05:6a21:32a0:b0:3f9:b55e:10bb with SMTP id adf61e73a8af0-42cb7780d89mr3395589637.87.1797759126885;
        Sun, 20 Dec 2026 01:32:06 -0800 (PST)
Received: from CONGTHANH ([2405:4802:76a:ad70:4d0c:f68a:a3f4:77df])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce42ba555c7sm759601a12.3.2026.12.20.01.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:32:06 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: linux-can@vger.kernel.org
Cc: Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Wentian Ye <yewentian395@gmail.com>
Subject: Re: [PATCH can-next v8 08/24] can: isotp: add N_As timeout monitoring for SF/FF/CF
Date: Sun, 20 Dec 2026 16:31:59 +0700
Message-ID: <20261220093159.1316-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-8-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net> <20261208-getsockopt-memcg-isotp-v8-8-9048c0f3919d@hartkopp.net>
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

With no FC, the Linux sender got ECOMM 1 s after the FF echo.

I delayed the FF transmission by 500 ms with sch_plug and let the peer
send the FC 750 ms after receiving the FF. The transfer completed in
20/20 runs with isotp.c from 08/24 and HEAD. With isotp.c from 07/24 on
the same kernel it failed with ECOMM after 1 s.

With an injected 2 ms TX echo delay in mcp251x, the FC arrived before
the FF echo in 100/100 transfers (8, 64 and 4095 bytes), all completed
correctly.

With BS=8 and STmin=5 ms, local CF echoes were 1.2-1.5 ms apart across
block boundaries and at least 5.5 ms apart within blocks. I saw the same
behavior with 07/24.

Setup: net-next fe4bdabebadf, RK3566 + MCP2515 (mcp251x, 500 kbit/s),
STM32F103 ISO-TP peer.

Tested-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
