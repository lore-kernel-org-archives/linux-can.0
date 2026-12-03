Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796302231;
	b=TaJfWWE9i0sI9K6MdH+1Q0IV7gPNcmiKaFv5NBQSci8hMKhniSNL/WfHknGEiPtCJoep
	 O17iT8mtrTnb+ZuDWj+IVMpgdOIW4JkK/v+vE7/qsum9wUnW6WX4JS/d9Pn5bhvDBtlyS
	 e/CbYt9bu8l5fafQOcFum8H0M4jUO0n1R40e8264Aq0woDVuaE+VkrNdYSqe4xlsr2hKB
	 mi66M/ZnP40h8Y/Lccf+q4LlDbnzLxT3pHXo9/KyB4At4mi+UtQxJDZl/Jl/syFv/qa+1
	 EBWr0wUZVang02FhyDiJHhIbf0kd/ykPpA4as0GbsILHl0vZiVKVb22ZLpM+o0jp1aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302231;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7vFDJgGiAMURbOfVdW8IAlTX0DKR6kjKywVS99mNqBE=;
	b=q+O3Kv0Hz4dNsAV5yWeSoSP0otBZWX43Oa5CFCogLJnmcCPD5Flgek4ZbaANH9Tqb/tm
	 ko8lNrgi47MUKk7UlbjlwQLJgxk8GvNr/Gj8C92+EY1lggLJU1zDURlio7SPSysV2YwRN
	 aaSjmAaLvVMxF8wsw7+1e/plKMvVU9LmUWaMhSvfWly+3njWkdB4/WJYZtGjWoUeYBbjb
	 stTii0FG0NJNTh6DZZvqWjKLpSpB+9K2e27QHgThvKk/jfqfgGgylHvzwVdoCH2MFaK7B
	 68PBSaIVDzVlZYbXtimKnSo1zF3Leun/EnDPIwpQxxjT5LJrZR+6KaX4oxBWquu5Ejw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="J+/Lgbg8";
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=g5aGO70D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FE6606A32C
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 12:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57FE6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=J+/Lgbg8;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=g5aGO70D
ARC-Seal: i=1; a=rsa-sha256; t=1796302218; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Ln5jlRG/gM+jljo11//8cYx/zAl05FwQoK6FJVR/z4Ppc7Bg5aOkKiNmJa6Wh8qv6I
    l6GpiF6rRRebvTBKal9SE8dS3878AOVCsnJAOgSQK/wB+RG/KFqT5cZW2HPpB4FDI+P6
    hDyNCK1A5lkXjNdR/JBVubpdrKYq7Ras65uv8Z+zqM5RmSlsB5p2/ULOaIMZuibn2SkU
    sIMOpuHaZ03NqelV/Rkpkz4kFdYycKWOBrqJe/AZhG6fyBlkLzDFEbN+xO5WGwosRlAl
    cFaxgVyPsoN9FE0H1vU41gRBf7BheWx4swhG7SKP+JkspIgFV1nddjH56HECcDKUw+6i
    NACQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796302218;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=7vFDJgGiAMURbOfVdW8IAlTX0DKR6kjKywVS99mNqBE=;
    b=qGGmrf7D77bVcYSjV1MW/2MD+d5UCq33QQtUv+710TfQKlqR/3EVlKaOK+Kz1OqB2k
    f25nStsD6rZx+TgZDiC8QAHYyzK0X6UPCrbtVs10e1jSm9gVkGM7YL1kiXrp6cU2LxC0
    FxuOpBYci78UYSR6+pxFevBFFpLKOEY2dDXQoGjsmSAPLH52zDOtIF3Ii8hm1M0bw4mZ
    FAJXCA4i/Ud9EQCyNifiubiYM4wwavdo0k1jVvUGir41ZQw5X0k+dC5IaBMv0X0W0rYH
    ivmMj3DNzdSbnGxo2rE3fi96+vDmwddkkLjcHKaVVCAdJ8PvF5Ix90gUKGhjAOen2a1L
    xIqg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796302218;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=7vFDJgGiAMURbOfVdW8IAlTX0DKR6kjKywVS99mNqBE=;
    b=J+/Lgbg8YHhf3qH0NTZ3grqrwJZjA3hKmrJGNKf7h0l/HrL/L0QwpFzLiuM6SZqQBm
    tnhcWtdalVZ8w602XsUC/lFk49Vlq5g+LrXj7qAThriLhCOf8QMYcIr9/i1jXL7cYbBc
    BCEFOj5qPtvOiXoncUdiOH6yKDq9aOoixj6bE2B4ut3pbmYSdXspGK8Bwere8rUtNDQP
    SW+tKOGcLMTsAQO+QmTmpyuRhaeoLUeybX5NGApOufKsbqngriQnql98obihkyz8hFNE
    ErmGIh4p4o3+P4H6VnLLGfNNxctsriPrDOrPLcrlxiALWPqwlf3FbikDTrq3dhR39d1c
    f+rw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796302218;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=7vFDJgGiAMURbOfVdW8IAlTX0DKR6kjKywVS99mNqBE=;
    b=g5aGO70DlgMbsQR9RqW9ta4Kol4TSuwT3EmUCMzb59dz3uNHGYBlO4Qjbg/bYUm63z
    aeb2D7uer2hOCyCobaCA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3CoISi0
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 13:50:18 +0100 (CET)
Message-ID: <77913643-316f-4e55-a27b-2f2cbc7db130@hartkopp.net>
Date: Thu, 3 Dec 2026 13:50:18 +0100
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
Subject: Re: [PATCH v2 2/2] selftests: net: can: add vcan concurrent tx/stats
 test
To: T S Rameshkumar <rameshsv06@gmail.com>,
 Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org,
 T S Rameshkumar <rameshkumar.t@phytecembedded.in>
References: <20261203111103.379929-1-rameshsv06@gmail.com>
 <20261203120559.421646-1-rameshsv06@gmail.com>
 <20261203120559.421646-2-rameshsv06@gmail.com>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261203120559.421646-2-rameshsv06@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 03.12.26 13:05, T S Rameshkumar wrote:
> From: T S Rameshkumar <rameshkumar.t@phytecembedded.in>
> 
> Add a kselftest (test_vcan_stats) that runs in an isolated network
> namespace, spawns concurrent PF_CAN transmitters on vcan0 while reading
> /proc/net/dev in parallel behind a startup barrier, checks that
> concurrent reads succeed monotonically, and verifies exact rx/tx packet
> and byte counter deltas. Skip cleanly if CAN_RAW or vcan is
> unavailable.
> 
> Signed-off-by: T S Rameshkumar <rameshkumar.t@phytecembedded.in>

Thanks for the "use per-CPU stats" patch for the vcan driver.

But I think this selftest is way too much for such a change.

Best regards,
Oliver

> ---
>   tools/testing/selftests/net/can/.gitignore    |   1 +
>   tools/testing/selftests/net/can/Makefile      |   5 +-
>   .../selftests/net/can/test_vcan_stats.c       | 231 ++++++++++++++++++
>   .../selftests/net/can/test_vcan_stats.sh      |  50 ++++
>   4 files changed, 285 insertions(+), 2 deletions(-)
>   create mode 100644 tools/testing/selftests/net/can/test_vcan_stats.c
>   create mode 100755 tools/testing/selftests/net/can/test_vcan_stats.sh
> 
> diff --git a/tools/testing/selftests/net/can/.gitignore b/tools/testing/selftests/net/can/.gitignore
> index 764a53fc8..3dee21f85 100644
> --- a/tools/testing/selftests/net/can/.gitignore
> +++ b/tools/testing/selftests/net/can/.gitignore
> @@ -1,2 +1,3 @@
>   # SPDX-License-Identifier: GPL-2.0-only
>   test_raw_filter
> +test_vcan_stats
> diff --git a/tools/testing/selftests/net/can/Makefile b/tools/testing/selftests/net/can/Makefile
> index 5b82e60a0..c2e4903b9 100644
> --- a/tools/testing/selftests/net/can/Makefile
> +++ b/tools/testing/selftests/net/can/Makefile
> @@ -3,9 +3,10 @@
>   top_srcdir = ../../../../..
>   
>   CFLAGS += -Wall -Wl,--no-as-needed -O2 -g -I$(top_srcdir)/usr/include $(KHDR_INCLUDES)
> +LDLIBS += -lpthread
>   
> -TEST_PROGS := test_raw_filter.sh
> +TEST_PROGS := test_raw_filter.sh test_vcan_stats.sh
>   
> -TEST_GEN_FILES := test_raw_filter
> +TEST_GEN_FILES := test_raw_filter test_vcan_stats
>   
>   include ../../lib.mk
> diff --git a/tools/testing/selftests/net/can/test_vcan_stats.c b/tools/testing/selftests/net/can/test_vcan_stats.c
> new file mode 100644
> index 000000000..aca72cc09
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_vcan_stats.c
> @@ -0,0 +1,231 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +#include <errno.h>
> +#include <linux/can.h>
> +#include <linux/can/raw.h>
> +#include <net/if.h>
> +#include <pthread.h>
> +#include <stdatomic.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <sys/ioctl.h>
> +#include <sys/socket.h>
> +#include <unistd.h>
> +
> +#include "kselftest_harness.h"
> +
> +#define NUM_THREADS 4
> +#define FRAMES_PER_THREAD 1000
> +#define CAN_FRAME_DLC 8
> +
> +static char canif[IFNAMSIZ];
> +static pthread_barrier_t start_barrier;
> +static atomic_int stop_reader;
> +static atomic_int reader_err;
> +static atomic_ulong reader_reads;
> +
> +struct net_dev_stats {
> +	unsigned long long rx_bytes;
> +	unsigned long long rx_packets;
> +	unsigned long long tx_bytes;
> +	unsigned long long tx_packets;
> +};
> +
> +static int read_if_stats(const char *ifname, struct net_dev_stats *st)
> +{
> +	char line[512];
> +	FILE *f;
> +	int found = 0;
> +
> +	f = fopen("/proc/net/dev", "r");
> +	if (!f)
> +		return -errno;
> +
> +	while (fgets(line, sizeof(line), f)) {
> +		char *colon = strchr(line, ':');
> +		char *name;
> +
> +		if (!colon)
> +			continue;
> +		*colon = '\0';
> +		name = line;
> +		while (*name == ' ' || *name == '\t')
> +			name++;
> +		if (strcmp(name, ifname) != 0)
> +			continue;
> +
> +		unsigned long long dummy;
> +
> +		if (sscanf(colon + 1,
> +			   "%llu %llu %llu %llu %llu %llu %llu %llu %llu %llu",
> +			   &st->rx_bytes, &st->rx_packets,
> +			   &dummy, &dummy, &dummy, &dummy, &dummy, &dummy,
> +			   &st->tx_bytes, &st->tx_packets) == 10)
> +			found = 1;
> +		break;
> +	}
> +
> +	fclose(f);
> +	return found ? 0 : -ENOENT;
> +}
> +
> +static void *tx_worker(void *arg)
> +{
> +	int id = (int)(long)arg;
> +	struct sockaddr_can addr = {};
> +	struct can_frame frame = {};
> +	struct ifreq ifr = {};
> +	int s;
> +
> +	s = socket(PF_CAN, SOCK_RAW, CAN_RAW);
> +	if (s < 0) {
> +		int err = -errno;
> +
> +		pthread_barrier_wait(&start_barrier);
> +		return (void *)(long)err;
> +	}
> +
> +	snprintf(ifr.ifr_name, sizeof(ifr.ifr_name), "%s", canif);
> +	if (ioctl(s, SIOCGIFINDEX, &ifr) < 0) {
> +		int err = -errno;
> +
> +		close(s);
> +		pthread_barrier_wait(&start_barrier);
> +		return (void *)(long)err;
> +	}
> +
> +	addr.can_family = AF_CAN;
> +	addr.can_ifindex = ifr.ifr_ifindex;
> +	if (bind(s, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
> +		int err = -errno;
> +
> +		close(s);
> +		pthread_barrier_wait(&start_barrier);
> +		return (void *)(long)err;
> +	}
> +
> +	frame.can_id = 0x100 + id;
> +	frame.can_dlc = CAN_FRAME_DLC;
> +	memset(frame.data, 0xAA, CAN_FRAME_DLC);
> +
> +	pthread_barrier_wait(&start_barrier);
> +
> +	for (int i = 0; i < FRAMES_PER_THREAD; i++) {
> +		ssize_t ret = write(s, &frame, sizeof(frame));
> +
> +		if (ret < 0) {
> +			if (errno == ENOBUFS) {
> +				usleep(100);
> +				i--;
> +				continue;
> +			}
> +			int err = -errno;
> +
> +			close(s);
> +			return (void *)(long)err;
> +		}
> +	}
> +
> +	close(s);
> +	return NULL;
> +}
> +
> +static void *stats_reader(void *arg)
> +{
> +	struct net_dev_stats prev = {}, st;
> +	unsigned long reads = 0;
> +
> +	pthread_barrier_wait(&start_barrier);
> +
> +	while (!atomic_load(&stop_reader)) {
> +		int ret = read_if_stats(canif, &st);
> +
> +		if (ret) {
> +			atomic_store(&reader_err, ret);
> +			break;
> +		}
> +		if (reads > 0 &&
> +		    (st.rx_packets < prev.rx_packets ||
> +		     st.rx_bytes < prev.rx_bytes ||
> +		     st.tx_packets < prev.tx_packets ||
> +		     st.tx_bytes < prev.tx_bytes)) {
> +			atomic_store(&reader_err, -ERANGE);
> +			break;
> +		}
> +		prev = st;
> +		reads++;
> +		atomic_fetch_add(&reader_reads, 1);
> +	}
> +
> +	return NULL;
> +}
> +
> +TEST(vcan_concurrent_tx_stats)
> +{
> +	struct net_dev_stats before, after;
> +	pthread_t tx[NUM_THREADS], reader;
> +	unsigned long long exp_pkts, exp_bytes;
> +	int probe_sock, ret;
> +
> +	probe_sock = socket(PF_CAN, SOCK_RAW, CAN_RAW);
> +	if (probe_sock < 0) {
> +		if (errno == EPROTONOSUPPORT || errno == EAFNOSUPPORT)
> +			SKIP(return, "CAN_RAW protocol not supported");
> +		ASSERT_GE(probe_sock, 0)
> +			TH_LOG("failed to create CAN_RAW socket: %d", errno);
> +	}
> +	close(probe_sock);
> +
> +	ret = read_if_stats(canif, &before);
> +	ASSERT_EQ(ret, 0)
> +		TH_LOG("failed to read initial stats for %s", canif);
> +
> +	ret = pthread_barrier_init(&start_barrier, NULL, NUM_THREADS + 1);
> +	ASSERT_EQ(ret, 0);
> +
> +	atomic_store(&stop_reader, 0);
> +	atomic_store(&reader_err, 0);
> +	atomic_store(&reader_reads, 0);
> +
> +	ret = pthread_create(&reader, NULL, stats_reader, NULL);
> +	ASSERT_EQ(ret, 0);
> +
> +	for (long i = 0; i < NUM_THREADS; i++) {
> +		ret = pthread_create(&tx[i], NULL, tx_worker, (void *)i);
> +		ASSERT_EQ(ret, 0);
> +	}
> +
> +	for (int i = 0; i < NUM_THREADS; i++) {
> +		void *res = NULL;
> +
> +		pthread_join(tx[i], &res);
> +		ASSERT_EQ((long)res, 0);
> +	}
> +
> +	atomic_store(&stop_reader, 1);
> +	pthread_join(reader, NULL);
> +	pthread_barrier_destroy(&start_barrier);
> +
> +	ASSERT_EQ(atomic_load(&reader_err), 0);
> +	EXPECT_GT(atomic_load(&reader_reads), 0UL);
> +
> +	ret = read_if_stats(canif, &after);
> +	ASSERT_EQ(ret, 0);
> +
> +	exp_pkts = NUM_THREADS * FRAMES_PER_THREAD;
> +	exp_bytes = exp_pkts * CAN_FRAME_DLC;
> +
> +	EXPECT_EQ(after.tx_packets - before.tx_packets, exp_pkts);
> +	EXPECT_EQ(after.tx_bytes - before.tx_bytes, exp_bytes);
> +	EXPECT_EQ(after.rx_packets - before.rx_packets, exp_pkts);
> +	EXPECT_EQ(after.rx_bytes - before.rx_bytes, exp_bytes);
> +}
> +
> +int main(int argc, char **argv)
> +{
> +	char *env_canif = getenv("CANIF");
> +
> +	snprintf(canif, sizeof(canif), "%s", env_canif ? env_canif : "vcan0");
> +	return test_harness_run(argc, argv);
> +}
> diff --git a/tools/testing/selftests/net/can/test_vcan_stats.sh b/tools/testing/selftests/net/can/test_vcan_stats.sh
> new file mode 100755
> index 000000000..2d182dd47
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_vcan_stats.sh
> @@ -0,0 +1,50 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +
> +ALL_TESTS="
> +	test_vcan_stats
> +"
> +
> +net_dir=$(dirname $0)/..
> +source $net_dir/lib.sh
> +
> +export CANIF=${CANIF:-"vcan0"}
> +
> +setup()
> +{
> +	setup_ns ns || exit $ksft_skip
> +	if ! ip -n "$ns" link add name "$CANIF" type vcan; then
> +		echo "SKIP: vcan device creation not supported" >&2
> +		exit $ksft_skip
> +	fi
> +	if ! ip -n "$ns" link set dev "$CANIF" up; then
> +		echo "FAIL: failed to bring up $CANIF" >&2
> +		exit $ksft_fail
> +	fi
> +}
> +
> +cleanup()
> +{
> +	cleanup_all_ns
> +}
> +
> +test_vcan_stats()
> +{
> +	local rc
> +
> +	ip netns exec "$ns" ./test_vcan_stats
> +	rc=$?
> +	if ((rc == ksft_skip)); then
> +		log_test_skip "test_vcan_stats"
> +	else
> +		RET=$rc
> +		log_test "test_vcan_stats"
> +	fi
> +}
> +
> +trap cleanup EXIT
> +setup
> +
> +tests_run
> +
> +exit $EXIT_STATUS

