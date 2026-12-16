Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439969;
	b=gT9JHcaiC+NqCJltR7NIElJMGAymvV4ThPhesjrjnxdpdf4uwVocYmoEmqFU5vMQ9f33
	 7kToPPg6jI30tsEO7PoWVj34P06i3UOcY66py4LR3nnZhxvxKAhQNP2LFznC5TFR+tLq0
	 mvDSWgHBFfvMcUCPkAB9qVDRBkHKD1Lt+++5RlDppCuATm40rn37JwSmgxhQ4aBRWwcdu
	 26jeS6+Ppux5YjQgpCEGV2J1UdR/PrDeH/1QtqWmqkzlcsXLZIHrH2FvAOeyWm+vrW8h4
	 jkdMWVNsbrgb43h4vkiFiHglNjurdP7xZanj36eG8RKXfyvLVk+PFsZ3wu1rSFSVq2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DHjK49Rdmfn4etpYzYvAysVRy5Oy9kkmHT5SjDQ+hNE=;
	b=yJ8gt0XVvCniO9Kz3eb+CB4HB3hXL0VVCUCRjm/vt54nMkSUFu/xv1u+4UbCmgWxq/CB
	 O6JBvANlORzkH4cD0w9qAjqFe+QD2aKGdOS5yxiod6ab/xiBE5bJtF3TvtuoLvcy+/GEl
	 TQddthqStmmGeVNLuH6Qn5K7teh2Xm9lqpQCAnYAct7KaEWrvxbYmOBsAZKhMIrH7bCUH
	 ciGOAHc23nqcNCB1snSFeFIvahw7Tg1140CogHkylB4zGL8cxDvkuOGFNxO5zLKo1ykGW
	 ZaVDYYuIca9/QOP5bV3zIHr5e+V1B4w7NgHgay48kJ0viPiCYdSv1Ib6aEPz2Crl1bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gbc38ikG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FD7606A31D;
	Wed, 16 Dec 2026 16:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gbc38ikG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 124991F01562;
	Wed, 16 Dec 2026 16:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439969;
	bh=DHjK49Rdmfn4etpYzYvAysVRy5Oy9kkmHT5SjDQ+hNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gbc38ikG87dacTur1hyxhTK/yYCOivgbDucmni7m7CqsDMmhW2MjAphUizd9nj1P5
	 2szNvYDJw8Yyd8LCrYNX9VihbZiaJ7QQRisgs+TL6EHXhNQCdrW6vIubCqp10sKbdV
	 ouMtyKV9Do/POAps0u5Ak8rB7RSjnjB873dwvabM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 838/986] pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak
Date: Wed, 16 Dec 2026 15:51:37 +0100
Message-ID: <20261216145349.009112678@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -350,7 +350,7 @@ static int __init rcar_sysc_pd_init(void
 	const struct rcar_sysc_info *info;
 	const struct of_device_id *match;
 	struct rcar_pm_domains *domains;
-	struct device_node *np;
+	struct device_node *np, *cpg_np;
 	void __iomem *base;
 	unsigned int i;
 	int error;
@@ -367,8 +367,9 @@ static int __init rcar_sysc_pd_init(void
 			goto out_put;
 	}
 
-	has_cpg_mstp = of_find_compatible_node(NULL, NULL,
-					       "renesas,cpg-mstp-clocks");
+	cpg_np = of_find_compatible_node(NULL, NULL, "renesas,cpg-mstp-clocks");
+	has_cpg_mstp = cpg_np;
+	of_node_put(cpg_np);
 
 	base = of_iomap(np, 0);
 	if (!base) {


