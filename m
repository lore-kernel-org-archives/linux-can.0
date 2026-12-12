Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076313;
	b=ntheVu6D3zbTN+rnpOZ7gC1KhaaH805ya6x4UBZDiet43+AELvPaXVqktoc72AQlxfgB
	 dP8xATUdHNkAubqaIpw2p57itDhZP4ZbByIXIydwLzSbUYEUmGPbqzp3tq0TKx8fzpL8D
	 5mTK4GhGAGEi3Y6fQwvy3aEhfC7cGRzaV1wZDJLUwJsl5wbl1Nz0BFPwRpG9eLBvPHbP4
	 nIXQmuMU1nJ99NWMvjkLSLnuAE+HB6jHIWsxM3pfeRGWeC0wvJSJXwoPh0wFPEHudu6WT
	 XyZNrRY7EG0u+M3x1SOXNOsGezZ8QemUztdvwmK8Qxtot67A1WvoYsRnMhoDmoDtUNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076313;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Status:
	 X-Anti-Virus-Server;
	bh=kvV7Lo1k/9taH6KhSSle0ejEDEBhnmF7RM9IKcTKkc0=;
	b=K9aAlZEz0WvSnSpikLNniN38MaVJYUkzOBG1wL9HOVOrzOyNcV9n7/9QxyJbpOPjPCff
	 JzaE8mqbiz7tScUW/399wjJpVOTQ+F17K59256nV3KCZDPLdKwZlGpTK8DV8pMqgazv+/
	 i63S2Hi2yJGRGWsqqnCMh8lI/a3cB5EnwXsRMEqfaWFYiEUWUncUE/nJBsJKqkueASg6n
	 XZBQlBCa64l9qX8MCaOak9PR+D+QNjT6BHmsm3iHvV5eJWwGw7poEg+4nLQkaycqYe8TU
	 8tg439LSWYlVx85BsgI4YcByoPIvZIHZS3yTgEiwn7wK3qFmkuixrjWOvWoN1J6j1uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB82606A31A
	for <linux-can@vger.kernel.org>; Sat, 12 Dec 2026 11:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BCBpQV0080394;
	Sat, 12 Dec 2026 20:51:26 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BCBpQD9080391
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Sat, 12 Dec 2026 20:51:26 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <5f2ba116-b865-46e2-9342-2223ff8b3ab1@I-love.SAKURA.ne.jp>
Date: Sat, 12 Dec 2026 20:51:25 +0900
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
Subject: Re: [PATCH v2] can: j1939: fix possibility of list corruption in
 __j1939_ecu_release()
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
To: linux-can@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Robin van der Gracht <robin@protonic.nl>, kernel@pengutronix.de,
        Oliver Hartkopp <socketcan@hartkopp.net>
References: <33126ba5-1463-459d-85c8-215a4b93a3f3@I-love.SAKURA.ne.jp>
Content-Language: en-US
In-Reply-To: <33126ba5-1463-459d-85c8-215a4b93a3f3@I-love.SAKURA.ne.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav414.rs.sakura.ne.jp

Both sashiko-bot@kernel.org and netdev-bot+sashiko@kernel.org are pleased with this version.

  https://sashiko.dev/#/patchset/33126ba5-1463-459d-85c8-215a4b93a3f3@I-love.SAKURA.ne.jp
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/33126ba5-1463-459d-85c8-215a4b93a3f3@I-love.SAKURA.ne.jp

Anything else to adjust?

Maybe adding a comment line to j1939_ecu_put() about locking...

