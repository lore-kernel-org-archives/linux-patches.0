Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912094;
	b=PQRsiRBm9TIhsl8EzMBeeHFBmUZK1r6PzhNV7T83JcMkETaFl++XqqUOlpttCa7AYxdk
	 JsokPSLd4CmVXEqIbFEwHsmRRhCRDqvSwruyqnn/YF1FrxnvizrrSGRY0u45yTN25piet
	 MRz+sGlGza0W7WesK101torvNCs+uhicehjjg6XQWM5+3iuZg5j6gAXBWRErrmUTKqw0z
	 zysu1hB/33URkrKu7r5gK9dO2xPEdPyuY8cFNi3HXLFXyngqhG7/XTAmAjHuVwU51GdnJ
	 xUZfOZbzSUl6/F4/MZE36W37oOTmnDY1b7JCJLkFm/hRvjqhUG/lJc+i9Eh7Zc2fGaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5uvBZ2G4JSDXe1OstD71AfgseGQnAv62jZppgHUtK+0=;
	b=oTeQ3RnDQzr9LLVdioQF7gZvIWNfgKRcfKPar3/IJ639IoDH8prnu2HrnTdXzTzHVBM+
	 tBgQuAyvK81p1bdDY1Oe0tq0A5OcLZMkzf3kvD7d0HiwsOaxmraymEkeZtz/ozXW10+A6
	 4Tjd3m3MKsfi+IAvsAteu6NTebG2ZYX3fLzw2GNcyeDPkFpONi+cZZZojDuXlf54uuBzO
	 CMkcOxlQB9YY7UjCnLcq0FlefwXt0W1oTllW52c5hNiZ0Ell5ReSLLTWIC5aJ2AAX8BTD
	 HWktsr9cr4TV4xhLg1xm/JusZEUWubAR8m71r0KMX7iBkshSEXV8z4TaZo8gbKvRIsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Clyd1jb/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B241606A331;
	Thu, 10 Dec 2026 14:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Clyd1jb/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01831F00936;
	Thu, 10 Dec 2026 14:14:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912094;
	bh=5uvBZ2G4JSDXe1OstD71AfgseGQnAv62jZppgHUtK+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Clyd1jb/BEaHo8NIretieCYCnKhooP25f1h820l4E06vhJdMUwOQmp7YG6rcsoCQq
	 h8y3l6pIlBn0YTld6KrrI/IJYv1bDB5Gj2YwAgs/7OwHL/jSg5aVvxX4W08lw80g5L
	 MYwcC4cVZ7GsQgvwHVOOAd335WI0yrzTHtLcJsMg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Keon-Hyeong <leegun25@proton.me>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 193/588] mac802154: free a replaced child
Date: Thu, 10 Dec 2026 14:34:25 +0100
Message-ID: <20261210134037.085702731@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index fb63a2e9068d6..ef41d246d5b4e 100644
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



