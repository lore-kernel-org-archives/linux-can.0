Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573274;
	b=GqWELTG2VmsP4viHjiFwkcq1EACwwsNmllu4NeZtxI5VcGfgQnLem1s5y0KyoEFav42u
	 8Bp8Cmhc00ptDCGewCrvjkepsPqj4WRHjk6GlxyOMLnQlOE5+DzP06dAJ2S1hQ/2AgOqj
	 3FrKZbFTQlrdqgBNnjlGEGtNcUCYyKKWVsi/amrjlxjC0rjJc5jUACHNsjOUJk51go0wf
	 h4xnBG21kVBexSwMpg+IIaPyN1mdJRG6LLHZpxPc7Xi0MzMr69I8aEz+Hv1dBFRJFA5g9
	 g89wadxqk6NalKUXy1dq1Xm8dv57Ag+OGo98mfEDmp2ioMu+wIFCGBOJVL2+83TZgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573274;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:Cc:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:References:
	 In-Reply-To:X-QQ-mid;
	bh=TdtF/RGcu4u+CamlfX5O6c3wkAIbJLzFTmLOL1WjL44=;
	b=5q6q0jhTwqsuVvomuVNrYaSsA2LVnhphTUmGgG9gxuftrT5A5iY4G7aSstX7FTzj7GTr
	 L9xHwTxeIUqWi1COF0h2oqXvNYM9LhWIEOgA1Lm4nuE/sMuXUgE+EpRqkh4hzUJ8Ii7HW
	 wYzXw8DGtq8vLTDSLfs8mKoet8MBBVZnTIKUskZQo3CAgURrSUwLUYiZn5Te9ufoKJCFk
	 ACkhbqEt3Z874qYmC7OrhGelxsvcCSfhKYPklXyvjOY71f8fQNREkk4u3R1eJWitpH5Vi
	 r8qc769c37mSFVv/uahGRq9qNHp5yXJrZ9nzqurOM1RDof9NQ5BLSVxCtt+jRaAleSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Xb5Bzc29;
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC33606A32D;
	Fri, 18 Dec 2026 05:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC33606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Xb5Bzc29
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797573261; bh=TdtF/RGcu4u+CamlfX5O6c3wkAIbJLzFTmLOL1WjL44=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=Xb5Bzc29pTOYc4VWdtLqQRl9xAbmj7a842VCsn48gOhz/URSOLuV5/8W5EfTq9FYI
	 7ZU+CjDjrxZGIv3yGQnZiflEgcjZpbHL8OWH/zCJ2VxcvHF05QitkkCqrLVg5u/DeY
	 0cCcD/46SUfhPK0Pz7Ygz39u6e9WZQifKj7bLBOY=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-XMAILINFO: NirymN0fup0HQQbkUdFgeW5FDv01dSBRzTrf7y+3ABgvWTGp0833AmEekZ4tdo
	 K4EI8cYRaDcqcLcQA/iD+P1egOTnYIBDC1k5NKRZOvSi5JIINHO12zz1qsZhr2M9w0KJfV5HpcA1T
	 SuaIfBNPX3cQNpvv+d/C8xnmP2XsK6YWqw1xWIABSUkI6XUKThP4Kdf0rA/PIV4Y/jl8V+aLXp6O6
	 qJ1413PMc+QYteRZnkRh3wv6jX0lqUumlsy6TxiEx1aqBLRcfWYBkGS6inrMphdgyNgexU6mpCDNH
	 8puTLo6/2zBQqGNfnvH9mgQFY1JjIkXrOKWBFMXG2psSdeb4uYGJ0HHAbQaMiAoh4AmBdT+HFRbyM
	 G37qvGO8YDqUx15Vls6F0XZrWkFdJWEK3L0Zmw42uXWmNYQVXjVxlMrpZq2PiK+FXbXJEog55Ip0j
	 i8lvPTn3yPucwQovdoOU3Kx2Q7EmMbq5KmYgPlQhHN8SFo/qa9964l+KGID2uuYp3CxLiUgbDtNkp
	 aYsmEKsNaVF8DvnC/zP0VrXS6dPFnnHPxAtcfQIwTMq2HXrmV8RTb3gMJQNWu92AKW+DfK7dmwWQn
	 Hm4K8cT882iiE+SLVJ8U/QpxRYn+JdNhiYdFl+r7BWQ3KPp/zX7Wsqt2gkH2rmv691DaC0YrPWm84
	 m4iuYGpbUDxA/zqnkubN+M4ai0AXuDdJppujCUquSN/pp4XqHLl6qXgQwTTpHoqiPPsZaFJEHOdQZ
	 s7Ve/PE5QhzgJZlbHqZQp+kqGlhqqhxwpa9wryLP0TaH3ZNP1FA9a4S1Ne1xdtFMSIrhULbX6IChp
	 BE2DPNvo+uuWlWMpgD7Mf3LfkyjQhU9Z2TmJcRwf2hlIkNE4CEpX6RgKxfS1XobArHqtEU8adLCyb
	 fwJtvtoiUB+FvndGbibv9jWwxxr8ZNBrW8mMhSYedrDbXOWFr04ixk44yzGkcuuQIYRfRPkvpn8/P
	 dLJCqoRkoKHDopVikkHWwqo5jaaHefePC/dZaLAkjFvux8Cm2SHG0FuwhVPoQ93WeowOUPPxhREvi
	 9CHdOaBSYPWTKSEnghF3RPxGRgA==
From: "=?utf-8?B?Q3VuaGFvIEx1?=" <1579567540@qq.com>
To: "=?utf-8?B?bmV0ZGV2LWJvdCtzYXNoaWtv?=" <netdev-bot+sashiko@kernel.org>
Cc: "=?utf-8?B?bWts?=" <mkl@pengutronix.de>, "=?utf-8?B?a2VybmVs?=" <kernel@pengutronix.de>, "=?utf-8?B?bWFpbGhvbA==?=" <mailhol@kernel.org>, "=?utf-8?B?aGVpa28=?=" <heiko@sntech.de>, "=?utf-8?B?c29ja2V0Y2Fu?=" <socketcan@hartkopp.net>, "=?utf-8?B?ZGF2ZW0=?=" <davem@davemloft.net>, "=?utf-8?B?ZWR1bWF6ZXQ=?=" <edumazet@kernel.org>, "=?utf-8?B?a3ViYQ==?=" <kuba@kernel.org>, "=?utf-8?B?cGFiZW5p?=" <pabeni@redhat.com>, "=?utf-8?B?aG9ybXM=?=" <horms@kernel.org>, "=?utf-8?B?Y29yYmV0?=" <corbet@lwn.net>, "=?utf-8?B?c2toYW4=?=" <skhan@linuxfoundation.org>, "=?utf-8?B?cmR1bmxhcA==?=" <rdunlap@infradead.org>, "=?utf-8?B?d2c=?=" <wg@grandegger.com>, "=?utf-8?B?bGludXgtY2Fu?=" <linux-can@vger.kernel.org>, "=?utf-8?B?bGludXgtYXJtLWtlcm5lbA==?=" <linux-arm-kernel@lists.infradead.org>, 
	"=?utf-8?B?bGludXgtcm9ja2NoaXA=?=" <linux-rockchip@lists.infradead.org>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>, "=?utf-8?B?bGludXgtZG9j?=" <linux-doc@vger.kernel.org>
Subject: Re: [PATCH RESEND net v10 05/10] can: rockchip_canfd: cancel bus-off restart before closing the device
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
Date: Fri, 18 Dec 2026 13:54:18 +0800
X-Priority: 3
Message-ID: <tencent_B76424808F2C05EC200AF8993581D01CCA0A@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261216-rockchip-canfd-restart-close-v10-5-5343c16241a2@qq.com>
	<179753141057.3144.3651399345083771000@kernel.org>
In-Reply-To: <179753141057.3144.3651399345083771000@kernel.org>
X-QQ-mid: xmsezb41-0t1797573258tzm9i1ve8

SGksCgo+IFtTZXZlcml0eTogSGlnaF0KPiBUaGlzIGlzIGEgcHJlLWV4aXN0aW5nIGlzc3Vl
IGFuZCB3YXMgbm90IGludHJvZHVjZWQgYnkgdGhpcyBwYXRjaC4gSXQKPiBzaG93ZWQgdXAg
d2hpbGUgbG9va2luZyBhdCB0aGUgcmVzdGFydCBwYXRoLiBDYW4gdGhlIGJ1cy1vZmYgcmVz
dGFydAo+IHJlLWluaXRpYWxpc2UgdGhlIHRpbWVzdGFtcCBkZWxheWVkX3dvcmsgd2hpbGUg
aXQgaXMgc3RpbGwgYXJtZWQ/CgpZZXMsIGF0IDA1LzEwIGEgcnVubmluZyB0aW1lc3RhbXAg
d29ya2VyIGNhbiByZWFybSBpdHNlbGYgYWZ0ZXIKY2FuY2VsX2RlbGF5ZWRfd29yaygpIHJl
dHVybnMuIEEgcmVzdGFydCBjYW4gdGhlbiByZWluaXRpYWxpemUgd29yawp0aGF0IGlzIHN0
aWxsIHBlbmRpbmcuCgowNy8xMCBtb3ZlcyBJTklUX0RFTEFZRURfV09SSygpIHRvIHByb2Jl
IGFuZCBkcmFpbnMgdGhlIHdvcmtlciBiZWZvcmUKcmVzdGFydCByZWluaXRpYWxpemVzIHRo
ZSB0aW1lY291bnRlci4gMDkvMTAgY2xlYXJzIHRpbWVzdGFtcF9hY3RpdmUKdW5kZXIgdGhl
IHNhbWUgbG9jayB0aGUgd29ya2VyIHRha2VzIHRvIHJlYWQgdGhlIGNvdW50ZXIuIEl0IHRo
ZW4KY2FsbHMgZGlzYWJsZV9kZWxheWVkX3dvcmsoKSB0byBwcmV2ZW50IHRoZSB3b3JrZXIg
ZnJvbSByZWFybWluZwppdHNlbGYgYWNyb3NzIGJ1cy1vZmYuCgpUaGF0IGNvdmVycyB0aGUg
cmVzdGFydCByYWNlIGluIHRoZSBmdWxsIHNlcmllcy4KCkJlc3QgcmVnYXJkcywKQ3VuaGFv
IEx1

