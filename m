Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868491;
	b=yt9xim00B7vcQL7osU/D3ojSchqafxnitAAeFRG0LuKyTEhZoDncTauEgSosSFlJPhHH
	 DJibvIttztSsswE83LsBq52EVr8WOlMRpAzizgTRxk0DHYDmfFD9ZVEFu5s6BIsDTnSRm
	 4tyZhe0un00lZBkcsctVx2jq1srnKaXTn+vc4rklKHJBkmBUUCQvp6RrMPo9PaDYdy97u
	 b/CYnXUOV8xWwRzwUbYn+iH5bz6ZT9a/AYqSa90UyN4c5i7s8lga0AIGbjwraIcPp2UmI
	 8AWV5UjYq+K5XA0tC6DBQdSb4VhCuBJc9Yo69q3elgFaTQN6sBciBJbaTHjz3TkoFCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kIbK56V6fPip7vUVQVGDZYuKswJEIs9bHzhRImxjzUE=;
	b=0S5P9M6GWm6utsDmcaxdEmvW34KrdJiSWGFJDovo8nt5jwaERn70oSc649tCetuYZpZ8
	 XZTY9wowH4Z1lfYMW5hFwJqIUhq7Pg0N1Bz/rAF3h9UY5fORlokswqH+sKtEXwCSTzVs/
	 1OzDqMwJmoN1e0zrUj4KQNIhsi3HYBEFq4TCjSr6NEqskRxJ2zIOIv/nwFR9tpj48KcGv
	 HHlfSQobqaDrvDMRwchpKR8zQYnRhwH4S46PB3De+lMKL1FSmknbM0s6XdISpLsUiYTNJ
	 IQ3aakPp7aQMnb/oULRmSRRwWwUtx3GRPx/2hyxX8r1OIXIGJt8H7wLOilCd1cIVzGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2TndC4OX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F1A606A31A;
	Mon, 21 Dec 2026 15:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2TndC4OX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56BE51F000D9;
	Mon, 21 Dec 2026 15:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868490;
	bh=kIbK56V6fPip7vUVQVGDZYuKswJEIs9bHzhRImxjzUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2TndC4OXpQt9fOiwEkNl2/ZQvNxV3gubnERNNGSSr7shAlm5ENsLYNxZ5A+B5XuAH
	 ZSGp079Y1QAaWg5feqiNZIa+nj8nijnaPoDnAk6rClqxnyVgchzLIt6P3hgZM2gEnO
	 RF1QUrzpO4Y+hxwvFHRBioxZ23j2BasGQjg6i5cE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Wei Liu <wei.liu@kernel.org>
Subject: [PATCH 7.3 019/359] mshv: Dont free overlay pages after a failed unmap
Date: Mon, 21 Dec 2026 16:48:39 +0100
Message-ID: <20261221155106.455054836@linuxfoundation.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

commit 9af12366007691bfd3d47c0f1db20a06bf984c78 upstream.

On L1VH partitions where the VMM can provide overlay GPFNs, the kernel
allocates the VP state and stats pages and supplies them to the
hypervisor as overlay locations through hv_map_vp_state_page() and
hv_map_stats_page(). The hypervisor may write intercept messages,
register state, and statistics to these pages. Only a successful
HVCALL_UNMAP_VP_STATE_PAGE or HVCALL_UNMAP_STATS_PAGE confirms that the
corresponding overlay has been revoked.

hv_unmap_vp_state_page() and hv_unmap_stats_page() free the overlay
page regardless of the hypercall result. If the unmap fails, revocation
is unconfirmed, but dropping the driver's page reference may still
allow the page to be returned to the allocator and reused. A subsequent
hypervisor write through a retained overlay could then corrupt an
unrelated kernel or user allocation.

Free an overlay page only after the unmap hypercall succeeds. On failure,
leak the page rather than return memory that the hypervisor may still be
able to access. This matches how the rest of drivers/hv handles pages
whose state is unknown after a failed hypervisor operation; for example,
hv_free_page() leaks a page that could not be re-encrypted. Log the
leaked page in both helpers, as some of their callers discard the
return value.

Fixes: 19c515c27cee ("mshv: Allocate vp state page for HVCALL_MAP_VP_STATE_PAGE on L1VH")
Fixes: d62313bdf596 ("mshv: Introduce new hypercall to map stats page for L1VH partitions")
Cc: stable@vger.kernel.org
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Signed-off-by: Wei Liu <wei.liu@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hv/mshv_root_hv_call.c |   28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

--- a/drivers/hv/mshv_root_hv_call.c
+++ b/drivers/hv/mshv_root_hv_call.c
@@ -651,8 +651,18 @@ int hv_unmap_vp_state_page(u64 partition
 {
 	int ret = hv_call_unmap_vp_state_page(partition_id, vp_index, type, input_vtl);
 
-	if (mshv_use_overlay_gpfn() && state_page)
-		__free_page(state_page);
+	if (mshv_use_overlay_gpfn() && state_page) {
+		/*
+		 * If the unmap failed, the hypervisor may still be using the
+		 * page as an overlay. Leak it rather than handing it back to
+		 * the page allocator.
+		 */
+		if (ret)
+			pr_err("%s: failed to unmap partition %llu vp %u state page type %u, leaking page: %d\n",
+			       __func__, partition_id, vp_index, type, ret);
+		else
+			__free_page(state_page);
+	}
 
 	return ret;
 }
@@ -1003,8 +1013,18 @@ int hv_unmap_stats_page(enum hv_stats_ob
 
 	ret = hv_call_unmap_stats_page(type, identity);
 
-	if (mshv_use_overlay_gpfn() && page_addr)
-		__free_page(virt_to_page(page_addr));
+	if (mshv_use_overlay_gpfn() && page_addr) {
+		/*
+		 * If the unmap failed, the hypervisor may still be updating the
+		 * overlay page. Leak it rather than handing it back to the page
+		 * allocator.
+		 */
+		if (ret)
+			pr_err("%s: failed to unmap stats page type %u, leaking page: %d\n",
+			       __func__, type, ret);
+		else
+			__free_page(virt_to_page(page_addr));
+	}
 
 	return ret;
 }


