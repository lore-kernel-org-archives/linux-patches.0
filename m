Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385255;
	b=UGKHjEdiYXw5gbbZ7WZQoGWAuRzYfgRgHfAqJF19/vkhJ5PurZZzxlS1NkWXs9bmv+Ec
	 jeBQ3xr9KBg57xKIkz+Ysku8s6Ss3gIcm2nkmr6rg8ZhlYpXZaMAzdC7MME0ofwhWqRAQ
	 76zvkwnahpzcJAjk27b9xxNwfRvZBNiGRIGem33ypzmLVx+asnjPa+v3nbQAEhEs2uqnU
	 ncnk2N4TJY96KKvhnCgoBPGK1h3IVuSa1UpWIXnpc/L8qwSjd06zn5ltPyapGDXXm56Nd
	 FEFPXJBfS6NTTPlBJa4R5JNWg6k/dwh+BBF1iMH8GA8YwQsqZ88iSZX/Axkx8zNfMrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vyy19P+n3hH8IpXkjoMi/BcXEUe3IHUfwvQNxROPjVM=;
	b=lL9rk64inBWqzn1ymyABPibceHvQAIGzQK61dXH05zAZqxTx1leEepAMmXUf32pkFQHM
	 Zxe13fcrAYT/bJXxdnzg7j4mEas/6jMMzRQj1Owi8Pq/n7P8a4Xag92t/MTCQCHsUNGK+
	 llZ4VwkdMG1HrlEjkMEeBymw2Npy2Bu64mu1z81btdZjfRPHlU5Noo4s4TACVRpSikVPL
	 v2NmynHoU/XILOsAC70j6VOjuMFazvmkoiMtwaRXpCNPs9F5LhFy4ltI0w0IHF6MqGk4J
	 9IHLb421Lga7nhmpBgm1haEthVFoVqJ83pcRnmSLZYydV18bFeMFW8R9dugIkO16gwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QtJOx3PW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BA4606A33D;
	Fri,  4 Dec 2026 11:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QtJOx3PW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88DBF1F00931;
	Fri,  4 Dec 2026 11:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385255;
	bh=Vyy19P+n3hH8IpXkjoMi/BcXEUe3IHUfwvQNxROPjVM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QtJOx3PWaI8ZLHmNL6ZPobXRNUw3wPsFDS4RzhO5fJC2n2C5S45fyhv1ehRYi9jsV
	 6x8xpy6Sr3XouJLgmeZvJc8ksi82zfpEw2PTtiTZwyw77MoDJcCJtXNLktLRPJf35a
	 UmJ/EVSaX3dEBpMEOBMvX7ve6CnY0/eat1OctAyI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0481/1167] PM: runtime: Only queue an idle check for RPM-linked suppliers (part 2)
Date: Fri,  4 Dec 2026 18:58:28 +0900
Message-ID: <20261204100714.589131786@linuxfoundation.org>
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

From: Brian Norris <briannorris@chromium.org>

[ Upstream commit bd56424ce808fb1f92a4dc5bdeedc45b85c5d6cd ]

Commit be5755f023e7 ("PM: runtime: Only queue an idle check for
RPM-linked suppliers") was incomplete. There are two other cases where
we perform idle checks on non-DL_FLAG_PM_RUNTIME suppliers -- in
pm_runtime_set_suspended(), and in cases where we failed to resume
suppliers.

Fixes: be5755f023e7 ("PM: runtime: Only queue an idle check for RPM-linked suppliers")
Fixes: 5244f5e2d801 ("PM: runtime: Defer suspending suppliers")
Signed-off-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/20261103141442.v2.1.If69ddc515c2e9fd4338441e87688b9d690d2ef36@changeid
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
[ sashal: Replaced the missing device_link_test() helper with the open-coded link->flags & DL_FLAG_PM_RUNTIME test in __rpm_put_suppliers(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/base/power/runtime.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index cf128d062f072..fd02b8a206b2d 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -329,6 +329,9 @@ static void __rpm_put_suppliers(struct device *dev, bool try_to_suspend)
 
 	list_for_each_entry_rcu(link, &dev->links.suppliers, c_node,
 				device_links_read_lock_held()) {
+		if (!(link->flags & DL_FLAG_PM_RUNTIME))
+			continue;
+
 		pm_runtime_release_supplier(link);
 		if (try_to_suspend)
 			pm_request_idle(link->supplier);
-- 
2.53.0



