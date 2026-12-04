Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387954;
	b=5OsbSeCxtYe5hvCcUmv0AYdxKPQOUAy8M9RbpO2HFEQwcZJJCERtb9bjv5BHQ7eD7ufO
	 VkMwlsefa1U2//ZuGc54O1qrDKrOY4pFlKjwwSb9rpzn4I/xYqAv7Uyw/o+K9dDZIYGBk
	 v9O4Vq0Dtg2yc0hNkkap8KI+mR6UT10a5qrJf6/k3pcYFMptJsR/ZunuL/vUh02+XDCQf
	 YrH7bQfKSkArJcxRialxrkTVcrYg5wUuOWKhUMKz9/f0t9njY0rL5xL+0376qsqxVgOML
	 xob9+LGk3nJMLHEmoiryT5M7Lk6FHXaEheSXkQs5fT0hjY0U0S/V2u29ZAzsHeGrelw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TZyI1TOCkWxgLCWunkYB++YKY4YDKK4dkjrqb01e/qc=;
	b=r1DpjfaW8XPHn+ntBz4aEOhSdfvk7OOXa4YJVCQ4awv9ySlkZYbfH4CRYdFPKcj+kOpe
	 A+87LENM5vONeAWf254M6MIBUUIHgNRb79fe2kG6U20q/VtnjhqJa/YSe2a30GO9yEs8x
	 gfnt7bnDuEkz7vLlbOcw7qgk2gTr36piYkBrWZe8Qbk90gPsvaqbKkXsDIUkkHYueqch9
	 LYvCiyKsHS2t7pGmsId5Vp1algmJGw+dwECr6TiGm8rOF0dSUJAew9ToMES15InLsyofp
	 IhCIzNpJN3ONlVfSGVVdGeGlEfiGdpS832Epfv3Y/rxJgKKR1S7EHQQLGh6msJzmZlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q9ehWTna;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381F4606A32D;
	Fri,  4 Dec 2026 12:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q9ehWTna
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC8531F00937;
	Fri,  4 Dec 2026 12:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387954;
	bh=TZyI1TOCkWxgLCWunkYB++YKY4YDKK4dkjrqb01e/qc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q9ehWTnaUvmhHHdl68tsFIn8yM4OXikyXH8c+I7gTzZuVIKvPt/OT6EuWuETJ16Zr
	 Tvv+IAaeEhX8rj9GTa+itz9MzoA3BSj4G3Wwzu8h3oVufk4+/rylS87aq7Ueun3c9S
	 Gvn1WI19TTFiIYaPWi8ktnPOJmTBzga30g9+YcRg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Serhat Kumral <serhatkumral1@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0426/1059] RDMA/mlx5: Validate priority in STEERING_ANCHOR_CREATE handler
Date: Fri,  4 Dec 2026 18:59:17 +0900
Message-ID: <20261204100655.364446736@linuxfoundation.org>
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

From: Serhat Kumral <serhatkumral1@gmail.com>

[ Upstream commit bb75e5580b15cd23ededf15683a5ad67d7b61aab ]

In MLX5_IB_METHOD_STEERING_ANCHOR_CREATE, the user-supplied u16 priority
is passed directly to _get_flow_table() without an upper bound check.
This can lead to out-of-bounds array accesses on dev->flow_db priority
tables.

Check that priority does not exceed MLX5_IB_FLOW_LAST_PRIO before calling
_get_flow_table(), matching the existing validation in raw_fs_rule_add()
and mlx5_ib_create_flow().

Fixes: 0c6ab0ca9a66 ("RDMA/mlx5: Expose steering anchor to userspace")
Signed-off-by: Serhat Kumral <serhatkumral1@gmail.com>
Link: https://patch.msgid.link/20261018144907.20123-1-serhatkumral1@gmail.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
[ sashal: Kept the branch's existing kzalloc(sizeof(*obj), GFP_KERNEL) line as context instead of upstream's kzalloc_obj(*obj), since that helper isn't available here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/mlx5/fs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/infiniband/hw/mlx5/fs.c b/drivers/infiniband/hw/mlx5/fs.c
index 1070d42df312b..f098a07f44d6a 100644
--- a/drivers/infiniband/hw/mlx5/fs.c
+++ b/drivers/infiniband/hw/mlx5/fs.c
@@ -2428,6 +2428,9 @@ static int UVERBS_HANDLER(MLX5_IB_METHOD_STEERING_ANCHOR_CREATE)(
 	if (err)
 		return err;
 
+	if (priority > MLX5_IB_FLOW_LAST_PRIO)
+		return -EINVAL;
+
 	obj = kzalloc(sizeof(*obj), GFP_KERNEL);
 	if (!obj)
 		return -ENOMEM;
-- 
2.53.0



