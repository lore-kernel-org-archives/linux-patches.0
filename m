Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436276;
	b=boswVf2t4iMWAKYJjZ+vDH4L8diF/V6/7Pdbv91F6eV9FGhJJwe8yk/gwakNwi9RuE3P
	 ZmSNrpq3KIQNYy6ZMCV6aczgWzfIDj43fG3QlLdguw29Wd/2gHta+7A++l167kStbyhbD
	 xPWdwXm5lWDiFO57PVuEfE0HHW0B5+a/FQyggG5W/LutaDqsLfXw6tOYJkuOwgGxqOiXb
	 Is79LqmbbWuGtLymZSaaRFaNlqdlgEhDIj2pq+Gsv4aKqTXasPfiQEXPc8ZbVsfDczQ5V
	 xhT0iX/IYDPc/OTqKlPFqhOJ11cWizOgn4GACghYdOVb+V1yZHL6RDMmRa+4HhtLc7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fHLOHCimEd/uz7FOC8zfcks/fDIRrA3PC4mnIO3sRTg=;
	b=ONRqUP4egg+W5HaR2+/ZFIvrO4qUrKpP2bEM+KYnXDYXKAFT80+KTV+oB9+YvPE6txO9
	 p7MTM2S8TPtpKDT5f8pMdnf2m96Ng296HR2o+r5b885d75JkJXSLBSUwNbE5dQtDdX6d0
	 0jn8vm4O2rojByrnB5f2eiuAql98G3iX93thvuM2UqW72085uMyQP4xUR/WyrPYbx+1kX
	 RbbYK0FFh2fV9uh9NAdFh/4leGmpiB/KL0+dldK6Hbn8yETu1s9+0LNlCk7Iz0VAJI/7B
	 szbS4PkFio/W0SssI0673sBC3cuRu9nuwdrhA2BkJcZgHe8MqX5EZwr+CbfpQuZtN2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPV2xAtH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEE8606A320;
	Wed, 16 Dec 2026 15:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPV2xAtH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20B961F01562;
	Wed, 16 Dec 2026 15:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436276;
	bh=fHLOHCimEd/uz7FOC8zfcks/fDIRrA3PC4mnIO3sRTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MPV2xAtHiPMCnJcrTZHxfVNlGEXOQute5fCs0JjRz96CsfZeMqihIJ1PYyIk+OrTR
	 VJoMdd9WoAse7TC931I1L1Uymy9YZeTOSeIX35KwatI09llqhyVCUkoxJQ0+hamY2c
	 jDtN8rvJfhVOrpEYSrg3888ysfuEnsci/wnXafIM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0999/1124] pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak
Date: Wed, 16 Dec 2026 15:52:20 +0100
Message-ID: <20261216145407.805668513@linuxfoundation.org>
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


