Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910099;
	b=kr3XEnaknBTRz/dw/QFgKrVmRf3qtHlgAVe7uI3OkUoUQQEVx3WkCKC1kYBx7305o84G
	 AljMz8QMcK42vSLev1nuIckOHxDj5E45SKsZ3oGvzmGPkz5qLJDu2p2Y50/lFFkbe/F5H
	 pcS2mGtjLgWrzZO5ffgq0I6H/BkQbjW7GdTszp7lzW+TiZVf2Kmb4Eg27O91DsKxTRZ4T
	 yzDQhor96rGUfRC/jE7WqPEdzDVZe9ycBq9BY3E1qfTfwBTTiri8T7kFbPN2y3/mxIf7H
	 m/UbJ6eitTIWMAG/dSmkwjH7XN/Xe5nwegrp+g08tLBdzE6qQf3ORpQiZcvr6sreyEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910099;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z/ntJhKuN8d1irWKgF3HxlhxVCEdOZxFnWH7OeqSWR8=;
	b=AVv4meymmleOXCjXg0SeDlqOskXLxpaSLaGgzNHl3QhVpSxR9eOQSfp0yXp9gj5vBuTb
	 SrnlZ9mHTtVdg5x/pMQplC4Zcv5SnsfIupq2bxa/QlToMK4N8BBHoAN9yNfnIFVuyCMpK
	 8xXkWT9Z9blsyBi9uWkBs53+Q6qsBlKOPvo3et0gzPWXiTckS0GOzadNGNRJe07Yr0xsB
	 CbF69tNrYNPNgNbNzufKSqLO4MMGJWfhUmjG2MmpKnSLx6OKkzdrsilssqeQ+8jKzOdrm
	 RcP0pAnu+eCCuFmk3sbLwwr6+SMckReb0XIQcVpMP5+PZIUPdT+bIJvvwLyqlVHBktw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nT9yKR48;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F895606A31A;
	Thu, 10 Dec 2026 13:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nT9yKR48
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E39DE1F00A12;
	Thu, 10 Dec 2026 13:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910099;
	bh=z/ntJhKuN8d1irWKgF3HxlhxVCEdOZxFnWH7OeqSWR8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nT9yKR48qxZe6XN5wQNJW24Q6e8b9gJugtKhtYOnMVF+++jEqMZAEjSNfiKI8Lsj3
	 kZT1KGbmXLCaE8PY7wcMspqhOzY4ZILn4H8+DkOsjwleqPLKgLpLEGBphjKrXvEHSl
	 mQctYihyQ/4L18syci/VSTgCNUvoWkAWZoYpR/k4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tyrone Wu <wudevelops@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Wentao Guan <guanwentao@uniontech.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 002/502] bpf: Fix unpopulated path_size when uprobe_multi fields unset
Date: Thu, 10 Dec 2026 14:32:30 +0100
Message-ID: <20261210134023.171968439@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Tyrone Wu <wudevelops@gmail.com>

commit ad6b5b6ea9b764018249285a4fe0a2226bef4caa upstream.

Previously when retrieving `bpf_link_info.uprobe_multi` with `path` and
`path_size` fields unset, the `path_size` field is not populated
(remains 0). This behavior was inconsistent with how other input/output
string buffer fields work, as the field should be populated in cases
when:
- both buffer and length are set (currently works as expected)
- both buffer and length are unset (not working as expected)

This patch now fills the `path_size` field when `path` and `path_size`
are unset.

Fixes: e56fdbfb06e2 ("bpf: Add link_info support for uprobe multi link")
Signed-off-by: Tyrone Wu <wudevelops@gmail.com>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20241011000803.681190-1-wudevelops@gmail.com
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/bpf_trace.c | 36 +++++++++++++++++-------------------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 56a17c04cacde..26e4d00e8ff08 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3136,7 +3136,8 @@ static int bpf_uprobe_multi_link_fill_link_info(const struct bpf_link *link,
 	struct bpf_uprobe_multi_link *umulti_link;
 	u32 ucount = info->uprobe_multi.count;
 	int err = 0, i;
-	long left;
+	char *p, *buf;
+	long left = 0;
 
 	if (!upath ^ !upath_size)
 		return -EINVAL;
@@ -3150,26 +3151,23 @@ static int bpf_uprobe_multi_link_fill_link_info(const struct bpf_link *link,
 	info->uprobe_multi.pid = umulti_link->task ?
 				 task_pid_nr_ns(umulti_link->task, task_active_pid_ns(current)) : 0;
 
-	if (upath) {
-		char *p, *buf;
-
-		upath_size = min_t(u32, upath_size, PATH_MAX);
-
-		buf = kmalloc(upath_size, GFP_KERNEL);
-		if (!buf)
-			return -ENOMEM;
-		p = d_path(&umulti_link->path, buf, upath_size);
-		if (IS_ERR(p)) {
-			kfree(buf);
-			return PTR_ERR(p);
-		}
-		upath_size = buf + upath_size - p;
-		left = copy_to_user(upath, p, upath_size);
+	upath_size = upath_size ? min_t(u32, upath_size, PATH_MAX) : PATH_MAX;
+	buf = kmalloc(upath_size, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+	p = d_path(&umulti_link->path, buf, upath_size);
+	if (IS_ERR(p)) {
 		kfree(buf);
-		if (left)
-			return -EFAULT;
-		info->uprobe_multi.path_size = upath_size;
+		return PTR_ERR(p);
 	}
+	upath_size = buf + upath_size - p;
+
+	if (upath)
+		left = copy_to_user(upath, p, upath_size);
+	kfree(buf);
+	if (left)
+		return -EFAULT;
+	info->uprobe_multi.path_size = upath_size;
 
 	if (!uoffsets && !ucookies && !uref_ctr_offsets)
 		return 0;
-- 
2.53.0



