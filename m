Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441275;
	b=F7E1ByqAIPnpDQHb5OVbB2zZiVntR1uHjnkKEfJkzo6Dvr8bJPUXMwBgU/ZGyU4/L/wE
	 vpAANk1Q8OiwtDRCwBYnK93b4LcWXlB2F6cjfUeH8Rjb7iBC4EbIR/IbbXG4jku+gubNF
	 YXThVQp+EkiroAy3vt/ugTqG2yQUX/pZpYofP4UaJlRyf0G8apZ/yFsqsuJuYxtbETQ/2
	 WikXqcux2hB++ElYWu6sWMq4ciXIY/vsReoolhu97AlM9Il5wTUN1GlY3l0EJ0Flydkue
	 bwq+R2rLjs3C1MRS4Wpe4k4104nFFzYX+yf1c+wa7Huw3euWTlXzNYGekUeH9IbmXTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ChLNN5JAviXkvrOYSSouoZqx//eA0ejtPdBf6e6BwoY=;
	b=oUExWWpSPWMkq0j4k9QMQEf/7k/7A3T1q8s/aXOvBYpr8eb3X3N6rnjTKbXAuEiR9bhL
	 dd/ozyfyjbmDPZCeXHdmAY3x3BQOdAtd+YssjWkd6QdiFZnrpugOzHVSuYRUrbQpZEAdN
	 kV9oLc+N8ER9rSoPrFYHgX2vk2rjJcZKKQ2ZzMWnn7we6KJ+SRkS6clGs4x1WE1FUPAuN
	 kkGuf1dYNqWXkr5fO60fXIem0Bt9uT5vkNET+XBvkODUbbWvq2vBtQ2O90P7XzLg5J04H
	 2AFHgwYxyr5b7JK3I4gq5cQKAnBxmJNT1gjSgG4tQuzDNe4z5YkFQrpv+Ut3VCqngiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VvS7Y+Xe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DE4606A31D;
	Wed, 16 Dec 2026 17:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VvS7Y+Xe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0509E1F00936;
	Wed, 16 Dec 2026 17:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441274;
	bh=ChLNN5JAviXkvrOYSSouoZqx//eA0ejtPdBf6e6BwoY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VvS7Y+XerkpBLLGPtgoQJyOcS2VUwlJVEqbvc5b8pnZkxXbk2bs2XVBiAfYDtE5Hw
	 NTxmzJhUrHJO3GY9wy8u6341cY/cHodVjtxG4R8JuERrSI2+TqBYW9Pc8YwRPrMKRb
	 b/QiNMb0nOotUlM9mY0UH42e3LIOGdP97NXDWPh8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jingyi Sun <1045704958@qq.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Subject: [PATCH 6.12 366/747] sched/pelt: Avoid 32-bit overflow in accumulate_sum()
Date: Wed, 16 Dec 2026 15:47:16 +0100
Message-ID: <20261216145315.885592449@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
 


