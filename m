Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870205;
	b=jAtHWCY/sTNsput4Ymn3yRMGfHhcD0JG/aXt4AZhSLFwMTlkdX8mmsbmLdy1yveg0cAT
	 RthxGRbgHg7TJP3Dy5lMtCGNTWuMV8x9cR3JrTytsmPHjt/SmAF4L4IxUYJ9ydGrGrOOf
	 MBkaWx7pCz1fbgjhGAhJ1rHXVb0MnPFcKsGGK8KMIiSHIHrxXXwpAZ7oXjs7PXxxn3oAH
	 DJt8tpCWnOIWTnmRu0Cm71h7BC2bBIaXXSCBJpnpNdDaTpbKR8BCKkfIctop1DxDcB7Y2
	 IKWsqf+k8IUZ/Spkv/mfrKKwnWbzBgkPDETyzCzDZhcU82e3Hn97Gdm5HjFuON7euDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wySkSOKPNeAjciPpRqZrV5gWOBwikJryyVIb2HDvtKI=;
	b=hwHoVDtJNmWtg0qxcFjt2X4gSLtQ8HR31F9rYfb73Jc1mmsVMnvcqIwrVOudNiaJWjcy
	 VXEXkuYjgeUmv0G2QRyVSZtbk4ximKR3PDJ1zP8T4rG3T+GqH1hx5D5W2EaON3yaBay4n
	 mpmskXXf7Evh5KJxtJG9XQenvIctLWpN/JogJi6CYC9Q/D3+JkRmWi5odUuB+i0UE5OC8
	 mJNFkXP+jbzE+A1bKOtV31byzNsxmNKbWzHr3H4PfNecEgogfsbcQxxa4DW0fmGFWAI/X
	 hhbf7HL7MJGtXx9MlgXZFdcG1jhH9OqhmhHpuyhCJ+I3aB1lIM128Iz0bL8wfd6Rl4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lEqAiYWs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45285606A31A;
	Mon, 21 Dec 2026 16:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lEqAiYWs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6A011F000D9;
	Mon, 21 Dec 2026 16:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870205;
	bh=wySkSOKPNeAjciPpRqZrV5gWOBwikJryyVIb2HDvtKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lEqAiYWs6kfNFKmKb359neU1AlbyfynC9dF9py3UoggBP24RrAMeZbmhx5gzzPDET
	 HYlmvX0a3oW8Tso6KOtY6nMlU4/T3bWQ8pAkEUkuJ/qBj7kBG82vr8mhT+2komUs/W
	 DFLCvpY9jpaBODVeuPFo96ViGlXbqCfiTT1xBra0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolas Schier <n.schier@fritz.com>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 6.18 326/336] kbuild: Move clangs -Wunsequenced-volatile to W=2
Date: Mon, 21 Dec 2026 16:54:27 +0100
Message-ID: <20261221155110.969796890@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
 scripts/Makefile.extrawarn |    1 +
 1 file changed, 1 insertion(+)

--- a/scripts/Makefile.extrawarn
+++ b/scripts/Makefile.extrawarn
@@ -177,6 +177,7 @@ KBUILD_CFLAGS += -Wno-shift-negative-val
 
 ifdef CONFIG_CC_IS_CLANG
 KBUILD_CFLAGS += -Wno-enum-enum-conversion
+KBUILD_CFLAGS += $(call cc-option,-Wno-unsequenced-volatile)
 endif
 
 ifdef CONFIG_CC_IS_GCC


