Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913477;
	b=hY2HeNbUg5Vnq9p2kUwxAO5afOwovCaL2wz2KO2yqgathRRziOQcpuAoyJYN5P+SC0WM
	 +qfLg6OoEh9b3lBmvd+YFw+C+IlQT4rK9/HETXZofAXtvBaEjOOayJ5Jvf81Vu4U7cJik
	 RHumx5PSEDl31a2IcWwaA/fLiv1IrtHTX3XSNbj8WcGvU7ki4hhTRfv1hTC+cDGuA5XvB
	 hv3DzMPSlDGp4sb8ySpX9tx8/Lzqmr2xBir1qGJUyGyq58FQln13MFTtDyk5WpXaBEzDB
	 dOZvzyobRfJJabVrXygTGNDVtTsQGIpCNBj0jBYz4yfCI/cfzmCU2N9RO5j/aeP161g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6VVYZd7NlNTELec98EKmHl4T7e7qGRlsXsk6Xw2ZGTY=;
	b=yHd1pnaFCIyz/5/e0Ul79CZk3QbyP8rxep3CA+/+X9/81toU3JRgxpQrvhpM9uVBl7Go
	 M2Y3T+SY8+PmObk8o2h3TxoTTNuJanNjJnQ9abECRE7TvHyZlx0CvplaltCMbRy5lDhrA
	 JFK4iD2Gv8YUTMEywAjzwu6430a2fzKfr/StZ4vcOUAc3No71WDg4HHPCAXd0FRGO8ebS
	 ajCaCLxbnQXzzv/NcQ11ivjkn6OrrxIKXbXZ7vU4kuH1nPGvp8J1koQZBzXb6KKfOZ3j9
	 30smUG9v13tMl8PXV743kOJ9qhJAXcVPsHydQT5o8+hofA+B2NUqjfjtSvpOiGC39MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CU26r0Rq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9CE606A31D;
	Thu, 10 Dec 2026 14:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CU26r0Rq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F82E1F00936;
	Thu, 10 Dec 2026 14:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913477;
	bh=6VVYZd7NlNTELec98EKmHl4T7e7qGRlsXsk6Xw2ZGTY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CU26r0Rq5eVRZbankcMUAe2Abe0DPJpwLPlwfYgcaQ/Pr0Qvbvn+N+G7FAqM9G+fY
	 OxVSYjeO/SnSZ0alPwKWePARKqfU7WP2lm+Q0Q7S85b4Uor0btExRZuTPmoJe6JyY5
	 /nywuCVwkwyZGEQ2gx1Fog7h6jKTheYlx6H0wsKI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Balbir Singh <balbirs@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 510/588] mm/migrate_device: fix ksmd oops on a migrated KSM page
Date: Thu, 10 Dec 2026 14:39:42 +0100
Message-ID: <20261210134044.901102451@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 0f41c57aae7fb679e77e8a36f22acc34bc097fe8 ]

After a KSM page is migrated to device private memory, ksmd can oops,
and KSM then stops until reboot. A process that maps the page can also
loop in page faults when it next accesses the page.

The problem arises because KSM doesn't know not to try to look at device
private memory that does not exist in the direct map.

In addition, ksmd skips all device pages when it scans, so it drops its
rmap of a KSM page which was migrated to device private or device
coherent memory.

Disallow migrating a KSM page to either by explicitly testing for this
in __migrate_device_pages().

Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ ljs: tweak commit message, comment, also refuse device coherent ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-8-50a2ed382b61@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Replaced goto next with continue because the loop advances one page per iteration. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/migrate_device.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -753,6 +753,11 @@ static void __migrate_device_pages(unsig
 
 		if (folio_is_device_private(newfolio) ||
 		    folio_is_device_coherent(newfolio)) {
+			/* KSM does not scan or track device pages. */
+			if (folio_test_ksm(folio)) {
+				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
+				continue;
+			}
 			if (mapping) {
 				/*
 				 * For now only support anonymous memory migrating to


