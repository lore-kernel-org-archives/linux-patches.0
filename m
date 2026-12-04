Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385407;
	b=mBs1vuELSJmUzQ6H+2pBdGuJR8nCSsrf2SSAoHQmMhju++Ds4LiH0gtFaVRya/kTMMDr
	 zBJzF/wPNN87oLlKnL6WlFf+khE6KrQ3tzyIJv9VQmxWG33XspVf6fxJ0yFMr+kaSbTSi
	 ghZlmOsGziTjKSOJI0XM2I73XuTFc+9gi9qLrTTcH4COpK2KrZCQcPUmiuBvZpwmdljer
	 aFJ1YPiuAc74aU/w7jP3MvelekFY3YuvV8YD7lKfG+wq2d57M+S3KPUd5RsIJ/b2dTSwY
	 3BkbDNgyQQCLe2foPJD4jlFw4umH7iwOWegYc36z3H7GRJ7qzsqglYkhfJ80Q0Z5WFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o/3qWptD/nFXpVz9qI8+ZTFCJAxxj6ziaqU/1o8jKNI=;
	b=Fl7zbDxwcS2MG5v/ZitgG0Rqgl4Q+RV6ryzrRCMuhBmeEbuvVMIvSjat5bkP4H7+KPdG
	 eRG4DVm5Vq5xxiysP6TK1m0Wfi/i5jTgBRJqSzYrpTf2SUWmw8YFrzQPG4zbWWWDsSBj7
	 sKGCpvLqEzuSG+QywPRktjTG0RZ1S4uYS4xRgBAnCn62O+N0Or63rxwGiQR/UklbQPy4F
	 kPUuNPDGQguL6CFo4En8y0I4rHexK5S6MP0xUcldOQCvlOc/ZJE8ClYTT183sSLWmxK6B
	 7yfmlnfJxTEH41KD/6HLXnTBWThTb30GaYoCJMiBzMG3d3vuJxI7cpp2bRf206E1JjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IhBDkWwj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E819606A32C;
	Fri,  4 Dec 2026 11:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IhBDkWwj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 876221F000C2;
	Fri,  4 Dec 2026 11:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385407;
	bh=o/3qWptD/nFXpVz9qI8+ZTFCJAxxj6ziaqU/1o8jKNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IhBDkWwjcPa0P/Re2+HQQryaCV/3jGLS3sMCxKxlmE5W00B7m0jqthEVDM9I9NpWB
	 yM8z5NI2BHYbsIo03vfj/Bxg52warwdvBP8y9Eyg54pbgQGv5tKCxjqjIwSgpmerH4
	 43OnXgppXZK3U0kCbL+lL0/PAHLCpB8CYfOWXf+8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Zi Yan <ziy@nvidia.com>
Subject: [PATCH 6.6 0503/1167] mm/page_alloc: detect zonelist rebuilds from memory hot-add
Date: Fri,  4 Dec 2026 18:58:50 +0900
Message-ID: <20261204100715.163859127@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Gregory Price (Meta) <gourry@gourry.net>

commit e5db040c3d09c5d85dda70f736d4d1a6714b741e upstream.

The zonelist_update_seq retry was limited to CONFIG_MEMORY_HOTREMOVE,
presumably because only hot-remove takes zones out of a zonelist.

However, build_zonerefs_node() rewrites the zonelists in place, so
onlining the first block of a zone shifts the entries that follow it
in every zonelist containing that zone.  This can cause a spurious
allocation failure for a __GFP_THISNODE caller.

For a node with only ZONE_NORMAL, onlining its first ZONE_MOVABLE block
rewrites the node's ZONELIST_NOFALLBACK list as:

  [NORMAL, NULL] -> [MOVABLE, NULL] -> [MOVABLE, NORMAL, NULL]

A concurrent GFP_KERNEL | __GFP_THISNODE allocation can observe the
intermediate list, skip ZONE_MOVABLE, and find no eligible zone. With
CONFIG_MEMORY_HOTREMOVE=n, check_retry_zonelist() returns 0 and the
allocation fails even though the node has free ZONE_NORMAL memory.

Gate the sequence checks on CONFIG_MEMORY_HOTPLUG, which covers every
configuration that rebuilds zonelists after boot.

Fixes: 3d36424b3b58 ("mm/page_alloc: fix race condition between build_all_zonelists and page allocation")
Cc: stable@vger.kernel.org
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
Link: https://patch.msgid.link/20261101021340.2251928-5-gourry@gourry.net
Acked-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/page_alloc.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -3654,7 +3654,7 @@ static DEFINE_SEQLOCK(zonelist_update_se
 
 static unsigned int zonelist_iter_begin(void)
 {
-	if (IS_ENABLED(CONFIG_MEMORY_HOTREMOVE))
+	if (IS_ENABLED(CONFIG_MEMORY_HOTPLUG))
 		return read_seqbegin(&zonelist_update_seq);
 
 	return 0;
@@ -3662,7 +3662,7 @@ static unsigned int zonelist_iter_begin(
 
 static unsigned int check_retry_zonelist(unsigned int seq)
 {
-	if (IS_ENABLED(CONFIG_MEMORY_HOTREMOVE))
+	if (IS_ENABLED(CONFIG_MEMORY_HOTPLUG))
 		return read_seqretry(&zonelist_update_seq, seq);
 
 	return seq;


