Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.166
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798114602;
	b=yRf1BhWaPYdFM81DJq05Pu+Al8aM2Fky/y2O0z9HrP1VISpPG8Zc1aasRwNarH8JYtQI
	 UVEnQDl6F9xEsYojoarmG6QXH19KXt+e+LEZVL4u7QfTrHy3B03qs4ZXWFpTb9PniWfhd
	 SVD/kBTdzjmvnzS6Q25zZouLikuhVj6SQ2lQlCpCLPeWN+Fa1VyWEHKxIumqedKLw1VK3
	 LZvyBtD5R1T3T3M0cBA4cB3iVRzoQDHByrGYZ5NEBbEHzDP+6k/Iyg6GbRTfCPVNAHQzE
	 kytHaau4Vig5OxxAdVk3nsQvNKE8ODOwHSsxi8fKA2Zml8CIoiwGEGKQX3FXnPuWuww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114602;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Transfer-Encoding;
	bh=tp63oRMiiodL0Zr9+LGr+kJhJqSaUJ5X6xCiDzDQAow=;
	b=BtH0Z7PJxQ9k6RbhL2WOUr/NegwddHOe8OXRBto9DyVJKEb92AsHOfxiIT7Au3dC7pes
	 gdWa1W6CdQqmo5Krv9Bmx3z3+i2Al13x0a055GACZMbYG51OWP/aQXcEosLZTZvlYNmu7
	 t0HVwZTr5NJJd4A6f8YfzO/EVoSRSxrpQ1ujd2bwRsQIbO2/SUTTD/IHmcElcQ0TLoUg4
	 xLB8NhyLMLiMBvbn5kJ+4TjCZiEmnx4Gsm7W5FLaYR6Y+3/P/NrdB6n4zHesGFWKGorRt
	 WWL8LkVgTs4GyN331TmoG+EsaDPL9hx9PBa/58ZCrjvu5XfgUip6gNrsLBBveODWjoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=er8m3ncX;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lXo0o778;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.166
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FFA606A31A;
	Thu, 24 Dec 2026 12:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=er8m3ncX;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lXo0o778
ARC-Seal: i=1; a=rsa-sha256; t=1798114592; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=EkTZeR3J+267XkVXguUOzqOYOcN/qb/sSV3wWnZou1ReiYIv+3GUj1tC4kFioUpgwy
    IArDuivj3wKD3tWw/TjWf5ACDAvyPpbSHVT0vqOY3V08GPr4ntUU+AW5hBlmRyr5Ab0t
    yymA9Sev1716JjzHwuw5Pk4F31YnC9i364mnNyGLFxIjZOjoi0/VgldIxVu4mvietJGl
    ldms1B1G5Q8UVOvBhjPKztYWzDEZ+/mPMQ9MFbOMJQDTPl6glOJF3qbfVtrL6CSJqc4l
    nGN4/J0YF7HlubAxmKIDUdvfHyE5zQRWez0vqykMFKAcRloeX+jx3CBmqCW0FqtgInRX
    W/hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798114592;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=tp63oRMiiodL0Zr9+LGr+kJhJqSaUJ5X6xCiDzDQAow=;
    b=nBDj5zBLHDaOCQMlaFxYglQRtb0SRvgVZIf8JEPqmIKIVtYZ9foM7mCAOQxXSyIQD+
    nm403OzEzLnB0vJK80/7N57VszEiclW2XM8mjjm2kxWWrLfiANJtQEtDEEFd38UXt64v
    /HCZlHe6Mrc59r2p+iJyxM8WM9V3e47kplEdLDLrHy9dqrCLZcG3YwgBkYJOLp0abXr2
    7azywmPcxZBfXtB3f8QejFEgIKKfdDJZ+OjRelsZhPuhSwPVir47AUw+uYWUWQmYnh1S
    b72XpKJUtKUkk1sppdGlgOEx9om7BU9YzOyxHbQhfBdzvoj6EBmvTXkMhPLvr8W5Z3VB
    DTYw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798114592;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=tp63oRMiiodL0Zr9+LGr+kJhJqSaUJ5X6xCiDzDQAow=;
    b=er8m3ncX51jAgvEQCMyZZUdQb/73C9RuLoUCdkbl8PFG+Fmx8TssGRycfxIjSO0hIR
    mSRSAelnMJSRQQTBCAswR8suAVAtq3WAaywca9P+8XUECHM30fg8SB82jbY3Pm7ylvY3
    IU7Dw5yxegcKbc4xdxgCU3Kwc3UGM2WA2A+yMOPU/W5eTBnu/YVDBfLQzV5TVJr9Z7Li
    BjK9htwAz1LuPN5HYvElscSjHNJSuNNRYW2LFV3ylTo0kT6t4xcQDYgWg8FNDO4/rM6a
    MkNTbZZf56d2uj/7KF/GIk+Q5dx/XUnL6vhCDF8OnLUwwXytnTbTAol/KI3IQXuTYge2
    bqyg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798114592;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=tp63oRMiiodL0Zr9+LGr+kJhJqSaUJ5X6xCiDzDQAow=;
    b=lXo0o778AB6gNFSyQhsybR+nRMTAqY/FBHHX6gSuCzn4Abxan5Ba+Y9TEI6xehgAnv
    ALqZHAXAaGoLszVQrGCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id K2124d2BOCGWBHV
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 24 Dec 2026 13:16:32 +0100 (CET)
Content-Type: multipart/mixed; boundary="------------xeE3Cgixvmr8xKPIwS4zAVCi"
Message-ID: <c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net>
Date: Thu, 24 Dec 2026 13:16:26 +0100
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
Subject: Re: [PATCH can 0/2] can: vxcan: fix can-gw routing across network
 namespaces
To: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
 Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
 Luca Niederhauser <luca.niederhauser@joluna.ch>,
 linux-kernel@vger.kernel.org, linux-can@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch>
Content-Transfer-Encoding: 7bit

This is a multi-part message in MIME format.
--------------xeE3Cgixvmr8xKPIwS4zAVCi
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Benjamin,

On 23.12.26 19:26, Benjamin Aregger (HESS AG) wrote:

> This is my first kernel submission, and it is AI assisted (details at
> the end), so please tell me what I got wrong in the process. I found
> the problem at work at HESS AG (Bellach, Switzerland).
> 
> The setup: a host has a CAN interface. Each container gets one end of a
> vxcan pair in its network namespace. can-gw jobs on the host route the
> frames between the CAN interface and the host end of each pair.

thanks for tracking this down and for the detailed analysis and selftest!
The can_iif fix makes sense to me. Some comments for v2:

1. Hop counter within the same namespace

To answer your question from the cover letter: yes, the hop counter should
only be reset when the namespace changes. vxcan is intended to connect two
different namespaces, and the reset was meant to provide a clean start in
each namespace (see the Kconfig text). But nothing prevents having both ends
in the same namespace, and then the unconditional reset defeats the max_hops
protection, as your bus0 -> enda, endb -> enda example shows.

Please move the hop counter reset into your new if statement. The 
can_skb_uid
reset can stay unconditional, as it is not related to the loop protection.

This patch (against mainline, replacing your patch 1) works for me and also
addresses the Sashiko review regarding the lockless accesses to the peer's
network namespace and ifindex, by using dev_net_rcu() and READ_ONCE():

diff --git a/drivers/net/can/vxcan.c b/drivers/net/can/vxcan.c
index 51148a81d1d9..8475e283061a 100644
--- a/drivers/net/can/vxcan.c
+++ b/drivers/net/can/vxcan.c
@@ -75,15 +75,21 @@ static netdev_tx_t vxcan_xmit(struct sk_buff *oskb, 
struct net_device *dev)
  	if (!csx) {
  		kfree_skb(skb);
  		goto out_unlock;
  	}

-	/* reset CAN GW hop counter */
-	csx->can_gw_hops = 0;
-	/* start with new CAN skb UID in the other namespace */
+	/* start with a new CAN skb UID for the peer */
  	csx->can_skb_uid = 0;

+	/* reset the hop counter and update the incoming interface only
+	 * when crossing network namespace boundaries
+	 */
+	if (!net_eq(dev_net_rcu(dev), dev_net_rcu(peer))) {
+		csx->can_gw_hops = 0;
+		csx->can_iif = READ_ONCE(peer->ifindex);
+	}
+
  	skb->pkt_type   = PACKET_BROADCAST;
  	skb->dev        = peer;
  	skb->ip_summed  = CHECKSUM_UNNECESSARY;

  	len = can_skb_get_data_len(skb);

I tested it with the attached vxcan-gw-test.sh, which was created with
Claude Opus 5.6. Results on a 7.4 kernel with max_hops=2:

                                       expected  unpatched  can_iif only 
  above
   forward, same ifindex                     10          0            10 
     10
   forward, different ifindex                10         10            10 
     10
   no return to sender: forwarded            10         10            10 
     10
   no return to sender: returned              0         10             0 
      0
   fresh hop counter in other netns          10         10            10 
     10
   hop limit in same netns (1 frame)          1     738767        710475 
      1

The 'can_iif only' column still has the unconditional hop counter reset, so
it is functionally the same as your v1. It fixes both cross-namespace
problems, but a single frame still loops when both ends are in the same
namespace. The large numbers are from about half a second, then the script
sets the vxcan pair down.

2. Commit message

Please mention that hops are now counted across a vxcan pair when both ends
are in the same namespace. The sentence about every crossing resetting the
hop counter needs an update, too.

Please also move the QEMU details and the list of tested versions below the
'---' line. The backport hint for <= 6.19, the comment in the stable tag and
a short AI tool note can stay in the commit message.

3. Sashiko review

The remaining race reported for patch 1 looks harmless to me from reading
the code: the peer is closed before its namespace and ifindex are changed,
and netif_rx() drops frames for a device that is not running. The
synchronize_net() calls before and after the change make sure that no
vxcan_xmit() with inconsistent values is still active when the peer is
brought up again. So there is no need for an additional IFF_UP check.

For patch 2 please have a look at the remarks, especially the late
'trap cleanup EXIT'.

4. Selftest

The selftest is very welcome! If you like, you can also add a test for the
hop limit with both vxcan ends in the same namespace. The endb -> enda job
should handle exactly max_hops - 1 frames per frame sent on bus0. As the
frame loops forever on an unfixed kernel, the test has to stop the loop
afterwards. See test_same_ns_loop() in the attached script for an example.

Best regards,
Oliver

> 
> can-gw refuses to send a frame "back to the incoming interface". For
> that it compares the interface index stored in the frame with the index
> of the job's destination. vxcan hands a frame to its peer in another
> namespace without touching that index, so an index of one namespace is
> compared with an index of another:
> 
>   - Equal by chance: when the container's interface has the same index
>     as the host's CAN interface, every frame the container sends is
>     dropped, and no counter of the job shows it.
>   - Not equal when it should be: the job from the CAN interface to the
>     pair does not recognise a frame that came from that pair. With echo
>     on the job towards the bus and can-gw loaded with max_hops of 2 or
>     more, every container receives its own frames back.
> 
> Every kernel with vxcan has this, since v4.12.
> 
> Patch 1 sets the stored index to the peer's when a frame enters another
> namespace. Its description has the reproducer, how the problem was
> found and how the fix was tested. Kernels up to 6.19 need a variant of
> it (skb_copy() in place of skb_clone()). I will send that one for the
> stable lines when this patch fails to apply there.
> 
> Patch 2 adds a selftest that fails without patch 1. No selftest sends
> frames over a vxcan pair yet; the thread "Advancing the testing for the
> CAN subsystem" [1] named vcan, vxcan and the cangw netlink interface as
> areas to cover. I found no earlier report of this problem in the
> linux-can archive.
> 
> Oliver, one question on the same-namespace case. Patch 1 does nothing
> when both ends of a pair are in one namespace, because the index is
> valid there. In that case I noticed a loop that exists with and without
> these patches: with one job bus0 -> enda and one job endb -> enda, where
> enda and endb are the two ends of one pair, a single frame circulates
> forever, because vxcan resets the hop counter on every crossing. Should
> the hop counter also be reset only when the namespace changes? I can
> send that as a follow-up.
> 
> All tests ran on my workstation in QEMU/KVM. The fix has not run in the
> original setup with real CAN interfaces yet.
> 
> Checks:
> 
>   - vxcan.o builds without a warning with W=1 under allmodconfig and
>     allyesconfig, and with sparse.
>   - checkpatch --strict reports a Reported-by without a link on patch 1
>     (the report is not public) and asks whether MAINTAINERS needs an
>     update for the new files of patch 2 (the CAN entry already covers
>     the directory).
> 
> About the AI assistance: the problem was found by people. I first ran
> into the missing frames about a month ago. Now a colleague saw them
> again on a running system, and together we narrowed it down to the
> interface indexes. From there I used Claude Code (models Claude Fable
> 5.2 and Claude Opus 5.6) as a tool: to trace the code path, and to
> write the reproducer, the fix, the selftest and these texts under my
> direction. I reviewed the fix and the test results, I understand the
> change and I take responsibility for it.
> 
> [1] https://lore.kernel.org/linux-can/0feda774-853b-42c3-8bae-5d84f7881171@redhat.com/
> 
> Benjamin Aregger (HESS AG) (2):
>    can: vxcan: vxcan_xmit(): set the incoming interface to the peer
>    selftests: can: add a test for vxcan with can-gw across namespaces
> 
>   drivers/net/can/vxcan.c                       |   6 +
>   tools/testing/selftests/net/can/.gitignore    |   1 +
>   tools/testing/selftests/net/can/Makefile      |   1 +
>   tools/testing/selftests/net/can/config        |   2 +
>   .../testing/selftests/net/can/test_vxcan_gw.c | 284 ++++++++++++++++++
>   .../selftests/net/can/test_vxcan_gw.sh        | 202 +++++++++++++
>   6 files changed, 496 insertions(+)
>   create mode 100644 tools/testing/selftests/net/can/test_vxcan_gw.c
>   create mode 100755 tools/testing/selftests/net/can/test_vxcan_gw.sh
> 
> 
> base-commit: c7e9456f54e0ca943a63b627386add955565b9fb

--------------xeE3Cgixvmr8xKPIwS4zAVCi
Content-Type: application/x-shellscript; name="vxcan-gw-test.sh"
Content-Disposition: attachment; filename="vxcan-gw-test.sh"
Content-Transfer-Encoding: base64

IyEvYmluL2Jhc2gKIyBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjogR1BMLTIuMAojCiMgQ2hl
Y2sgdnhjYW4gdG9nZXRoZXIgd2l0aCBjYW4tZ3cgYmVmb3JlL2FmdGVyIHRoZSB2eGNhbl94
bWl0KCkgZml4OgojICAtIGNhbl9paWYgaXMgc2V0IHRvIHRoZSBwZWVyIHdoZW4gYSBmcmFt
ZSBlbnRlcnMgYW5vdGhlciBuYW1lc3BhY2UKIyAgLSB0aGUgaG9wIGNvdW50ZXIgaXMgb25s
eSByZXNldCB3aGVuIHRoZSBuYW1lc3BhY2UgY2hhbmdlcwojCiMgUnVuIGFzIHJvb3Qgb24g
Ym90aCBrZXJuZWxzLiBOZWVkcyBpcCwgY2FuZ3cgYW5kIGNhbnNlbmQuCiMgQWxsIGludGVy
ZmFjZXMgYW5kIGpvYnMgbGl2ZSBpbiB0d28gdGVtcG9yYXJ5IG5ldHdvcmsgbmFtZXNwYWNl
cy4KIwojIFRoZSBleHBlY3RlZCByZXN1bHRzIGRlcGVuZCBvbiBtYXhfaG9wcyBvZiBjYW4t
Z3cuIFVzZSBtYXhfaG9wcz0yIHRvIHJ1bgojIGFsbCB0ZXN0czsgdGhlIHNjcmlwdCBsb2Fk
cyBjYW4tZ3cgdGhhdCB3YXkgd2hlbiBpdCBpcyBub3QgbG9hZGVkIHlldC4KCkdXPXZ4Z3ct
JCQKQk9YPXZ4Ym94LSQkCklEWD0xMDAKRlJBTUVTPTEwClBBUkFNPS9zeXMvbW9kdWxlL2Nh
bl9ndy9wYXJhbWV0ZXJzL21heF9ob3BzCkxPQURFRD0wCkZBSUxFRD0wCgpkaWUoKSAgeyBl
Y2hvICJFUlJPUjogJCoiID4mMjsgZXhpdCAyOyB9CnNraXAoKSB7IGVjaG8gIlNLSVAgICQx
ICgkMikiOyB9CgojIHJlc3VsdCBOQU1FIEVYUEVDVEVEIEFDVFVBTApyZXN1bHQoKQp7Cglp
ZiBbICIkMiIgPSAiJDMiIF07IHRoZW4KCQllY2hvICJQQVNTICAkMSAoZ290ICQzKSIKCWVs
c2UKCQllY2hvICJGQUlMICAkMSAoZXhwZWN0ZWQgJDIsIGdvdCAkMykiCgkJRkFJTEVEPSQo
KEZBSUxFRCArIDEpKQoJZmkKfQoKZGVsX25zKCkKewoJaXAgbmV0bnMgZGVsICIkR1ciIDI+
L2Rldi9udWxsCglpcCBuZXRucyBkZWwgIiRCT1giIDI+L2Rldi9udWxsCn0KCmNsZWFudXAo
KQp7CglkZWxfbnMKCVsgIiRMT0FERUQiID0gMSBdICYmIG1vZHByb2JlIC1yIGNhbi1ndwp9
CgpuZXdfbnMoKQp7CglkZWxfbnMKCWlwIG5ldG5zIGFkZCAiJEdXIiAmJiBpcCBuZXRucyBh
ZGQgIiRCT1giIHx8IGRpZSAiY2Fubm90IGNyZWF0ZSBuZXRucyIKfQoKIyBhZGRfdmNhbiBO
UyBOQU1FIFtpcCBsaW5rIG9wdGlvbnNdCmFkZF92Y2FuKCkKewoJbG9jYWwgbnM9JDEgbmFt
ZT0kMgoJc2hpZnQgMgoJaXAgLW4gIiRucyIgbGluayBhZGQgbmFtZSAiJG5hbWUiICIkQCIg
dHlwZSB2Y2FuICYmCgkJaXAgLW4gIiRucyIgbGluayBzZXQgIiRuYW1lIiB1cCB8fCBkaWUg
ImNhbm5vdCBjcmVhdGUgJG5hbWUiCn0KCiMgYWRkX3BhaXIgTlMxIE5BTUUxIElOREVYMSBO
UzIgTkFNRTIKYWRkX3BhaXIoKQp7CglpcCAtbiAiJDEiIGxpbmsgYWRkIG5hbWUgIiQyIiBp
bmRleCAiJDMiIHR5cGUgdnhjYW4gXAoJCXBlZXIgbmFtZSAiJDUiIG5ldG5zICIkNCIgJiYK
CQlpcCAtbiAiJDEiIGxpbmsgc2V0ICIkMiIgdXAgJiYKCQlpcCAtbiAiJDQiIGxpbmsgc2V0
ICIkNSIgdXAgfHwgZGllICJjYW5ub3QgY3JlYXRlIHZ4Y2FuIHBhaXIiCn0KCiMgam9iIE5T
IFNSQyBEU1QgW2Nhbmd3IG9wdGlvbnNdCmpvYigpCnsKCWxvY2FsIG5zPSQxIHNyYz0kMiBk
c3Q9JDMKCXNoaWZ0IDMKCWlwIG5ldG5zIGV4ZWMgIiRucyIgY2FuZ3cgLUEgLXMgIiRzcmMi
IC1kICIkZHN0IiAiJEAiIHx8CgkJZGllICJjYW5ub3QgYWRkIGpvYiAkc3JjIC0+ICRkc3Qi
Cn0KCiMgaGFuZGxlZCBOUyBTUkMgRFNUOiBwcmludCB0aGUgaGFuZGxlZCBjb3VudGVyIG9m
IGEgam9iCmhhbmRsZWQoKQp7CglpcCBuZXRucyBleGVjICIkMSIgY2FuZ3cgLUwgMj4vZGV2
L251bGwgfAoJCWF3ayAtdiBzPSIkMiIgLXYgZD0iJDMiICckNCA9PSBzICYmICQ2ID09IGQg
ewoJCQlmb3IgKGkgPSA3OyBpIDw9IE5GOyBpKyspCgkJCQlpZiAoJGkgPT0gImhhbmRsZWQi
KSBwcmludCAkKGkgLSAxKSB9Jwp9CgojIHNlbmQgTlMgSUYgQ09VTlQsIHRoZW4gZ2l2ZSB0
aGUgZnJhbWVzIHRpbWUgdG8gcGFzcyBhbGwgam9icwpzZW5kKCkKewoJbG9jYWwgaQoJZm9y
ICgoaSA9IDA7IGkgPCAkMzsgaSsrKSk7IGRvCgkJaXAgbmV0bnMgZXhlYyAiJDEiIGNhbnNl
bmQgIiQyIiAiMTIzIyQocHJpbnRmICUwMlggIiRpIikiIHx8CgkJCWRpZSAiY2Fuc2VuZCBv
biAkMiBmYWlsZWQiCglkb25lCglzbGVlcCAwLjUKfQoKaWZpbmRleCgpIHsgaXAgLW4gIiQx
IiAtbyBsaW5rIHNob3cgZGV2ICIkMiIgfCBjdXQgLWQ6IC1mMTsgfQoKIyBib3g6Y2FuMCA9
PiBndzpwYWlyMCAtPiBndzpidXMwLCBPRkZTRVQgaXMgYWRkZWQgdG8gdGhlIGluZGV4IG9m
IGNhbjAKdGVzdF9mb3J3YXJkKCkKewoJbG9jYWwgbmFtZT0kMSBvZmZzZXQ9JDIKCgluZXdf
bnMKCWFkZF92Y2FuICIkR1ciIGJ1czAgaW5kZXggIiRJRFgiCglhZGRfcGFpciAiJEJPWCIg
Y2FuMCAkKChJRFggKyBvZmZzZXQpKSAiJEdXIiBwYWlyMAoJZWNobyAiICAgICAgaWZpbmRl
eDogYnVzMD0kKGlmaW5kZXggIiRHVyIgYnVzMCkiIFwKCSAgICAgImNhbjA9JChpZmluZGV4
ICIkQk9YIiBjYW4wKSIKCWpvYiAiJEdXIiBwYWlyMCBidXMwCglzZW5kICIkQk9YIiBjYW4w
ICIkRlJBTUVTIgoJcmVzdWx0ICIkbmFtZSIgIiRGUkFNRVMiICIkKGhhbmRsZWQgIiRHVyIg
cGFpcjAgYnVzMCkiCn0KCiMgYm94OmNhbjAgPT4gZ3c6cGFpcjAgLT4gZ3c6YnVzMCAoZWNo
bykgLT4gbXVzdCBub3QgZ28gYmFjayB0byBwYWlyMAp0ZXN0X3JldHVybigpCnsKCWxvY2Fs
IG5hbWU9Im5vIHJldHVybiB0byBzZW5kZXIiCgoJaWYgWyAiJEhPUFMiIC1sdCAyIF07IHRo
ZW4KCQlza2lwICIkbmFtZSIgIm5lZWRzIG1heF9ob3BzID49IDIiCgkJcmV0dXJuCglmaQoJ
bmV3X25zCglhZGRfdmNhbiAiJEdXIiBidXMwIGluZGV4ICIkSURYIgoJYWRkX3BhaXIgIiRC
T1giIGNhbjAgJCgoSURYICsgNTApKSAiJEdXIiBwYWlyMAoJam9iICIkR1ciIHBhaXIwIGJ1
czAgLWUKCWpvYiAiJEdXIiBidXMwIHBhaXIwCglzZW5kICIkQk9YIiBjYW4wICIkRlJBTUVT
IgoJcmVzdWx0ICIkbmFtZTogZm9yd2FyZGVkIHRvIHRoZSBidXMiICIkRlJBTUVTIiBcCgkJ
IiQoaGFuZGxlZCAiJEdXIiBwYWlyMCBidXMwKSIKCXJlc3VsdCAiJG5hbWU6IHJldHVybmVk
IGZyYW1lcyIgMCAiJChoYW5kbGVkICIkR1ciIGJ1czAgcGFpcjApIgp9CgojIFVzZSB1cCBh
bGwgaG9wcyBpbiBndywgdGhlIGpvYiBpbiBib3ggb25seSB3b3JrcyB3aXRoIGEgZnJlc2gg
aG9wIGNvdW50ZXIKdGVzdF9jcm9zc19uc19ob3BzKCkKewoJbG9jYWwgaSBzcmM9djAgZHN0
CgoJbmV3X25zCglhZGRfcGFpciAiJEJPWCIgY2FuMCAkKChJRFggKyA1MCkpICIkR1ciIHBh
aXIwCglhZGRfdmNhbiAiJEJPWCIgYnVzMQoJYWRkX3ZjYW4gIiRHVyIgdjAKCWZvciAoKGkg
PSAxOyBpIDwgSE9QUzsgaSsrKSk7IGRvCgkJZHN0PXYkaQoJCWFkZF92Y2FuICIkR1ciICIk
ZHN0IgoJCWpvYiAiJEdXIiAiJHNyYyIgIiRkc3QiIC1lCgkJc3JjPSRkc3QKCWRvbmUKCWpv
YiAiJEdXIiAiJHNyYyIgcGFpcjAKCWpvYiAiJEJPWCIgY2FuMCBidXMxCglzZW5kICIkR1ci
IHYwICIkRlJBTUVTIgoJcmVzdWx0ICJmcmVzaCBob3AgY291bnRlciBpbiBvdGhlciBuZXRu
cyIgIiRGUkFNRVMiIFwKCQkiJChoYW5kbGVkICIkQk9YIiBjYW4wIGJ1czEpIgp9CgojIGJ1
czAgLT4gZW5kYSA9PiBlbmRiIC0+IGVuZGEgPT4gZW5kYiAuLi4gaW4gb25lIG5hbWVzcGFj
ZS4gQSBzaW5nbGUgZnJhbWUKIyBsb29wcyBmb3JldmVyIHdpdGhvdXQgdGhlIGZpeCwgc28g
c3RvcCBpdCBieSBzZXR0aW5nIHRoZSBwYWlyIGRvd24uCnRlc3Rfc2FtZV9uc19sb29wKCkK
ewoJbmV3X25zCglhZGRfdmNhbiAiJEdXIiBidXMwCglhZGRfcGFpciAiJEdXIiBlbmRhICIk
SURYIiAiJEdXIiBlbmRiCglqb2IgIiRHVyIgYnVzMCBlbmRhCglqb2IgIiRHVyIgZW5kYiBl
bmRhCglzZW5kICIkR1ciIGJ1czAgMQoJaXAgLW4gIiRHVyIgbGluayBzZXQgZW5kYSBkb3du
CglpcCAtbiAiJEdXIiBsaW5rIHNldCBlbmRiIGRvd24KCXJlc3VsdCAiaG9wIGxpbWl0IGlu
IHNhbWUgbmV0bnMgKDEgZnJhbWUpIiAkKChIT1BTIC0gMSkpIFwKCQkiJChoYW5kbGVkICIk
R1ciIGVuZGIgZW5kYSkiCn0KClsgIiQoaWQgLXUpIiA9IDAgXSB8fCBkaWUgInBsZWFzZSBy
dW4gYXMgcm9vdCIKZm9yIHRvb2wgaW4gaXAgY2FuZ3cgY2Fuc2VuZCBhd2s7IGRvCgljb21t
YW5kIC12ICIkdG9vbCIgPi9kZXYvbnVsbCB8fCBkaWUgIiR0b29sIG5vdCBmb3VuZCIKZG9u
ZQoKdHJhcCBjbGVhbnVwIEVYSVQKdHJhcCAnZXhpdCAxMzAnIElOVCBURVJNCgptb2Rwcm9i
ZSAtcSB2Y2FuCm1vZHByb2JlIC1xIHZ4Y2FuCm1vZHByb2JlIC1xIGNhbi1yYXcKaWYgWyAh
IC1kIC9zeXMvbW9kdWxlL2Nhbl9ndyBdOyB0aGVuCgltb2Rwcm9iZSBjYW4tZ3cgbWF4X2hv
cHM9MiAmJiBMT0FERUQ9MQpmaQpbIC1yICIkUEFSQU0iIF0gfHwgZGllICJjYW4tZ3cgaXMg
bm90IGF2YWlsYWJsZSIKSE9QUz0kKGNhdCAiJFBBUkFNIikKCmVjaG8gImtlcm5lbCAkKHVu
YW1lIC1yKSwgY2FuLWd3IG1heF9ob3BzPSRIT1BTIgppZiBbICIkSE9QUyIgLWx0IDIgXTsg
dGhlbgoJZWNobyAiRm9yIGFsbCB0ZXN0czogbW9kcHJvYmUgLXIgY2FuLWd3ICh0aGlzIHJl
bW92ZXMgYWxsIGd3IGpvYnMhKSIgXAoJICAgICAiYW5kIHJ1biBhZ2FpbiIKZmkKZWNobwoK
dGVzdF9mb3J3YXJkICJmb3J3YXJkLCBzYW1lIGlmaW5kZXgiIDAKdGVzdF9mb3J3YXJkICJm
b3J3YXJkLCBkaWZmZXJlbnQgaWZpbmRleCIgNTAKdGVzdF9yZXR1cm4KdGVzdF9jcm9zc19u
c19ob3BzCnRlc3Rfc2FtZV9uc19sb29wCgplY2hvCmlmIFsgIiRGQUlMRUQiID0gMCBdOyB0
aGVuCgllY2hvICJhbGwgZXhlY3V0ZWQgdGVzdHMgcGFzc2VkIgoJZXhpdCAwCmZpCmVjaG8g
IiRGQUlMRUQgY2hlY2socykgZmFpbGVkIgpleGl0IDEK

--------------xeE3Cgixvmr8xKPIwS4zAVCi--
