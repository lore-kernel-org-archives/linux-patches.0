Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384085;
	b=JSK4KzTL79dS4M48PY67K0WBPT/5d4syswvn5WbFGCtq6Y3FE+aJ1X1pSEQbk67h2SPn
	 GBbqWqA3XFyz2YisQwQyQy33Lg5/u0bjtpxczg/YklW4vH4CFCxX13LnIFE5H6ryJJnsU
	 9EZwBQKKyI6RPMiYpGgW63XOW9Qnt8t9Z1ajL3BO/je4umtko2Threh7z+0jNQp8K2+Kr
	 mRbg/Hg62zNo4j6atOjtLGve8CrmWbDNGUELrYn6u+MjGpNkPXzsdg9gTqL5uF901r/+k
	 g95fmLSR7PmV/C5c31n0UZ+KOOkOJL6SpH2rr+NnNGR4T20PEomFcysjOKLOMcZM8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384085;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/WK3SGBEKoWWyKKyDLrHIhKG6Rlf7v8CK62t7G9rg3o=;
	b=uHNCqGyk+rp/PDiGTNnBUL3QW5c40Twot+3JU4WVyNTh1vp8OgktgrcKO5hFT1GSmHb3
	 hfriBJyBR4wDWhC3Y4NRUMprb9APz62rZyQM+/P7crP/n11/6v5mJcc2PNPVxRPi3OKKh
	 MuWsgnd2dX8n/unFuJ7MqM+grDSDbLGzGsWXWLiSuJDSuYziVpPs7NfEWO1n//bAvIP5G
	 mHJVZgxCPZOlXJGIoJH9CubEDNscHGGNtHz2xjfTkdUL4u3tvKGnFHwDjjfnSHfCDI1tv
	 hacNMZMaFSla33bq55r4FLdQ9Qe7kyrTspg6koQEk78EN6kCqmio/4ivtJi0PhkqxAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sx6HArEW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0214F606A322;
	Fri,  4 Dec 2026 11:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sx6HArEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7388A1F000C2;
	Fri,  4 Dec 2026 11:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384084;
	bh=/WK3SGBEKoWWyKKyDLrHIhKG6Rlf7v8CK62t7G9rg3o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sx6HArEW1qay9k5kYnx+15gll/VoFozu1srCr3e5/dO1zo9RNjyL+IUEirub7Q5za
	 5/WzwjGCF0bi65a1iCM62qk1jLuZ+BkbzyUIMN59uOa0g/bs+QrrRxfrPpN1ULTVm/
	 4m8VM6z3LyEs9TLY1owEJn8grlnAAjTcXmOHgWIE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 488/555] scsi: target: Fix NULL pointer dereference in target_dev_alua_lu_gp_store()
Date: Fri,  4 Dec 2026 19:08:51 +0900
Message-ID: <20261204100627.678060652@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit fe5988e8708e1d42cb844bd9ac8f0a51388061fc upstream.

Writing "NULL" to the alua_lu_gp attribute clears the ALUA LU group
association of a device. The attribute can be written again after the
association has already been cleared. In that case lu_gp_mem->lu_gp and
lu_gp_new are both NULL, but the code still calls
__core_alua_attach_lu_gp_mem(), which dereferences the NULL lu_gp pointer:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  ...
  __core_alua_attach_lu_gp_mem
  target_dev_alua_lu_gp_store

Clearing an already cleared association is a no-op, so return early when
there is no association left to clear.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261026194955694FnXGoQ352dstLk5HPBqCG@zte.com.cn
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/target/target_core_configfs.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/drivers/target/target_core_configfs.c
+++ b/drivers/target/target_core_configfs.c
@@ -2462,6 +2462,14 @@ static ssize_t target_dev_alua_lu_gp_sto
 
 	spin_lock(&lu_gp_mem->lu_gp_mem_lock);
 	lu_gp = lu_gp_mem->lu_gp;
+	if (!lu_gp && !lu_gp_new) {
+		/*
+		 * The LU group association has already been cleared, so
+		 * there is nothing left to do.
+		 */
+		spin_unlock(&lu_gp_mem->lu_gp_mem_lock);
+		return count;
+	}
 	if (lu_gp) {
 		/*
 		 * Clearing an existing lu_gp association, and replacing


