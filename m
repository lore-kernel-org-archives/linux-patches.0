Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379490;
	b=cKIM1J7M7jQLqg+eDKnQ1t0HlRcjAl6kL9718eAVcTRi5Cz/oUhAoe96OjgeGTtF0iWn
	 NhAD5NWz8+xvtT5EtcyvTrS/VluOgICOPE7yxcdaUE9m6n6BK6mpGKCFSYcipNjZslH4V
	 gUBQ7hyCqVZNGmath2gqWM3rAESWxV2t0sEmv8UzqKwkUPMICxGDQID5sPmWT1Nsg0RTi
	 47M2Tg1TkLlCmO3430PHjOk1vfgtdljEYWf4ZDPZ9Pcle3pZO4ijq8JytB05T3PtgTmvp
	 KdogG4Zrr9TO88H+7o2wQY540jAWhoA25AiSmcwt9utaA2TGh+8gLpVlqlHvtvkAm9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CJQcGswVNpJ9qc/P8gEcWhw0nANNIdZ7El5hPhFqbgM=;
	b=dhNoxYFnWnANnndOxeJB6dPTezmY2rUH+k2yw9Hl//Nk9z1BGfkzSAPje807D337cVP7
	 rqJBfyyis+nlmixBUJRl125fyqqRhYk/IDpdK9sKSnA1+MQvPwvgvc537EJeLDOq9ies2
	 knNyhPe9H3ZHaSASqZRv5eVTAnP3Dbm8d16i8KMad7E4j/AnXtNmYxAUOHHCUS/inFUlp
	 tHDTv+fDyfgXVuZYl7Uj7tK5WwPSQ8bIFCkoKxAGegkqeHQBUh3N7nr/PhVA5B2mbsHwD
	 JlS9ruuCZQvzUg+gPRW0ZQMLa2R0N+qoow5TNR4zshPGll7dQOixGgoLPl8BctXISZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u1dLHzrd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18A8606A336;
	Fri,  4 Dec 2026 10:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u1dLHzrd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39FCF1F00897;
	Fri,  4 Dec 2026 10:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379490;
	bh=CJQcGswVNpJ9qc/P8gEcWhw0nANNIdZ7El5hPhFqbgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u1dLHzrdC9MHSP5+VI3NWwuF0SgS+TjlzrawzpK93lPYXBnHGnPpl26bgxO6tFpMV
	 6kntIFyMzIkIhxQcN8b6VYnMujEkqyRqAy+HmlQMtXniidI07wt/w4f4loGBNukdZk
	 g5fG2595H2zR5rgz9q3Uh2CsuGZ5ZxIYogtZfS5c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0015/1167] udf: validate vat20->lengthHeader and VAT inode size in udf_load_vat()
Date: Fri,  4 Dec 2026 18:50:42 +0900
Message-ID: <20261204100702.444718409@linuxfoundation.org>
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

From: Hui Peng <benquike@gmail.com>

[ Upstream commit 49f771d14578733a350c45e34e1bc6ad14f56952 ]

In udf_load_vat() (fs/udf/super.c), validate that vat20->lengthHeader is
at least sizeof(struct virtualAllocationTable20) and does not exceed the
mapped buffer or VAT inode size so computing the VAT table pointer and
entry count cannot underflow or read out of bounds.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Link: https://patch.msgid.link/20260919222600.3793513-1-benquike@gmail.com
Signed-off-by: Hui Peng <benquike@gmail.com>
Signed-off-by: Jan Kara <jack@suse.cz>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/udf/super.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/udf/super.c b/fs/udf/super.c
index 9f2b319a754b5..3263b57d61fc6 100644
--- a/fs/udf/super.c
+++ b/fs/udf/super.c
@@ -1297,6 +1297,12 @@ static int udf_load_vat(struct super_block *sb, int p_index, int type1_index)
 			(sbi->s_vat_inode->i_size - 36) >> 2;
 	} else if (map->s_partition_type == UDF_VIRTUAL_MAP20) {
 		vati = UDF_I(sbi->s_vat_inode);
+		if (sbi->s_vat_inode->i_size <
+		    sizeof(struct virtualAllocationTable20)) {
+			udf_err(sb, "Too short VAT inode size %lld\n",
+				sbi->s_vat_inode->i_size);
+			return -EFSCORRUPTED;
+		}
 		if (vati->i_alloc_type != ICBTAG_FLAG_AD_IN_ICB) {
 			int err = 0;
 
@@ -1314,8 +1320,12 @@ static int udf_load_vat(struct super_block *sb, int p_index, int type1_index)
 
 		map->s_type_specific.s_virtual.s_start_offset =
 			le16_to_cpu(vat20->lengthHeader);
-		if (map->s_type_specific.s_virtual.s_start_offset
-		    > sbi->s_vat_inode->i_size) {
+		if (map->s_type_specific.s_virtual.s_start_offset <
+				sizeof(struct virtualAllocationTable20) ||
+		    map->s_type_specific.s_virtual.s_start_offset >
+				sb->s_blocksize ||
+		    map->s_type_specific.s_virtual.s_start_offset >
+				sbi->s_vat_inode->i_size) {
 			udf_err(sb, "Corrupted VAT header length %u (VAT inode size %lld)\n",
 				map->s_type_specific.s_virtual.s_start_offset,
 				sbi->s_vat_inode->i_size);
-- 
2.53.0



