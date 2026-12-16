Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443640;
	b=xBP90oANndK5xoMVl7ZQSsMtwY23gEhEykVdrixdrADztf1/OtgNSDHePpHBWOE37fyF
	 IWA9I5NblHzSwoxk7JXFV1SglhYqheLs5hI3gvNDckQi8cGy7qf9aFTFCw8oQZoAOPiFW
	 YZ4FK/z2rSN7HHUAGtCqjaqINgsvV1QAE6OphXUj0WYB8WLc9hfhFhBhihFc2R19HP3mE
	 CH8Q8edUOl9C/veVVUXlWXWbgW0Fd18A0oy+E6DXx/Bnm/pnajTFbg2Tx8PB/X/1DN5uF
	 y9XFPrccmZsOsMH31r+8xxEWH1VMm03rLihUNIJW0UItoA9Ho4wjB4zOER4WOVWACew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=d8GdWY0m5hssNyfbMlqaUia66C/tS67JOsdflXz+Blg=;
	b=VD1rQAGbcH46ocdOKFAOiy+JYO3vpwP740qTA8Y8B+FP+DNPh0t2yOGtl786jJ79Z746
	 PiyB6VudOnrMVKronRGVMlxS1Bsv9wSSi1KXCujx+1xMKI5ClCOZ8W0zrA3P4/60GEq4x
	 n2b1B2mKx11Vjvv86y3N/eKXPKIpk3btXzon7UbEMCDcuu+Zxb9hanTgacWUontYPkcXu
	 Ak1vM0m8g30/ao1gBvamNOYNBBOvrIvfVaXAQze0cavW5fqkCq04mRQvQW8+AoQMV9psz
	 hp0Ly4h292EejhQGC5DhBDpi3biJrZzFci0jxhWUwvFPmXZh31B+I+VkvVEZNUMCHfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z6dl48rv;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4127606A32E
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 17:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4127606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z6dl48rv
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f81059so1937096c88.1
        for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 09:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443639; x=1798048439; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d8GdWY0m5hssNyfbMlqaUia66C/tS67JOsdflXz+Blg=;
        b=Z6dl48rvAJ0lBKo/f0nWSiR1HZnKnY7zKLoHWFpGC7yj54flVv42VM7K5F/dVqFbaM
         ZjUctcK4m4/AXh+10HsUxgDtuqy5GmbRe6HjlkJ3nMdFrMjbjqnEB8BhVFD5HNBtntIr
         xPDl0c/QyXGY9Y2MUsHWsgG2c9rXspFUSzKcqh+FC9gHqfT3iAU4UeU4MQDUL3eD22+e
         eZjN5KAkVE7eDCK3Pl+FquBp86oAeIBn8lMqc7Gs7NjUtnGyn2PIVVTd7QiAk8nIdFjj
         dU9fZcdcvnNwRZ3+C74rmoqGx2qLIioWWwnPQ8oRL9cdpWqDf6Wn2pg12TgovmwVE/Ux
         hXZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443639; x=1798048439;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d8GdWY0m5hssNyfbMlqaUia66C/tS67JOsdflXz+Blg=;
        b=V6tq/RrfjtnywExsSwIWGGAT3+NzCQC0v3d/9WYdcKORyAW8qcMp3aeTBm/TQ9ynAh
         RyHoWAQPFROalEu+ANqIhrYkjY1nPLjTZhXBNG/p6kssUxOFvl0Fa1BicKc9ipRz8qTL
         BDdKT7eUvsdKY6vd+A454R3wWYQm/koxL+vHwpefFKFubXIacf/4wI5NmRvGUwQeAMW/
         3xKIOe3RgiLHrGTflLrjVfZT5bCO4muig03H5mZGMfWtMauKipJX9pyZmMRZWUzFjQxF
         xxpm899iawhU8kc2MsWgMgNby+nBpGOYdtNVgKCKNgfOK9CQ92kR81eo22Cwf6WPF7Xk
         pK9g==
X-Forwarded-Encrypted: i=1; AL+hErGCd7SHzkxvd0mhiZLHk9tAvHAWt/gEyKcq7Goc2bfzeoTWT4fIlSYbbpgzcq1zj9daDA5O+BEsyH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG0dww2xsTU0qVrjmIUANL/RSSzZd3nHBi6Jc7jhP8ZVVvHh+6
	6y6je/iZoOP2e6gCAZcjMohUiag72mxE45kSZlGoQeiAea7FkCGl92eKkY6Hx+/y2GUkQ7UNjSA
	bXw==
X-Received: from dyfi11.prod.google.com ([2002:a05:7300:238b:b0:38a:1dc9:156b])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2201:b0:38a:4b1b:1b3
 with SMTP id 5a478bee46e88-38a542fb013mr5353471eec.20.1797443638437; Wed, 16
 Dec 2026 09:53:58 -0800 (PST)
Date: Wed, 16 Dec 2026 17:53:56 +0000
In-Reply-To: <179742626857.3133.14554490153873412559@kernel.org>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179742626857.3133.14554490153873412559@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216175356.96733-1-elkin@google.com>
Subject: Re: [PATCH] can: virtio: clear vqs[] on error in virtio_can_find_vqs()
From: Elkin Cruz <elkin@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Vincent Mailhol <mailhol@kernel.org>, virtualization@lists.linux.dev, 
	linux-can@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, llvm@lists.linux.dev, 
	irogers@google.com, linux-kernel@vger.kernel.org, kuba@kernel.org, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-12-16, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] This patch stops the crash but leaves the device un-reset on
>   unbind after a failed resume.

Good catch Sashiko+Claude.

Sending a v2.

Thanks,
Elkin

pw-bot: cr
