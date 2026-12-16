Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442282;
	b=sVdbnu8Y7mmiU5ATz8++8BreEnbxMeKoi6X/rWk1D/bvW066KdSNQzO6Ewz7ZBEBDmkW
	 s/7TmZjjCHS7rggCXZO8u2a4ajZcVXutC1nf/PJRlEfokKDCYsrPhg5Bt3A1uW/9ttrkc
	 6fMcflSDJW8RGtsxE+Nr159eLGOAbW6iMff55ohBq6eUaXs5jaWbLYj765revLMv+V5SJ
	 cYkmhTGFtQvW8heE1rdTW4J4xU4ZUN+E1sqKztdwW1nqJDWCQVQvcf231brQ5WaLqR5mZ
	 59BmM9GJuxal7N7LhnJDfbpeIVSMOsR5QLgOzVUMnbpbzg4++L1kOJDbxsMXeWiCoDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cP/xfFBb734Xz8A8mAujth/G06klm5D99gFOwxFSy/I=;
	b=lFhFT+akoXMwST2NvNNDsc93wSYMaYeUbfRr7wMaGvwJ729LqZUlgy24y2NqTfng0QS1
	 rzAzPXV3hS3aPUSeWN85BBESN9TKRNDdHlbWXlT16UDxtxV/bpcCeIlm377gDSTFAeI71
	 drCPb/kKVgtMW+o2PeXw3zAHx9/vrhwdFwzsQd3TKoStRtXcTEA5krocwXxxTJtIRbX8C
	 9wfGf5q0F3Y36+6bTRB9NJP81vhzDnz0Wvv0C4a62Lb2moeZLs3OkCff+Ka2q2K/5fQt9
	 F6wGPuLN0RhBwrXbEgLYKaetsOTtPc9kmFGfZZZmojbQUWGPwvgre5a+dEZkNYr2Lpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YFGHdo5I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147EF606A31D;
	Wed, 16 Dec 2026 17:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YFGHdo5I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689081F00936;
	Wed, 16 Dec 2026 17:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442281;
	bh=cP/xfFBb734Xz8A8mAujth/G06klm5D99gFOwxFSy/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YFGHdo5Ig/n+9j05kaFbxa6h3WKsQX2MYqS48Y91KjPSNKGItlEizP8RE4jsTtTLb
	 lDS933CKldjyRrUPd/y44m+DNBNTkePM+CLVRPuYdIxvYz0ps490cYTBWXKSwoSsbO
	 E77nWnN48rSLga7QRlIDPZZFyiUPy8hsHyW2Am/k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 726/747] pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak
Date: Wed, 16 Dec 2026 15:53:16 +0100
Message-ID: <20261216145324.762587799@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

commit 81b7efb1926f9a21cac85d906481830b9bb072db upstream.

rcar_sysc_pd_init() checks whether the device tree has a
"renesas,cpg-mstp-clocks" node by storing the result of
of_find_compatible_node() in the bool has_cpg_mstp. The returned node
has its reference count raised, and the reference is lost when the
pointer is converted to a bool. rcar_sysc_pd_init() runs once as an
early initcall, so this leaks a single reference at boot.

Keep the node in a local variable and put it after the check.

Fixes: 1c8c77f52d10 ("soc: renesas: rcar-sysc: Enable Clock Domain for I/O devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/renesas/rcar-sysc.c |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

--- a/drivers/pmdomain/renesas/rcar-sysc.c
+++ b/drivers/pmdomain/renesas/rcar-sysc.c
@@ -348,7 +348,7 @@ static int __init rcar_sysc_pd_init(void
 	const struct rcar_sysc_info *info;
 	const struct of_device_id *match;
 	struct rcar_pm_domains *domains;
-	struct device_node *np;
+	struct device_node *np, *cpg_np;
 	void __iomem *base;
 	unsigned int i;
 	int error;
@@ -365,8 +365,9 @@ static int __init rcar_sysc_pd_init(void
 			goto out_put;
 	}
 
-	has_cpg_mstp = of_find_compatible_node(NULL, NULL,
-					       "renesas,cpg-mstp-clocks");
+	cpg_np = of_find_compatible_node(NULL, NULL, "renesas,cpg-mstp-clocks");
+	has_cpg_mstp = cpg_np;
+	of_node_put(cpg_np);
 
 	base = of_iomap(np, 0);
 	if (!base) {


