Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388473;
	b=FlJMTaLrz4uqHr4eGyNe6tWPu8WkGmFXmBn5A8Zxo3x/03T31bdeKVhyPHHpxxcvOv5o
	 imt7R4GMxfZz2uRfPCbrhC9EsxwLqw/a2FsT6G2LklWGjF4VojRO6uqTVsKGqgWB9ZVpO
	 8oOxGctVSItRDsqTnH1kHjAIcbUHrZCW0Yy+fy9lbq6a1nRjlmnsQJlhKvAyzlGTS21Gv
	 mKRhPFm0+4tvVE7A6h5a4ntmc/n6NkB9FzwOIKOssx5RtLeitYLIU7FAFbwM3RQJrthwF
	 CPls6CinCS67x/As8maos0O3OcocYe3vU0+1o6gkwmvmsH4mOOZoADkk1rNa9VQHFCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4bcLJvgy3TU//xHHruQrvVeZYGQWqyrp19/0/O84ltw=;
	b=r6AKqCnluhL33hEl+vUnuqcS7QkECUzviPUKVG4RTyjgsoDaV4i81L/yaH8aRBMuKf3A
	 X+YtCjRW1iYT4eGJLPuUxOwu467pTxxvmcARltfYz7F7JAmCyeJDArJlTCMA1CIdjQY4J
	 Etr4hQWt/C56g5XsuwqonBOeU4CkV3vYSvRD5koVpw6l44N/FkET/ZDwWApuf7FEZ4X5/
	 PWeFInamn1P+L6YpNubx3tH8/3AAG0ubEkubJ4mhbphOXVUtyW0sqwmaHb+BoRovaa5ok
	 oFexKhYCQ8l2tZ4/zV7CrpsWT14r2AKY2oeaynEKhIaOLJkPIQd6WME0mju0ynAWAfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fYs6LX+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D332606A32C;
	Fri,  4 Dec 2026 12:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fYs6LX+v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BC491F00897;
	Fri,  4 Dec 2026 12:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388473;
	bh=4bcLJvgy3TU//xHHruQrvVeZYGQWqyrp19/0/O84ltw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fYs6LX+vqq3Zs571pKSTac3vVtMqr1lXlDflP105+UCrMaspTYSXuYGOR/4EkwlUt
	 /s1ZPFfZaXfLZZ9R30F4gQYEd5zWFEoUqXlXy9kiDckbEpmEOAwBh0rUo7MjRmtxCs
	 foD1Jc0o4pjwZzK3Hehp9/wEL7Tgr+v16Ot1Bqo0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Jiale Yao <yaojiale02@163.com>
Subject: [PATCH 6.1 0587/1059] misc: ibmvmc: initialize HMC state before device registration
Date: Fri,  4 Dec 2026 19:01:58 +0900
Message-ID: <20261204100659.356066849@linuxfoundation.org>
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

From: Jiale Yao <yaojiale02@163.com>

commit 2022f170e5655c40b93ed98629f7d0adb98cea49 upstream.

misc_register() exposes the IBM VMC device before the HMC state and
spinlocks are initialized. A userspace operation racing module
initialization can therefore access an HMC through an uninitialized
spinlock.

Initialize all HMC state before registering the misc device.

Fixes: 0eca353e7ae7 ("misc: IBM Virtual Management Channel Driver (VMC)")
Cc: stable <stable@kernel.org>
Signed-off-by: Jiale Yao <yaojiale02@163.com>
Link: https://patch.msgid.link/20261028044828.96177-5-yaojiale02@163.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/misc/ibmvmc.c |   16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

--- a/drivers/misc/ibmvmc.c
+++ b/drivers/misc/ibmvmc.c
@@ -2367,14 +2367,6 @@ static int __init ibmvmc_module_init(voi
 	ibmvmc.state = ibmvmc_state_initial;
 	pr_info("ibmvmc: version %s\n", IBMVMC_DRIVER_VERSION);
 
-	rc = misc_register(&ibmvmc_miscdev);
-	if (rc) {
-		pr_err("ibmvmc: misc registration failed\n");
-		goto misc_register_failed;
-	}
-	pr_info("ibmvmc: node %d:%d\n", MISC_MAJOR,
-		ibmvmc_miscdev.minor);
-
 	/* Initialize data structures */
 	memset(hmcs, 0, sizeof(struct ibmvmc_hmc) * MAX_HMCS);
 	for (i = 0; i < MAX_HMCS; i++) {
@@ -2384,6 +2376,14 @@ static int __init ibmvmc_module_init(voi
 			hmcs[i].queue_outbound_msgs[j] = VMC_INVALID_BUFFER_ID;
 	}
 
+	rc = misc_register(&ibmvmc_miscdev);
+	if (rc) {
+		pr_err("ibmvmc: misc registration failed\n");
+		goto misc_register_failed;
+	}
+	pr_info("ibmvmc: node %d:%d\n", MISC_MAJOR,
+		ibmvmc_miscdev.minor);
+
 	/* Sanity check module parms */
 	ibmvmc_scrub_module_parms();
 


