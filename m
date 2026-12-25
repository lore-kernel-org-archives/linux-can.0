Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218863;
	b=RywUXKNuNyE6ZRES15lK6U+uKOgfGiW1ZRZJ4h9nkVxrq7ak1+LNbDvbSYFbBeXwbrdX
	 0+EwDvQlxFannbJhpMniJwHsIzlot/D3s4cJ3JyKr+2W2YiFh+Slfd2GwwYOrn6GSMigH
	 DNGSzDzaCERXAQkLK0yWQBM025sux6oA7038mhAwdTeCyiy+7Y2RyFv/ZAR73/+gwl9fc
	 NcIjkey3rwf9AdAjU64k0GvYx+I1tuNSOHvQcPxl/SiLuLCJJ9HAMCwGg2uKPy8Tj6j15
	 HhOvUm2eywX3T4boDWx3M9pa/AJKcyXRTVnjXJ8U035QkCiYfDki4AJRtWBceVwivgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218863;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=M574CcMLSzApAPxRq4UWH1dIrSEHodKxBxas5/bvZ2VW6oJNPwQSTTLWnhcaWswFPXKa
	 gHSr14/Kt2q2v8CkPgga4AytzmQW5Zo/itvL0niX1o/anPon/vG1YrOSPl4uW4ob3ln93
	 vXwgZchb1+Pk13eFkbFOV9YiHGkXkHkPkUCvRKRVFIuXHV7lB/ICDwOFZA946/+fQRoMR
	 /RyKr8cRw5SBg0kQFwYndMQhJFby8lusI6+L7u1yscrX38EHpZK2hu4XOoMkHd9f1Epy/
	 YuNliqNkz0U/D6jJd1E6kDRVwTOnkn++xYBfbvwF3kskGUfbNGyMKcitQpDDxvHK5iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01496606A31A
	for <linux-can@vger.kernel.org>; Fri, 25 Dec 2026 17:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01496606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8628955a085so5650260a34.3
        for <linux-can@vger.kernel.org>; Fri, 25 Dec 2026 09:14:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218862; x=1798823662;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=uVCY0E4zIvKPb0m4EkvRi5C9yQajlC6Yk0kXn8twnYthBKvv1vOt4xK4MZpp1y9M83
         m2niJmAUcdu3DOq6MgvHeWDRzYH2Fok1zreMahiAa+fbd1ER1tVLCrYVSrC8zKu8ht59
         8SbcD4dHWEIRdCm/OOYQFydjS5GXjOm2Ww4PXjtVxyYYtSkCYTovSGGoZXSBMEWV7uoi
         gEBfc7O7WoiorXRF4uAd0cEw5PXhA10IEjkOsqhqT4hxrEGRRVq41Ljcj4/hcS27n0nB
         F8T+icnD24HPkD9PremLWXHRT6WnGBMCtIluOiBiHlM9eLYIzW13s887zBZnU1Ti0unu
         8p0Q==
X-Gm-Message-State: AB4q+uFaIBEndTqohIynX6pw7Avf/ynkdbmlQ+PDMuM6/l1JdZnKP1mK
	xFIn5683kCwj3suqJZixAkH0Flu3ybNOCQtJ9ka9CTCRWBKfkXgPof+vyVGbC9V+5f83Aa2IfgW
	21CZeQSl8beODx44behkaDCDSloIAQPwTrf/cleKnIaYdfa5wBdDwNhyYxH8=
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c2cc:b0:580:3b03:2ac8 with SMTP id
 5614622812f47-5899cabe42bmr10538731b6e.34.1798218862059; Fri, 25 Dec 2026
 09:14:22 -0800 (PST)
Date: Fri, 25 Dec 2026 09:14:22 -0800
In-Reply-To: <6ad81456.de60f14a.5e5e.0086.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2ea46e.80a2ead0.1ca5a7.000d.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in can_can_gw_rcv / can_can_gw_rcv (6)
From: syzbot <syzbot+a6205fafcbfe69a5fd67@syzkaller.appspotmail.com>
To: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mkl@pengutronix.de, socketcan@hartkopp.net, 
	syzkaller-upstream-moderation@googlegroups.com, zhujun2@cmss.chinamobile.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
