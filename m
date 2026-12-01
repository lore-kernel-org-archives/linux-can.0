Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143043;
	b=WD6qXtr+X0bVZ8Qdf11r1Uo3FZ8l4k8Vv0vZSlnRQnxeMLfBorQ2iI4OxrgA9AGKtJFe
	 6yyYL0zh4TGMl9gpy960oi8DZ7k0NWo0f1tOilQybUF7dgNPtZwezLYbUUt2FoG5gX85b
	 Bh6PogXpAJFWkBvhOKcQsB6K2KUdb5tVM9/bnioIIYKxIDDQcIYHpjllqcH2UKtI+aYTg
	 N+S3I5/0+8JUJu3s0dLZTTGH6mhkUO8qCaRNuBn0rC2sM0XdbuJbdi2fpX6Sn5WlHpWwN
	 Heu32Ok5J9ZCDrF3trN+1WbE19+yvqRtzwG55N3Rc9r5TUX2ZQ1Z9REXtVvYrti6DUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143043;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=xYfQ93P9bHm0dJzyxecJbkkjlhVpI/5JO8boyEzhSlIPp2GZ3AIRPVrHHYVdCfy0a1BF
	 MakDNKtBXywRMcxKycUKeqploA90/tDw/Fuy61/wpmE3OCP9YNnsLoWtFJRzCETPZu57J
	 8smu6hDvkTgLh75eMKbKLdiBP1uzP8xUt3iN8TuepKp0O2V50lNE32H/ajfl2m+wMIHmS
	 tLHIqdbBcqpZdxay2Erri0Oh2lEOS8rrscTBnba9jnHegSNtg9Np4AxBS5yiN169SuGqi
	 zCyZ5tNflL2sEeSY0kNI8hracVN4iRinjnrZSovL7wsFTmly9rN9b65D19As3uKHmxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211A7606A32A
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211A7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-84c4dce8182so12256844a34.2
        for <linux-can@vger.kernel.org>; Tue, 01 Dec 2026 08:37:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143042; x=1796747842;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=GXdplm9GlJW7bLlkC38JGEoi5Ha3eEh+P1Uc3HH2fRd0D787h73CfC4idYuHTWA+CD
         Lc24wKD3bykXGRgj00zADQIKJXGWyQJ5Dik34/VgTvA8rTD//ZaiISnH/2PPksRgs6T1
         SXXKABl857B/vGbr34MgaOClM7x4rS4NFQWYbZSH51sQMlzY1yIE0rE310qRW4B6E18r
         0NrqaO6oYoM9OlDpm9NvPCyoj/yUJL+LxNX5iLpqa/Fhj8jw9npDEmZk+ZGCk1Rhuk2n
         1hs3al9JCVOP9zekRzcywtR4SKzIVAVwsCJNCZp+8l3NtbxG+K3cVOBodbwsIGBaXi49
         jgZw==
X-Forwarded-Encrypted: i=1; AL+hErHOnqVQphb87eL76ZpF39HdtvI/bwBos2eagWDpXu+DOcqTMpOQnjwUUjoRtj5tCqVSpt0SCeg3TIU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vhrVYXUPR+rdry6QuBEkZ10hrfPy2GuZEWK7I4WDkW5BZNDU/
	2XFtebz8Pe26mzJ4hnrsFWKLB9sKkiSnUU/aSG54VPoylyNM5O7tHpC5PSDj43TNKHUjA16FO73
	z1S+IpDkB8oAK1zGQuMfrxmxrzCQvKPDn1ApqTQbPGOgQoyOZxd69eFfstHU=
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1645:b0:503:8f9d:f11a with SMTP id
 5614622812f47-57a0a10c7a2mr37916557b6e.29.1796143042277; Tue, 01 Dec 2026
 08:37:22 -0800 (PST)
Date: Tue, 01 Dec 2026 08:37:22 -0800
In-Reply-To: <6ac523cd.353c8d8e.177895.0007.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0ef7c2.8744ccba.1c9cf9.0001.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in vcan_tx / vcan_tx
From: syzbot <syzbot+937a3a1fbfbc99d6fcaf@syzkaller.appspotmail.com>
To: kuba@kernel.org, linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mailhol@kernel.org, mkl@pengutronix.de, netdev-bot@kernel.org, 
	socketcan@hartkopp.net, syzkaller-upstream-moderation@googlegroups.com, 
	yogeshgaur.83@gmail.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
