Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443179;
	b=KGyVTQlUZ6KLdNiFw8KNA5uaO8IfouQSdTjO7BTkjhorn7LjT/YiIaOhpjRh0LcU+C3H
	 ox9nlyem/eZX8iIXgUM6139aFT5aKuKhEsi6FXHGq6QGhkNRNXhga2j7UHXtpGUC+3ZDQ
	 Xu2V7bJdcKK8seSfFiNZC0XzlRcWAhqzApTlwAbPXqIY7SsU+V7QTCs8i0L185FFc6Oia
	 K6R/gZuZT48YGEyfRax50ese+tZGpSJDLq1kSjHWbEoKEydmlJuFf5CpHY8wffkK/vPOI
	 PDvkAnGYd2FBOHTgyeau4td5L7HhXsbBhprU6prgDkyLBiFVueLExmGNW3yqtfVQxYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443179;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IpPIF3LeexjAE/6AbUh1ztp1gSrxXzd9pc5j/D99Bc8=;
	b=pdoBLELFeUbX3fE2uuTpq5pHhNbUFGJ17ER76pss4PWkIl5QqRoUXOAwemaMHeSUXCEb
	 +E+X0m4E1zkTb/yUHWWP0QkYbmkekPps5yw1NJhh3tDE9iA0Y0e44cOmd9CSxZxgf2sGu
	 Dl9PimVrOZDkCsn/1AYeHA0FoU8+eVSiMqMp37RrgciNCILAvXqAJa8XJethAA+K86cRq
	 NgN5P9kBEmRN8wk4OnK4lQs1m0iBYGetx08EjQpNpTTnHoOgYUghI9WCo0yjQDLChexx8
	 q3SkjT2TP/g3o6P03kr1MyQDU1Bd0KU8HFX0mLq5En36YRli+RLLwlL58JeIeRzTiEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=chYHanu0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9295606A320;
	Wed, 16 Dec 2026 17:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=chYHanu0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1259C1F01562;
	Wed, 16 Dec 2026 17:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443179;
	bh=IpPIF3LeexjAE/6AbUh1ztp1gSrxXzd9pc5j/D99Bc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=chYHanu0QZaCYn0ZCfQNnzKHEe1QRj2dy7JIYnvLxoCd7Km7UjZKVAfoiQWMwG8A9
	 RU5MsV2PBp4n/M3mBo4Lh+4Q/2V3Rscr0vC+sIBK5vXS15IXVxq6IAtcney10FJ7Qx
	 NM4Z9lpm3M13E3li8bWfCeqI+dbtj0TjdnSn4IuE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jingyi Sun <1045704958@qq.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Subject: [PATCH 6.6 295/631] sched/pelt: Avoid 32-bit overflow in accumulate_sum()
Date: Wed, 16 Dec 2026 15:47:51 +0100
Message-ID: <20261216145301.916912449@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jingyi Sun <1045704958@qq.com>

commit da4a6f99fd04a91f5e27b829668a726df8bbf376 upstream.

In accumulate_sum(), sa->load_sum and sa->runnable_sum are u64 fields,
but both `load` and `runnable` are unsigned long and `contrib` is u32:

    sa->load_sum += load * contrib;
    sa->runnable_sum += runnable * contrib << SCHED_CAPACITY_SHIFT;

On 32-bit architectures, both right-hand expressions are evaluated in
32-bit unsigned long before widening to u64:

- For `runnable_sum`, `contrib` can reach LOAD_AVG_MAX (47742) and
  SCHED_CAPACITY_SHIFT is 10. In update_hw_load_avg(), passing
  capacity = 1024 overflows 32 bits as soon as contrib >= 4096 (~4 ms).
  In __update_load_avg_cfs_rq(), h_nr_runnable >= 88 with saturated
  contrib also overflows 32 bits.
- For `load_sum`, on 32-bit kernels scale_load_down(w) is a no-op
  (NICE_0_LOAD = 1024), so `load * contrib` overflows 32 bits with
  >= 90 nice-0 tasks (or even two nice -20 tasks).

Observed on QEMU ARM32 (multi_v7): calling accumulate_sum() with
delta = 5 * 1024 (contrib = 4795), load = 1024, runnable = 1024
produced sa->runnable_sum = 732954624 instead of 5027921920 (wrapped
modulo 2^32). With the u64 cast, ARM32 matches ARM64 (5027921920).

Cast `load` and `runnable` to u64 before multiplying and shifting so
the intermediate arithmetic does not truncate on 32-bit kernels.

Fixes: 9f68395333ad ("sched/pelt: Add a new runnable average signal")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/tencent_27B5849FC2B8DFEA5E57F80B2DC14BA3410A@qq.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/pelt.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/kernel/sched/pelt.c
+++ b/kernel/sched/pelt.c
@@ -139,9 +139,9 @@ accumulate_sum(u64 delta, struct sched_a
 	sa->period_contrib = delta;
 
 	if (load)
-		sa->load_sum += load * contrib;
+		sa->load_sum += (u64)load * contrib;
 	if (runnable)
-		sa->runnable_sum += runnable * contrib << SCHED_CAPACITY_SHIFT;
+		sa->runnable_sum += (u64)runnable * contrib << SCHED_CAPACITY_SHIFT;
 	if (running)
 		sa->util_sum += contrib << SCHED_CAPACITY_SHIFT;
 


