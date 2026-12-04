Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387294;
	b=KqneWiU9ubX3pv2uKwlL2Lz4tJdewbHfv38yyT3BWfOnurWvcHHAf5SC33s3Wb4kgcl0
	 bZsefkQPdcUCdhUj5nPeV8lKXUlE6kQyfiIpAkAiDIdPjV1VoY3XBxoxk2puQQhG9HXYC
	 MMx1rESjOi25wnA5APw2gqpOaFQwTL7s+czlkkFMJk+lg63j3USFG2N+7Tgk0kWEz80aP
	 gnmnRaOtF2SMSdNJI/1Ctn+vVgtstf9bPuDG4gggYMBCdsB+A+Ycm7ovhHJklbgpo9Xe+
	 EdVnZdCuoKTX59e3noP9VZsOVFS7gm88EU2VjoJpaNGHR7hbpIh+wp2eibqQp5M8zsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387294;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sk/ZveKS67bTr0Ks41nAQO9gyFy06m40MW59t0X1Rdg=;
	b=DVi8pw045srE3Zhs1cTUdHzh9ZlFVy3kjCKQQR7aC482iMRZppt45W9MRQ43CPi5a95v
	 uQZwBG+Wq89oWzaVL9rRwnLPOw4nJ8uDPL3tRI2zbWKxY1l9F424tQervdptjXWL5M/UN
	 0RnUnKdXEMB0FaYAxN3eHHHueORAbijVbOOI7Xf0L+N9Jq05pu+jnBAPdr3noebRdGCoS
	 nbg1FxozOqgUHKp4/0M/ur13034hca+SEBKcAqj4EPyIsmaDxZUofvuaf/oUeFNXdDaN+
	 HC2fX9kHyyIUBAe5yWcRV0mCDXmw4GRFu0ZmRtiogodBwqftg4jq5CgD20lllVl5qNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xp2pOikQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A398D606A322;
	Fri,  4 Dec 2026 12:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xp2pOikQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDF621F000CE;
	Fri,  4 Dec 2026 12:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387294;
	bh=Sk/ZveKS67bTr0Ks41nAQO9gyFy06m40MW59t0X1Rdg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xp2pOikQVrIxoU0zCxoC0Np5+Gj7JXyXT/P3BlNqZhLnjykEC0UAqATsF+gyZuEXx
	 lcFaNnibA9jqknckrYiXuv7zgxHP+F3JOggaagyLbrprxd8Iiuw/4IwfNeBh88oPMw
	 vLpuOdVVHwyCPcsH6F1VuVEha2kTgWc2KQPnRhoo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0183/1059] ptp: kvm: x86: Leak clock_pair page if changing its encryption fails
Date: Fri,  4 Dec 2026 18:55:14 +0900
Message-ID: <20261204100649.019855355@linuxfoundation.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

[ Upstream commit 6a01fb125ba6474cb97f14b68fe5435d3cdd08e5 ]

In a confidential guest, kvm_arch_ptp_init() shares the clock_pair page
with the host using set_memory_decrypted(), and kvm_arch_ptp_exit()
makes it private again with set_memory_encrypted() before freeing it.

The untrusted host can make either call fail and leave the page shared.
Both paths still free the page: the init error path with __free_page(),
and kvm_arch_ptp_exit() after only a WARN_ON(). The page allocator can
then hand a page the host can still access to an unrelated user.

Leak the page in both cases instead, as was done for the same situation
in commit b9fa16949d18 ("dma-direct: Leak pages on dma_set_decrypted()
failure") and commit 03f5a999adba ("Drivers: hv: vmbus: Leak pages if
set_memory_encrypted() fails").

Fixes: 6365ba64b4dbe ("ptp: kvm: Use decrypted memory in confidential guest on x86")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Link: https://patch.msgid.link/20261105164324.23501-2-oss.patchbox@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ptp/ptp_kvm_x86.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/ptp/ptp_kvm_x86.c b/drivers/ptp/ptp_kvm_x86.c
index 5e5b2ef785474..ab35b20dfb7df 100644
--- a/drivers/ptp/ptp_kvm_x86.c
+++ b/drivers/ptp/ptp_kvm_x86.c
@@ -36,7 +36,7 @@ int kvm_arch_ptp_init(void)
 		clock_pair = page_address(p);
 		ret = set_memory_decrypted((unsigned long)clock_pair, 1);
 		if (ret) {
-			__free_page(p);
+			/* The page may be left shared, so leak it. */
 			clock_pair = NULL;
 			goto nofree;
 		}
@@ -68,8 +68,9 @@ int kvm_arch_ptp_init(void)
 void kvm_arch_ptp_exit(void)
 {
 	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
-		WARN_ON(set_memory_encrypted((unsigned long)clock_pair, 1));
-		free_page((unsigned long)clock_pair);
+		/* Leak the page if it cannot be made private again. */
+		if (!WARN_ON(set_memory_encrypted((unsigned long)clock_pair, 1)))
+			free_page((unsigned long)clock_pair);
 		clock_pair = NULL;
 	}
 }
-- 
2.53.0



