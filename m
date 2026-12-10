Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910808;
	b=BWjMA5X4zFtpFfjgQwhjGy4+HpLTPCkqKTy36cgUl9ljXTNlAMI4KVJ2eYZBSFC3vxl+
	 U3FlJ75c1C4sjY22qz1CuLy70p/c7uyKuXBV2Ws2aLB9aRTYEhkRiyffmjnfSd0NwzINw
	 HWjz/lTsjzaX34/f+OtFD7HzJpcTDLodEIsSG+W0f1SNX1aXMnXMt4EFC/OidDle6SbLR
	 0R6/tLAgCawzdhcXSW4d8JdBqv4wi8mwQRelDzmIuvEFdLbbcH2DcAsEvcer1r60n66Fm
	 AP41NKgVl0EOLUyM1XiA0zLaTby/UnoYUN5b1wZ2UgFVeSoAnXeFSvzAqJQJUYGLI4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Mzrzi5kypdvQf3kLeNPuH2xFa3sYB5opd4Itw0EKGM=;
	b=Z/9oO8LJ1TH/U3pLcnhK/e6C4a1Ok6CG8zmjY+Ud6ZO3Q8mkMC2JjAi9SxVJkd8GDyRM
	 qfl/QWEG1l1z3eG5u+QKNCdjorYoKOoplI/YBG2bgO/X6F1gqMEgUGV3PPIO6rBwJEXf+
	 F9LNi4IuLz8PPn52NPWC3dseUERP46WT5lgIjzgc5egTymSeAvBsWITlxoetKugk6BHOo
	 6iHVt2+ZneEs1lDsiKlqP29i0zBU5q+Hnjqim9eWS0clKZRfJrIUEacSS0vbzGMrxwJD/
	 P4DHRnMZWsSh87rM2W4CMaHX0fohDQc2wKYfKRymayEUUY4kGoBiTT2GRN4B7Y/eygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PEt+yLbT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D8D606A31A;
	Thu, 10 Dec 2026 13:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PEt+yLbT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6736F1F00936;
	Thu, 10 Dec 2026 13:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910808;
	bh=5Mzrzi5kypdvQf3kLeNPuH2xFa3sYB5opd4Itw0EKGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PEt+yLbTzmvzVAQqdHgCOFmd5mPMtGtecXLyHdEqS+fCygkN3eVrEZ1kfym+t8+TI
	 wzVQopHr+ZUWnnrwT1WrIqs6Oqnb+qHT82Mhg+a6FMxSdV2XvOSowUHjVym6PbqSK1
	 /+zOJ40DeweKF0xBmuMJQZc/hdEgZ6P/N5C/NaMg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Keon-Hyeong <leegun25@proton.me>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 205/509] mac802154: free a replaced child
Date: Thu, 10 Dec 2026 14:35:52 +0100
Message-ID: <20261210134028.804371007@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Lee Keon-Hyeong <leegun25@proton.me>

[ Upstream commit 4022afee311607fcc7b18baa30c5fc4b03802bf1 ]

When an associated child retransmits an ASSOC REQ, the coordinator
removes the old entry from the list but never frees it.  It also
increments wpan_dev->nchildren even though the number of children
has not changed.

Free the old entry and increment nchildren only when adding a new child.

With alloc_addr=0 the lookup in cfg802154_device_is_child() matches:
300 retransmissions from one peer leak 300 kmalloc-32 objects and make
the association table look full.

I found this during an LLM-assisted code review and reproduced it with
mac802154_hwsim.

After 501 retransmissions, the kmalloc-32 object count stayed at 840
with the series applied.  On the unpatched kernel it rose from 780 to
1260.  Kernel selftests were not run.

Fixes: 601f160b61b2 ("mac802154: Handle association requests from peers")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://lore.kernel.org/20261124085905.710751-1-leegun25@proton.me
Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac802154/scan.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mac802154/scan.c b/net/mac802154/scan.c
index d393b1f4e74e4..943641702646c 100644
--- a/net/mac802154/scan.c
+++ b/net/mac802154/scan.c
@@ -888,10 +888,12 @@ int mac802154_process_association_req(struct ieee802154_sub_if_data *sdata,
 		dev_dbg(&sdata->dev->dev,
 			"Child %8phC was already known\n", &ceaddr);
 		list_del(&exchild->node);
+		kfree(exchild);
+	} else {
+		wpan_dev->nchildren++;
 	}
 
 	list_add(&child->node, &wpan_dev->children);
-	wpan_dev->nchildren++;
 
 unlock:
 	mutex_unlock(&wpan_dev->association_lock);
-- 
2.53.0



