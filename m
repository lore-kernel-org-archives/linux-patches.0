Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912457;
	b=Ly69Qp18NQ24C3udqImQCCpIAaWekHbuOckUXinKY2WWdw0SLwihRpRx+ggPHwlWwOyy
	 EKQZN+HTjpCf8F/LIGY1PEB5rji2BvOghUNNCcHC6DbKgAWfSJtOZKBPnLQWyUBREZ2bt
	 GzRCnHjeTS8Iw8g08KhTUHDSMf4WHQOU+ikV5dzCgE/8jKzAICAsfIAyAg3f9bJUfODK8
	 gBJ7F5d7tRU5PVvPNvTqcSA+5LI0kkrmP5rEPQ5AoEoUdGfIK8ra9+vzyN9soUW/0EobY
	 VYfE/WkviXrNjJHcKhtIO4JoPAGAERCTcUt0+6cA0+ISTVjPYVQdmHmKzbvqcoixkvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ubdUV1L0ZN4gIsHcfu6Vq+f2mLnIkynt38Nc0vElSJw=;
	b=PXzRYnjytEZIptPQDQPzyId7HocUzhqvRKHHgZTPVCbvr+cUn7GKLxbM/rBA+81ZDXK8
	 GJrVtWBM0LQsA0IEoHdlCQqVrOvaXT77t25/FED8HCModh/f0lKulXFMpE9Nk2S+xMLJy
	 oK4yKwzluOlyBXap+YzMxsd9dajMxIXGBpFSHASbhTycut8BaqEm+HCEY7GSYyGt3+fS/
	 Q6kbdVGAKf1EQiYAV057w+lWbzs/cfgm04+28QxJmI3j8iYOeUmYamC/WQxDo7EY7zmP2
	 oBppyLJuEDhPfOfpDm4NUlwFz1aSQ9sON/JmktND/8GRkabXRiNFs921nt1OhyUus5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0fFANOHb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE35606A31A;
	Thu, 10 Dec 2026 14:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0fFANOHb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6201F0092B;
	Thu, 10 Dec 2026 14:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912457;
	bh=ubdUV1L0ZN4gIsHcfu6Vq+f2mLnIkynt38Nc0vElSJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0fFANOHbGJbaqAzBRsGDnPypIPVFGmMCyMI40w4WpSded1Re/K264bL2iDeNWiu6N
	 0kGajVNa+u765mmuyM35ewq7gEqQoKNYbPK35qhkFLvpZFRqAI7Qj3QVpqCOnJcAvQ
	 tHfWQLkJvQuGBQrH4eabnyGnQCE/abudzFebzy6E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 322/588] bpf: Dont let bpf_arena_free_pages() see a half-set user range
Date: Thu, 10 Dec 2026 14:36:34 +0100
Message-ID: <20261210134040.284669583@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 52498f14c2d26d67a9bf06998b797900827a06ad ]

If map_extra is 0, the first arena_map_mmap() sets user_vm_start and
user_vm_end. It holds arena->lock, but bpf_arena_free_pages() reads both
fields without this mutex. The kfunc relies on the verifier, which rejects
a prog if user_vm_start of its arena is 0. But this check covers only the
maps in used_maps. The kfunc accepts any trusted pointer to struct bpf_map.

Thus the kfunc can run during arena_map_mmap() and read user_vm_start as 0
and user_vm_end as vma->vm_end. Then min() does not limit page_cnt to the
arena. arena_free_range() unmaps and frees pages of other vmalloc areas.

Read user_vm_start one time and return if it is 0. This value means that no
range is set, because arena_get_unmapped_area() rejects address 0. If only
user_vm_end is still 0, uaddr_end is 0 and the kfunc returns, as today.

Fixes: 317460317a02 ("bpf: Introduce bpf_arena.")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261101190535.1454146-5-alexei.starovoitov@gmail.com
[ sashal: Adjusted context lines for an older tree lacking the sleepable parameter, memcg handling and arena_free_span; the three-line fix itself matches upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/arena.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 5d0cb5917b3dc..91a595850990b 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -523,6 +523,8 @@ static void zap_pages(struct bpf_arena *arena, long uaddr, long page_cnt)
 
 static void arena_free_pages(struct bpf_arena *arena, long uaddr, long page_cnt)
 {
+	/* The first mmap() may be setting the user range right now */
+	u64 user_vm_start = READ_ONCE(arena->user_vm_start);
 	u64 full_uaddr, uaddr_end;
 	long kaddr, pgoff, i;
 	struct page *page;
@@ -530,8 +532,8 @@ static void arena_free_pages(struct bpf_arena *arena, long uaddr, long page_cnt)
 	/* only aligned lower 32-bit are relevant */
 	uaddr = (u32)uaddr;
 	uaddr &= PAGE_MASK;
-	full_uaddr = clear_lo32(arena->user_vm_start) + uaddr;
-	if (full_uaddr < arena->user_vm_start)
+	full_uaddr = clear_lo32(user_vm_start) + uaddr;
+	if (!user_vm_start || full_uaddr < user_vm_start)
 		return;
 	uaddr_end = min(arena->user_vm_end, full_uaddr + (page_cnt << PAGE_SHIFT));
 	if (full_uaddr >= uaddr_end)
-- 
2.53.0



