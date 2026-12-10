Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915708;
	b=cY+EjgtCOs9Mop8PHKiJ39B99TO/aDUL3Awffdu6vJNCnUDv7k8pVKjioHUJl1e1UZK+
	 6aPi8xJOKQP/Q29InPL19EbEKX36PW9wHvdlnRvpYjIXouZ2/h6W4ngq7zmu4s8YEJKZ9
	 W1CT9k+5hi3pj3hRKXvbvknERWt754UTkcFK5o5o4PM6kJbeg9V2WwSE8eQcdeW3qJ76u
	 No1AJYvehiwkQfsg3GrWqdRgaF873xZMzt/po1GCca5H53CnMfE6FegZe5gZaECOsH4pJ
	 UJC7zI8p25ucf0CzRX0a48ZGwUal/RzXKFn0AsbfLwwMdw/QrCNsyYbr/JlqAvEi4XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915708;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Anti-Virus-Server:
	 X-Virus-Status;
	bh=3umk6CWvqrSKT7XvKrbQBk+5uL9fSMzRGQR4cJYtEqo=;
	b=U92eCV9EkBnHrPsqyt7se0wWwYsNZqQSop674ZCmVzDPTNE3oHojO/OAPwXWI0mPjKvy
	 cKD75388MMcTlqcBmEhBm4fcSq+he3HU9D3D80xm++6a3m+7+8emiit72tKud4wU5s9uu
	 FyzbCyVZy61vNUwHrwY8zAv8kkLPqBGTPyzKTM0nq3r2JRc7FAl5vKdMm49kefDuPqCSV
	 l693Dk7s7U6tCQMTFu3eBv4L/5ge1Wiq3Rl9y1YQ+FIcNvIqW3c1EbcSqnbkvQWJUYKcG
	 QoV7IRzIWcqpQAC8mqD7MrbGlsJYPuI62MWBol/YDzB6yGdDWt8oMwPtq9uQvuowBFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01A5606A31A
	for <linux-can@vger.kernel.org>; Thu, 10 Dec 2026 15:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D01A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BAFEX0w002496;
	Fri, 11 Dec 2026 00:14:33 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BAFEXBf002493
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Fri, 11 Dec 2026 00:14:33 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <50ceeff0-1a7d-4f9a-950e-eb68266bf1b6@I-love.SAKURA.ne.jp>
Date: Fri, 11 Dec 2026 00:14:29 +0900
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
Subject: Re: [PATCH v20] can: j1939: fix "struct j1939_ecu" refcount leak
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
To: linux-can@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Robin van der Gracht <robin@protonic.nl>, kernel@pengutronix.de,
        Oliver Hartkopp <socketcan@hartkopp.net>
References: <96026392-ab88-4dd2-9623-f3e3bef35cec@I-love.SAKURA.ne.jp>
Content-Language: en-US
In-Reply-To: <96026392-ab88-4dd2-9623-f3e3bef35cec@I-love.SAKURA.ne.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav113.rs.sakura.ne.jp
X-Virus-Status: clean

Both sashiko-bot@kernel.org and netdev-bot+sashiko@kernel.org are pleased with this version.

  https://sashiko.dev/#/patchset/96026392-ab88-4dd2-9623-f3e3bef35cec%40I-love.SAKURA.ne.jp
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/96026392-ab88-4dd2-9623-f3e3bef35cec%40I-love.SAKURA.ne.jp

Will you take this change?
