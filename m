Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379565;
	b=VBEhHkDktwX6R8LC7eeiYh0dlOT+6yqRJ228JoZtJ3dvyUrhhAmPpdMJKu03Q5W4WsbF
	 ctdH7lvj9MUYNcLQiI3T0jvOCcmVmh3gbq4FpEmw8JQaWMpuc1RwjNwZo4I/UXS20Rkyn
	 6Juv3V5tjXUyXtsrcJdtQP+3VjgpCJLBy+yekspkcj7ZWuXoTuNQyeR10i9meD7lTjS2N
	 8ttjghZRD/ErhLhroLy1f4i9rY55NfrPExEbuZ4KhANu0FbFr7n3z+JVSmrVVLvWp3lZi
	 XBwstsdAKgzpAgElBOR6bvRoBbOMLH/2FnHbG7GXF7u18phvTr0krkTTm/o8vKBo1ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u5RIMJsUQcyqEiYBqc/WWb+tLNd6Sn121DOXCmFL3/M=;
	b=lRX5bSE9R7SMG/phIdx42iy8NsPMh9QdudRtph8ipZ+g9tnPXDMn24MJzUaWL4zKLtld
	 Dej9Xtgg6dnFM9hnAVQ5D+nxehM5yTQf6qB0cRIbnUIKsg7jBqbhJZc5v6ETGJ683l30A
	 m7W4jMyBdVdwmy+7FrvBT1/nY9dHqJQpyp7GwdOQ04plxe5sLqmwDDavoufnlxITCcW6g
	 /3c4Iiz9O9yu4o5U8fzbB4Ld/Ht9tHrDd52vfR3NsqGzEwyBT1YQG31gezPQqhVxynbER
	 wlYI0lTFcb2zZ1E+I2209kP2sVYleZFAfpgjOluOL/f87h37BpTqw72rKfd9iOoGP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pqUE5oCe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AE9606A322;
	Fri,  4 Dec 2026 10:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pqUE5oCe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0CBA1F000C2;
	Fri,  4 Dec 2026 10:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379565;
	bh=u5RIMJsUQcyqEiYBqc/WWb+tLNd6Sn121DOXCmFL3/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pqUE5oCerZT0bmXHR+o8QW6UdFaBSj7YeNVnBmqAft1Hmm9AaaI31pcRqriX2T1b/
	 q8jkmf47MmYlsjKXMORaDg4eGlWvk+iC7X3TrDD04jA4R6Bvp6hAGfvZmHbqNDyNQ7
	 LQWCKRNfDu+1Oww2mh4X7RyJjsUN3EEGbLKxIL2Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0017/1059] udf: validate vat20->lengthHeader and VAT inode size in udf_load_vat()
Date: Fri,  4 Dec 2026 18:52:28 +0900
Message-ID: <20261204100644.475486325@linuxfoundation.org>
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
index 7dfa6f97e146d..16a213542582a 100644
--- a/fs/udf/super.c
+++ b/fs/udf/super.c
@@ -1225,6 +1225,12 @@ static int udf_load_vat(struct super_block *sb, int p_index, int type1_index)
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
 			pos = udf_block_map(sbi->s_vat_inode, 0);
 			bh = sb_bread(sb, pos);
@@ -1238,8 +1244,12 @@ static int udf_load_vat(struct super_block *sb, int p_index, int type1_index)
 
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



