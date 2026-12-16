Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444891;
	b=RarXKAngVctL8KjQh7xZ9Snc3jqgssZFkNgqxylzVpDCBSRi5re6y11AzMMQVjFO0WPN
	 ZnXEiVE3dmLNWUPW/Zllw9XLMzbzxwkR3mNTImKFgyb0Hky48/edVm5BqDLvqcHhhgTlo
	 WPtkZxjEESTR6N1dREKIO41KPOuaF0+dJm5qYmJjddIXS8fDjrSN8Hykdk6vxLdTy5wDE
	 Sxcqx11mGt78aSwdQEoh4yUedRSa8mjXPV8R40Ze0TNX5/4RO/KW4qmP0wGrE3Fjav5LP
	 tiaOEVt6CYU/ypk4AtmUxhipH0wou3QFFGgZrUHv4/1Wi4jekhWDqTDAEwlw6NFChYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444891;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2eAiYU2bZQsaOxq9os+gHCU64kC1328qgCNsCG+V4Dc=;
	b=2aVE5xe1CxhtUOJPyG2ve+p09ddSrLKI4lYAmWcJ6r876fzd0oKsdlTFYFkwt4jLGMx0
	 gtZAAZU3KNlII0z4e6+kRMreUH0ZuvL0m00mzzFwORPfCBJmFzY1DEk2Fre0xxOSsUW6F
	 VDGwnr998KJiKtkH8zGpggdx4lFX5GC5ZGHjI9wpYThPGwANJoXdwq97g3+7DCrJTenCY
	 d6W/5Dv/rM9Cl0GvHaXkRF9tR5+8Z+8Ac9cgKZt5mI4ObVWR8qO/Don19rgkppHNwq5/f
	 Tyq35EfzeU4mqGWSXOBY5lBlYeN1/J313Oiwz/lKXsdXZ2bvHjprqJvJro4NoUyV0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jAml4W5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC72606A336;
	Wed, 16 Dec 2026 18:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jAml4W5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D2401F01566;
	Wed, 16 Dec 2026 18:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444890;
	bh=2eAiYU2bZQsaOxq9os+gHCU64kC1328qgCNsCG+V4Dc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jAml4W5sfLraUID77yQ92XJLuSJooenOad4Q/sLTosoxqt8iYJpnUa+hA7t42KxXi
	 Wif525+gOxj/BU//SA29zcRqI2jyFf7m5UvUqMLE3DkI1rpRSbuFn4CifgpIHg9EjY
	 94hMgsoQYC8utyJeYtyEwovbAhAeZ2Z8nhAVxm6c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jingyi Sun <1045704958@qq.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Subject: [PATCH 6.1 267/540] sched/pelt: Avoid 32-bit overflow in accumulate_sum()
Date: Wed, 16 Dec 2026 15:48:44 +0100
Message-ID: <20261216145253.573803065@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
 


