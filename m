Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932785;
	b=yCOTvnrUVUGFauT6JZfKSgiO60SCgX1XLdkCK8M+UKJtCRBsVfCm1tXAzskDotzrveoM
	 uqxERmp+BpZ0eQjhRtJiiXBtVERspuyMXPyjmjv/W92lVBO8wNaQnfaYeS3lnUTvIRwvX
	 PxfGnNRLi/TyEPvLmkw7EBvH4pkMp2h/9Wwg/Nt0xTskmidAkfgfxdyr9DY4n1z57KXtx
	 TC3/oVDhoXqtEDcP8cQkqOb/FWbeDSJZ9jjl06t9XYcj1bNwlcOsWnmMsYPeqDZO3u0PN
	 84v4QzzycnPgNfswB9QbatoKvEZ8O6+IwMaSjgP/6nnuyaUVpWG4BoLmkg+M6+h7QKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932785;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=Hl78tkob0N5FOJy5KUbnj6jXbllrGcBHzNAV5daQ9vc=;
	b=4GFZFAXihdg5y3GSMlKOY8hgsX3T/P2wxsWprfxDILRWDBLKxobw/FcNIF/pNUf8nWS7
	 GPOSo2C7EEdosBXJh6wvDXnaKXKjmqVpyqmG10O1Uqh3naJ3kx/D1oawNo5UT3ab71DQi
	 FWmMKbttuN6sEZkJR7jGHSamIbkQrN15WfoJJ1c+aTh9BDWSkrgBH8sSxj0qllgaURWFF
	 XWKG+6OYSnn4nyC+t6T6Iea1WpFq1BCrZc8yc5hShAj2GnIHVuWlDOfSgurePCP/5aE3t
	 ecPvUFHl7+CHdvIm5iufxTc/m3YLdr4RjZF69b7eCQ3JWDEsmKjAS7fh5Vn1XIEHATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F4q4marq;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8D5606A31C
	for <linux-can@vger.kernel.org>; Sun, 29 Nov 2026 06:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8D5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F4q4marq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=Hl78tkob0N5FOJy5KUbnj6jXbllrGcBHzNAV5daQ9vc=; b=F
	4q4marq10TpOXnd/1OOodoAwVy44u7nK7i2LSyW+x+lh3ZyiR6pBvu5DwpHUeAx/
	5KSxazZ/F1++mStG/gP06X8HFugtn+oSKfRJpXP+RklyvKtJrULMkB6evtuJGvJ3
	8Do27/SfHtxYW0eKpo4cn6ED70A8IvpB5ZRZr3kqUk=
Date: Sun, 29 Nov 2026 14:12:39 +0800 (CST)
From: "Haoxiang Li" <haoxiang_li2024@163.com>
To: "Vincent Mailhol" <mailhol@kernel.org>
Cc: mkl@pengutronix.de, linux-can@vger.kernel.org
Subject: Re: [PATCH] can: etas_es58x: fix devlink leak on probe failure
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <fe075533-2dc6-44c3-8226-491aedc21866@kernel.org>
References: <20261128135423.1298105-1-haoxiang_li2024@163.com>
 <fe075533-2dc6-44c3-8226-491aedc21866@kernel.org>
X-NTES-SC: AL_Qu2SB/WYvU8u7yGZbekfmUwSj+s8WsO0vf4i245fO5B+jAvp2z8ubG1kBln01NKAASqQsz6WUjJMwNtZQo58eJAkNHWS0oyK+L0xCdpSVSqKKQ==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <5aed7937.c5a.1a225ef2456.Coremail.haoxiang_li2024@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:fCgvCgDnz5dXwgtrN753AA--.2753W
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7Rdj0WsLwlf8AQAA3A
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpIFZpbmNlbnQsCgpBdCAyMDI2LTExLTI4IDIzOjEyOjA5LCAiVmluY2VudCBNYWlsaG9sIiA8
bWFpbGhvbEBrZXJuZWwub3JnPiB3cm90ZToKPgo+VGhlIGZpeCBsb29rcyBjb3JyZWN0LCBidXQg
d2l0aCB0aGlzLCB0aGUgaWYgYnJhbmNoIGxvb2tzIG5lYXJseQo+aWRlbnRpY2FsIHRvIGVzNTh4
X2Rpc2Nvbm5lY3QoKS4gQ291bGRuJ3QgdGhlIGNsZWFuLXVwIGxvZ2ljIGJlCj5mYWN0b3JpemVk
IGluIG9uZSBsb2NhdGlvbj8gRm9yIGV4YW1wbGUgYnkgbW92aW5nIHRob3NlIHRocmVlIGxpbmVz
Ogo+Cj4JZGV2bGlua191bnJlZ2lzdGVyKHByaXZfdG9fZGV2bGluayhlczU4eF9kZXYpKTsKPglk
ZXZsaW5rX2ZyZWUocHJpdl90b19kZXZsaW5rKGVzNTh4X2RldikpOwo+CXVzYl9zZXRfaW50ZmRh
dGEoaW50ZiwgTlVMTCk7Cj4KPmZyb20gZXM1OHhfZGlzY29ubmVjdCgpIHRvIGVzNTh4X2ZyZWVf
bmV0ZGV2cygpPwo+CgpUaGFua3MgZm9yIHRoZSBzdWdnZXN0aW9uISBJIGFncmVlIHRoYXQgd2Ug
Y2FuIHB1dCB0aGUgY2xlYW51cCBpbgpvbmUgcGxhY2UuCgogZXM1OHhfZnJlZV91cmJzKCkgaGF2
ZSB0byBydW4gYmVmb3JlIGRldmxpbmtfZnJlZSgpLCBhbmQgcHJlZmVyYWJseQogYWZ0ZXIgZGV2
bGlua191bnJlZ2lzdGVyKCkgdG8gcHJldmVudCBuZXcgZGV2bGluayBvcGVyYXRpb25zIGR1cmlu
ZwogdGVhcmRvd24uCgpIb3cgYWJvdXQgbW92aW5nIGVzNTh4X2ZyZWVfdXJicygpICBpbnRvIGVz
NTh4X2ZyZWVfbmV0ZGV2cygpIGVpdGhlcj8KCkJlc3QgcmVnYXJkcywKSGFveGlhbmcgTGk=
