Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574046;
	b=ig9pIZtkr3grrsotRwViy0bAg/mVjXV4KweaTZOnqrHwC+nUfkSZza2V69N9Zdup6FZj
	 K8JmapOdw0iojqNujTm3HwUODSvzT7++/5hRH9gyYRJxfZhOov30hqU7WWEbk5gMFqt7c
	 G7QjDWkCufH3rF//sL0z1KDMxwJt+L8b3S6c/orxMGMzpfbbS1iefZgM1teom7I2BbM4c
	 +hzrNC4sZ6Nit6i7w9mFl06pvj39YjggjkHA5Wk/+3XWVbjgiProFHm/d6UAIYxLOzGgc
	 EhJsmnlYSTMH8tk9oHRMcjB0TodXJQ7+O93SZZ7huYjJWW62eRnOTlGqo6G5l9rTKCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574046;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:Cc:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:References:
	 In-Reply-To:X-QQ-mid;
	bh=VaYUOUt8oxKWLUujW70nl+XM+j9MhXluzbWFA+l7igY=;
	b=N7lNb8oSDZi7IZwnlrURQCni9ZdZasToL/SlPgi6QvI7fs/Ro9kvCt8hfEtII2PMOfZb
	 l1FPl5St3WsqSP+FabDlIQKt9AzHvdJBBPulBIBnS+AikybZy1rRDhp9PYvj2phQWqewR
	 2/EkML6nPhlfoN0cKedLmkQ8zTdw+95UDT6ajhzXpAp064xaV5dA72k/IN7py6lw9z0BI
	 1XUZioD8zrrYxHoO1E2L6ATqwNk3CusohDs4dvTxQYWVZuXmGUkuH8YOETBQbK+wXCFLw
	 BXFyW2k3uNna+/DWZh/idiA6LDk2ga1IBAC7QQQkwofTDwcy/K4hYkStOlns0iRlvJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=bXwkBNBO;
	arc=none smtp.remote-ip=203.205.221.205
Received: from out203-205-221-205.mail.qq.com (out203-205-221-205.mail.qq.com [203.205.221.205])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33AD606A31D;
	Fri, 18 Dec 2026 06:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=bXwkBNBO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797574036; bh=VaYUOUt8oxKWLUujW70nl+XM+j9MhXluzbWFA+l7igY=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=bXwkBNBOyWDHxJdinrXK4b7ztmYQGrj0au31w7oyDR/BOXOM7strG4kNrg4O3uIdq
	 MA1Lix1DFpaV9oTa/xe6sJeOFn6AfOmqX1EdFS5MSg4Ac4eUh96gcF8MGeBCnoQuWE
	 w2cIriUETKdkRS6m9rJtaUqeN+EWi7do11W7xEI0=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-XMAILINFO: MMvVzQSdFuTpUryc1SxM7G2JNa/SJlc4dU9eG0lQXMPglKS0RPQ/tXSHEQRzjX
	 o68YDDkcKLIZ0jSj9SavAosHzlE0ZQqaFzRTNiZJ7JanDW3LEav0DDHORS96sBZw62OhlUDhzxfkn
	 FeE3VsNtsqPBLwpukkmayDGe5PBYGksfv/b5naND1iI20aBAJIj+hKgqeUIuEXvDULnjNA12YBFx7
	 FwquTLIaqCtmdy5XlW2Dj0vMffmbcVK/sv9AdyjEjgpGl6Ep4T3wljRJa9kx2zmSOzUMjPerRLqjq
	 +1B7Gf7RixTewX0Z3QC+iysLy01kEItHGa980RKJcT2+0OnjKHSoZr6LWbUVJU2WA5iExHlSP5kx2
	 nZj8XG5XB4OGGfckrK1rkKncKZURgShzZGG/b4RV5dJXjeDKeqW/1VS0j3vbr2VwteZjrCJVFmh4l
	 jcdAFjMU03JfS5sQRUAEv6XTaPuvAJCyRvsq1uYy9p0klYZSjTTBB2+Rx9pNypLwY+ObeM5qVa8VE
	 tkQ27hOwlnGMVUR0FC/Y6FK9JFFiX2E5asNJqI1LtZGs5XrauXmLjg2UY8mPKRZpOnGsU5sopoK58
	 r78mbmtUglWxCfUGrFGgVC3urIBbmrggd7b1poo3ttpvYaxyhJ3Qb53EYHPE1qKUv0T5fNFV2fMp3
	 KJGNCULgQgBmmiensGxKZbs+ClUui09UaXuR/ht29A83Y9OWUWY32//1W0uj9df3eidrvdcZ9dgiR
	 eKgTFKOvq4saHgpEjGvf7+EYINtJ5XU4MOCrapjr7UNI9+VmwLhj/P4wwL+tac8cjxcv5edE1KdE8
	 /d+c13Wc7lAskrZ72Q8R+I2QqpGwF0zuYt8mCGGmFoWqmAG47fUPrPmPFfdnOF06SHmNeQ1SY1Ph5
	 HfLeUoQkEmxfAPWKoU6ESKot8G4dP3i3H0XaJd/sTfYoFoJhsZUs0NQdkBmj3/ukDYI/68a257RVM
	 BBGSsRcCPU04n3xr+IgBnM7DlyjdivHDz7OIUWEpg19Kn6eMtKYhnbH0H6gVeSrE1k+6bv8SONbuK
	 P4bI62L5dAS85LgZ8PIFFIOK54l5JnAddpbLmVuOdKJI4Ue/GASYOADA8xC3fOvlzK5MT437fpp98
	 oH4OLZsp1vjHBw==
From: "=?utf-8?B?Q3VuaGFvIEx1?=" <1579567540@qq.com>
To: "=?utf-8?B?bmV0ZGV2LWJvdCtzYXNoaWtv?=" <netdev-bot+sashiko@kernel.org>
Cc: "=?utf-8?B?bWts?=" <mkl@pengutronix.de>, "=?utf-8?B?a2VybmVs?=" <kernel@pengutronix.de>, "=?utf-8?B?bWFpbGhvbA==?=" <mailhol@kernel.org>, "=?utf-8?B?aGVpa28=?=" <heiko@sntech.de>, "=?utf-8?B?c29ja2V0Y2Fu?=" <socketcan@hartkopp.net>, "=?utf-8?B?ZGF2ZW0=?=" <davem@davemloft.net>, "=?utf-8?B?ZWR1bWF6ZXQ=?=" <edumazet@kernel.org>, "=?utf-8?B?a3ViYQ==?=" <kuba@kernel.org>, "=?utf-8?B?cGFiZW5p?=" <pabeni@redhat.com>, "=?utf-8?B?aG9ybXM=?=" <horms@kernel.org>, "=?utf-8?B?Y29yYmV0?=" <corbet@lwn.net>, "=?utf-8?B?c2toYW4=?=" <skhan@linuxfoundation.org>, "=?utf-8?B?cmR1bmxhcA==?=" <rdunlap@infradead.org>, "=?utf-8?B?d2c=?=" <wg@grandegger.com>, "=?utf-8?B?bGludXgtY2Fu?=" <linux-can@vger.kernel.org>, "=?utf-8?B?bGludXgtYXJtLWtlcm5lbA==?=" <linux-arm-kernel@lists.infradead.org>, 
	"=?utf-8?B?bGludXgtcm9ja2NoaXA=?=" <linux-rockchip@lists.infradead.org>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>, "=?utf-8?B?bGludXgtZG9j?=" <linux-doc@vger.kernel.org>
Subject: Re: [PATCH RESEND net v10 08/10] can: rockchip_canfd: retry the outstanding TX buffer
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Fri, 18 Dec 2026 14:07:14 +0800
X-Priority: 3
Message-ID: <tencent_6FE2A75F4FD32B8D8B8C5502FF4864401C06@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261216-rockchip-canfd-restart-close-v10-8-5343c16241a2@qq.com>
	<179753141219.3144.5327008314506793874@kernel.org>
In-Reply-To: <179753141219.3144.5327008314506793874@kernel.org>
X-QQ-mid: xmsezb41-0t1797574034tn44nxqg9

SGksCgo+IElzIGl0IGVub3VnaCB0byByZWxlYXNlIHRoZSBndWFyZCBiYXNlZCBvbmx5IG9u
IHRoZSBUWCByZXF1ZXN0IGJpdHM/IFRoZQo+IHJldHJpZWQgZnJhbWUncyBvd24gc2VsZi1y
ZWNlaXZlZCBjb3B5IG1heSBub3QgYmUgY292ZXJlZC4KClRoZSBvcmlnaW5hbCBkcml2ZXIg
YWxzbyB1c2VkIGEgc2luZ2xlIGVjaG8gc2xvdCBmb3IgdGhlIGZyYW1lIGFuZAppdHMgcmV0
cnkuIFJlcGxheWluZyB0aGlzIHNlcXVlbmNlIHdpdGggbW9ja2VkIGhhcmR3YXJlIHJlcHJv
ZHVjZWQKdGhlIGVhcmx5IGNvbXBsZXRpb24gb2YgYW4gaWRlbnRpY2FsIHN1Y2Nlc3NvciBi
b3RoIHdpdGggYW5kIHdpdGhvdXQKdGhpcyBzZXJpZXMuCgpEcm9wcGluZyB0aGUgbmV4dCBt
YXRjaGluZyBlY2hvIGNvdWxkIHN0YWxsIFRYLiBXaGVuIGVycmF0dW0gNgphY3R1YWxseSB0
dXJucyBhbiBleHRlbmRlZCBmcmFtZSBpbnRvIGEgc3RhbmRhcmQgZnJhbWUsIHRoZSByZXRy
eQptYXkgcHJvZHVjZSB0aGUgb25seSB2YWxpZCBleHRlbmRlZC1mcmFtZSBlY2hvLiBEcm9w
cGluZyBpdCB3b3VsZApsZWF2ZSB0aGUgb3JpZ2luYWwgdHJhbnNtaXNzaW9uIHBlbmRpbmcu
CgpTaW5jZSB0aGVzZSBjaGFuZ2VzIG5laXRoZXIgYnJvYWRlbiB0aGUgc2NvcGUgb2YgdGhl
IHByb2JsZW0gbm9yCm1ha2UgaXRzIGNvbnNlcXVlbmNlcyBtb3JlIHNldmVyZSwgSSBkb24n
dCBwbGFuIHRvIGZpeCBpdCBpbiB0aGlzCnNlcmllcy4KCkJlc3QgcmVnYXJkcywKQ3VuaGFv
IEx1

