Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911015;
	b=At009I1slPUJw801WENbjeUfxR7tn4P9aBpaSU8Cgk8VPFoWN0ZygZh2UsQgrvHw8KB1
	 5mzRMJan9gE0aK4i+XJbbkI2oY55BSlfW94bm+xOHJVyU6JyS+ft4vYWvIGRZkx8X3nBg
	 AzmCQJ3CuU1uFyUXt8D33y2rtDj/feZM24wguK1KvuFVQzaFqXXUGw1n4fMCajjvXn5yN
	 Pt4qBy5pMCvLMO4Vc1RxgtXPw1xSKLFQBu/Rml4eqIV67tum2IONBrK2EojQy8CHZbWtU
	 GVHNTtUp/TzGEzthQ2oPYrH+A+T53W2PoIY/GhnThrwNHyNChmu4YgZljEUMMrT7I0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911015;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ra2LOlk4sepZ8hUdHZASvno35XpIMANcgf09Z0iRqCY=;
	b=tHjlkhV13v9E69M0YsDHdPt2jxbMoVowD8teBMfKD8Dq2/bIip1kqrm61c+N15/gcT0J
	 yB8wNH3cu5ysmmDJZL1e0ScAsYEIhVHTlKwjH9BxXt7V0XoFEh2tx7QUPMWEBm4XWnu8i
	 wyOfJWbswLICSQwLsvzFqOtb6RfpV+3X7TXjE1/oxjzOU6UwfpOaI/tIXvTdy5eJxWOky
	 akcys4JdcHKGPAAhOmcnNOr81ds1lB1RqmpoTtXu78u371ZIQANX99gckXcOWr07DbilB
	 9aMMs3a3Tch+X7rV7tQYGSMDEHOF0D5ofIp1LmVWNxDpRi+5l5HDV214RwGSBf6pPlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eNkNsK6o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A39606A31D;
	Thu, 10 Dec 2026 13:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eNkNsK6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9011F0092B;
	Thu, 10 Dec 2026 13:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911015;
	bh=Ra2LOlk4sepZ8hUdHZASvno35XpIMANcgf09Z0iRqCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eNkNsK6o1Dc23hEY8CgNQzJOcNAmE3SZJkRbgsixDdqgPvAM2IXEjL9Kjoy98zBAi
	 aqNoyI0TkBSB6C/vt0swKM+wFNSiRlmRiKISczsZYFg8f7azrwml7kYVZA3Ff7XDm2
	 LRA07WHbwdjr8WuBgAWcwfnJJMFDU+OhVn3kMQQk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Usama Arif <usama.arif@linux.dev>,
	Michael Chan <michael.chan@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 316/509] eth: bnxt: fix the agg page pool recycle ring size
Date: Thu, 10 Dec 2026 14:37:43 +0100
Message-ID: <20261210134031.731589993@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Usama Arif <usama.arif@linux.dev>

[ Upstream commit 28cfc94e29f5cc1b57a5af7a06b1702419732b5b ]

Commit f7dbedba6312 ("eth: bnxt: take page size into account for page
pool recycling rings") sized the recycle ring of the agg page pool in
pages, dividing the agg ring size by the number of agg buffers per page.
Commit c55bf90a2112 ("eth: bnxt: adjust the fill level of agg queues
with larger buffers") changed the divisor to rx_page_size /
BNXT_RX_PAGE_SIZE, which is wrong in two cases:

- On 64K-page kernels rx_page_size can only be 32K, so the divisor is
  1, although each 64K page holds two agg buffers. With 1024 RX
  descriptors the agg ring posts 2048 buffers in 1024 pages, while the
  recycle ring can cache 2048 pages, or 128 MiB per RX queue.

- When a memory provider sets rx_page_size above PAGE_SIZE, each buffer
  is its own allocation and the fill level is already divided by
  rx_page_size / BNXT_RX_PAGE_SIZE. Dividing again gives a 4K kernel
  with 16K buffers a 256-entry ring for 1024 posted buffers.

Divide the fill level by the number of buffers per allocation,
max(PAGE_SIZE, rx_page_size) / rx_page_size. Nothing changes for
kernels with pages of 32K or less that use the default buffer size.

On a 64K arm64 host with a BCM57508 (32 queues, 1024 RX descriptors), a
TCP receiver that drained its sockets every 1.5 s left about 1.8 GiB
less memory in the agg page pools after the fix, 64 MiB per busy queue.
This NIC's firmware lacks the VNIC RE_FLUSH capability bnxt needs for
the queue API, so memory providers could not be bound. Instead, a
test-only patch forcing rx_page_size to 16K and 32K on one queue of a
4K kernel showed the ring going from 256 and 64 entries to 1024 and
512, matching the buffers posted.

Fixes: c55bf90a2112 ("eth: bnxt: adjust the fill level of agg queues with larger buffers")
Suggested-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Reviewed-by: Michael Chan <michael.chan@broadcom.com>
Link: https://patch.msgid.link/20261126182520.3301627-1-usama.arif@linux.dev
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 85563a90ecdfe..df8d8292b8142 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3948,7 +3948,8 @@ static int bnxt_alloc_rx_page_pool(struct bnxt *bp,
 				   struct bnxt_rx_ring_info *rxr,
 				   int numa_node)
 {
-	unsigned int agg_size_fac = rxr->rx_page_size / BNXT_RX_PAGE_SIZE;
+	unsigned int agg_size_fac = max(PAGE_SIZE, rxr->rx_page_size) /
+				    rxr->rx_page_size;
 	const unsigned int rx_size_fac = PAGE_SIZE / SZ_4K;
 	struct page_pool_params pp = { 0 };
 	struct page_pool *pool;
-- 
2.53.0



