Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914284;
	b=nW82j5gPbEzU3+tUWcV1Wmzg2bnyXBR2Xu97bWOXmagbcdjRLXjZ1dU4AK2jGPDrLQN2
	 IUYp7kIkN8KoaszxV7PCwQ3nDVzlWx6OeAjBOX4SDbLg9oY8p5036sdJKvKZjoMXm2Xux
	 flV5uVgS2LJ0mvu6BS10a7l9PP1eGiXq0YJMi1seh7L7EBlr2sqoZfxhbTaysyTmqK85g
	 jruIw2YJjAiYm4hsYEQCNPpzxv+3JrO4padXjOt550Hyq6U1pS8DEtjAHfZk5QlSDshEi
	 u88bOpzuBsqpoixrImhnwYlEDO67I4d4CiuPtH7r502tmibYGTsVf5HRiaBU+oJxwtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XY3fx4q5hT6kfhlOe89hKtw+usO54Zj1V3Fc2B71TY8=;
	b=4+AVzP9SeTVkLWw37tm6ihXMHEKEPboaMhtOYx20+rpiizMQn7TNEVTC/UVkyjov1VKz
	 SYT9fmv9D70c5CqZbX8p0xgHK379lRXqZpYv0G+0hcPHAyX+t+LwzVjGr9DEU2bKVP+V0
	 tn1BLKwk+IXT2VAFRN3TKw6nAMNuiU8b8U2PkIwPoQfifAp8QNdBmx2bTm0gjhejrO/J7
	 gjkymvTUQgco+IZoJx3dST7J1/gUFjQGNTkSgx/qcIQSbov1jYYsY8gEkx2DqfKTSMgI0
	 ZZLB+zvPbtorMxaaugQjag58T5slktqK8EX8sR7EVZmOyuJNPvhWusC24p+Wdn+EH0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y2bQLvld;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1F5606A31A;
	Thu, 10 Dec 2026 14:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y2bQLvld
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0029D1F0092B;
	Thu, 10 Dec 2026 14:51:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914284;
	bh=XY3fx4q5hT6kfhlOe89hKtw+usO54Zj1V3Fc2B71TY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y2bQLvldMn0VWAz4pzRn6JleuZSKeXgGBQIW2/iv3B2w0/jul+YLHu4uw1exGY76j
	 oYrqctvTcyTdSz/Uy4bAvhv/zAgd5VGcbtEK1/AYKk9XeRGN1AIPfaTF+aCDKCd388
	 VszftDfpghaU/UyUnC4MHr2dJgGZ1Qw7qIxpee5Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Keon-Hyeong <leegun25@proton.me>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 212/592] mac802154: free a replaced child
Date: Thu, 10 Dec 2026 14:34:43 +0100
Message-ID: <20261210134037.852966613@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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



