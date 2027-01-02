Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889444;
	b=rHCxsfvVXR3bOuYY/Sn1H15MuY3GUGhYXpBq9AQeTlmjHHXZOQQpoab8l8Y7CRU6yb5r
	 pTgN8HmvpZ2uz79tHeWtzX7BSWvKQ/jY0HFETgg6p5bZH16Bf+1kejq96QXj+YAF0VxxS
	 8kNl53WYzbDUs1/sXhTmXdUITgvbXKgxB9cAw4KK07wiWAiD1Y8upgov1x4mtZZRV1LTt
	 5HC3HpPhHyaWKLgpoj+/QBURMs6uvX+fQ/9gcXLfSB0k2vxGUKhMN6rzkp1PTeoAXYUWX
	 UqIQlDLAVRpWbvwCFVgSEBwfpzk/qGe5Znum3pRryZ0XS5fclCcnkWAKCks5bEfHlSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889444;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Anti-Virus-Server:X-Virus-Status;
	bh=8+utu1tqgiKLSKQvnDRsquYlK+m+1r/6Kvj9Kpr7dFs=;
	b=nBQb33IxxuSONcLyb8iamZJ/M6hba/RxYhBZYUf30HJKZShpWpcduI1J+7T027KXscl5
	 0zZ8e2EvvPOezxLg5t/FgFE5Lvy69GbDg2UYqwPt4SJGWzq1MQ/edXtaEuPZTnIzoivNV
	 8zgJzaaEDIwP/07wMe0GslET7EF6QVKOv7k4j4gb0YXwJ5xA6zEvgDopKLqMTLmY/W6uM
	 G5cvaRGb6qxgEaTWXwjnQZHc75cmQyYnbhYath5ZoOo0F0n6+AbyJrtmiTAWKImj6FhTr
	 StxVPNdfB21i/c6iYcS1m4rc4ga6xj9Ti4Y2jsUjAQiT5I/JKTnrBcYDsxTrjz0wMCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608D0606A31F
	for <linux-can@vger.kernel.org>; Sat,  2 Jan 2027 11:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 608D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 702BU3X2064891;
	Sat, 2 Jan 2027 20:30:04 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.5] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 702BU3Yt064888
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Sat, 2 Jan 2027 20:30:03 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <1fde11c2-de77-4a9a-939e-c38b704b1748@I-love.SAKURA.ne.jp>
Date: Sat, 2 Jan 2027 20:30:03 +0900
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
Subject: [PATCH v22 0/4] can: j1939: make module more robust
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav314.rs.sakura.ne.jp
X-Virus-Status: clean

This is a re-check before applying a series which addresses 4 problems to net.git.

Problem 1: There is a possibility of list corruption in __j1939_ecu_release().
Problem 2: There is a refcount leak in "struct j1939_session".
Problem 3: Module can be unloaded before all "struct j1939_*" objects are destructed.
Problem 4: There is a possibility of deadlock between j1939_session_list_lock() and j1939_session_cancel().

Oleksij, thank you for testing v21, but I didn't add your Tested-by: / Acked-by: tags to
this version, for sashiko found a race window in [PATCH v21 4/4]. The selftest you wrote
is not sufficient for testing various remaining problems. We should carefully listen to
sashiko's feedback.

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/0416ef03-7d6c-40bc-9c78-d83b57a9ded7@I-love.SAKURA.ne.jp

