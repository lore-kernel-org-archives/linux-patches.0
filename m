Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385680;
	b=AMwOc+DbTrp7aN+yWYMCk9QpkXNXoyq335y2ni/5fVY7JtbniOW2GUJlP/CW0ssg+/Pu
	 pHn3MUughPFVVCNuTRaRAuEiDF5sbemi/3j2W/y1+S598vVf7RJ0JQ8kW1C0e4Nn5fSre
	 hTujxGHfi2PAiD7mGAPoJKzUvXwC4haK/mTLD4UxxLUukj034tdV6/NXZkUflcNMN9Hxb
	 3LJ1vX6vxPTlVccVALYKb2KzsruC4Qp/vG/895LYELSm4Zn7wW9tLl5Kzeq3/E+n+mk41
	 XHVoyib14fuUqehEtVmD7kjs6poqhE2yPED9AJCPc+PcWoVwE+qy9owxibDSM+B4bWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=auoCganDpMENhhkSYZmLK+cACWCiXDpGCWY6Awk/iXw=;
	b=Ra5AZtq82KJKzPURmg5D2rAz1Fx6BSTcBXMj6gBcXwIagbLgBR7jgeY1y23uaXmto/Hg
	 J++6qhTpyfC9VqLkecXlAyMML7AL0/UuVDC7WrZcujnRl9zNG+2FokTkIpme2yM6HkMPX
	 CnSukdNq8Bg7N9UqDptD8Vc83EpyBN6X2UhsToKAoo4FrBiSVEQNBHnXCU4dbRIuLXaXi
	 qMN3Dvp2ckJUssbIRVn2kHfkTZERd76VwN5z2oOHLEFzIO7MUwyCQwMBIDfv0HkgQHosz
	 Vx7TDqC+Own/GCwpKw01VE4U/us9uANqNNupEF6NOPZz80P/RX1N2Wt/x3Smgtpmztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="A2Zt/6Ly";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1DA606A322;
	Fri,  4 Dec 2026 12:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A2Zt/6Ly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 146091F00934;
	Fri,  4 Dec 2026 12:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385680;
	bh=auoCganDpMENhhkSYZmLK+cACWCiXDpGCWY6Awk/iXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A2Zt/6LyUOgHhQkIXpVOMoAIGp3o36vZcNBwF52p9/v8mTtws1RqQwTydmsaGooMd
	 6DoMq3vef31k74HD1iXvnXDlvxyB4TIn34QtOPu0wHvn5mxo/hX/G3QgZB5Ly49F+t
	 zV9T/OBEX5WU0VAwsdKgZW+d7BbN9aOdNGiHB3zE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Jiale Yao <yaojiale02@163.com>
Subject: [PATCH 6.6 0632/1167] misc: ibmvmc: initialize HMC state before device registration
Date: Fri,  4 Dec 2026 19:00:59 +0900
Message-ID: <20261204100718.521161201@linuxfoundation.org>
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
 


