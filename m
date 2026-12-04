Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388308;
	b=qL1Jz95hRUyhLSDACKXpN1fFfTXTYhHWAOTBsNOIw5eBZSyzQb+yHKlAyLuNCd+JkXDO
	 Wq/VknZXU9DcHpgy2igowRx8XzWcVEBgpMKbcbHRVrr3e/hmcv3P9PURON2JTe/pWeiy3
	 2UhSXm0t9yHiYsE/OJKVcHr3OjreeEfJBWQip6/xs+QwNtWFBxnrpJzYKBM4EDjY9H0AU
	 9B9f1oy4qIIBu1rlyAM4xy5971hi2vETk93Ximhf1+wrYIAX3EgyrKrlFOe0btImRifG3
	 8ZEgqwCBwVPKMg2W3DEDFWiXWr0LdUGqNXUeTEiYSt6nEEDdVt0WgZBdULG7JCfKocg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XUX5UpUcEFMs6f0/x6Zj7SUYnqZyNcsiOvVYyHT2LB4=;
	b=jqk/wdaQRumki9a/b82wo6iHSNd1lRu+7wGGaHN2h5A8txFMALUIlwjbpNT/9WkVMgWU
	 jQJL126iAKP66Lgf5by0j4IfTtVXXWLzO3u1bH0jJOlxoDGPTwfstNoIkda+fQuIncEco
	 FlL8d2WC9An4lgqNz6eEhlUb4PlHLs820jqFBMKLqfsVfXNmwxaDCTi+kqrbF1rzyZ7bL
	 qP6/+TpqDXH96XNUcIlVPpA/8Nnm1dTRjEn8TbrzTgLMl1DbQp2sdJ+d1bAlpsy77fBBm
	 uMmnoXArS8oPx4DriEyLwoqQUX0tEuaFH0pdfv0n3Ce9Syloac0H6MD8i+rwfN2vexA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SHZHKeDN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E949F606A32C;
	Fri,  4 Dec 2026 12:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SHZHKeDN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7451F000CE;
	Fri,  4 Dec 2026 12:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388307;
	bh=XUX5UpUcEFMs6f0/x6Zj7SUYnqZyNcsiOvVYyHT2LB4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SHZHKeDNKCTpW0AIOEoF6DzQ4AAUHOZTx5Xwih7wNXeuy44yVHD58baTkpOWeKH7h
	 E1Q4dMyRJV0sT+4Zi84a5UfgKBybURElf8xna0Vg3xDpbTcI3lu8sVs8nI+tS8XvjL
	 surKyhzUZT3EHxY1Z64APBc/hRA80QDMHfnMAZBU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.1 0565/1059] dm persistent data: test return value of node_copy
Date: Fri,  4 Dec 2026 19:01:36 +0900
Message-ID: <20261204100658.801005721@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Mikulas Patocka <mpatocka@redhat.com>

commit 624d146d97c5fbe7200ef4b2dd5350ecf57d6b79 upstream.

There were 3 places where the return value of node_copy was not tested.

Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Cc: stable@vger.kernel.org
Fixes: c671ffa55d8b ("dm btree remove: change a bunch of BUG_ON() calls to proper errors")
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/persistent-data/dm-btree-remove.c |   13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

--- a/drivers/md/persistent-data/dm-btree-remove.c
+++ b/drivers/md/persistent-data/dm-btree-remove.c
@@ -252,7 +252,9 @@ static int __rebalance2(struct dm_btree_
 		/*
 		 * Merge
 		 */
-		node_copy(left, right, -nr_right);
+		ret = node_copy(left, right, -nr_right);
+		if (unlikely(ret))
+			return ret;
 		left->header.nr_entries = cpu_to_le32(nr_left + nr_right);
 		delete_at(parent, r->index);
 
@@ -314,13 +316,16 @@ static int delete_center_node(struct dm_
 {
 	uint32_t max_entries = le32_to_cpu(left->header.max_entries);
 	unsigned int shift = min(max_entries - nr_left, nr_center);
+	int ret;
 
 	if (nr_left + shift > max_entries) {
 		DMERR("node shift out of bounds");
 		return -EINVAL;
 	}
 
-	node_copy(left, center, -shift);
+	ret = node_copy(left, center, -shift);
+	if (unlikely(ret))
+		return ret;
 	left->header.nr_entries = cpu_to_le32(nr_left + shift);
 
 	if (shift != nr_center) {
@@ -332,7 +337,9 @@ static int delete_center_node(struct dm_
 		}
 
 		node_shift(right, shift);
-		node_copy(center, right, shift);
+		ret = node_copy(center, right, shift);
+		if (unlikely(ret))
+			return ret;
 		right->header.nr_entries = cpu_to_le32(nr_right + shift);
 	}
 	*key_ptr(parent, r->index) = right->keys[0];


