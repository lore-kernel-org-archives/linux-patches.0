Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439479;
	b=IJi8J1/6D+KfG1BsXOePNKMDI797Zie9dMj7XeF5RWfnzDjSSeknpJCHmJy/dAkdcEIX
	 cocvnAsJPJcc/gYm4hdyVwl/WsJBNhoSf936+AUpaofg7tCwnWpuUpGMn6/nmM1DTJozT
	 UoHndcPHmTvRLG3kJG4XDl4qByW5mXziqH2VnJrOqAuloJ0IKTswAx6EEisg0fejX/OwA
	 BgP2Zz6VOGoYqq5TWV0iwyl0Hl53G5TM/4yO7S/L7ypoqDlaeyinwPMeenmhL1mAS4vkw
	 f8e759qGc1oU1Fs1PGocATUXSDfI4DslqIlABqEyWxpDmBbU8ujH1drVUWlHmRV0wDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Do8fBmWvzNWk0ge0TAh90BS28IOwZ413DUqfU5m9eE=;
	b=VrbJ/LnvLCgNJscJx/Zw3x6EidlHuydtJz/o4g6KnBzC5uZS0CH0DkCYVvC0MgR8JNf8
	 +tjNcVOsw3FtBO4o5L3xtFmnBSsGQ2PsgD+B24Pq+P1WI4TtqvNxUQ5d2gwyqgXQTHpm4
	 a5xozLiQsULPND4W9L/lhfnkWU3IVHTPvGmlu9xedt7/ogaRV+ochUmNakDDLaVJtAvxY
	 BY+RFDydvQn/7cUUD48b1fENM/ABLkFKJoh46l9zWiXM15p1ifO+PmH9SCPTzFTHYOXKd
	 Xz2Of/IsVNH3ZD4LjM0Y276vN9Ovx+t1IWvIUcfqdOO7yGIANDUQ+nSQfEn98XMlj8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TFAUwnG+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF51F606A31D;
	Wed, 16 Dec 2026 16:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TFAUwnG+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3752A1F00936;
	Wed, 16 Dec 2026 16:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439478;
	bh=2Do8fBmWvzNWk0ge0TAh90BS28IOwZ413DUqfU5m9eE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TFAUwnG+VzQFJ02jDPUgErH3j7l4fwGMlGz258jcu5PcFTqT9uB0t4iIA7EL9xeOv
	 A29hw1+xfHu9cXIAWCq7JbMhwE1lnF+fDhGEwGp/s7s6EbVw4j/3CMYfdZvGLlOCPo
	 w9K18jFMruNOJ89JYOJJJIBWDZThDEm0nA8YNuR8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"Harry Yoo (Meta)" <harry@kernel.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Hao Li <hao.li@linux.dev>
Subject: [PATCH 6.18 710/986] mm/slab: restore the rcutree. prefix of the kvfree_rcu parameters
Date: Wed, 16 Dec 2026 15:49:29 +0100
Message-ID: <20261216145345.928042192@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

commit 2197ea27ed0ff25cb294a3e6656ae6e0a23c8efd upstream.

The move of kvfree_rcu() to mm/slab_common.c dropped the "rcutree."
MODULE_PARAM_PREFIX, so rcu_min_cached_objs and
rcu_delay_page_cache_fill_msec became slab_common.* and the documented
rcutree.* names are silently ignored.  Restore the prefix; the
slab_common.* names, never documented, stop working.

Fixes: bbe658d65802 ("mm/slab: Move kvfree_rcu() into SLAB")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Reviewed-by: Hao Li <hao.li@linux.dev>
Link: https://patch.msgid.link/20261120083707.296481-1-zhanxusheng1024@gmail.com
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/slab_common.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -1358,6 +1358,10 @@ void __init kvfree_rcu_init(void)
 
 #else /* CONFIG_KVFREE_RCU_BATCHED */
 
+/* Keep the prefix inherited from RCU */
+#undef MODULE_PARAM_PREFIX
+#define MODULE_PARAM_PREFIX "rcutree."
+
 /*
  * This rcu parameter is runtime-read-only. It reflects
  * a minimum allowed number of objects which can be cached


