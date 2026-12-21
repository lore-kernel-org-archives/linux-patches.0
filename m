Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868956;
	b=tfepKIuGCxYanIM9UVgknU7TuQWFAL5rJLtW6MwSg1s/z2vY9Ixw1XU4ofsUkxD1RH5t
	 EPxqU/IyIYHk73wRa11JENGeAidCwmOSzrg51ZusOn8Up4lgZdr3dLSlApryKIBLtHSjv
	 znYsF5U1taLAuUinncsRFDhCl8VPR2iWzY0PdhGoh/Q0cPjxfkLAA+4lBQLOlBgUy51Je
	 oIE/a3hfztBkKaHpB/Y0gfico9cJ8ePcz5UlVHjFFcy8mnTFnm/lqFCziAQLcxJ59/Z3E
	 EZbMTYdpuPmnJRwJ2s0CEcgkf1POddy6LwBdZ90DeARZfRJ0gElv+3842SAbx/CaplA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y/5IpJZNe0rBzkTHCzqShAT9pNM6qiUY+Spnuzk+Tao=;
	b=4mLQ3v+2yRJjUUeG6EmVHDLHaqbtf8xSzvP0zTtPniOjurHhzVRweg/irlI5eqsX/zbp
	 PlRTK58HTP4w98UEuZndyTtNKPtAMOzXKACJq7el7UdUEqoGwAzR6CeEosh+hVVGWXDv2
	 6h8ufqvQM+krQQbWJrX8JgN5vCLdqkOQOdvHAMkaNfrtg94HNH2eXnebWqbY723dMtPGg
	 1bUANkPUrPaszYnXWJpNPQOGjK6WnTVqHEJ6FVRu3SSINV2R+frqn4ITGG0MqnWXoo1zw
	 2Gul/jZWtUD2NVZ8tapIlnx6ftgFammmfs4IrrDXpR2DRm/ry1rzqyGOXvwa6oaYUGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fIGXgzY2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57150606A31A;
	Mon, 21 Dec 2026 16:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fIGXgzY2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97571F000D9;
	Mon, 21 Dec 2026 16:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868956;
	bh=y/5IpJZNe0rBzkTHCzqShAT9pNM6qiUY+Spnuzk+Tao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fIGXgzY2o7qKQEAEtQLnD0xSpl8hkGX6jbsJf5BtFG4zjugKPSQXqkM95at7kowWK
	 KGwNrAvcq0szs6tYm2VziwJiVIhXKDMirp4Tn47yQuyiwIRgUHFkOrCbFwoYeEnwS0
	 5JVEpgDEKBb7d2gJPrwilv4ZL/kcIq61SDrlpEyA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolas Schier <n.schier@fritz.com>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 7.3 203/359] kbuild: Move clangs -Wunsequenced-volatile to W=2
Date: Mon, 21 Dec 2026 16:51:43 +0100
Message-ID: <20261221155110.782364699@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Nathan Chancellor <nathan@kernel.org>

commit 78630b946bdd7b6ff208d49aaab4aa1a5294620c upstream.

Clang recently added -Wunsequenced-volatile [1][2], a sub-warning of
-Wunsequenced, to warn when accessing a volatile object multiple times
unsequenced, which is undefined behavior per C11 5.1.2.3.p2 and 6.5.p2.

The side effects in an initializer list are indeterminately sequenced
relative to each other (C11 6.7.9p23), not unsequenced, resulting in a
bogus warning in kernel/sched/topology.c.

  In file included from kernel/sched/build_utility.c:86:
  kernel/sched/topology.c:2008:29: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced-volatile]
   1998 |                 .last_balance           = jiffies,
        |                                           ~~~~~~~
   1999 |                 .balance_interval       = sd_weight,
   2000 |
   2001 |                 /* 50% success rate */
   2002 |                 .newidle_call           = 512,
   2003 |                 .newidle_success        = 256,
   2004 |                 .newidle_ratio          = 512,
   2005 |                 .newidle_stamp          = now,
   2006 |
   2007 |                 .max_newidle_lb_cost    = 0,
   2008 |                 .last_decay_max_lb_cost = jiffies,
        |                                           ^

There is a proposed fix on the LLVM side [3] but there is no guarantee
it is accepted or applied in a timely manner. This warning appears in
every clang build because build_utility.c always includes topology.c and
is built unconditionally, breaking the build with CONFIG_WERROR=y / W=e
(such as with x86_64_defconfig).

Most of the other instances of -Wunsequenced-volatile found in tree
involve jiffies, which is marked volatile merely to avoid coalescing
loads, not because it has other side effects. Those instances were
generally in old code, so while they may be pointing out undefined
behavior on paper, they do not appear to be problems in practice.

Move -Wunsequenced-volatile to W=2. While it does not happen all that
often, many developers and maintainers uses W=1, so they'd continue to
see this bogus warning. If this warning is fixed not to warn like above,
this could be re-enabled to see how frequently these warnings happen in
new development.

Cc: stable@vger.kernel.org
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Link: https://github.com/llvm/llvm-project/commit/46512279b688d3db7fbda7e97420b9a398d1333 [2]
Link: https://github.com/llvm/llvm-project/pull/248346 [3]
Reviewed-by: Nicolas Schier <n.schier@fritz.com>
Acked-by: Nick Desaulniers <ndesaulniers@google.com>
Link: https://patch.msgid.link/20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 scripts/Makefile.warn |    1 +
 1 file changed, 1 insertion(+)

--- a/scripts/Makefile.warn
+++ b/scripts/Makefile.warn
@@ -163,6 +163,7 @@ KBUILD_CFLAGS += -Wno-shift-negative-val
 
 ifdef CONFIG_CC_IS_CLANG
 KBUILD_CFLAGS += -Wno-enum-enum-conversion
+KBUILD_CFLAGS += $(call cc-option,-Wno-unsequenced-volatile)
 endif
 
 ifdef CONFIG_CC_IS_GCC


