Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914593;
	b=hCJ9AuF6PVpYT+Sb0Lt6YmKvDT8XnOJDu5mTgAOa8xmU2Q/MKoeNDwZGODrtFskLxajw
	 GEB2NoxIqHtNbW7nY+wQriB9m+j0tra69NdPZmc04r0HwQC1O7At43c1/m2ynGKxRZmam
	 9LVytBr6OFLmNNVV0na5NIZnBMXYFP4rN/8Vnbae+aDo6b2FpRy8itMmfMEdnLWMiDxai
	 JkFUPlCiEi7Ui7FqFfANVA3ssjnOkb48jcKapWG/1KjvhXmUoDfxtfIqu3CpR90IA6m9q
	 CXtRTEdsoTSNNQv5dUfT4YhtoPe/tfaPPPdIxg48vA1jnYZAvSMZ11jO/eDRAuLtQPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914593;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M8qSRkpO944dH92z76pX2nlcuhtZfpNaIQw4iQ47Pyc=;
	b=HCBrN9g9zAs80E5bI2KnW/t+cvyP4/BukSPNk2AaKypTcdaaEZ6FilVjR4MejdjeOHMt
	 +tipg9PW3bpoRfCP4nlte5pQNosxFztYlAh7344iiogzpO0HkJiglYqCffOs0BodYx/+V
	 l7A9WzulJyzhu6YN4MxlbFTVRwzWQ9CBtbpuGx+ZVhM/a/ap6/iXPMf/wI0Libd1FIqnL
	 s1IBtH21afKaqq9Ozvgv8OmCFpoMqN0OMwyIEAB4bnIO31sDL9fBpcFDw8aSZ3a9F9k9r
	 Kayuwte5yvEa9L/pFojUsU1QeVrfEB94V7K/K4aT1nqB8i5I948SpvZRzxI7Fx+JibQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CkaE+wEo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9656606A325;
	Thu, 10 Dec 2026 14:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CkaE+wEo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3F41F0092B;
	Thu, 10 Dec 2026 14:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914593;
	bh=M8qSRkpO944dH92z76pX2nlcuhtZfpNaIQw4iQ47Pyc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CkaE+wEokk3oVUUWF0XteGIXDwfM8Gl9xmFi38vvRmBg8hzxk/lua6aBNVtaYwMJm
	 dqW//mJFYyAvhkoCyefzBL0bulcD930V7+9kZFejpBMga9L7Mh1xFQD33ScbYKR1NN
	 93GP0/hWAV/yNIqIW5ZglovQPMW9IXIAAsvoBZpM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 324/592] bpf: Dont let bpf_arena_free_pages() see a half-set user range
Date: Thu, 10 Dec 2026 14:36:35 +0100
Message-ID: <20261210134040.632241556@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
[ sashal: Added a local user_vm_start snapshot via READ_ONCE() in the much older arena_free_pages(), since the upstream context (spinlock, range tree, memcg locals) doesn't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/arena.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 5daffb7167925..ddc58f22d1008 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -515,6 +515,8 @@ static void zap_pages(struct bpf_arena *arena, long uaddr, long page_cnt)
 
 static void arena_free_pages(struct bpf_arena *arena, long uaddr, long page_cnt)
 {
+	/* The first mmap() may be setting the user range right now */
+	u64 user_vm_start = READ_ONCE(arena->user_vm_start);
 	u64 full_uaddr, uaddr_end;
 	long kaddr, pgoff, i;
 	struct page *page;
@@ -522,8 +524,8 @@ static void arena_free_pages(struct bpf_arena *arena, long uaddr, long page_cnt)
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



