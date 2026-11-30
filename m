Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009670;
	b=5ZTHVeVQrTVSAFa83FvVg6Ihq2kC9Nb3oZBcwvcXr69lr3z2e8OhtyWGHBKJo/utVWnq
	 ubZTSzAhuaHRDzkj8dY1iTxIGo/CvMvQmvh4dJY8UWgS1uVBxJ6SeyG3ZO0hlPCgkyJ3h
	 bKaTtzyodXylzOcBGWpCLqDmKxNG0uUre28kTQcuaRSHmTqdHM3EXil8lhDkYdlPHRQWh
	 e9v3TkP018xhN+RMmMF18dI+7fgfwPVSBooc0zjA9hghyDAuoqW8KonznWGLW4rWdHTvP
	 lKZie6bYI2jylIxUHpOmbT8M4WowQHtPjPRounBmwBMfSTXqg5gkWPk4waDy6tM2FfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dhCSF8dpqMO+a366hX8qBJvwvXna06ArJtEl7ErLkXc=;
	b=rxoYzQV8IK77skLcqW02aUxwXmSLloC5GRcuXQbqIO9TXoJ3lPWwUfsDj5EOVjUWOpO2
	 PRPamsjogzWRTRqG47yhCnXUSJNJfrHjUbdXhq5iYbNzqcQrRAGeEhElyAZqrhUNaIP2o
	 CsQLGLhNy/3czDCQrplb+iMWM079OwZ1XnKyW7tSQ7cjUZkceDzEYp9+iBxistNChGRU6
	 ZpK/04XoGjCjcdBh4j8QzJlaeVV6g0Tfc3jXxRpV5in+nhVp/aG+aKBL5kVE8CthIvRfx
	 AKnPir+q5v+08NLcet6HamKTP5jV2+hvKkH/plhmJnbDVV2ihkc1ruMSj6rDbVLdmow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BEzBTMCY;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140D5606A325
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 03:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140D5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BEzBTMCY
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f041f88577so53117015ad.1
        for <linux-can@vger.kernel.org>; Sun, 29 Nov 2026 19:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796009668; x=1796614468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dhCSF8dpqMO+a366hX8qBJvwvXna06ArJtEl7ErLkXc=;
        b=BEzBTMCY/DKZBqzvnuiPdHey/1FSz9O1DI1OfireMJoWuPuXVJrlkLQrG/+eczlliU
         /Ps8f+bbQtBqD4Dl3sST/2vymUg6e4sIYcocAI+AVeoXss3jCofkLra7QWoyA44f7Kvw
         Cruej7HQHM1wc4Wb44Cm9LkznQ9sljYBr6kls=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009668; x=1796614468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dhCSF8dpqMO+a366hX8qBJvwvXna06ArJtEl7ErLkXc=;
        b=lszghuBGm2f2N/7hpuHoRFmanKcLIlEgifhxXLKuD5Vi6plfysfaJn5p5zhnOtcmnk
         IqlygfZBIqvlEDwpn5nH67V+noNGcoap141s3bAtonI9UdSmrw8eb3biIlNv1mNBBdoR
         cS/XCmyRg1S3wdGcdoLdpMWOYWbq5fu4VwsJjfh4ZUnE7Ugn6p+o0gYxIBGYrvwuNVpY
         02OysZ1APcKMt1sYLE+YuEcSHx5JMoDUXDngjKqrkd+SwURXi9cUTN3AldnrmlJ2BDSw
         wAAzJDpul0J2xBfFLj9fEg/0UMTdwYkjr/o3u7SlMwhfRJnwkHpuLn6UvNhRcUVlXA5H
         HYag==
X-Forwarded-Encrypted: i=1; AL+hErEysisxYw1PS64RDBad9i8M3Dlt3OinfK7Ip4GqM6aTbpIyFeslVv8Q//CXleMGxbrl+XtNNQntfEQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pewNnmCtMkwLkphM9BTo8L7g5I6RIBklp4j+xb/XSbP5DIrft
	PYND2BQGqMml2Njxr3T8OdPGFq7MRoRj1C6ub2unuoKzPZL2Ug5BXd8LwwZ9J4Dwa4s=
X-Gm-Gg: AZFdTZdBJz4tdjm18lws3iYRd29tvpU8NP+egvq4vdlbrqqMggdsac0PESKPBNtd+6r
	EH7spK3EPnqV22eoN+r6w+Iwr2O27hB2j1zvUIgnuv0tcuZ2bkQR72faMhXaW+J+qBqpBlRMKmR
	a5gnvXJjxAZD5E6GlKlmUc4UhemPdCy6yYC56B3Hmv63c6IQl3oOhfcNual9zcFYj6v3gUZaLEk
	Gv4/Hbc8V98o6gBZb+7UpVh78UtcHTi8R5msFkewiKavo5Gx3HUMS87DyaUbepHDeJL3Qkr91FB
	DvVC0x68fJK66SzWdnE37O9myZZmvIRvehc2/yTsFhAZb/uuKoHjTroYlG8+E6i1/KChlrRx/cf
	zDZ/ZoxqAv1RFGuvlrb6v+YF93bMDJ7dH/yN8bHTwLo7RYc6WGj+Mps7vQN/2Rb7Z+0fyAbfzsg
	09YNqj3rx9iKnZ5VdWLrC3FqkkxYqGytLHDn6UdKsUy+N0YWCS5Nie7dMqsURP+hrrDTxre9pvz
	FkfdZYrOErPB8KOlI7OPHF599C1zvbXe1keaycXgJM1rnV7RLLBrfv0ZR6CMW4G/EFf+duE1CmJ
	XIcuajIMZIaSaxP+iq6ZAZurTtyZRQVBRPhVYyQMK+hsN7vCRoCd8xMfa6BgFPdlL7oFNmKHtAX
	GQlM5Rq34/SXPLLLkKwSG9BjRAxRODG2iKy98k6Nep0KPnPOf+m9XHmzrQ3UtaLQZ
X-Received: by 2002:a17:90a:d2cf:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b41c906b61mr29755603a91.24.1796009668379;
        Sun, 29 Nov 2026 19:34:28 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm34714519a91.14.2026.11.29.19.34.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:34:27 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	linux-can@vger.kernel.org
Cc: kernel@pengutronix.de,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH net v4 0/2] can: j1939: the NULL session skb, split in two
Date: Mon, 30 Nov 2026 09:04:20 +0530
Message-Id: <20261130033422.2143435-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

v3 was one patch doing both halves.  Oleksij asked for the NULL check to
go out on its own, small, for stable, with the DPO range check following
as its own patch, so here they are as 1/2 and 2/2.

1/2 is the stable fix and carries the only Cc: stable.  It is Oleksij's
own hunk, with the netdev_warn() rewrapped to fit; it says in the message
that it is only a mitigation and leaves the protocol alone, so there is no
reason to ask it for the checks that 2/2 adds.

2/2 is the protocol fix: refuse a data packet offset that is not below
session->pkt.total, abort the session so the peer is told, and complete a
receive session from offset 0.  No Cc: stable.

Posted as a series rather than as two independent patches because 2/2 does
not apply without 1/2 - sent separately, the second one fails to apply for
everyone and for the bots.  If you would rather have 1/2 alone first and
2/2 after it lands, say so and I will resend that way.

Measured on current net.git main with KASAN and kasan_multi_shot=1, over
one vcan pair, the same reproducer each time:

  unpatched   null-ptr-deref in j1939_sk_recv() in the receive softirq,
              then "Kernel panic - not syncing: Fatal exception in
              interrupt" - which is also why only one report prints
              despite kasan_multi_shot.
  1/2 only    no report, no panic, and the new warning once per round
              of the reproducer, so the path is still reached and is now
              handled.
  1/2 + 2/2   no report, no panic, the offset refused when it arrives, and
              1/2's warning never fires at all - the range check stops the
              NULL skb existing.  The EOMA guard in 2/2 fires in that run,
              so it is not speculative.

Found by AI-driven fuzzing built on top of syzkaller; every analysis was
checked by hand against the code, as each patch records.  The reproducer
is not posted - it goes to anyone who asks.
Changes in v4:
 - split into the stable mitigation (1/2) and the protocol fix (2/2), as
   asked; 1/2 is Oleksij's hunk and credits him with Suggested-by
 - 1/2 carries the KASAN report and the panic line, and says it is only a
   mitigation
 - 2/2 keeps the EOMA-on-a-cancelled-session guard and the deactivate on a
   second out-of-range DPO, and explains why each is needed
 - recipients are get_maintainer.pl for net/can/j1939/transport.c:
   linux-can and the CAN maintainers, no netdev
 - stable@vger.kernel.org dropped from the recipient list; the Cc: stable
   tag on 1/2 is the mechanism

v3: https://lore.kernel.org/all/20261124181757.638280-1-piyus@iiitd.ac.in/
The review:
  https://lore.kernel.org/all/awxMr_bAtgqEwbrf@pengutronix.de/

Piyus Kedia (2):
  can: j1939: do not pass a NULL skb to the socket layer
  can: j1939: reject an out-of-range data packet offset

 net/can/j1939/transport.c | 55 +++++++++++++++++++++++++++++++++++----
 1 file changed, 50 insertions(+), 5 deletions(-)


base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
-- 
2.34.1

