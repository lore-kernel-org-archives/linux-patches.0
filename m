Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433065;
	b=O0l0QziERGtw6bn2Wur67sfhB9M/J3dhRLAgKR8yhIgHCvL2hPzGLiJ4Ik77S0SGPuO+
	 eqyb0YI+KQJyT6o5U+w5CPt64IBCkXAAoKR9Mo6nXSzehis/PimL2pOkx48B9w6tKXCPu
	 Ck2NwazNMpWfmpzmSLl+xPaveslm9+ejwWTLDGyOteSpgWjCGvUkB9AgF/qYpeAnvfvJy
	 tQVvcX48ApmMMdX4Dp6kxU1iApYwgOLdPjaWs7e17yZ2Q6xP212GJkGinukAhuvXyJwI0
	 qlurRlPgz0WlR+mZ31KkWULqGBq5p2tXWW6Fc+PtXYIeUqs4RexFcgZ9fQxqYZbvfYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433065;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2BeUuAeXXeRDjlu23Sl5zZ4SW8ciopf/ntQaZSb2QDo=;
	b=mppRSA50j+OF+n1Lza/WIKG/B3jYOHLDnVae45DcHaB25gLKq2UUByoBMJK1ho0IAg6R
	 hu+vNoPo9zjfFjTNercIUOGq7jj0hoS6c9JIcmtOjs6+8grRHaPeQlVPGr838wEG1Nk/N
	 nRMYxd1G3fryK7riVak+LgfLgU6Rd/fXJkcGBNHFGfkO4GJTXegyO16s+FRsi39nXpnWk
	 M5EDaAf/bzMTWGb6Yc7NrcptIf2FbniMqFv6rw5lqpb8OvT5S9jRdnRrSJj+DFKFK3IGk
	 zTfWKDF+BvpFJvvvi9AHBisdDwCu+PTDeiq8zWluq40PXwTq6pjYniOa0XyT4RmktoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sVHIHhWm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5785606A31D;
	Wed, 16 Dec 2026 14:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sVHIHhWm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9421F00936;
	Wed, 16 Dec 2026 14:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433065;
	bh=2BeUuAeXXeRDjlu23Sl5zZ4SW8ciopf/ntQaZSb2QDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sVHIHhWmgqwFICPJLwqcVdrUgIZL9hY5NnD79rJOI9cCQaqy4t09dXHHSfEZdvT1M
	 90bSO13ib4y5xGT1BLXH+UaeE/Wj+T97UyQ9w1LEHjyrVkIAiv5thw4TPc+5lx5Vke
	 s+Dpk9Ue2LPF5GyDchCrNfdhJu2a17pJLpjnnhf8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0035/1124] wifi: mac80211: Return 0 from ieee80211_reconfig_nan_offload_de()
Date: Wed, 16 Dec 2026 15:36:16 +0100
Message-ID: <20261216145343.573906566@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit 534ce87562e97c81285e356e8b64d230393a4606 ]

Commit 589c06e8fdee ("wifi: mac80211: add NAN local schedule support")
factored ieee80211_reconfig_nan_offload_de() out of
ieee80211_reconfig_nan() and added 'return res;' at the end without
initializing res.

When an active NAN interface with offloaded Discovery Engine has no
registered NAN functions in function_inst_ids, the drv_add_nan_func()
loop executes zero iterations and returns uninitialized stack memory
to ieee80211_reconfig_nan(), triggering spurious WARN_ON()s and
reconfig failures during hardware restart or resume. Moreover,
per-function drv_add_nan_func() errors are already handled inside the
loop via ieee80211_nan_func_terminated().

Return 0 after processing the NAN function array, restoring the
pre-589c06e8fdee behavior.

Found via Clang -Wconditional-uninitialized on an x86_64 allyesconfig
build. Verified by building net/mac80211/util.o with LLVM=1 W=1
(-Werror) and -Wconditional-uninitialized; not runtime-tested on NAN
hardware.

Fixes: 589c06e8fdee ("wifi: mac80211: add NAN local schedule support")
Signed-off-by: Ian Rogers <irogers@google.com>
Link: https://patch.msgid.link/97716b88b986cdfd77a6d90cd4c159a79f96b9bd.1795106967.git.irogers@google.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/util.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index c46a11d100af4..671e2715f710b 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -1802,7 +1802,7 @@ ieee80211_reconfig_nan_offload_de(struct ieee80211_sub_if_data *sdata)
 	}
 
 	kfree(funcs);
-	return res;
+	return 0;
 }
 
 static int ieee80211_reconfig_nan(struct ieee80211_sub_if_data *sdata)
-- 
2.53.0



