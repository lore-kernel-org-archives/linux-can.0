Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798152619;
	b=mlI5nBRntJjcHEwsrCeyNIdIGsRXRxosPs83IE1Pq/EJxZpHQVcYkn9+pfpSlJ2i0CFE
	 x1CgmwJb79nk4smxulTbN+ioNHVYhWzXxA7JM8qxDr94Ekd7zZim5ODmm/d3J8nZws1mS
	 uxrW1LhceoMP4/pqnP3Iyr4HISES03DEmBcLn460E2ZsK7G6WuN2kJsdLXjftE1/rmTCy
	 ewo4urgytZjhK67JCXahW2Rww4ynGL5P9tIUGPaBN5dSaSpRGAElLF9r2+nDeS8EeKDOl
	 3jCvvX6xaBwiP8d1rorao7J5TRvhxUUMaRo0dgO8LE+yKva/c5Y8dUihph0bHpeaPrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798152619;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Status:
	 X-Anti-Virus-Server;
	bh=EcfAG9HBRC1vOiMjHDKbYZ4pi6ykb7mQyl34+Ab6ZPc=;
	b=mwt7MYHBH7AtR8L/y2UXyzr6EqkvEExOhOzdsAYiEdHkYzpxPNk0Un4PupcXtSLXKgKF
	 biaVOqUH+vX5lc5JOk/z8MgItVa+bhzPTDgWgMwLv6QjimYiFh3q4haPV1cc2L45i7Qun
	 8hp+AF19bDs214eOn5UIKKHqdqBvkqFS/C5gnnzNgrPYoupzSM0cBx5afubwhPU09PNcD
	 joUTXvTcBAC8cn3NVkAKf+d9NsyxjqmfsNY7sv9UtYFOPr4Fgc9xCetJOznx4L5c6M0z1
	 jaxuk11BuacYQlljmQEzOSD+ap9mtmr4DEQ7I9bfuBTF8HIhpOhV1eYiwTJ6Ea2jd/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3630E606A31A
	for <linux-can@vger.kernel.org>; Thu, 24 Dec 2026 22:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3630E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BOMoBIQ033178;
	Fri, 25 Dec 2026 07:50:11 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BOMoA6l033175
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Fri, 25 Dec 2026 07:50:11 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <a75c520a-97b0-4bfb-80db-239a50a4cf56@I-love.SAKURA.ne.jp>
Date: Fri, 25 Dec 2026 07:50:11 +0900
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
To: Tristan Madani <tristmd@gmail.com>, robin@protonic.nl,
        o.rempel@pengutronix.de, kernel@pengutronix.de, socketcan@hartkopp.net,
        mkl@pengutronix.de
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
References: <20261224164315.1910684-1-tristmd@gmail.com>
Content-Language: en-US
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
In-Reply-To: <20261224164315.1910684-1-tristmd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav211.rs.sakura.ne.jp

On 2026/12/25 1:43, Tristan Madani wrote:
> Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

I think the Fixes: should be 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
if we want to apply this patch. Actually, I don't think we need to apply this patch,
for I am planning to submit a patch that waits for completion of destruction of
all struct j1939_* objects before module unload.
