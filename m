Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703230;
	b=kDlTXMISD4b2vH8VXPrI44SKExBDlbdzDzocS6O3VQYZ9zRe9g/bjqOc3wWlhVvdF0u2
	 8cMce+HBUSTpaX32eNQQyxbNge/hfiillfGR6kerXjcw1QDOYsRaGtGbAmbI2jTkDkp58
	 GTa6XNbbSnLeEMihxC/QGEMeitt4vioudD9x+WNsOf1cuMIk7zA4tZoASjf51EyluduuB
	 pXVy0Z4GFegE189JwmeNQ0TZMmN4KF6rZb1bx/L6ZbKqFXLAZgo6XTgL5WFkmZ03icR7S
	 zfpHq9GLW9Bv0LSAYfwWf1TCvf1Sx7FXvBMuD1ItjzPBAvK+FWtEwWKNo7Es4MYB7Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703230;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Status:X-Anti-Virus-Server;
	bh=MKBk1rO8eiP0sP8H/tOo0ZKIoFqNrIiusIm9eY6XIZk=;
	b=MD4e3ope/w1MQMnAz4GpZbq+//mt9lFUDh2umQv9g4TWUQP/Ua6RvK86IBpkKmaVFCyH
	 lV+DiQKqAokrsXF3vr26LWl2yXzDNv9jzme0xjSW8OXxsjNTQ33cPikuurgkQJPOaaIKF
	 noGcM8UJ1MqIf9+IMye8h8ILh4Mv5fC5yWPepnLCKgQvF9aAxy7AZPIyru8SOFIFyZ9q5
	 1f/WjdrDgIHj+RI6zi/VkMLAvnJrHdrdImvwBK0nnjvhDP3PXAZfufpZDP7pa3WtWAzyq
	 Jpt1Px7g8AZ68FL4UDCTPQD0PpRK8caEfTpAozK8vslYgNjyEiRYq6BX4nchRVmI1hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA3D606A685
	for <linux-can@vger.kernel.org>; Thu, 31 Dec 2026 07:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA3D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BV7kTaV010672;
	Thu, 31 Dec 2026 16:46:29 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.5] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BV7kTD3010669
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Thu, 31 Dec 2026 16:46:29 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <0416ef03-7d6c-40bc-9c78-d83b57a9ded7@I-love.SAKURA.ne.jp>
Date: Thu, 31 Dec 2026 16:46:28 +0900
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
Content-Language: en-US
To: Robin van der Gracht <robin@protonic.nl>,
        Oleksij Rempel <o.rempel@pengutronix.de>, kernel@pengutronix.de,
        Oliver Hartkopp <socketcan@hartkopp.net>,
        Marc Kleine-Budde <mkl@pengutronix.de>,
        Kurt Van Dijck <dev.kurt@vandijck-laurijssen.be>,
        linux-can@vger.kernel.org
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Subject: [PATCH v21 0/4] can: j1939: make module more robust
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav112.rs.sakura.ne.jp

This is a re-check before applying a series which addresses 4 problems to net.git.

Problem 1: There is a possibility of list corruption in __j1939_ecu_release().

    [PATCH 1/4] can: j1939: fix possibility of list corruption in __j1939_ecu_release()
    (which is a repost of
    https://lkml.kernel.org/r/49a742ed-5723-4b97-8702-a128554a61ff@I-love.SAKURA.ne.jp )
    is intended to fix this problem.

Problem 2: There is a refcount leak in "struct j1939_session".

    [PATCH 2/4] can: j1939: fix "struct j1939_session" refcount leak
    (which is a repost of
    https://lkml.kernel.org/r/ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp )
    is intended to fix this problem.

Problem 3: Module can be unloaded before all "struct j1939_*" objects are destructed.

    [PATCH 3/4] can: j1939: fix possibility of UAF on module unload
    (which is a repost of
    https://lkml.kernel.org/r/493b74d5-86c9-4ecd-ac34-bc5663b78898@I-love.SAKURA.ne.jp )
    is intended to fix this problem.

Problem 4: There is a possibility of deadlock between j1939_session_list_lock() and j1939_session_cancel().

    [PATCH 4/4] can: j1939: fix possibility of deadlock in j1939_tp_set_rxtimeout()
    (which is added in v21 of this series) is intended to fix this problem.

