Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433482;
	b=l6RguLJ7PAvah3GnQJghZMz1E4lGbI6+15AqfwWlvKgzH2/6kOt9Lj6XclCA0UhMngNd
	 MuqnT56bpIGJOf6d2kN5NYwS583dXQ+0ACaHuj9jNxuwH29rPUJ8RXDNaDAPXjEBCeTcH
	 EJsgF25+6GQ21W4snsbWW49sATojhzADdG6fs2hfe40jWA613vFK0tLQBhWh/L8Y4iKT9
	 TD22/fqH2aR5P5Wosu82hao/0ALJxZlTPpKIaEe9vNf3Ewoh2XlMu+kZPLducp7HuW08r
	 DLL8O+sczxv7/x8BOEl0iViGGHXtivbuYtGgd/JEbonOCTwhTvxadtABukxcVFlj86w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433482;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EvhgH3nOr4SyVQKd4qsF24o+7qU4yjBMAF1SdPs4bbU=;
	b=QRV/jeXHvX8+xEZolgg2UZmvpZ7L2LRQeuX4Wz9DuQ/5sYk+e2Gowz/Cyg609TFnjsVK
	 c9QyLuJCBZVE4gSWtP+sZNHObFtpYgCBqTBkl6UkRCMCO8ldn/GOfPX3Zquk8Kwj+8Zqh
	 HkE45aZgEBaHpSGaLGjGMWyZSP1q6l/hO59lPmnBnwQtWvDKCrpybLxQzn8DaYBFlbWfR
	 zMAbn1nPnKr73dToovtef2j0EOQYqm0PLi7LKiVRBPQTl018+A8MMmxNFDnI29ZrGB5gg
	 oP3OxROQFtr4OSLF/P902G5OcGPFN6C2Ql4uzfACzIyk5zlWWHuxcVwQzam395mBmsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oduElsxf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF38606A31D;
	Wed, 16 Dec 2026 15:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oduElsxf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC43A1F00936;
	Wed, 16 Dec 2026 15:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433482;
	bh=EvhgH3nOr4SyVQKd4qsF24o+7qU4yjBMAF1SdPs4bbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oduElsxfxaZgWoChGsb+ClEXgIWkl87YS4k7n1nziHEOJLa2fuYJje+fiOdaJQfw6
	 eRwI6CCogx4bf3IeN6cSJEmNuSD/dMxd74v7ANU/m55CvolvOf7EjzW2+38ncJC7jQ
	 KrBxnWyeWNscNKZnmCSp8t+JZX5S3hJicg/GxGEk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0220/1124] RDMA/uverbs: Zero the QP attrs in ib_uverbs_query_qp
Date: Wed, 16 Dec 2026 15:39:21 +0100
Message-ID: <20261216145348.021098509@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Selvin Xavier <selvin.xavier@broadcom.com>

[ Upstream commit 997ca6555b9fc38a4048fcc477e5f3a26cbe4415 ]

ib_uverbs_query_qp() allocates qp_attr and qp_init_attr without zeroing
and copies fields such as alt_ah_attr, path_mig_state and sq_draining
to userspace. Drivers are not required to set every field in their
query_qp() callback, so uninitialized kernel heap memory can leak.

Allocate both structures zeroed.

Fixes: 7ccc9a24e012 ("IB/uverbs: Support for query QP from userspace")
Signed-off-by: Selvin Xavier <selvin.xavier@broadcom.com>
Link: https://patch.msgid.link/20261104200244.52979-1-selvin.xavier@broadcom.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/core/uverbs_cmd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/uverbs_cmd.c b/drivers/infiniband/core/uverbs_cmd.c
index aca7c6ab55cd8..54da98431f40c 100644
--- a/drivers/infiniband/core/uverbs_cmd.c
+++ b/drivers/infiniband/core/uverbs_cmd.c
@@ -1668,8 +1668,8 @@ static int ib_uverbs_query_qp(struct uverbs_attr_bundle *attrs)
 	if (ret)
 		return ret;
 
-	attr = kmalloc_obj(*attr);
-	init_attr = kmalloc_obj(*init_attr);
+	attr = kzalloc_obj(*attr);
+	init_attr = kzalloc_obj(*init_attr);
 	if (!attr || !init_attr) {
 		ret = -ENOMEM;
 		goto out;
-- 
2.53.0



