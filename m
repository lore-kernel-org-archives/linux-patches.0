Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384317;
	b=X6htvFniGDkq4jWD7ldpT0FAd/dNfPMToMkyOKARCKCUYk+Cq5f7Fe1gqYGVupRvmeJ3
	 8NaZs9FZ7SlHklsqJaffRy24ewXyalT9r83jCocUJHLcEowzI21y4aWXU+c+nxb4rN7bp
	 4YK9TjOCa5lzOCLnigE7sMka781W4O9j9zEhq9FgZIf2EsWk083ZI0Hsj1IXFobzZs/z4
	 awhyrASP8l1yxOp88QPtxvD+wqqQdaymX+yWryGhucZztSpPPSQFg5Vq2fm+66m3Fk7ua
	 smuGK7IIok99IFQ4Z32YPT9liTLGj+NJR7XBBVA412ctq1T2FTUeFalBRCw/WrvQylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=33U9YfzVb49CM2gaQKwYat5llpHpoe7sUyQtIAJ3M4s=;
	b=jDVnNG2uz0C2ibH3beOvXFL0Pp6fXAmqlfpRJnU2qUuLZitxycOwQqG0hW5/QOpLJdm2
	 y9im9sLzkXLdLcJZMX2Jq9Txn0P1nGsLio+KxVJ23Svu1HLpYAX7rEfVs2a4J6tGQjz3a
	 jE8mMto9khp/Eiw51vOKTmv99vcm2Z5EkTUoAyjswf1Tdsv7TTwwp3CZRUrV3SnecFaxj
	 IDiaIPLle4INqltgJQ7reRVWhPDnLyS75SthF2R4+FHaoHI9+rvgeP8+uQ4GqH22qLi6v
	 FsZt6PW72CXDbsKJCzz24ufEB+k/02sKFqvOM9iDOe6BBk3bmCQvGNb5jY8pla+T8Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="y/cWjQHB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4555606A32D;
	Fri,  4 Dec 2026 11:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y/cWjQHB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8361F000C2;
	Fri,  4 Dec 2026 11:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384317;
	bh=33U9YfzVb49CM2gaQKwYat5llpHpoe7sUyQtIAJ3M4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y/cWjQHBPDrFHteym/mKYu0BzdieAhXSu0fEQJCXU0O8X3ZSFBvJ1zcmie77M85CA
	 hVoNjxy2UQERKXg3W809XmBbtrkXOr61zifpt8DFOcMOUubSERiPIBZD1HxW9Zbtwk
	 Yb90YzsTQTWiLMg2CU4ROUH4dNgkylG0Ww4XTuwk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0099/1167] vhost: reject invalid IOTLB update permissions
Date: Fri,  4 Dec 2026 18:52:06 +0900
Message-ID: <20261204100704.674334122@linuxfoundation.org>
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

From: Linfeng Sun <linfeng.sun.dev@gmail.com>

[ Upstream commit b179f21d2d8a60ede29a00472bffdefb0284ef39 ]

vhost_chr_write_iter() validates the type and size of an IOTLB update, but
does not validate its permission field. An invalid permission can therefore
reach perm_to_iommu_flags() and trigger its warning in vhost_vdpa_map().

Reject IOTLB UPDATE messages whose permission field is empty or contains
bits outside VHOST_ACCESS_RW before dispatching them to a backend.

Fixes: 4c8cf31885f6 ("vhost: introduce vDPA-based backend")
Signed-off-by: Linfeng Sun <linfeng.sun.dev@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20260913-fix-vhost_chr_write_iter-v1-1-76bf1f436cfe@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/vhost.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 7e7f80cb5dabb..8fc9bf3783c8b 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -1569,7 +1569,8 @@ ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
 		goto done;
 	}
 
-	if (msg.type == VHOST_IOTLB_UPDATE && msg.size == 0) {
+	if (msg.type == VHOST_IOTLB_UPDATE &&
+	    (!msg.size || !msg.perm || (msg.perm & ~VHOST_ACCESS_RW))) {
 		ret = -EINVAL;
 		goto done;
 	}
-- 
2.53.0



