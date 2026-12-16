Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435842;
	b=Z9DOwburdl26r7IpVIT8hNrrOuasVinYi8AAX8NbSaG7rOZ4rm13cmkt+qhLy1Kn++vc
	 u4XZmyZZszUTQkrt6E4W6Caqsrk60eD5/HTEulYwtj/TMSgRokvfxEYxUW887yYQFQoA3
	 0C3UpsXmiWFbj1XIz/ZSddgPmO2qSLoDCpB0JB1taHzQ1BpvStPXoLd6gpXq4dXuMLxj+
	 b8TvbC4wZtIG5vKCYP1c8+NZ1wP+3MZaOFwroz/fc2U8EckyzT6rwCrwQr5WVmx9ycO/T
	 rOS3/JsYJKr13pOBdJVRkfZrW/6IwPP/06f2gC2HHHV3NDnnlVooHc1z3uL6TsWtnAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZDf7www2128CA1JKOGyswXPWUXpujjBQag14F1ExY8s=;
	b=F0zs+/6xqHHpu0iX9IasLUY3o7RalwSmRNQ1vtTB35MHVbrVktvgqdHUsML7rk0iVDie
	 5BEZ/93p1k60cNsnDB0PTa8GGe0dxGi4QFuUAFoKUbyZw1c+F1iTHUliu46OCyP0I2gKA
	 AGNDvmGyotONh8W0jkbrMbCpZxmPw1RFhZe7mgW+8p/VjJDsvahWUoh11IzTfmKpzrUhn
	 kRy1p9aoJvqNqUEPkfFOt8cevRAQv6Pl4YAvdWT6iXbl+yaGg5eFmGNlfEAIMMftFbLxk
	 bQWQmU/FJ1LCtjX0PemkfFZjacelhIsuwMb/E1JMuTNMm9/RWgyoV+PGv8YkC8YVFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dXYav5gd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6A7606A320;
	Wed, 16 Dec 2026 15:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dXYav5gd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 471921F00936;
	Wed, 16 Dec 2026 15:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435842;
	bh=ZDf7www2128CA1JKOGyswXPWUXpujjBQag14F1ExY8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dXYav5gdftgnakvc/OorEsp7Bh+z3+L8ajDFkJUlFG+o0TlAMp5JfIIvFogo9YrSM
	 LYB1LDpCMIWTK+wg0yqFNeMWlpcqVq4PVS+i1lA7kff6BoB2PLPKvW8nBkQfF+r6I0
	 5vs+21iaZpDR1R9h2oI9FFvWMWMUJAq9HEesbugQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"Harry Yoo (Meta)" <harry@kernel.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Hao Li <hao.li@linux.dev>
Subject: [PATCH 7.3 0843/1124] mm/slab: restore the rcutree. prefix of the kvfree_rcu parameters
Date: Wed, 16 Dec 2026 15:49:44 +0100
Message-ID: <20261216145403.953842231@linuxfoundation.org>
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
@@ -1367,6 +1367,10 @@ void __init kvfree_rcu_init(void)
 
 #else /* CONFIG_KVFREE_RCU_BATCHED */
 
+/* Keep the prefix inherited from RCU */
+#undef MODULE_PARAM_PREFIX
+#define MODULE_PARAM_PREFIX "rcutree."
+
 /*
  * This rcu parameter is runtime-read-only. It reflects
  * a minimum allowed number of objects which can be cached


